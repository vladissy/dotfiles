---
name: hardware-hp-victus
description: "Ноутбук пользователя — HP Victus 16-e0xxx (5800H + RTX 3060 Mobile), оптимизация батареи в Omarchy"
metadata:
  node_type: memory
  type: project
  originSessionId: ddfeecaa-dbf5-41e8-99c1-0144949e1fd4
  modified: 2026-12-04T02:08:57.011Z
---

Ноутбук: HP Victus 16-e0xxx, AMD Ryzen 7 5800H + RTX 3060 Mobile (GA106M), батарея 52 Вт·ч, экран BOE 1080p@144. OS — Omarchy (Hyprland), root пароль вводит пользователь через `! sudo` (passwordless sudo нет).

Пользователь хотел максимальное время от батареи, сохранив 144 Гц и плавность (04.12.2026). Сделано: яркость 50% по умолчанию, профиль battery=power-saver, Wi-Fi powersave=3 на соединении. NVIDIA RTD3 fine-grained (DynamicPowerManagement=3) работает: спит ~95% времени.

**Why:** известный баг этой машины — suspend/resume клинит NVIDIA (kernel WARNING `nv_restore_user_channels`, nvidia-open 615.78.08): после пробуждения dGPU не засыпает до перезагрузки. Отдельные приложения (nautilus) будят dGPU через дефолтный render-узел renderD128 (это NVIDIA; AMD iGPU = renderD129).

**How to apply:** при жалобах на «быстро садится батарея» первым делом проверять `cat /sys/bus/pci/devices/0000:01:00.0/power/runtime_status` (должен быть suspended). Если active при простое — GPU залип после сна, лечится перезагрузкой; кандидат на фикс — `NVreg_DynamicPowerManagement=0x02` в /etc/modprobe.d. Не запускать nvidia-smi для проверки (будит GPU и падает с «Unknown Error», когда GPU спит) — читать sysfs runtime_active_time/suspended_time.
