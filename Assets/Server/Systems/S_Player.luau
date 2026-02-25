-- Работа с игроками

local Script = {}

-- Остальные системы
Script.__Systems = nil

-- Загрузка системы
Script.Init = function(Systems)
    Script.__Systems = Systems
    Systems.Player = Script
    
    local S = game:GetService("Players")
    Script.__Service = S

    Script.__Systems.Storage.RemoteConnect_CtS("CtS_ClientLoaded", function(Player, Packet)
    end)

    -- Замена игроков своими игроками
    S.PlayerAdded:Connect(function(Player)
        Player.CharacterAdded:Connect(function(Character)
            Character:Destroy()
            Script.CreateCharacter(Player)
        end)
    end)
end

-- Сервис игроков
Script.__Service = nil

-- Создание игрока
Script.CreateCharacter = function(Player)
    local CharacterSource = Script.__Systems.Storage.Get("test")

    local Character = CharacterSource:Clone()

    Character.Parent = workspace

    Player.Character = Character
    
    Script.__Systems.Storage.RemoteFire_StC("StC_CharacterCreated", Player, {Character})
end

return Script