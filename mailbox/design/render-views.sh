#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
mkdir -p renders

draw() {
    local name=$1 pose=$2 camera=$3
    openscad --hardwarnings --preview --autocenter --viewall --projection=o \
        --colorscheme=Tomorrow --imgsize=1500,1060 --camera="$camera" \
        -D "part=\"$pose\"" -D "show_mail=${4:-false}" \
        -o "renders/$name.png" mailbox.scad
}

draw isometric assembly 660,-940,465,295,0,190
draw front assembly 300,-940,204,300,0,204
draw side assembly -900,76,204,300,76,204
draw rear assembly 300,880,204,300,145,204
draw roof-open open -560,-950,610,280,0,230 true
draw exploded exploded 1230,-1160,1110,300,70,180
draw section section -910,-350,540,320,80,200 true
draw mounting interface 228,880,170,228,165,170
