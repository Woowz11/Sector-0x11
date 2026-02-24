-- Загрузка клиентских скриптов

print("Start loading CLIENT systems!")

local Systems = script.Parent:WaitForChild("Systems")

function Init(System)
    require(Systems:WaitForChild("C_" .. System)).Init()
    print("CLIENT system [\"" .. System .. "\"] loaded!")
end

Init("Light")

print("CLIENT systems loaded!")