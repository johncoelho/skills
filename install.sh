#!/usr/bin/env bash
# Uso: ./install.sh [--force] [skill ...]   (sem nomes instala todas)
set -euo pipefail
root="$(cd "$(dirname "$0")" && pwd)"
dest="${SKILLS_DEST:-$HOME/.claude/skills}"
force=0
wanted=()
for a in "$@"; do
  if [ "$a" = "--force" ]; then force=1; else wanted+=("$a"); fi
done
if [ ${#wanted[@]} -eq 0 ]; then
  for f in "$root"/*/*/SKILL.md; do wanted+=("$(basename "$(dirname "$f")")"); done
fi
mkdir -p "$dest"
for name in "${wanted[@]}"; do
  src=""
  for d in "$root"/*/"$name"; do [ -f "$d/SKILL.md" ] && src="$d"; done
  [ -n "$src" ] || { echo "skill desconhecida: $name" >&2; exit 1; }
  if [ -e "$dest/$name" ]; then
    if [ $force -eq 0 ]; then echo "ja existe, mantida: $name"; continue; fi
    rm -rf "${dest:?}/$name"
  fi
  cp -R "$src" "$dest/$name"
  echo "instalada: $name"
done
