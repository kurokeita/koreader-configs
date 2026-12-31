# 2-q-buttons.lua

**PocketBook Q (PB5084) only.** Maps the Q's three side buttons to actions:

| Button | InkView key code | In the reader | In the file browser |
| --- | --- | --- | --- |
| Upper left | 28 | Full screen refresh | Full screen refresh |
| Upper right | 24 | Open the ZenOS page browser; close it when it is open | nothing |
| Lower left | 29 | Previous page | Previous page |

The patch does nothing on any other device: it checks that KOReader's
device model is `PB5084`.

## Target

- **Patches:** KOReader core (`Device.input.event_map`,
  `ReaderUI:registerKeyEvents`, `FileManager:registerKeyEvents`,
  `PageBrowserWidget:registerKeyEvents`); sends ZenOS's
  `ShowZenUIPageBrowser` event
- **Written against:** KOReader 2026.07.1, ZenOS v4.4.2
- **Verified:** symbol level against the pinned releases: every hooked
  upstream symbol is present. The page browser toggle has not been tested on
  the device yet.

## Settings

No settings. To change an action, edit the `event = "..."` names in the
patch file.

## Disable

Remove or rename `koreader/patches/2-q-buttons.lua` on the device (add a
`.disabled` suffix to keep it around), then restart KOReader.

## Interactions

The upper-right button needs ZenOS, which registers the
`ShowZenUIPageBrowser` event; without it the press does nothing while
reading.

The lower-left button is mapped to KOReader's own `LPgBack` key, so
[`2-disable-input-rotation-map.lua`](2-disable-input-rotation-map.md) and
KOReader's rotation remapping apply to it like to any page-turn key.
