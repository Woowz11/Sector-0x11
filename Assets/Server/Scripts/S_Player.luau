-- Работа с игроками

_G.Player = {}

-- Устанавливает значения
_G.Player.SetParams = function()
    -- Отключение автозагрузку персонажей
    _G.Service.Players.CharacterAutoLoads = false
end

-- Создаёт персонажа
_G.Player.CreateCharacter = function(Player : Player)
    local Character = _G.Storage.Get("Character"):Clone()
    Character.Parent = workspace

    Player.Character = Character

    _G.Events.Fire_CharacterCreated(Player)
end

return nil