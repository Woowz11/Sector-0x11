-- Работа с персонажем

_G.Character = {}

-- Применяет персонажа
_G.Character.ApplyCharacter = function()
    local Character = _G.Client.Player.Character

    _G.Client.AttachCamera(Character:WaitForChild("Head"))
end

return nil