_G.Game = {}

-- Получает игрока по UserID
_G.Game.PlayerFromUserID = function(UserID : number) : Player
    local Player = _G.Game.PlayerFromUserID_Try(UserID)
    if Player then
        return Player
    else
        _G.Logger.Error("Не найден игрок по UserID [" .. tostring(UserID) .. "]!")
    end
end

-- Получает игрока по UserID (Без проверок)
_G.Game.PlayerFromUserID_Try = function(UserID : number) : Player return _G.Service.Players:GetPlayerByUserId(UserID) end

-- Обновляет визуал игрока
_G.Game.CharacterVisual = function(Character, Motors, Lerp : boolean?, DT : number?)
    if Lerp == nil then Lerp = false end

    local LerpSpeed = 0
    if Lerp then LerpSpeed = _G.Game.DeltaLerp(DT) end

    local ColliderD = Character:FindFirstChild("Collider D")

    _G.Physic.MotorInfo_Set(ColliderD:FindFirstChild("Motor Head"   ), Motors[1], Lerp, LerpSpeed)
    _G.Physic.MotorInfo_Set(ColliderD:FindFirstChild("Motor Leg L U"), Motors[2], Lerp, LerpSpeed)
    _G.Physic.MotorInfo_Set(ColliderD:FindFirstChild("Motor Leg R U"), Motors[3], Lerp, LerpSpeed)
    _G.Physic.MotorInfo_Set(ColliderD:FindFirstChild("Motor Arm L U"), Motors[4], Lerp, LerpSpeed)
    _G.Physic.MotorInfo_Set(ColliderD:FindFirstChild("Motor Arm R U"), Motors[5], Lerp, LerpSpeed)
    _G.Physic.MotorInfo_Set(ColliderD:FindFirstChild("Motor Body D" ), Motors[6], Lerp, LerpSpeed)
    _G.Physic.MotorInfo_Set(ColliderD:FindFirstChild("Motor Body U" ), Motors[7], Lerp, LerpSpeed)
end

-- Delta Lerp для плавной анимации
_G.Game.DeltaLerp = function(DT : number) : number return math.clamp(DT * 10, 0, 1) end

-- Получает объект у объекта, если нету выдаёт ошибку
_G.Game.Get = function(Parent, Child)
    local Result = Parent:FindFirstChild(Child)
    if Result ~= nil then
        return Result
    else
        _G.Logger.Error("Не найден объект [\"" .. tostring(Child) .. "\"] у [\"" .. tostring(Parent) .. "\"]!")
    end
end

-- Финальная загрузка игры
_G.Game.Load = function()
    _G.Storage.CreateWorld()
    _G.Net    .CreateAllRemotes()
    _G.Storage.LoadPrefabs()
end

return nil