-- Загрузка клиентских скриптов

print("Start loading CLIENT systems!")

local SharedFolder  = script.Parent:WaitForChild("Shared" )
local SystemsFolder = script.Parent:WaitForChild("Systems")

local Systems = {}

function Init(System, ThatShared)
    if(ThatShared == nil)then ThatShared = false end

    require((ThatShared and SharedFolder or SystemsFolder):WaitForChild((ThatShared and "M" or "C") .. "_" .. System)).Init(Systems, false)
    print("CLIENT system [\"" .. System .. "\"] loaded!")
end

Init("Storage", true)
Init("Light")
Init("Player")

print("CLIENT systems loaded!")