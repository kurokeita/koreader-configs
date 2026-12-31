# 2-q-wifi-on-wake.lua

**PocketBook Q (PB5084) only.** Turns Wi-Fi back on after the device wakes
up. The PocketBook firmware powers Wi-Fi off in standby, and KOReader
disables its own "Restore Wi-Fi connection on resume" option on PocketBook
devices, so without this patch Wi-Fi stays off after every sleep.

Two seconds after wake-up, if Wi-Fi was on before standby and is off now,
the patch enables it again. The delay lets the wake-up repaint finish first,
because connecting blocks the UI.

## Target

- **Patches:** KOReader core (`NetworkListener:onResume`, replaced outright;
  `NetworkMgr.wifi_was_on`, `NetworkMgr:isWifiOn`, `NetworkMgr:enableWifi`)
- **Written against:** KOReader 2026.07.1
- **Verified:** symbol level against the pinned release: every hooked upstream
  symbol is present. In use on a PocketBook Q only.

## Settings

No settings. Wi-Fi is restored only when it was on at the moment the device
went to sleep.

## Disable

Remove or rename `koreader/patches/2-q-wifi-on-wake.lua` on the device (add
a `.disabled` suffix to keep it around), then restart KOReader.

## Interactions

Replaces KOReader's own resume handler instead of wrapping it, so the stock
"Restore Wi-Fi connection on resume" setting is ignored while this patch is
active. The patch does nothing on any other device: it checks that
KOReader's device model is `PB5084`.
