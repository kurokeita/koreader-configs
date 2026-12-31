# koreader-configs

Personal KOReader userpatches, KOReader and ZenOS settings, and pinned
plugin releases, bundled together for easy installation on a KOReader device.

## Contents

| Directory | Description |
| --- | --- |
| `patches/` | Lua userpatches loaded by KOReader at startup from `koreader/patches/`. |
| `plugins/` | Manifest (`manifest.yml`) pinning upstream plugin versions per KOReader target. |
| `settings/` | ZenOS configuration and portable KOReader settings, mirroring the device's `koreader/settings/` layout. |

## Documentation

| Page | Covers |
| --- | --- |
| [docs/installation.md](docs/installation.md) | Step-by-step install: release bundle and manual, per-platform paths, upgrade/rollback. |
| [docs/plugins.md](docs/plugins.md) | ZenOS and Readest: pinned versions, install, recommended in-app settings. |
| [docs/settings.md](docs/settings.md) | ZenOS configuration and portable KOReader settings in `settings/`: what they set and how to apply them. |
| [patches/README.md](patches/README.md) | Generated per-patch index, linking to detail pages in `docs/patches/`. |

## Releases

Each [release](../../releases) ships a pre-built `.zip` bundle for a specific
KOReader version. The bundle contains this repo's patches and
settings together with the upstream plugin releases listed in
`plugins/manifest.yml`, ready to copy onto your device.

See [INSTALL.md](INSTALL.md) for step-by-step instructions.

## Patches

The `patches/` directory holds Lua files prefixed with a load-order number (e.g.
`2-`, `20-`). They are picked up automatically by KOReader as
[userpatches](https://github.com/koreader/koreader/wiki/User-patches). Files
ending in `.lua.disabled` ship inert; rename them to `.lua` on the device to
enable them. The `2-q-*` patches are specific to the PocketBook Q.

## Plugins

Plugin versions are declared in `plugins/manifest.yml` and downloaded from the
respective upstream GitHub releases during the CI build. See that file for the
exact pinned tags.

## Development

This repo uses [Claude Code](https://claude.ai/claude-code) with project-specific
skills under `.claude/skills/`. The main CI workflow (`.github/workflows/release.yml`)
builds and publishes the bundle on every new `v*` tag or manual `workflow_dispatch`.
