--!strict
--!optimize 2
--!native

_G.Character = {

    -- Создаёт персонажа гуманоида
    CreateCharacter_Humanoid = function() : Instance
        local Character = _G.Instance.Clone(_G.Value.Resource_Character, workspace)
        return Character
    end,

    -- Создаёт персонажа игрока
    CreateCharacter_Player = function(Player : Player) : Instance
        local Character = _G.Character.CreateCharacter_Humanoid()
        Character.Name = Player.Name
        return Character
    end

}

return nil