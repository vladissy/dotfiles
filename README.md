# Omarchy dotfiles — бэкап настроек

Бэкап настроек системы Omarchy (v4.5.0) на ноутбуке HP Victus 16, чтобы можно
быстро восстановиться, если конфиг слетит после обновления или по другой причине.

## Что внутри

| Путь | Что это |
|---|---|
| `config/hypr/` | Конфиги Hyprland: биндинги, мониторы, input, autostart и т.д. |
| `config/omarchy/` | `shell.json` (бар, виджеты, **idle/lock**), `eco-12w.conf`, плагины (`vldslv.eco12w`), хуки, темы |
| `local-bin/` | Пользовательские скрипты из `~/.local/bin` (`alt-tab`, `cursor-speed`, `omarchy-eco12w-*` и др.) |
| `system/` | Системный Eco 12W помощник и polkit-политика |
| `home/` | `.bashrc`, `.bash_profile`, `.XCompose`, `.clang-format` |
| `config/alacritty` `foot` `kitty` `ghostty` | Конфиги терминалов |
| `config/btop` `config/tmux` `config/fcitx5` | Прочие утилиты |
| `config/autostart/` | Автозапуск приложений (XDG autostart) |
| `config/git/` | Конфиг git |
| `config/Code/User/` | Настройки VS Code (только settings.json + snippets) |
| `config/superwhisper/` | Настройки Superwhisper (**без кредов**) |
| `config/starship.toml` | Промпт starship |
| `packages-native.txt` | Все пакеты из официальных репо (`pacman -Qqe`) |
| `packages-aur.txt` | Пакеты из AUR (`pacman -Qqm`) |
| `system-info.txt` | Версии Omarchy / ядра / Hyprland на момент бэкапа |

**Не включено (секреты и мусор):** `~/.config/superwhisper/cloud-credentials.json`,
`~/.config/gh/`, браузерные профили, кэши, `*.bak.*`.

## Как обновить бэкап

```bash
./sync.sh          # скопировать текущие настройки, пакеты и закоммитить
git push           # отправить на GitHub
```

## Как восстановить

```bash
./restore.sh all        # всё
./restore.sh hypr       # только Hyprland (+ reload)
./restore.sh omarchy    # только shell.json и плагины (+ restart shell)
./restore.sh terminals  # только терминалы
```

Восстановление перезаписывает конфиги в `~/.config` без бэкапа — при желании
сначала сделай копию вручную.

## Полное восстановление с нуля

1. Установить Omarchy той же версии (см. `system-info.txt`).
2. `git clone` этот репозиторий, `./restore.sh all`.
3. Доустановить пакеты, если чего-то не хватает:
   `pacman -T -- $(cat packages-native.txt) || sudo pacman -S --needed - < packages-native.txt`

## Известные особенности этой машины

- NVIDIA после сна может залипать — проверять `runtime_status`, а не `nvidia-smi`
  (подробнее в личных заметках).
- Обновления Omarchy могут сбрасывать `~/.config/hypr/*.lua` — тогда
  восстанавливать из `.bak.<timestamp>` или из этого репозитория.
