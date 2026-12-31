# koreader-configs

Personal KOReader userpatches and settings. Lua patches in
`patches/` are loaded by KOReader at startup from `koreader/patches/`
on the device. `settings/` mirrors the device's `koreader/settings/`
folder. `plugins/README.md` points to upstream Releases for the plugins
this repo is configured against.

## Project Skills

Project-scoped skills live under `.claude/skills/`:

- `koreader-plugin-development` — patch and plugin development
  conventions for KOReader (auto-invoked).
- `patch-changelog` — regenerate `patches/README.md` index after
  adding/removing patches.
- `koreader-and-plugins-version-bump` — audit each patch's pinned
  KOReader version and the bundled plugin tags in
  `plugins/manifest.yml` (user-only,
  `/koreader-and-plugins-version-bump`).
- `release` — cut a release by pushing a `v*` tag, then curate and
  publish the workflow-created draft (user-only, `/release`).
