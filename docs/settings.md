# Settings

The repo's `settings/` folder mirrors the device's `koreader/settings/`
folder and carries two things: a ZenOS configuration, copied as whole files,
and a set of portable KOReader settings, merged into each device's own
settings by a patch.

## KOReader settings

`settings/koreader-configs.lua` holds the KOReader preferences that make
sense on every device. Copy it to `koreader/settings/` together with
[`2-apply-settings.lua`](patches/2-apply-settings.md); on the next start the
patch merges it into the device's settings and asks for a restart. Unlike
the ZenOS files, it can be copied while KOReader is running.

| Carried | Examples |
| --- | --- |
| Fonts and text rendering | `cre_font`, `ui_font_name`, font weight, gamma, hinting, kerning, word spacing |
| Sorting | `collate`, `collate_mixed` |
| Page turns, taps and navigation | tap zones, back-button behavior, swipe to go back, end-of-book action |
| Highlights and footnotes | color, drawing style, popup footnotes |
| Status bars | the `footer` table and the alternative top status bar items |
| Keyboard | layout, key style |
| Sleep screen | `screensaver_*` |
| PDF view | contrast, zoom mode, trim |
| Gestures | only two, while reading: two-finger swipe up pushes progress and annotations to Readest, two-finger swipe down pulls them |

Left to each device on purpose:

- **Paths:** home folder, screenshot folder, cover image paths.
- **Sizes tuned per screen:** font size, page margins, line spacing, render
  DPI, items per page.
- **Device behavior:** Wi-Fi actions, color rendering, rotation, refresh
  rates, disabled plugins, dictionaries, language.
- **Sign-ins and history:** Readest, statistics, last opened files.

To change a setting everywhere, edit `settings/koreader-configs.lua`, raise
its `revision`, and copy it to each device.

### Fonts the settings expect

The settings select fonts by name. None of them ships in this public repo,
because their licenses do not allow redistribution; put the font files in
`koreader/fonts/` on each device yourself.

| Setting | Font |
| --- | --- |
| `cre_font` (book text) | Bookerly |
| ZenOS library and reader top bar | Bokerlam (`koreader/fonts/Bokerlam.ttf`) |

Without the file, KOReader falls back to its default font.

## ZenOS settings

`settings/ZenOS/` holds a ZenOS configuration exported from a PocketBook Q
running ZenOS `v4.4.2`. The release bundle ships it in its `settings/`
folder.

| File | Holds |
| --- | --- |
| `config.lua` | Main ZenOS configuration: enabled features, library, navigation bar, quick settings, reader status bars |
| `home.lua` | Home screen layout and reading goals |
| `reader.lua` | Reader footer (bottom status bar) preset |
| `screensaver.lua` | Sleep screen preset |
| `quotes.lua` | Custom quotes for the Quotes widget; ships empty |

### Applying the ZenOS settings

> [!WARNING]
> This replaces your whole ZenOS configuration. Back up
> `koreader/settings/ZenOS/` on the device first if you want to keep it.

1. Install ZenOS and start KOReader once, so the plugin finishes its own
   setup. See [plugins.md](plugins.md).
2. Quit KOReader. It writes its settings on exit, so files copied while it
   is running get overwritten.
3. Copy the five files into `koreader/settings/ZenOS/` on the device.
4. Start KOReader.

`config.lua` also carries ZenOS's own bookkeeping (the `_meta` table: which
migrations ran, that the quick start is done, the last update check). On a
different ZenOS release the plugin may redo or skip migrations because of
it.

### What the ZenOS configuration sets

| Area | Value |
| --- | --- |
| Navigation bar | Tabs Books, Authors, Series, Home, Search; opens on Home |
| Library | Mosaic covers at a uniform 2:3 ratio with rounded corners, finished books dimmed, series grouped automatically, page count and series badges shown |
| Home screen | Featured book, today's stats (pages, time, streak), a strip of four recent books, daily quote |
| Reading goals | 30 pages a day |
| Control buttons, Linux devices | Wi-Fi, night mode, Readest, exit, sleep |
| Control buttons, Android devices | Night mode, Readest, exit |
| Reader top bar | Title and author on the left, clock in the center, pin and chapter on the right, bold, with a progress border |
| Reader footer | Page progress, time left in chapter, percentage |
| Sleep screen | Cover of the current book on a black background |
| Schedules | Night mode, warmth and brightness schedules off |

The configuration sets the library font and the reader top bar font to
Bokerlam; see [Fonts the settings expect](#fonts-the-settings-expect). The
library font size is 18 on every device; larger titles shrink the covers. The
fonts ZenOS itself uses (Hyperreadable, Libron, Readerly) come inside the
plugin.

`config.lua` picks the control buttons for the device when ZenOS first reads
it. ZenOS then saves the file as plain data, so later changes you make in its
menus stay.

## Readest

Readest has no settings file in this repo; see
[plugins.md](plugins.md#readest) for the one switch worth turning on.
