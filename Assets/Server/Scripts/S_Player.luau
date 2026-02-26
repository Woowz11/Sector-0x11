-- Работа с игроками

_G.Player = {}

-- Устанавливает ивенты
_G.Player.SetEvents = function()
    -- Отключение автозагрузку персонажей
    _G.Service.Players.CharacterAutoLoads = false

    _G.Service.Players.PlayerAdded:Connect(function(Player)
        _G.Logger.Info(Player.Name)
    end)
end

return nil