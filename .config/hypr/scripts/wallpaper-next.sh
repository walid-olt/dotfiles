#!/usr/bin/env bash
# Switch to next wallpaper in the configured wallpaper directory.
set -euo pipefail

state="${XDG_STATE_HOME:-$HOME/.local/state}/43pr/state.json"
picker_conf="$HOME/.config/quickshell/hyprquickpaper/config.json"
dir=""

if [[ -f "$picker_conf" ]]; then
  dir="$(python3 - <<'PY' "$picker_conf"
import json, os, sys
cfg = json.load(open(sys.argv[1]))
p = cfg.get('wallpaper_path', '')
print(os.path.expandvars(p.replace('$HOME', os.path.expanduser('~'))))
PY
)"
fi
[[ -n "$dir" && -d "$dir" ]] || dir="$HOME/Pictures/Wallpapers/"
[[ -d "$dir" ]] || { echo "wallpaper-next: no wallpaper dir: $dir" >&2; exit 1; }

current=""
if [[ -f "$state" ]]; then
  current="$(python3 - <<'PY' "$state"
import json, sys
try:
  print(json.load(open(sys.argv[1])).get('wallpaper',''))
except Exception:
  print('')
PY
)"
fi

mapfile -t files < <(find "$dir" -maxdepth 1 -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' -o -iname '*.gif' -o -iname '*.bmp' \) | sort -V)
((${#files[@]} > 0)) || { echo "wallpaper-next: no images in $dir" >&2; exit 1; }

next="${files[0]}"
for i in "${!files[@]}"; do
  if [[ "${files[$i]}" == "$current" ]]; then
    next="${files[$(( (i + 1) % ${#files[@]} ))]}"
    break
  fi
done

exec "$HOME/.config/quickshell/hyprquickpaper/commands.sh" "$next"
