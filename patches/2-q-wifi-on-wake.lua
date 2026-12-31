--[[
q-wifi-on-wake - turn Wi-Fi back on after the PocketBook Q wakes up.

PocketBook Q (PB5084) only. Replaces NetworkListener:onResume so that Wi-Fi
is re-enabled two seconds after wake-up whenever it was on before standby.

Targets:
  - KOReader 2026.07.1 (safe_version 202607010000)
  - KOReader core (ui/network/networklistener, ui/network/manager)
--]]

if require("device").model ~= "PB5084" then return end

-- KOReader hides "Restore Wi-Fi connection on resume" on PocketBook, and the firmware powers Wi-Fi off in standby.
local NetworkListener = require("ui/network/networklistener")
local NetworkMgr = require("ui/network/manager")
local UIManager = require("ui/uimanager")

local function restoreWifi()
    if NetworkMgr.wifi_was_on and not NetworkMgr:isWifiOn() then
        NetworkMgr:enableWifi()
    end
end

function NetworkListener:onResume()
    UIManager:unschedule(restoreWifi)
    -- Let the wake-up repaint finish first: the connect call blocks.
    UIManager:scheduleIn(2, restoreWifi)
end
