-- Работа с клиентом

_G.Client = {}

-- Клиентский игрок
_G.Client.Player = _G.Service.Players.LocalPlayer

-- Камера
_G.Client.Camera = workspace.CurrentCamera

-- Создаёт камеру
_G.Client.CreateCamera = function()
    _G.Client.Camera.CameraType = Enum.CameraType.Scriptable
    _G.Client.Camera.CameraSubject = nil
end

-- Обновляет камеру
_G.Client.UpdateCamera = function(DT)
    if _G.Character.Character == nil then return end

    _G.Client.Camera.CFrame = CFrame.new(_G.Character.Head.CFrame.Position)
end

return nil