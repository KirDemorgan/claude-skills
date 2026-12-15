#!/bin/sh
set -eu

source_dir="$(cd "$(dirname "$0")" && pwd)/skills"
target_dir="$HOME/.claude/skills"
mkdir -p "$target_dir"

for skill in "$source_dir"/*/; do
    name="$(basename "$skill")"
    link="$target_dir/$name"
    if [ -e "$link" ] && [ ! -L "$link" ]; then
        echo "warning: $name: $link is a regular folder, skipped" >&2
        continue
    fi
    ln -sfn "${skill%/}" "$link"
    echo "linked $name"
done
