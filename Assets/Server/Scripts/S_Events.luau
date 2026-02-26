-- Работа с серверными ивентами

_G.Events = {}

-- Соеденить все ивенты
_G.Events.Connect = function()
    -- Вызывается каждый кадр (физики)
    _G.Service.Run.Heartbeat:Connect(function(DT)
        
    end)

    -- Игрок зашёл на сервер
    _G.Service.Players.PlayerAdded:Connect(function(Player)
        _G.Player.CreateCharacter(Player)
    end)

    -- Персонаж создан?
    _G.Events.Fire_CharacterCreated = function(Player : Player) _G.Storage.RemoteFire_StC(_G.Data.Remote_StC_CharacterCreated, Player) end

    _G.Logger.Info("Ивенты загружены!")
end

return nil