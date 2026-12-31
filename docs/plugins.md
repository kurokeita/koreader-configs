# Plugins

This setup is built around two third-party plugins. Their versions are
pinned per KOReader target in [`plugins/manifest.yml`](../plugins/manifest.yml),
and the release bundle ships exactly those tags.

No patch in `patches/` hooks either plugin. The pins matter for two other
reasons: the files in `settings/ZenOS/` were exported from the pinned ZenOS
release, and another release may migrate or ignore parts of them; and the
bundle carries [local changes to ZenOS](#local-changes) that only fit that
release. If you upgrade a plugin, check the result on the device (the
`koreader-and-plugins-version-bump` skill in this repo audits the pins).

## Version compatibility

| KOReader | Codename | ZenOS | Readest |
| --- | --- | --- | --- |
| 2026.07.1 | Sailing Walrus | `v4.4.2` | `v0.12.26` |

To move to a new KOReader version: bump `plugins/manifest.yml`, re-audit
each patch's pinned version, then tag a release so CI builds the new bundle.

## ZenOS

A replacement interface for KOReader: library, home screen, reader status
bars, quick settings and screensaver. Upstream:
<https://github.com/xZenLabs/zen-os> (the plugin ships as the
`zenos.koplugin.zip` asset of each release).

Install: drop `zenos.koplugin/` into `koreader/plugins/` (the release bundle
does this for you), restart KOReader, and follow ZenOS's quick start.

ZenOS does not run next to Project: Title, and it disables userpatches it
knows to conflict with it by renaming them to `.lua.disabled`. The list
lives in upstream's
[`incompatible_plugins_check.lua`](https://github.com/xZenLabs/zen-os/blob/v4.4.2/modules/filebrowser/patches/incompatible_plugins_check.lua).
None of the patches in this repo is on it.

### Local changes

The bundle's ZenOS is the pinned release plus
[`plugins/zenos.koplugin.patch`](../plugins/zenos.koplugin.patch), which the
build applies. It changes two things:

- **Library covers on newer KOReader builds.** KOReader nightlies since
  2026-12-25 ([koreader#16635](https://github.com/koreader/koreader/pull/16635))
  never extract covers in the ZenOS library, so missing or too-small covers
  stay placeholders. The next stable KOReader release will probably be affected
  too. Upstream issue:
  [zen-os#1043](https://github.com/xZenLabs/zen-os/issues/1043), open as of
  2026-12-31. On KOReader builds without that change, this part does nothing.
- **More space above the reader's top status bar.** A preference, not a fix.

> [!WARNING]
> Updating ZenOS from inside KOReader, or installing it from upstream, removes
> both changes. On an affected KOReader build the missing covers come back.

When a new ZenOS release fixes the issue, drop the `cover_preload.lua` part
of the patch file. The build stops with an error if the patch no longer fits
the pinned release.

### Recommended settings

Rather than configuring ZenOS by hand, copy the exported configuration in
`settings/ZenOS/`. See [settings.md](settings.md) for what it contains and
how to apply it.

## Readest

Syncs reading progress and annotations between KOReader and the Readest
apps. Upstream: <https://github.com/readest/readest> (the plugin ships as the
`Readest-*.koplugin.zip` asset of each release). No patch in this repo
targets it.

Install: drop `readest.koplugin/` into `koreader/plugins/`, restart
KOReader. The plugin can update itself from inside KOReader; doing so moves
it off the tag pinned here.

### Auto sync

After signing in, turn on `Top menu > Tools > Readest > Auto sync`, so
progress syncs when a book is opened and closed instead of only on demand.
It is off by default.

This repo ships no Readest settings file. The plugin keeps its settings,
including the sign-in tokens, in the `readest_sync` table of KOReader's own
`settings.reader.lua`, which must not be published or copied between
devices. The switch above stores `auto_sync = true` in that table.
