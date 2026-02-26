-- Работа с игроками

local Player = {}

-- Загрузка системы
Player.Init = function(Systems__)
    _G.Player = Player
    
    local S = game:GetService("Players")
    Player.__Service = S

    -- Отключение автоспавна
    S.CharacterAutoLoads = false

    _G.Storage.RemoteConnect_CtS(_G.Data.Remote_CtS_ClientLoaded, function(Player, Packet)
        
    end)

    -- Замена игроков своими игроками
    S.PlayerAdded:Connect(function(Player__)
        Player.CreateCharacter(Player__)
    end)
end

-- Сервис игроков
Player.__Service = nil

-- Создание игрока
Player.CreateCharacter = function(Player__)
    _G.Try(function()
        local CharacterSource = _G.Storage.Get("Character")

        local Character = CharacterSource:Clone()

        Character.Parent = workspace

        Player__.Character = Character
        
        local testA = Instance.new("Part", Player__.Character.PrimaryPart)
        local testB = Instance.new("Part", Player__.Character.PrimaryPart)
        _G.Utills.Weld(testA, testB)

        _G.Logger.Info("На сервере персонаж [\"" .. Player__.Name .. "\"] загрузился!")

        _G.Storage.RemoteFire_StC(_G.Data.Remote_StC_CharacterCreated, Player__, {Character})
    end):Catch(function(e)
        _G.Logger.Error("Произошла ошибка при создании персонажа [\"" .. Player__.Name .. "\"]!", e)
    end)
end

return Player