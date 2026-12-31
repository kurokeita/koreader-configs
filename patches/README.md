# Patches

Userpatches applied at KOReader startup. Drop into `koreader/patches/` on your
device.

> This file is a generated index — do not hand-edit it. Regenerate with the
> `patch-changelog` skill after adding, removing, or renaming a patch.

Every patch below targets KOReader **2026.07.1** ("Sailing Walrus"). The
Targets column names the plugin each one hooks; `core` means it patches
KOReader itself rather than a plugin.

## Active

| Priority | File | Targets | Summary |
| --- | --- | --- | --- |
| 2 | [`2-apply-settings.lua`](../docs/patches/2-apply-settings.md) | core, gestures | Merge this repo's portable settings into the device's own. |
| 2 | [`2-coverimage-lighten.lua`](../docs/patches/2-coverimage-lighten.md) | coverimage | Add a "Lighten for color e-ink" slider to the Cover Image menu. |
| 2 | [`2-q-buttons.lua`](../docs/patches/2-q-buttons.md) | core, zenos (PocketBook Q only) | Map the PocketBook Q's three side buttons. |
| 2 | [`2-q-index-new-books.lua`](../docs/patches/2-q-index-new-books.md) | core, coverbrowser (PocketBook Q) | Extract covers for new books, and redo covers stored too small for the current grid, in the background. |
| 2 | [`2-q-wifi-on-wake.lua`](../docs/patches/2-q-wifi-on-wake.md) | core (PocketBook Q only) | Turn Wi-Fi back on after the PocketBook Q wakes up. |

## Disabled

Shipped with a `.lua.disabled` suffix, so KOReader ignores them. Rename to
`.lua` on the device and restart to enable one.

| File | Summary |
| --- | --- |
| [`2-disable-input-rotation-map.lua.disabled`](../docs/patches/2-disable-input-rotation-map.md) | Stop KOReader from remapping physical keys on rotation. |
