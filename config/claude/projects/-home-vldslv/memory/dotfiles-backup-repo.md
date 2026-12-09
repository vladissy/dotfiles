---
name: dotfiles-backup-repo
description: Локальный ~/dotfiles = приватный GitHub vladissy/dotfiles с бэкапом настроек Omarchy
metadata:
  node_type: memory
  type: project
  originSessionId: d7ab5f95-b1a9-4180-a75c-5941d0c0b90f
  modified: 2026-12-05T20:53:38.163Z
---

Настроен (2026-12-05) бэкап настроек: локальный репо `~/dotfiles` ↔ приватный https://github.com/vladissy/dotfiles.

- Внутри: config/hypr, config/omarchy (вкл. shell.json), терминалы, git, VS Code settings, superwhisper (БЕЗ cloud-credentials.json), списки пакетов.
- Обновлять бэкап: `~/dotfiles/sync.sh` + `git push`. Восстановление: `~/dotfiles/restore.sh [hypr|omarchy|terminals|all]`.
- Глобальный git user.name/email НЕ настроен; identity задан локально в ~/dotfiles (noreply-адрес 114436290+vladissy@users.noreply.github.com).
- Пользователь любит длинный idle: скринсейвер/блокировка стоят 1800 сек в ~/.config/omarchy/shell.json (дефолт 150/300 его раздражал). Связано: [[hypr-gemini-config]], [[hardware-hp-victus]].
