#!/usr/bin/env python3
"""Build oriented STLs, validated 3MF plates, the assembly, and the wall template."""

from collections import Counter
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import re
from struct import iter_unpack, unpack_from
from subprocess import run
from tempfile import TemporaryDirectory
from xml.etree import ElementTree as XML
from zipfile import ZIP_DEFLATED, ZipFile

ROOT = Path(__file__).resolve().parent
OUTPUT = ROOT / "exports"
STLS = OUTPUT / "stl"
PLATES = OUTPUT / "3mf"
NS = "http://schemas.microsoft.com/3dmanufacturing/core/2015/02"
XML.register_namespace("", NS)
COLOR_NAMES = {"greige": "Warm greige", "white": "Warm white",
               "red": "Brick red", "slate": "Slate blue-gray"}
NONSTRUCTURAL = {"window", "bay", "porch", "chimney", "coupon"}
PLATE_SIZE = 210
SPACE = 6

TYPES = """<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
<Default Extension="model" ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/>
</Types>"""
RELATIONSHIP = """<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
<Relationship Target="/3D/3dmodel.model" Id="rel0"
Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/>
</Relationships>"""


def openscad(path, *args, empty_ok=False):
    cmd = ["openscad", "--hardwarnings", "--backend=Manifold", *args,
           "-o", str(path), str(ROOT / "mailbox.scad")]
    proc = run(cmd, capture_output=True, text=True)
    if empty_ok and proc.returncode == 1 and proc.stderr.strip() == "Current top level object is empty.":
        return
    if proc.returncode != 0 or "WARNING:" in proc.stderr or empty_ok:
        raise RuntimeError(f"{path.name}\n{proc.stdout}{proc.stderr}")


def mesh_data(path):
    data = path.read_bytes()
    count = unpack_from("<I", data, 80)[0]
    assert count and len(data) == 84 + 50 * count, path
    vertices, faces, index = [], [], {}
    for record in iter_unpack("<12fH", data[84:]):
        face = []
        for i in (3, 6, 9):
            point = record[i:i+3]
            if point not in index:
                index[point] = len(vertices)
                vertices.append(point)
            face.append(index[point])
        if len(set(face)) != 3:
            raise ValueError(f"{path.name} has a collapsed face")
        faces.append(tuple(face))
    edges = Counter()
    for a, b, c in faces:
        edges.update(((a, b), (b, c), (c, a)))
    if any(count != 1 or edges[b, a] != 1 for (a, b), count in edges.items()):
        raise ValueError(f"{path.name} is not a closed, consistently wound triangle mesh")
    axes = list(zip(*vertices))
    lower = tuple(min(axis) for axis in axes)
    dims = tuple(max(axis)-lo for lo, axis in zip(lower, axes))
    if max(dims) > PLATE_SIZE + 0.01 or abs(lower[2]) > 0.005:
        raise ValueError(f"{path.name} bounds {dims}, bottom {lower[2]}")
    vertices = [tuple(v-lo for v, lo in zip(point, lower)) for point in vertices]
    return vertices, faces, dims


def export_part(entry):
    name, count, color, family, _, _ = entry
    target = STLS / f"{name}.stl"
    openscad(target, "--export-format", "binstl", "-D", f"part={json.dumps(name)}")
    verts, faces, bounds = mesh_data(target)
    return {"name": name, "quantity": count, "color": color, "family": family,
            "vertices": verts, "faces": faces, "bounds": bounds}


def add(parent, tag, **attrs):
    return XML.SubElement(parent, f"{{{NS}}}{tag}", {k: str(v) for k, v in attrs.items()})


class Plate:
    def __init__(self):
        self.free = [(3, 3, PLATE_SIZE, PLATE_SIZE)]
        self.items = []

    def place(self, part):
        w, d, _ = part["bounds"]
        choices = []
        for index, (_, _, fw, fd) in enumerate(self.free):
            for turned, dw, dd in ((False, w, d), (True, d, w)):
                if dw + SPACE <= fw and dd + SPACE <= fd:
                    choices.append((fw*fd - (dw+SPACE)*(dd+SPACE), index, turned, dw, dd))
        if not choices:
            return False
        _, index, turned, w, d = min(choices)
        x, y, fw, fd = self.free.pop(index)
        self.items.append((part, turned, x, y))
        # Each free rectangle is disjoint, including the clearance around each part.
        right, above = fw-w-SPACE, fd-d-SPACE
        if right > 0:
            self.free.append((x+w+SPACE, y, right, d+SPACE))
        if above > 0:
            self.free.append((x, y+d+SPACE, fw, above))
        return True


def plates_for(parts):
    result = []
    ordered = sorted(parts, key=lambda p: p["bounds"][0]*p["bounds"][1], reverse=True)
    for part in ordered:
        for _ in range(part["quantity"]):
            for plate in result:
                if plate.place(part):
                    break
            else:
                plate = Plate()
                if not plate.place(part):
                    raise ValueError(f"No plate fit for {part['name']}")
                result.append(plate)
    return result


