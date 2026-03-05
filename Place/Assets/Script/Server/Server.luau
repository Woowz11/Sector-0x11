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

        _G.Net.Connect_CtS(_G.Enum.PacketID_CtS.Test, function(Player : Player, Data)
            _G.Logger.Info(Data)
        end)
    end,

    -- Игрок зашёл на сервер
    PlayerJoin = function(Player : Player)
        _G.Server.CreatePlayer(Player)
    end,

    -- Создаёт игрока
    CreatePlayer = function(Player : Player)
        Player.Character = _G.Character.CreateCharacter_Player(Player)
        Player.Character.Parent = _G.Game.Folders.Players
    end
}

return nil