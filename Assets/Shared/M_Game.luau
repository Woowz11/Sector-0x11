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

return nil