#!/usr/bin/env sh
# Использование: ./install.sh [claude|codex|both] [путь-к-проекту]
set -e
TARGET="${1:-both}"
PROJECT="${2:-$(pwd)}"
SRC="$(cd "$(dirname "$0")" && pwd)/frontend-design"

install_to() {
  dest="$1/frontend-design"
  mkdir -p "$1"
  rm -rf "$dest"
  cp -R "$SRC" "$dest"
  echo "Установлено: $dest"
}

case "$TARGET" in
  claude) install_to "$PROJECT/.claude/skills" ;;
  codex)  install_to "$PROJECT/.agents/skills" ;;
  both)   install_to "$PROJECT/.claude/skills"; install_to "$PROJECT/.agents/skills" ;;
  *) echo "Аргумент: claude | codex | both"; exit 1 ;;
esac
