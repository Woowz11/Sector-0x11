-- Работа с клиентом

_G.Client = {}

-- Клиентский игрок
_G.Client.Player = _G.Service.Players.LocalPlayer

-- Камера
_G.Client.Camera = workspace.CurrentCamera

-- Информация об сервере
_G.Client.ServerInfo = {}

-- Создаёт информацию об игроке
_G.Client.GenerateInfo = function() : table
    return {
        [1 --[[Characters]]] = {
            [1 --[["Motors"]]] = {
                [1 --[["Head"]]] = _G.Character.MotorInfo(_G.Character.Motor_Head)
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
    _G.Client.Camera.CFrame = _G.Character.Head.CFrame
end

return nil