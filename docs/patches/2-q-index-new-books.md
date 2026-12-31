# 2-q-index-new-books.lua

Extracts covers and metadata for new books in the background, so they do not
stay blank until you page to them. Written for the **PocketBook Q (PB5084)**,
where newly added books kept empty covers in the library.

It also redoes covers stored too small for the current grid. A larger grid
cell or a smaller library font makes every stored cover too small at once,
and each library page then waits for its covers to be extracted again.

Ten seconds after the file browser first opens, the patch walks the home
folder, collects every supported book whose cover is missing or too small, and
hands them to coverbrowser's background extractor four at a time. It waits
while another extraction is running, so covers for the page on screen are
never held up for long.

## Target

- **Patches:** KOReader core (`FileManager:init`) and coverbrowser's
  `BookInfoManager` (`getBookInfo`, `isCachedCoverInvalid`,
  `isExtractingInBackground`, `extractInBackground`)
- **Written against:** KOReader 2026.07.1
- **Verified:** symbol level against the pinned release: every hooked upstream
  symbol is present. In use on a PocketBook Q only.

## Settings

No settings. It indexes KOReader's home folder (the `home_dir` setting).
Batch size, polling interval and start delay are constants at the top of the
patch file.

## Disable

Remove or rename `koreader/patches/2-q-index-new-books.lua` on the device
(add a `.disabled` suffix to keep it around), then restart KOReader.

## Interactions

Needs a cover view to be active (the stock Cover Browser, or ZenOS, which
builds on it); in the plain file list there is nothing to extract and the
patch stays idle. It uses no PocketBook API, so it should work on other
devices, but that is untested.

It checks once per start, so a grid or font change is picked up the next time
KOReader starts. At four books every three seconds, 400 covers take at least
five minutes. ZenOS does not load the next page ahead while covers are being
extracted, so page turns can be slower until it finishes. Opening a page that
needs covers can cut a batch short; those books wait for the next start.
