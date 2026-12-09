#!/usr/bin/env bash
# Link skills from this clone into harnesses that have no custom marketplace.
# Usage: ./install.sh <opencode|antigravity|cursor> [plugin...]   (no plugin = all)
set -euo pipefail
root=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

case "${1:-}" in
  opencode) target="${XDG_CONFIG_HOME:-$HOME/.config}/opencode/skills" ;;
  antigravity) target="$HOME/.gemini/config/skills" ;;
  cursor) target="$HOME/.cursor/skills" ;;
  *) sed -n '2,3s/^# //p' "${BASH_SOURCE[0]}" >&2; exit 2 ;;
esac
shift
[ $# -gt 0 ] || set -- $(ls "$root/plugins")

status=0
mkdir -p "$target"
for plugin in "$@"; do
  dir="$root/plugins/$plugin"
  if [ ! -d "$dir/skills" ]; then
    echo "No plugin with skills: $plugin" >&2; status=1; continue
  fi
  for skill in "$dir/skills"/*/; do
    skill=${skill%/}; link="$target/$(basename "$skill")"
    if [ "$(readlink -f "$link" 2>/dev/null)" = "$skill" ]; then
      echo "Already linked: $link"
    elif [ -e "$link" ] || [ -L "$link" ]; then
      echo "Skipped, something else is there: $link" >&2; status=1
    else
      ln -s "$skill" "$link"; echo "Linked: $link"
    fi
  done
done
exit $status
