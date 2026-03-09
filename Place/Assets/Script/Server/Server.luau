--!strict
--!optimize 2
--!native

_G.Server = {

    -- Запускает сервер
    Launch = function()
        -- Отключение автозагрузки игроков
        _G.Value.Service_Players.CharacterAutoLoads = false

        _G.Events.ConnectEvents()

        _G.Events.Event_ServerLaunch()

        _G.Logger.Info("Сервер запущен!")

        _G.Net.Connect_CtS(_G.Enum.PacketID_CtS.ClientReady, function(Player : Player)
            _G.Events.Event_PlayerAdded_Sync(Player)
        end)
    end,

    -- Игрок зашёл на сервер
    PlayerJoin = function(Player : Player)
        _G.Server.CreatePlayer(Player)
    end,

    -- Создаёт игрока
    CreatePlayer = function(Player : Player)
        local Character = _G.Character.CreateCharacter_Player(Player)
        Character:SetAttribute("User", Player.UserId)
        _G.Value.Game_Characters[Player] = Character
        Character.Parent = _G.Game.Folders.Players

        _G.Net.SetPhysicOwner(Character, Player)

        _G.Net.Send_StC(Player, _G.Enum.PacketID_StC.CharacterCreated, Character)
    end
}

return nil