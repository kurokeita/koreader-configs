--[[
apply-settings - merge this repo's portable settings into the device's own.

Reads koreader/settings/koreader-configs.lua and, once per `revision` in
that file, writes each of its settings into KOReader's settings and each of
its gestures into the gestures plugin's. Everything the file does not name
(sign-ins, paths, device state, other gestures) stays as it is. Does nothing
when the file is absent.

Targets:
  - KOReader 2026.07.1 (safe_version 202607010000)
  - KOReader core (G_reader_settings, luasettings) and the gestures
    plugin's settings file
--]]

local DataStorage = require("datastorage")
local LuaSettings = require("luasettings")
local UIManager = require("ui/uimanager")
local lfs = require("libs/libkoreader-lfs")
local _ = require("gettext")

local settings_dir = DataStorage:getSettingsDir()
local source = settings_dir .. "/koreader-configs.lua"
if lfs.attributes(source, "mode") ~= "file" then return end

local data = dofile(source)
if G_reader_settings:readSetting("koreader_configs_revision") == data.revision then return end

for key, value in pairs(data.settings) do
    G_reader_settings:saveSetting(key, value)
end
G_reader_settings:saveSetting("koreader_configs_revision", data.revision)
G_reader_settings:flush()

-- The gestures plugin loads this file after patches run, so it picks the new one up in this session.
local gestures = LuaSettings:open(settings_dir .. "/gestures.lua")
if not next(gestures.data) then
    -- The plugin copies its defaults only into an empty file, so a partial one would lose the rest.
    gestures.data = LuaSettings:open("plugins/gestures.koplugin/defaults.lua").data
end
for mode, changes in pairs(data.gestures) do
    local current = gestures:readSetting(mode, {})
    for gesture, actions in pairs(changes) do
        current[gesture] = actions
    end
end
gestures:flush()

-- KOReader read most settings before this patch ran.
UIManager:askForRestart(_("New settings from koreader-configs were applied."))
