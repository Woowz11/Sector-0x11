--!strict
--!optimize 2
--!native

_G.Events = {

    -- Вызывается при запуске клиента
    Event_ClientLaunch = function()

    end,

    -- Вызывается при закрытии клиента
    Event_ClientClose = function()
        _G.Logger.Info("Клиент вышел!")
    end,

    -- Вызывается каждый кадр при рендере
    Event_Render = function(DeltaTime : number)
        
    end,

    -- Вызывается каждый раз при заканчивании симуляции физики
    Event_Update = function(DeltaTime : number)
        
    end,

    -- Вызывается каждый раз перед заканчивании симуляции физики
    Event_PreUpdate = function(DeltaTime : number)
        
    end,

    -- Соеденяет ивенты
    ConnectEvents = function()
        _G.Value.Service_Run.RenderStepped :Connect(_G.Events.Event_Render   )
        _G.Value.Service_Run.Heartbeat     :Connect(_G.Events.Event_Update   )
        _G.Value.Service_Run.Stepped       :Connect(_G.Events.Event_PreUpdate)

        _G.Value.Service_Players.PlayerRemoving:Connect(function(Player : Player)
            if Player == _G.Value.Client_Player then _G.Events.Event_ClientClose() end
        end)

        _G.Logger.Info("Клиентские ивенты соеденены!")
    end
}

return nil