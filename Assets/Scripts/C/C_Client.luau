-- Работа с клиентом

_G.Client = {}

-- Клиентский игрок
_G.Client.Player = _G.Service.Players.LocalPlayer

-- ID клиенского игрока
_G.Client.UserID = _G.Client.Player.UserId

-- Камера
_G.Client.Camera = workspace.CurrentCamera

-- Информация об сервере
_G.Client.ServerInfo = {}

-- Обновляет клиент
_G.Client.Update = function(DT : number)
    _G.Player.Update(DT)

    _G.Client.ForPlayers(DT)
end

-- Обновляет клиент каждый кадр
_G.Client.UpdateGraphic = function()
    _G.Input.MouseUpdate()
    _G.UI.Update()
end

-- Создаёт информацию об игроке
_G.Client.GenerateInfo = function() : table
    return {
        [1 --[[Character]]] = {
            [1 --[[Character]]] = _G.Player.Character,
            [2 --[[Motors]]] = {
                [1 --[[Head]]   ] = _G.Physic.MotorInfo(_G.Player.Motor_Head),
                [2 --[[Leg L U]]] = _G.Physic.MotorInfo(_G.Player.Motor_LegLU),
                [3 --[[Leg R U]]] = _G.Physic.MotorInfo(_G.Player.Motor_LegRU),
                [4 --[[Arm L U]]] = _G.Physic.MotorInfo(_G.Player.Motor_ArmLU),
                [5 --[[Arm R U]]] = _G.Physic.MotorInfo(_G.Player.Motor_ArmRU),
                [6 --[[Body D ]]] = _G.Physic.MotorInfo(_G.Player.Motor_BodyD),
                [7 --[[Body U ]]] = _G.Physic.MotorInfo(_G.Player.Motor_BodyU)
            }
        }
    }
end

-- Перебирает всех игроков каждый тик
_G.Client.ForPlayers = function(DT)
    local UserID__ = tostring(_G.Client.UserID)
    for UserID, ClientInfo in pairs(_G.Client.ServerInfo[1]) do
        if UserID ~= UserID__ then
            local Player = _G.Game.PlayerFromUserID_Try(UserID)
            if Player then _G.Game.CharacterVisual(Player.Character, ClientInfo[1][2], true, DT) end
        end
    end
end

return nil