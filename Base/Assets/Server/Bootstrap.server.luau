-- Загрузка серверных скриптов

print("Start loading SERVER systems!")

local Systems = script.Parent:WaitForChild("Systems")

function Init(System)
    require(Systems:WaitForChild("S_" .. System)).Init()
    print("SERVER system [\"" .. System .. "\"] loaded!")
end

print("SERVER systems loaded!")