# Install

This bundle contains everything in `koreader-configs` (userpatches,
ZenOS and KOReader settings), the pinned upstream plugins (`zenos`, `readest`)
built for a specific KOReader version, and a `VERSIONS.txt` file
recording the exact plugin and KOReader versions it targets.

## Steps

1. Locate your KOReader data directory:
   - **Kobo / Kindle / reMarkable**: the `koreader/` folder on the
     device, accessible over USB.
   - **Android**: `Internal storage/koreader/` (path may vary by
     install method).
   - **Desktop**: the directory you launch KOReader from.
2. Copy the contents of each of the following folders from this
   bundle into the corresponding folder inside your KOReader data
   directory, overwriting any existing files with the same name:
   - `patches/` → `koreader/patches/` (the `2-q-*` patches are for the
     PocketBook Q; its button and Wi-Fi patches do nothing on other
     devices)
   - `plugins/` → `koreader/plugins/` (each `*.koplugin/` folder goes
     in whole)
   - `settings/` → `koreader/settings/` (optional. `ZenOS/` replaces
     your own ZenOS configuration, and KOReader must be closed while you
     copy it. `koreader-configs.lua` makes the `2-apply-settings.lua`
     patch overwrite fonts, two gestures and other preferences on the
     next start; leave it out to keep yours)
3. Restart KOReader.

If you are upgrading and want to revert, delete the files you copied
in step 2 (the bundle's `VERSIONS.txt` lists every plugin folder it
adds).

## Detailed configuration

For per-patch documentation, recommended plugin settings, and the
ZenOS configuration, see the `docs/` directory in the source repository:
<https://github.com/kurokeita/koreader-configs/tree/main/docs>
