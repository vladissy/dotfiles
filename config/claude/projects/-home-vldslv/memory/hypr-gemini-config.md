---
name: hypr-gemini-config
description: Пользовательский Hyprland-конфиг в ~/.config/hypr сделан с Gemini; обновления Omarchy сбрасывают его на шаблоны
metadata:
  node_type: memory
  type: project
  originSessionId: e679816f-cadd-41ec-b6c0-a383b65d7164
  modified: 2026-12-04T13:58:23.231Z
---

Пользовательский конфиг Omarchy/Hyprland в `~/.config/hypr/*.lua` (bindings, input, looknfeel, monitors) делался вместе с Gemini — Windows/macOS habits pack, кастомные скрипты в `~/.local/bin/` (alt-tab, task-view, mac-quit).

**Why:** 2026-12-04 обновление Omarchy сбросило эти файлы на дефолтные шаблоны, сохранив прежние версии как `*.lua.bak.<timestamp>`. Восстановлено копированием бэкапов.

**How to apply:** Если после обновления Omarchy настройки пропали — искать `*.bak.*` рядом в `~/.config/hypr/` и восстанавливать из них. После правок проверять `hyprctl reload` + `hyprctl configerrors`.
