-- Diagnostic logging: disabled by default (server console stays clean).
-- Set ENABLE_LOGS = true when troubleshooting.
local ENABLE_LOGS = true
local function log(...)
    if ENABLE_LOGS then
        print(...)
    end
end

-- ============================================================
-- VehicleOptics_PUC — vehicle optics suite (PlaneUniqueCamera camera-circuit edition)
-- thermal.lua : VehicleThermal thermal subsystem (load-phase RegisterInstanceLoadHandler)
-- camera/     : PlaneUniqueCamera camera-circuit subsystem (registration-phase Level:RegisterEntityResources)
--               ├─ config/   per-family camera parameters (keys use SCREAMING_SNAKE)
--               ├─ circuit/  per-family camera circuits (the original directory name had a typo, now fixed)
--               └─ ConnectionHelper.lua
-- Load-phase writers always run before registration-phase writers (VU level lifecycle), so the layering prevents index drift.
-- Install: this mod replaces the standalone PlaneUniqueCamera and VehicleThermal mods;
--       do NOT enable it together with the other variant (_RCC/_PUC) (double erase at registration will definitely kill the edges).
-- ============================================================
log('[VehicleOptics_PUC] loading')
require '__shared/thermal'
require '__shared/camera/circuit/Transport'
require '__shared/camera/circuit/ArmoredVehicle'
require '__shared/camera/circuit/Jet'
require '__shared/camera/circuit/MainLand'
require '__shared/camera/circuit/Special'
log('[VehicleOptics_PUC] loaded')
