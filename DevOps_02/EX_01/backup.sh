#!/usr/bin/env bash
set -euo pipefail
src=$1
dest=$HOME/backup
mkdir -p "$dest"
count=0
for f in "$src"/*; do
    cp "$f" "$dest"
    count=$((count + 1))
done
echo "Done: $count files"