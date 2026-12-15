# Install

This bundle contains everything in `koreader-configs` (custom icons,
userpatches), the pinned upstream plugins (`ProjectTitle`, `bookends`, `readest`)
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
   - `patches/` → `koreader/patches/`
   - `plugins/` → `koreader/plugins/` (each `*.koplugin/` folder goes
     in whole)
   - `icons/` → `koreader/resources/icons/mdlight/` (these icons are
     overrides for the `mdlight` set specifically)
   - `settings/` → `koreader/settings/` (Bookends presets; optional,
     load them from Bookends' preset library afterwards)
3. Restart KOReader.

If you are upgrading and want to revert, delete the files you copied
in step 2 (the bundle's `VERSIONS.txt` lists every plugin folder it
adds).

## Detailed configuration

For per-patch documentation, recommended plugin settings, and the
bookends presets, see the `docs/` directory in the source repository:
<https://github.com/kurokeita/koreader-configs/tree/main/docs>
