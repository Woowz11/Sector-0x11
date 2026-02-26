-- Работа с игроком

local Player = {}

-- Загрузка системы
Player.Init = function()
    _G.Player = Player
    
    local S = game:GetService("Players")
    Player.__Service = S

    Player.Player = S.LocalPlayer

    _G.Storage.RemoteConnect_StC(_G.Data.Remote_StC_CharacterCreated, function(Packet)
        Player.CreateCharacter(Packet[1])
    end)

    _G.Storage.Remotes[_G.Data.Remote_CtS_ClientLoaded]:FireServer()
end

-- Сервис игрока
Player.__Service = nil

-- Клиентский игрок
Player.Player = nil

-- Создание игрока
Player.CreateCharacter = function(Character)
    workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
    workspace.CurrentCamera.CameraSubject = Character.PrimaryPart
    workspace.CurrentCamera.CFrame = Character.PrimaryPart.CFrame

    _G.Logger.Info("На клиенте персонаж загрузился!")
end

return Player