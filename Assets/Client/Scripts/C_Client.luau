-- Работа с клиентом

_G.Client = {}

-- Клиентский игрок
_G.Client.Player = _G.Service.Players.LocalPlayer

-- Камера
_G.Client.Camera = workspace.CurrentCamera

-- Присоеденяет камеру
_G.Client.AttachCamera = function(Object)
    _G.Client.Camera.CameraType = Enum.CameraType.Custom
    _G.Client.Camera.CameraSubject = Object
end

return nil