--!strict
--!optimize 2
--!native

_G.Server = {

    -- Запускает сервер
    Launch = function()
        -- Отключение автозагрузки игроков
        --_G.Value.Service_Players.CharacterAutoLoads = false

        _G.Events.ConnectEvents()

        _G.Logger.Info("Сервер запущен!")

        _G.Events.Event_ServerLaunch()
    end,

}

return nil