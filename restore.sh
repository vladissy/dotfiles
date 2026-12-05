#!/usr/bin/env bash
# Восстановить настройки из этого репозитория в ~/.config.
# Осторожно: перезаписывает текущие конфиги (старые копии не делает — сделай бэкап сам).
# Usage: ./restore.sh [что-восстановить: hypr|omarchy|terminals|all] (по умолчанию all)
set -euo pipefail
cd "$(dirname "$0")"
TARGET="${1:-all}"

restore_dir() { # restore_dir <repo-subdir>
  rsync -a "config/$1/" "$HOME/.config/$1/"
}

case "$TARGET" in
  hypr)
    restore_dir hypr
    hyprctl reload && hyprctl configerrors || true
    ;;
  omarchy)
    restore_dir omarchy
    omarchy restart shell || true
    ;;
  terminals)
    for d in alacritty foot kitty ghostty; do
      [ -d "config/$d" ] && restore_dir "$d"
    done
    omarchy restart terminal || true
    ;;
  all)
    for d in hypr omarchy alacritty foot kitty ghostty btop fcitx5 tmux autostart git; do
      [ -d "config/$d" ] && restore_dir "$d"
    done
    [ -f config/starship.toml ] && cp config/starship.toml ~/.config/starship.toml
    [ -f config/Code/User/settings.json ] && mkdir -p ~/.config/Code/User && cp config/Code/User/settings.json ~/.config/Code/User/
    [ -d config/Code/User/snippets ] && rsync -a config/Code/User/snippets ~/.config/Code/User/
    for f in preferences.json shortcuts.lua shortcuts.active.json hypr-block.lua; do
      [ -f config/superwhisper/$f ] && cp config/superwhisper/$f ~/.config/superwhisper/
    done
    hyprctl reload 2>/dev/null || true
    omarchy restart shell 2>/dev/null || true
    ;;
  *)
    echo "Usage: ./restore.sh [hypr|omarchy|terminals|all]" >&2
    exit 1
    ;;
esac
echo "Готово: $TARGET восстановлено из $(pwd)."
