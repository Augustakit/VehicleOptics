-- Diagnostic logging: disabled by default.
local ENABLE_LOGS = true

return function(...)
    if ENABLE_LOGS then
        print(...)
    end
end
