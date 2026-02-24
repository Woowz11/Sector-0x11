-- Загрузка серверных скриптов

print("Start loading SERVER systems!")

local SharedFolder  = script.Parent:WaitForChild("Shared" )
local SystemsFolder = script.Parent:WaitForChild("Systems")

local Systems = {}

function Init(System, ThatShared)
    if(ThatShared == nil)then ThatShared = false end

    require((ThatShared and SharedFolder or SystemsFolder):WaitForChild((ThatShared and "M" or "S") .. "_" .. System)).Init(Systems, true)
    print("SERVER system [\"" .. System .. "\"] loaded!")
end

Init("Storage", true)
Init("Player")

print("SERVER systems loaded!")