#!/bin/sh
set -eu
cd "$(dirname "$0")"
case "${1:-}" in
  codex) dest="$HOME/.agents/skills" ;;
  claude) dest="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills" ;;
  *) echo "Usage: sh install.sh codex|claude" >&2; exit 2 ;;
esac
test -n "$HOME"
test -f LICENSE-Superpowers
mkdir -p "$dest"
result=0
for src in skills/*; do
  test -f "$src/SKILL.md"
  target="$dest/${src##*/}"
  if test -e "$target" || test -L "$target"; then
    if ! test -L "$target" && test -d "$target" && diff -qr "$src" "$target" >/dev/null; then
      echo "Already installed: $target"
    else
      echo "Skipped existing: $target" >&2
      result=1
    fi
    continue
  fi
  mkdir "$target"
  cp -R "$src/." "$target/"
  diff -qr "$src" "$target"
  echo "Installed: $target"
done
exit "$result"
