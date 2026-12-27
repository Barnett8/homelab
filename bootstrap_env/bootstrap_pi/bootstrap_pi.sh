#!/bin/bash
set -e

cd "$(dirname "$0")"

npm install -g --ignore-scripts --min-release-age=0 --prefix "$HOME/.local" @earendil-works/pi-coding-agent

PATH_LINE='export PATH="$HOME/.local/bin:$PATH"'
grep -qsFx "$PATH_LINE" "$HOME/.bashrc" || echo "$PATH_LINE" >> "$HOME/.bashrc"
export PATH="$HOME/.local/bin:$PATH"

mkdir -p "$HOME/.pi/agent"
cp models.json keybindings.json "$HOME/.pi/agent/"

pi install git:github.com/DietrichGebert/ponytail
pi install npm:@aprimediet/permission-modes
