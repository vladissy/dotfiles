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

# --- Claude Code (агенты, настройки, темы, память, маркетплейсы) ---
mkdir -p config/claude
# agents
[ -d ~/.claude/agents ] && rsync -a --delete ~/.claude/agents/ config/claude/agents/
# settings.json
[ -f ~/.claude/settings.json ] && cp ~/.claude/settings.json config/claude/
# themes
[ -f ~/.claude/themes/omarchy.json ] && mkdir -p config/claude/themes && cp ~/.claude/themes/omarchy.json config/claude/themes/
# memory (только MEMORY.md и *.md в -home-vldslv)
[ -d ~/.claude/projects/-home-vldslv/memory ] && mkdir -p config/claude/projects/-home-vldslv/memory && cp ~/.claude/projects/-home-vldslv/memory/*.md config/claude/projects/-home-vldslv/memory/
# known_marketplaces.json
[ -f ~/.claude/plugins/known_marketplaces.json ] && cp ~/.claude/plugins/known_marketplaces.json config/claude/

# --- Пользовательские скрипты из ~/.local/bin (только текстовые/мелкие скрипты, без бинарников) ---
mkdir -p local-bin
find local-bin -mindepth 1 -delete
if [ -d ~/.local/bin ]; then
  while IFS= read -r -d '' f; do
    cp "$f" local-bin/
  done < <(find ~/.local/bin -maxdepth 1 -type f -size -512k -print0)
fi

# --- Системные скрипты и polkit-политики ---
mkdir -p system
[ -f /usr/local/bin/omarchy-eco12w-apply ] && cp /usr/local/bin/omarchy-eco12w-apply system/omarchy-eco12w-apply
[ -f /usr/share/polkit-1/actions/local.omarchy.eco12w.policy ] && cp /usr/share/polkit-1/actions/local.omarchy.eco12w.policy system/local.omarchy.eco12w.policy

# --- Базовые dotfiles в $HOME ---
mkdir -p home
for f in .bashrc .bash_profile .XCompose .clang-format; do
  [ -f "$HOME/$f" ] && cp "$HOME/$f" "home/${f#.}"
done

# --- Списки пакетов ---
pacman -Qqe > packages-native.txt || true
pacman -Qqm > packages-aur.txt || true

# --- Инфо о системе ---
{
  echo "# System info (снято $(date +%F))"
  echo
  echo "- Omarchy: $(omarchy version)"
  echo "- Kernel: $(uname -r)"
  echo "- Hyprland: $(hyprctl version | head -1)"
} > system-info.txt

# Safety: креды и ключи не должны попадать в репозиторий
if find . -path ./.git -prune -o \( -name 'cloud-credentials*' -o -name 'id_rsa*' -o -name 'id_ed25519*' -o -name '*.pem' -o -name '.env*' \) -print | grep -q .; then
  echo "ОШИБКА: найдены потенциальные секреты — удали их перед коммитом!" >&2
  exit 1
fi

if [ -n "$(git status --porcelain)" ]; then
  git add -A
  git commit -m "sync: ${1:-обновление настроек $(date +%F\ %H:%M)}"
  echo "Закоммичено."
else
  echo "Изменений нет."
fi
