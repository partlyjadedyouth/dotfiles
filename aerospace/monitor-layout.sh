#!/bin/bash
set -euo pipefail

# Apply defaults once, without force assignments that prevent manual moves.
# Enumerate existing spaces so nonpersistent Z workspaces aren't created here.
aerospace list-workspaces --all | while IFS= read -r workspace; do
  case "$workspace" in
    'A̲I'|'C̲omm'|'M̲usic') monitor=secondary ;;
    *) monitor=main ;;
  esac
  aerospace move-workspace-to-monitor --workspace "$workspace" "$monitor" main
done

sketchybar --trigger aerospace_workspace_change
sketchybar --trigger windows_on_spaces
