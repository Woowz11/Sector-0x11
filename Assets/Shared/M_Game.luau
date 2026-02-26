-- Для работы с игрой

_G.Game = {}

-- Получает игрока по UserID
_G.Game.PlayerFromUserID = function(UserID : number) : Player
    local Player = _G.Service.Players:GetPlayerByUserId(UserID)
    if Player then
        return Player
    else
        _G.Logger.Error("Не найден игрок по UserID [" .. tostring(UserID) .. "]!")
    end
end

-- Обновляет визуал игрока
_G.Game.CharacterVisual = function(Character, Motors)
    local Neck       = Character:FindFirstChild("Neck")
    local Motor_Head = Neck:FindFirstChild("Motor Head")

    _G.Joint.MotorInfo_Set(Motor_Head, Motors[1])
end

return nil