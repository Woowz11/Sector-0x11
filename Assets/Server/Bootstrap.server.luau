-- Загрузка серверных скриптов

local SharedFolder  = script.Parent:WaitForChild("Shared" )
local SystemsFolder = script.Parent:WaitForChild("Systems")

-- Загрузка утилит
_G.Utills = require(SharedFolder:WaitForChild("Utills"))
_G.Utills.Init(true)

print("Начало загрузки СЕРВЕРНЫХ систем!")

local Systems = {}
_G.Systems = Systems

function Init(System, ThatShared)
    if(ThatShared == nil)then ThatShared = false end

    require((ThatShared and SharedFolder or SystemsFolder):WaitForChild((ThatShared and "M" or "S") .. "_" .. System)).Init(Systems)
    print("СЕРВЕРНАЯ система [\"" .. System .. "\"] загрузилась!")
end

Init("Data"   , true)
Init("Storage", true)
Init("Player"       )

print("СЕРВЕРНЫЕ системы загрузились!")