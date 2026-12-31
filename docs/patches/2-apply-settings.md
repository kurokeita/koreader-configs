# 2-apply-settings.lua

Merges this repo's portable KOReader settings into the settings a device
already has. It reads `koreader/settings/koreader-configs.lua` and, once per
`revision` number in that file:

1. writes every key under `settings` into KOReader's own settings
   (`settings.reader.lua`);
2. writes every gesture under `gestures` into `settings/gestures.lua`, and
   leaves the device's other gestures alone. On a device without that file
   it starts from the gestures plugin's defaults;
3. asks to restart KOReader, because most settings were read before the
   patch ran.

Keys the file does not name are left alone, so each device keeps its own
sign-ins, folders, Wi-Fi behavior and screen-specific sizes. See
[settings.md](../settings.md#koreader-settings) for what the file carries.

> [!WARNING]
> The values in `koreader-configs.lua` win over what is on the device. If
> you install this bundle on a KOReader that is not set up the same way,
> leave the patch or the file out.

## Target

- **Patches:** KOReader core (`G_reader_settings`, `LuaSettings`,
  `UIManager:askForRestart`) and the gestures plugin's settings file
- **Written against:** KOReader 2026.07.1
- **Verified:** symbol level against the pinned release: every upstream
  symbol it calls is present. The merge logic was run against stubbed
  KOReader modules; it has not been run on a device yet.

## Settings

No menu entry. Edit `settings/koreader-configs.lua` and raise its
`revision`; a device applies a revision once and remembers it in the
`koreader_configs_revision` setting. A setting you change on a device
afterwards stays changed until the next revision.

## Disable

Remove or rename `koreader/patches/2-apply-settings.lua` on the device (add
a `.disabled` suffix to keep it around), or delete
`koreader/settings/koreader-configs.lua`; the patch does nothing without
that file. Settings already applied stay applied.

## Interactions

Runs before plugins load, so the gestures plugin picks up the new gestures
in the same session. Gestures bound to Readest actions need the Readest
plugin; without it those gestures do nothing.
