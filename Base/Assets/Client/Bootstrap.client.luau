-- Загрузка клиентских скриптов

print("Start loading CLIENT systems!")

local SystemsFolder = script.Parent:WaitForChild("Systems")

local Systems = {}

function Init(System)
    require(SystemsFolder:WaitForChild("C_" .. System)).Init(Systems)
    print("CLIENT system [\"" .. System .. "\"] loaded!")
end

Init("Light")

print("CLIENT systems loaded!")