# Installation

This repo ships KOReader userpatches, KOReader and ZenOS settings, and a
pinned set of upstream plugins. There are two ways to install: the pre-built
release bundle (recommended) or a manual install from the repo plus upstream
releases.

A release bundle unzips to a single directory named
`koreader-configs-<tag>-koreader<version>-<codename>/` containing:

| Entry | Contents |
| --- | --- |
| `patches/` | All userpatches from this repo |
| `plugins/` | The pinned upstream plugins, one `*.koplugin/` folder each |
| `settings/` | ZenOS configuration and portable KOReader settings (see [settings.md](settings.md)) |
| `VERSIONS.txt` | Exact plugin tags and the KOReader version targeted |
| `INSTALL.txt` | Offline copy of the basic install steps |

## Option A: release bundle

1. Download the `.zip` and `.zip.sha256` for your KOReader version from
   [Releases](https://github.com/kurokeita/koreader-configs/releases).
2. Verify the download:

   ```sh
   sha256sum -c koreader-configs-<tag>-koreader<version>-<codename>.zip.sha256
   ```

3. Unzip and copy the contents into your KOReader data directory (see
   [below](#koreader-data-directory)), overwriting files with the same name:

   | From the bundle | To the device |
   | --- | --- |
   | `patches/*` | `koreader/patches/` |
   | `plugins/*.koplugin/` (each folder, whole) | `koreader/plugins/` |
   | `settings/*` | `koreader/settings/` (optional; replaces your ZenOS configuration and overwrites fonts, two gestures and other preferences, see [settings.md](settings.md) first) |

   The three `2-q-*` patches are written for the PocketBook Q. The button
   and Wi-Fi patches do nothing on any other device. See the
   [patches index](../patches/README.md).

4. Restart KOReader.

## Option B: manual install

1. Clone or download this repo.
2. Copy `patches/` and `settings/` to the device exactly as in
   the table above.
3. Install each plugin from its upstream Releases page, at **exactly the
   tag pinned in [`plugins/manifest.yml`](../plugins/manifest.yml)**:

   | Plugin | Upstream releases | Pinned tag (KOReader 2026.07.1 "Sailing Walrus") |
   | --- | --- | --- |
   | ZenOS | <https://github.com/xZenLabs/zen-os/releases> (the `zenos.koplugin.zip` asset) | `v4.4.2` |
   | Readest | <https://github.com/readest/readest/releases> (the `Readest-*.koplugin.zip` asset) | `v0.12.36` |

   Unzip each release and drop the `*.koplugin/` folder whole into
   `koreader/plugins/`. The pins matter: the ZenOS settings in this repo
   were exported from that release; see [plugins.md](plugins.md).

   Upstream's ZenOS lacks the bundle's
   [local changes](plugins.md#local-changes). To add them, apply
   `plugins/zenos.koplugin.patch` inside the unzipped folder before copying
   it: `patch -p1 < path/to/zenos.koplugin.patch`.

4. Restart KOReader.

## KOReader data directory

| Platform | Location |
| --- | --- |
| Kobo / Kindle / reMarkable | the `koreader/` folder at the root of the device's USB storage |
| Android | `Internal storage/koreader/` (may vary by install method; check `Top menu > Help > About` for the exact path) |
| Desktop (Linux/macOS) | the directory KOReader is launched from (for the AppImage, usually `~/.config/koreader/`) |

Create `koreader/patches/` if it does not exist yet.

## Upgrading

Repeat the copy steps with the new bundle; files are safe to overwrite. When
the bundle targets a new KOReader version, upgrade KOReader first, then the
bundle built for it (check `VERSIONS.txt`).

## Rollback

- **Plugins:** delete the plugin folders listed in the bundle's
  `VERSIONS.txt` from `koreader/plugins/`.
- **Patches:** delete the copied files from `koreader/patches/`, or disable
  individual patches by renaming them to `<name>.lua.disabled`.
- **Settings:** restore your backup of `koreader/settings/ZenOS/`, or delete
  the folder to make ZenOS start from its defaults.

Restart KOReader after any of these.

## After installing

- [plugins.md](plugins.md): what the plugins are, why versions are pinned,
  and recommended in-app settings.
- [settings.md](settings.md): the ZenOS configuration and the portable
  KOReader settings shipped in `settings/`.
- [patches index](../patches/README.md): what each patch does, with links to
  per-patch detail pages.
