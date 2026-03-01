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

-- Создаёт информацию об игроке
_G.Client.GenerateInfo = function() : table
    return {
        [1 --[[Character]]] = {
            [1 --[[Character]]] = _G.Character.Character,
            [2 --[[Motors]]] = {
                [1 --[[Head]]   ] = _G.Physic.MotorInfo(_G.Character.Motor_Head),
                [2 --[[Leg L U]]] = _G.Physic.MotorInfo(_G.Character.Motor_LegLU),
                [3 --[[Leg R U]]] = _G.Physic.MotorInfo(_G.Character.Motor_LegRU),
                [4 --[[Arm L U]]] = _G.Physic.MotorInfo(_G.Character.Motor_ArmLU),
                [5 --[[Arm R U]]] = _G.Physic.MotorInfo(_G.Character.Motor_ArmRU),
                [6 --[[Body D ]]] = _G.Physic.MotorInfo(_G.Character.Motor_BodyD),
                [7 --[[Body U ]]] = _G.Physic.MotorInfo(_G.Character.Motor_BodyU)
            }
        }
    }
end

-- Создаёт камеру
_G.Client.CreateCamera = function()
    _G.Client.Camera.CameraType = Enum.CameraType.Scriptable
    _G.Client.Camera.CameraSubject = nil
    _G.Client.Camera.FieldOfView = 90
end

-- Обновляет камеру
_G.Client.UpdateCamera = function()
    _G.Client.Camera.CFrame = _G.TEST.TEST and _G.Character.Attachment_Eyes.WorldCFrame * CFrame.new(0, 0, 5) or _G.Character.Attachment_Eyes.WorldCFrame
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