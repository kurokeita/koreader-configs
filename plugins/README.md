# Plugins

Plugin source is not vendored here. Versions are pinned per KOReader
target in [`manifest.yml`](manifest.yml); the release workflow downloads
those exact upstream tags into the bundle.

A `<install dir>.patch` file here, such as
[`zenos.koplugin.patch`](zenos.koplugin.patch), is applied to that plugin
during the build. See [docs/plugins.md](../docs/plugins.md#local-changes)
for what it changes.

For install steps and recommended in-app settings, see
[docs/plugins.md](../docs/plugins.md).

| Plugin | Upstream | Install dir |
| --- | --- | --- |
| ZenOS | <https://github.com/xZenLabs/zen-os/releases> | `zenos.koplugin/` |
| Readest | <https://github.com/readest/readest/releases> | `readest.koplugin/` |

Installing manually instead of from a release bundle? Use exactly the
tags pinned in `manifest.yml`; the settings in this repo were exported
from those versions, and the patch file only fits them.
