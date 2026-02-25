-- Загрузка клиентских скриптов

local SharedFolder  = script.Parent:WaitForChild("Shared" )
local SystemsFolder = script.Parent:WaitForChild("Systems")

-- Загрузка утилит
_G.Utills = require(SharedFolder:WaitForChild("Utills"))
_G.Utills.Init(false)
local Logger = _G.Utills.Logger

_G.Utills.Try(function()
    Logger.Info("Начало загрузки КЛИЕТСКИХ систем!")

    local Systems = {}
    _G.Systems = Systems

    local Init = function(System, ThatShared)
        if(ThatShared == nil)then ThatShared = false end

        require((ThatShared and SharedFolder or SystemsFolder):WaitForChild((ThatShared and "M" or "C") .. "_" .. System)).Init(Systems)
        Logger.Info("КЛИЕНТСКАЯ система [\"" .. System .. "\"] загрузилась!")
    end

    Init("Data"   , true)
    Init("Storage", true)
    Init("Light"        )
    Init("Player"       )

    Logger.Info("КЛИЕНТСКИЕ системы загрузились!")
end):Catch(function(e)
    Logger.Fatal("Произошла ошибка при загрузке клиента!", e)
end)