def write_plate(path, plate, colors):
    model = XML.Element(f"{{{NS}}}model", unit="millimeter")
    resources = add(model, "resources")
    mats = add(resources, "basematerials", id=1)
    keys = list(COLOR_NAMES)
    for key in keys:
        add(mats, "base", name=f"{COLOR_NAMES[key]} PETG", displaycolor=colors[key].upper())
    build = add(model, "build")
    objects = {}
    for part, turned, x, y in plate.items:
        name = part["name"]
        if name not in objects:
            object_id = 2 + len(objects)
            objects[name] = object_id
            obj = add(resources, "object", id=object_id, type="model", name=name,
                      pid=1, pindex=keys.index(part["color"]))
            mesh = add(obj, "mesh")
            verts = add(mesh, "vertices")
            for vx, vy, vz in part["vertices"]:
                add(verts, "vertex", x=f"{vx:.6f}", y=f"{vy:.6f}", z=f"{vz:.6f}")
            faces = add(mesh, "triangles")
            for a, b, c in part["faces"]:
                add(faces, "triangle", v1=a, v2=b, v3=c)
        if turned:
            transform = f"0 1 0 -1 0 0 0 0 1 {x+part['bounds'][1]:.6f} {y:.6f} 0"
        else:
            transform = f"1 0 0 0 1 0 0 0 1 {x:.6f} {y:.6f} 0"
        add(build, "item", objectid=objects[name], transform=transform)

    with ZipFile(path, "w", ZIP_DEFLATED) as archive:
        archive.writestr("[Content_Types].xml", TYPES)
        archive.writestr("_rels/.rels", RELATIONSHIP)
        archive.writestr("3D/3dmodel.model", XML.tostring(model, encoding="utf-8", xml_declaration=True))
    with ZipFile(path) as archive:
        assert archive.testzip() is None
        parsed = XML.fromstring(archive.read("3D/3dmodel.model"))
        assert len(parsed.find(f"{{{NS}}}build")) == len(plate.items)
    return dict(sorted(Counter(part["name"] for part, *_ in plate.items).items()))


def main():
    for folder in (STLS, PLATES):
        folder.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(prefix="mailbox-audit-") as temp:
        manifest = Path(temp) / "parts.echo"
        openscad(manifest, "-D", 'part="manifest"')
        entries = [json.loads(line.removeprefix("ECHO: "))
                   for line in manifest.read_text().splitlines() if line.startswith("ECHO: ")]
        assert len(entries) == len({entry[0] for entry in entries}) > 0
        with ThreadPoolExecutor(max_workers=6) as executor:
            parts = list(executor.map(export_part, entries))
        checks = ["audit-mail", "audit-lid"]
        for check in checks:
            openscad(Path(temp) / f"{check}.off", "-D", f'part="{check}"', empty_ok=True)
    palette = (ROOT / "parameters.scad").read_text()
    colors = {name: re.search(rf'{name} = "(#[A-Fa-f0-9]+)"', palette)[1] for name in COLOR_NAMES}
    structural = [p for p in parts if p["family"] not in NONSTRUCTURAL]
    groups = {c: [p for p in structural if p["color"] == c] for c in COLOR_NAMES}
    groups["multi-detail"] = [p for p in parts if p["family"] in NONSTRUCTURAL and p["family"] != "coupon"]
    groups["calibration"] = [p for p in parts if p["family"] == "coupon"]
    plate_index = {}
    for group, assets in groups.items():
        for i, plate in enumerate(plates_for(assets), 1):
            filename = f"{group}-{i:02}.3mf"
            plate_index[filename] = write_plate(PLATES / filename, plate, colors)
    bundled = Counter()
    for contents in plate_index.values():
        bundled.update(contents)
    assert all(bundled[p["name"]] == p["quantity"] for p in parts)

    openscad(OUTPUT / "assembled-reference.3mf", "-O", "export-3mf/material-type=basematerial")
    openscad(OUTPUT / "wall-adapter-165.1mm.dxf", "-D", 'part="wall-plate-dxf"')
    out_index = {"units": "mm", "palette": colors, "palette_names": COLOR_NAMES,
                 "digital_checks": checks,
                 "parts": [{**{k: p[k] for k in ("name", "quantity", "color")},
                            "bounds": [round(value, 3) for value in p["bounds"]]}
                           for p in parts], "plates": plate_index}
    (OUTPUT / "print-index.json").write_text(json.dumps(out_index, indent=2) + "\n")

    largest = max(parts, key=lambda part: max(part["bounds"]))
    print(f"{len(parts)} STL models and {len(plate_index)} bed-sized 3MF plates")
    print(f"Largest single part dimension: {max(largest['bounds']):.2f} mm ({largest['name']})")
    print("Mail insertion path and sampled roof sweep: no intersecting solid")


if __name__ == "__main__":
    main()
