-- Работа с клиенскими ивентами

_G.Events = {}

-- Соеденить все ивенты
_G.Events.Connect = function()
    -- Персонаж создан
    _G.Storage.RemoteConnect_StC(_G.Data.Remote_StC_CharacterCreated, function(Packet)
        _G.Character.ApplyCharacter()
    end)

    _G.Logger.Info("Ивенты загружены!")
end

return nil