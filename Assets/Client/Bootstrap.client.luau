-- Загрузка клиентских скриптов

local SharedFolder  = script.Parent:WaitForChild("Shared" )
local SystemsFolder = script.Parent:WaitForChild("Systems")

-- Загрузка утилит
_G.Utills = require(SharedFolder:WaitForChild("Utills"))
_G.Utills.Init(false)

print("Начало загрузки КЛИЕТСКИХ систем!")

local Systems = {}
_G.Systems = Systems

function Init(System, ThatShared)
    if(ThatShared == nil)then ThatShared = false end

    require((ThatShared and SharedFolder or SystemsFolder):WaitForChild((ThatShared and "M" or "C") .. "_" .. System)).Init(Systems)
    print("КЛИЕНТСКАЯ система [\"" .. System .. "\"] загрузилась!")
end

Init("Data"   , true)
Init("Storage", true)
Init("Light"        )
Init("Player"       )

print("КЛИЕНТСКИЕ системы загрузились!")