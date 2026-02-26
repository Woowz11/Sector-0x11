-- Работа с игроками

_G.Player = {}

-- Устанавливает ивенты
_G.Player.SetEvents = function()
    -- Отключение автозагрузку персонажей
    _G.Service.Players.CharacterAutoLoads = false

    _G.Service.Players.PlayerAdded:Connect(function(Player)
        _G.Player.CreateCharacter(Player)
    end)
end

-- Создаёт персонажа
_G.Player.CreateCharacter = function(Player : Player)
    local Character = _G.Storage.Get("Character"):Clone()
    Character.Parent = workspace

    Player.Character = Character

    _G.Events.Fire_CharacterCreated(Player)
end

return nil