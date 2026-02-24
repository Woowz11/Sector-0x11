-- Работа с игроком

local Script = {}

-- Остальные системы
Script.__Systems = nil

-- Загрузка системы
Script.Init = function(Systems)
    Script.__Systems = Systems
    Systems.Player = Script
    
    local S = game:GetService("Players")
    Script.__Service = S

    Script.Player = S.LocalPlayer
    print(S.LocalPlayer)

    Script.__Systems.Storage.RemoteConnect_StC("StC_CharacterCreated", function(Packet)
        Script.CreateCharacter(Packet[1])
    end)

    Script.__Systems.Storage.Remotes["CtS_ClientLoaded"]:FireServer()
end

-- Сервис игрока
Script.__Service = nil

-- Клиентский игрок
Script.Player = nil

-- Создание игрока
Script.CreateCharacter = function(Character)
    workspace.CurrentCamera.CameraSubject = Character.PrimaryPart
end


return Script