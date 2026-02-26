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
            [2 --[["Motors"]]] = {
                [1 --[["Head"]]] = _G.Joint.MotorInfo(_G.Character.Motor_Head)
            }
        }
    }
end

-- Создаёт камеру
_G.Client.CreateCamera = function()
    _G.Client.Camera.CameraType = Enum.CameraType.Scriptable
    _G.Client.Camera.CameraSubject = nil
end

-- Обновляет камеру
_G.Client.UpdateCamera = function()
    _G.Client.Camera.CFrame = _G.Character.Attachment_Eyes.WorldCFrame
end

-- Обновляет другого игрока на клиенте
_G.Client.UpdateOtherPlayer = function(Player, ClientInfo)
    _G.Game.CharacterVisual(Player.Character, ClientInfo[1][2])
end

return nil