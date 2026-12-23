-- VehicleConfigRunner · 注册期按配置遍历载具并调用 Modifier。

local VehicleConfigRunner = {}

function VehicleConfigRunner.Run(p_Configs, p_Modify)
    for _, l_Config in pairs(p_Configs) do
        local s_Partition = ResourceManager:FindDatabasePartition(l_Config.PARTITION_GUID)
        if s_Partition ~= nil then
            local s_Blueprint = VehicleBlueprint(s_Partition.primaryInstance)
            p_Modify(s_Blueprint, l_Config)
        end
    end
end

return VehicleConfigRunner
