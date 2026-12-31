--[[
q-index-new-books - extract missing and too-small covers in the background.

Written for the PocketBook Q (PB5084), where books that were never shown in
the file browser kept blank covers. Ten seconds after the file browser
opens, walks the home folder and feeds every book without a fetched cover,
or with one stored too small for the current grid, to coverbrowser's
background extractor, four at a time.

Targets:
  - KOReader 2026.07.1 (safe_version 202607010000)
  - KOReader core (apps/filemanager/filemanager) and coverbrowser's
    BookInfoManager
--]]

local DocumentRegistry = require("document/documentregistry")
local FileManager = require("apps/filemanager/filemanager")
local UIManager = require("ui/uimanager")
local util = require("util")

-- Small batches: page covers queue behind the running batch.
local BATCH_SIZE = 4
local POLL_S = 3
local START_DELAY_S = 10

local queue

local function needs_cover(BookInfoManager, info, cover_specs)
    if not (info and info.cover_fetched) then return true end
    return info.has_cover and not info.ignore_cover
        and BookInfoManager.isCachedCoverInvalid(info, cover_specs)
end

local function books_to_extract(BookInfoManager, cover_specs)
    local books = {}
    util.findFiles(G_reader_settings:readSetting("home_dir"), function(path)
        if not path:find("%.sdr/") and DocumentRegistry:hasProvider(path)
                and needs_cover(BookInfoManager, BookInfoManager:getBookInfo(path, false), cover_specs) then
            books[#books + 1] = path
        end
    end)
    return books
end

local function step()
    local ok, BookInfoManager = pcall(require, "bookinfomanager")
    if not ok then return end
    local fc = FileManager.instance and FileManager.instance.file_chooser
    if not (fc and fc.cover_specs) or BookInfoManager:isExtractingInBackground() then
        return UIManager:scheduleIn(POLL_S, step)
    end
    queue = queue or books_to_extract(BookInfoManager, fc.cover_specs)
    if #queue == 0 then return end
    local batch = {}
    for _ = 1, math.min(BATCH_SIZE, #queue) do
        batch[#batch + 1] = { filepath = table.remove(queue), cover_specs = fc.cover_specs }
    end
    BookInfoManager:extractInBackground(batch)
    UIManager:scheduleIn(POLL_S, step)
end

local started = false
local fm_init = FileManager.init
function FileManager:init()
    fm_init(self)
    if started then return end
    started = true
    UIManager:scheduleIn(START_DELAY_S, step)
end
