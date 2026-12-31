--[[
q-buttons - map the PocketBook Q's three side buttons.

PocketBook Q (PB5084) only. Upper left does a full screen refresh in the
reader and the file browser, upper right opens and closes the ZenOS page
browser in the reader, and lower left turns the page back.

Targets:
  - KOReader 2026.07.1 (safe_version 202607010000)
  - KOReader core (device input, apps/reader/readerui,
    apps/filemanager/filemanager, ui/widget/pagebrowserwidget)
  - zenos @ xZenLabs/zen-os v4.4.2 (ShowZenUIPageBrowser event)
--]]

local Device = require("device")
if Device.model ~= "PB5084" then return end

local ReaderUI = require("apps/reader/readerui")
local FileManager = require("apps/filemanager/filemanager")

-- InkView key codes on the PocketBook Q: 28 = upper left, 24 = upper right, 29 = lower left.
Device.input.event_map[-28] = "QUpperLeft"
Device.input.event_map[-24] = "QUpperRight"
Device.input.event_map[-29] = "LPgBack"

local reader_register = ReaderUI.registerKeyEvents
function ReaderUI:registerKeyEvents()
    reader_register(self)
    self.key_events.QFullRefresh = { { "QUpperLeft" }, event = "FullRefresh" }
    self.key_events.QPageBrowser = { { "QUpperRight" }, event = "ShowZenUIPageBrowser" }
end

local PageBrowserWidget = require("ui/widget/pagebrowserwidget")
local pb_register = PageBrowserWidget.registerKeyEvents
function PageBrowserWidget:registerKeyEvents()
    pb_register(self)
    self.key_events.QClose = { { "QUpperRight" }, event = "Close" }
end

local fm_register = FileManager.registerKeyEvents
function FileManager:registerKeyEvents()
    fm_register(self)
    self.key_events.QFullRefresh = { { "QUpperLeft" }, event = "FullRefresh" }
end
