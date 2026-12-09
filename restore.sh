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
    # --- Claude Code ---
    [ -d config/claude ] && rsync -a config/claude/ ~/.claude/
    if [ -d local-bin ]; then
      mkdir -p ~/.local/bin
      cp local-bin/* ~/.local/bin/ 2>/dev/null || true
      chmod +x ~/.local/bin/* 2>/dev/null || true
    fi
    if [ -d home ]; then
      for f in bashrc bash_profile XCompose clang-format; do
        [ -f "home/$f" ] && cp "home/$f" "$HOME/.$f"
      done
    fi
    if [ -f system/omarchy-eco12w-apply ] && [ -f system/local.omarchy.eco12w.policy ]; then
      echo "Для установки системного Eco 12W помощника выполни:"
      echo "  sudo install -o root -g root -m 0755 system/omarchy-eco12w-apply /usr/local/bin/omarchy-eco12w-apply"
      echo "  sudo install -o root -g root -m 0644 system/local.omarchy.eco12w.policy /usr/share/polkit-1/actions/local.omarchy.eco12w.policy"
    fi
    hyprctl reload 2>/dev/null || true
    omarchy restart shell 2>/dev/null || true
    ;;
  *)
    echo "Usage: ./restore.sh [hypr|omarchy|terminals|all]" >&2
    exit 1
    ;;
esac
echo "Готово: $TARGET восстановлено из $(pwd)."
