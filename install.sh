#!/bin/sh
set -eu
test -n "$HOME"
project=${2:-"$HOME/Наставник"}
case "$project" in /*) ;; *) echo "Use an absolute project path" >&2; exit 2 ;; esac
cd "$(dirname "$0")"
install_mentor() {
  test -f Наставник/.codex/agents/mentor.toml
  for skill in having-difficult-conversations interview-coach meeting-insights-analyzer socratic-questioning stress-management; do
    test -f "Наставник/.agents/skills/$skill/SKILL.md"
  done
  if test -e "$project" || test -L "$project"; then
    if ! test -L "$project" && test -d "$project" && diff -qr -x .DS_Store Наставник "$project" >/dev/null; then
      echo "Already installed: $project"
      return 0
    fi
    echo "Skipped existing project: $project" >&2
    exit 1
  fi
  mkdir "$project"
  cp -R Наставник/. "$project/"
  diff -qr Наставник "$project"
  echo "Installed mentor project: $project"
}
case "${1:-}" in
  mentor) install_mentor; exit 0 ;;
  codex) dest="$HOME/.agents/skills" ;;
  claude) dest="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills" ;;
  *) echo "Usage: sh install.sh codex|claude|mentor [absolute-project-path]" >&2; exit 2 ;;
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
install_mentor
exit "$result"
