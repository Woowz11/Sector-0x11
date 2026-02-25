local Logger = nil

-- Работа с игроком

local Script = {}

-- Остальные системы
Script.__Systems = nil
local Systems = nil

-- Загрузка системы
Script.Init = function(Systems__)
    Logger = _G.Utills.Logger
    
    Script.__Systems = Systems__
    Systems = Systems__
    Systems.Player = Script
    
    local S = game:GetService("Players")
    Script.__Service = S

    Script.Player = S.LocalPlayer

    Systems.Storage.RemoteConnect_StC(Systems.Data.Remote_StC_CharacterCreated, function(Packet)
        Script.CreateCharacter(Packet[1])
    end)

    Systems.Storage.Remotes[Systems.Data.Remote_CtS_ClientLoaded]:FireServer()
end

-- Сервис игрока
Script.__Service = nil

-- Клиентский игрок
Script.Player = nil

-- Создание игрока
Script.CreateCharacter = function(Character)
    task.wait(0.15)

    if not Character.Parent then Character:GetPropertyChangedSignal("Parent"):Wait() end

    workspace.CurrentCamera.CameraSubject = Character.PrimaryPart

    Logger.Info("На клиенте персонаж загрузился!")
end

return Script