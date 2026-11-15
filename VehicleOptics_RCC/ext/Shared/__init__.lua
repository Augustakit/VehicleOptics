-- Diagnostic logging: disabled by default (server console stays clean).
-- Set ENABLE_LOGS = true when troubleshooting.
local ENABLE_LOGS = true
local function log(...)
    if ENABLE_LOGS then
        print(...)
    end
end

-- ============================================================
-- VehicleOptics_RCC - vehicle optics suite (ReverseChaseCam camera-circuit edition)
-- thermal.lua : VehicleThermal thermal-imaging subsystem (load-time RegisterInstanceLoadHandler)
-- camera/     : ReverseChaseCam camera-circuit subsystem (registration-time Level:RegisterEntityResources)
--               +- config/   per-vehicle-family camera parameters (keys uniformly SCREAMING_SNAKE)
--               +- circuit/  per-vehicle-family camera circuits (the original directory name had a typo, now fixed)
--               └─ ConnectionHelper.lua
-- Load-time writers always run before registration-time writers (VU level lifecycle); layering avoids index drift.
-- Installation: this mod replaces the original standalone ReverseChaseCam and VehicleThermal mods;
--       never enable it together with the other variant (_RCC/_PUC) (double erase at registration is guaranteed to kill the wrong edges).
-- ============================================================
log('[VehicleOptics_RCC] loading')
require '__shared/thermal'
require '__shared/camera/circuit/Transport'
require '__shared/camera/circuit/ArmoredVehicle'
require '__shared/camera/circuit/Jet'
require '__shared/camera/circuit/MainLand'
require '__shared/camera/circuit/Special'
require '__shared/camera/circuit/Artillery'
log('[VehicleOptics_RCC] loaded')
