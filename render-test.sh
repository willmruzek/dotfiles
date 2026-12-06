#!/bin/bash
# Render the dotfiles for each machine type into /tmp dirs for inspection.
# Usage: ./render-test.sh [--dry-run]

set -e

cd "$(dirname "$0")"

if ! command -v chezmoi &>/dev/null; then
    echo "chezmoi not found. Install with: brew install chezmoi" >&2
    exit 1
fi

flags=("$@")

for fixture in fixtures/chezmoi/chezmoi-*.toml; do
    name=$(basename "$fixture" .toml | sed 's/chezmoi-//')
    dest="/tmp/dotfiles-$name"
    rm -rf "$dest"
    echo "=== $name -> $dest ==="
    chezmoi -c "$fixture" --source "$PWD" --destination "$dest" apply "${flags[@]}" \
        --exclude scripts || echo "  ⚠️  apply failed for $name"
    # externals (oh-my-zsh etc.) still download on first run; they're identical
    # across machine types so this is only slow once per cache
done

echo
echo "Inspect: ls /tmp/dotfiles-{personal,work,server}"
