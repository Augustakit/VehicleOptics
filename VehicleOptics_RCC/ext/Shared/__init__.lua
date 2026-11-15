-- Diagnostic logging: disabled by default (server console stays clean).
-- Set ENABLE_LOGS = true when troubleshooting.
local ENABLE_LOGS = true
local function log(...)
    if ENABLE_LOGS then
        print(...)
    end
end

-- ============================================================
-- VehicleOptics_RCC —— 载具观瞄套件（ReverseChaseCam 相机电路版）
-- thermal.lua ：VehicleThermal 热成像子系统（装载期 RegisterInstanceLoadHandler）
-- camera/     ：ReverseChaseCam 相机电路子系统（注册期 Level:RegisterEntityResources）
--               ├─ config/   各车系相机参数（键名统一 SCREAMING_SNAKE）
--               ├─ circuit/  各车系相机电路（原目录名有拼写错误，已修正）
--               └─ ConnectionHelper.lua
-- 装载期写入者必然先于注册期写入者（VU 关卡生命周期），分层免索引漂移。
-- 安装：本模组替换原 ReverseChaseCam 与 VehicleThermal 两个独立模组；
--       禁止与另一版本（_RCC/_PUC）同时启用（注册期双 erase 必杀错边）。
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
