#!/usr/bin/env bash
# Скопировать текущие настройки из ~/.config в этот репозиторий и закоммитить.
# Usage: ./sync.sh [commit message]
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p config

# --- Hyprland (без бэкапов) ---
mkdir -p config/hypr
rsync -a --delete --exclude='*.bak.*' --exclude='.bak_*' ~/.config/hypr/ config/hypr/

# --- Omarchy (shell.json, плагины, хуки; без бэкапов) ---
mkdir -p config/omarchy
rsync -a --delete --exclude='*.bak.*' --exclude='shell.json.bak*' ~/.config/omarchy/ config/omarchy/

# --- Терминалы и прочее ---
for d in alacritty foot kitty ghostty btop fcitx5 tmux autostart git; do
  [ -e "$HOME/.config/$d" ] && rsync -a --delete ~/.config/$d/ config/$d/
done
[ -f ~/.config/starship.toml ] && cp ~/.config/starship.toml config/starship.toml

# --- VS Code (только настройки, без кэшей) ---
if [ -f ~/.config/Code/User/settings.json ]; then
  mkdir -p config/Code/User
  cp ~/.config/Code/User/settings.json config/Code/User/
  [ -d ~/.config/Code/User/snippets ] && rsync -a --delete ~/.config/Code/User/snippets config/Code/User/
  [ -f ~/.config/Code/User/keybindings.json ] && cp ~/.config/Code/User/keybindings.json config/Code/User/
fi

# --- Superwhisper (только настройки, НИКОГДА креды) ---
for f in preferences.json shortcuts.lua shortcuts.active.json hypr-block.lua; do
  [ -f ~/.config/superwhisper/$f ] && cp ~/.config/superwhisper/$f config/superwhisper/
done

# --- Списки пакетов ---
pacman -Qqe > packages-native.txt
pacman -Qqm > packages-aur.txt

# --- Инфо о системе ---
{
  echo "# System info (снято $(date +%F))"
  echo
  echo "- Omarchy: $(omarchy version)"
  echo "- Kernel: $(uname -r)"
  echo "- Hyprland: $(hyprctl version | head -1)"
} > system-info.txt

# Safety: креды не должны попадать в репозиторий
if find . -path ./.git -prune -o -name 'cloud-credentials*' -print | grep -q .; then
  echo "ОШИБКА: найдены cloud-credentials — удали их перед коммитом!" >&2
  exit 1
fi

if [ -n "$(git status --porcelain)" ]; then
  git add -A
  git commit -m "sync: обновление настроек ${1:-$(date +%F %H:%M)}

Co-Authored-By: Claude Code <noreply@anthropic.com>"
  echo "Закоммичено."
else
  echo "Изменений нет."
fi
