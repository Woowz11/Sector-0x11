--!strict
--!optimize 2
--!native

local Send_ServerInfo_Time = 0

_G.Events = {

    -- Вызывается при запуске сервера
    Event_ServerLaunch = function()
        _G.World.Launch()
    end,

    -- Вызывается при закрытии сервера
    Event_ServerClose = function()
        _G.Logger.Info("Сервер закрывается...\nПроработал секунд: " .. string.format("%.6f", os.clock() - _G.Value.Info_StartTime))
    end,

    -- Вызывается каждый раз при заканчивании симуляции физики
    Event_Update = function(DeltaTime : number)
        _G.Value.Game_Time += DeltaTime

        _G.World.Step(DeltaTime)
        
        Send_ServerInfo_Time += DeltaTime
        if Send_ServerInfo_Time > 0.1 then
            Send_ServerInfo_Time = 0
            _G.Server.SendServerInfoEveryone()
        end

        _G.Gizmos.ClearAll()
    end,

    -- Вызывается каждый раз перед заканчивании симуляции физики
    Event_PreUpdate = function(DeltaTime : number)
        
    end,

    -- Вызывается когда новый игрок добавился
    Event_PlayerAdded = function(Player : Player)
        _G.Value.Game_Players[Player.UserId] = Player
        _G.Server.SendServerInfoEveryone()
        _G.Logger.Info(Player.Name .. " пытается зайти!")
    end,

    -- Вызывается когда игрок удаляется
    Event_PlayerRemoving = function(Player : Player)
        _G.Value.Game_Players     [Player.UserId] = nil
        _G.Value.Game_Players_Sync[Player.UserId] = nil
        _G.Value.Game_ServerInfo.Clients[Player.UserId] = nil
        _G.Server.SendServerInfoEveryone()
        _G.Logger.Info(Player.Name .. " вышел!")
    end,

    -- Вызывается когда новый игрок добавился (синхронизировано)
    Event_PlayerAdded_Sync = function(Player : Player)
        _G.Value.Game_Players_Sync[Player.UserId] = Player
        _G.Logger.Info(Player.Name .. " зашёл!")

        _G.Server.PlayerJoin(Player)
    end,

    -- Соеденяет ивенты
    ConnectEvents = function()
        _G.Value.Serivce_Game:BindToClose(_G.Events.Event_ServerClose)

        _G.Value.Service_Run.Heartbeat:Connect(_G.Events.Event_Update   )
        _G.Value.Service_Run.Stepped  :Connect(_G.Events.Event_PreUpdate)

        _G.Value.Service_Players.PlayerAdded   :Connect(_G.Events.Event_PlayerAdded   )
        _G.Value.Service_Players.PlayerRemoving:Connect(_G.Events.Event_PlayerRemoving)

        _G.Logger.Info("Серверные ивенты соеденены!")
    end

}

return nil