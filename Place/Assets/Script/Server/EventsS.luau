--!strict
--!optimize 2
--!native

_G.Events = {

    -- Вызывается при запуске сервера
    Event_ServerLaunch = function()

    end,

    -- Вызывается при закрытии сервера
    Event_ServerClose = function()
        _G.Logger.Info("Сервер закрывается...\nПроработал секунд: " .. string.format("%.6f", os.clock() - _G.Value.Constant_StartTime))
    end,

    -- Вызывается каждый раз при заканчивании симуляции физики
    Event_Update = function(DeltaTime : number)
        
    end,

    -- Вызывается каждый раз перед заканчивании симуляции физики
    Event_PreUpdate = function(DeltaTime : number)
        
    end,

    -- Соеденяет ивенты
    ConnectEvents = function()
        _G.Value.Serivce_Game:BindToClose(_G.Events.Event_ServerClose)

        _G.Value.Service_Run.Heartbeat:Connect(_G.Events.Event_Update   )
        _G.Value.Service_Run.Stepped  :Connect(_G.Events.Event_PreUpdate)

        _G.Logger.Info("Серверные ивенты соеденены!")
    end

}

return nil