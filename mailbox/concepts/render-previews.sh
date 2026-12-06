#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "$0")"
mkdir -p previews

render() {
    local name=$1 concept=$2 pose=$3 camera=$4
    openscad --hardwarnings --preview --autocenter --viewall --projection=o \
        --colorscheme=Tomorrow --imgsize=1500,1020 --camera="$camera" \
        -D "concept=\"$concept\"" -D "pose=\"$pose\"" \
        -o "previews/$name.png" mailbox.scad
}

closed_camera=580,-780,475,220,0,148
render front       A closed    219.5,-900,153,219.5,39,153
render a-closed    A closed    "$closed_camera"
render a-deposit   A deposit   585,-635,620,220,0,165
render a-retrieval A retrieval 580,-780,510,220,0,146
render b-closed    B closed    "$closed_camera"
render b-open      B deposit   580,-780,510,220,0,177
render c-closed    C closed    "$closed_camera"
render c-open      C retrieval 700,-930,550,380,0,157
