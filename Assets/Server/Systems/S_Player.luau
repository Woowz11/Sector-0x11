local Logger = nil

-- Работа с игроками

local Script = {}

-- Остальные системы
Script.__Systems = nil
local Systems = nil

-- Загрузка системы
Script.Init = function(Systems__)
    Logger = _G.Logger

    Script.__Systems = Systems__
    Systems = Systems__
    Systems.Player = Script
    
    local S = game:GetService("Players")
    Script.__Service = S

    -- Отключение автоспавна
    S.CharacterAutoLoads = false

    Systems.Storage.RemoteConnect_CtS(Systems.Data.Remote_CtS_ClientLoaded, function(Player, Packet)
        
    end)

    -- Замена игроков своими игроками
    S.PlayerAdded:Connect(function(Player)
        Script.CreateCharacter(Player)
    end)
end

-- Сервис игроков
Script.__Service = nil

-- Создание игрока
Script.CreateCharacter = function(Player)
    _G.Try(function()
        local CharacterSource = Script.__Systems.Storage.Get("Character")

        local Character = CharacterSource:Clone()

        Character.Parent = workspace

        Player.Character = Character
        
        local testA = Instance.new("Part", Player.Character.PrimaryPart)
        local testB = Instance.new("Part", Player.Character.PrimaryPart)
        _G.Utills.Weld(testA, testB)

        Logger.Info("На сервере персонаж [\"" .. Player.Name .. "\"] загрузился!")

        Systems.Storage.RemoteFire_StC(Systems.Data.Remote_StC_CharacterCreated, Player, {Character})
    end):Catch(function(e)
        Logger.Error("Произошла ошибка при создании персонажа [\"" .. Player.Name .. "\"]!", e)
    end)
end

return Script