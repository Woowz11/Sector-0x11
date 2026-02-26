-- Загрузка клиентских скриптов

local SharedFolder  = script.Parent:WaitForChild("Shared" )
local SystemsFolder = script.Parent:WaitForChild("Systems")

-- Загрузка утилит
_G.Utills = require(SharedFolder:WaitForChild("Utills"))
_G.Utills.Init(false)

_G.Try(function()
    _G.Logger.Info("Начало загрузки КЛИЕТСКИХ систем!")

    local Init = function(System, ThatShared)
        if(ThatShared == nil)then ThatShared = false end

        require((ThatShared and SharedFolder or SystemsFolder):WaitForChild((ThatShared and "M" or "C") .. "_" .. System)).Init()
        _G.Logger.Info("КЛИЕНТСКАЯ система [\"" .. System .. "\"] загрузилась!")
    end

    Init("Data"   , true)
    Init("Storage", true)
    Init("Light"        )
    Init("Player"       )

    _G.Logger.Info("КЛИЕНТСКИЕ системы загрузились!")
end):Catch(function(e)
    _G.Logger.Fatal("Произошла ошибка при загрузке клиента!", e)
end)