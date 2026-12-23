#!/bin/sh

for t in srcpkgs/{,xlibre-}xf86-{video,input}-*/template; do
    d=${t%/template}
    [ -f "$t" ] && [ ! -L "$d" ] || continue
    r=$(sed -n 's/^revision=//p' "$t")
    sed -i "s/^revision=.*/revision=$((r+1))/" "$t"
    echo "${d#srcpkgs/}: $r -> $((r+1))"
done | tee /tmp/bumped.txt
