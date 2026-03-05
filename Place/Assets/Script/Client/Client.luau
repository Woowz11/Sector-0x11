--!strict
--!optimize 2
--!native

_G.Client = {

    -- Запускает клиент
    Launch = function()
        _G.Logger.System("Добро пожаловать на " .. _G.Value.Constant_Name .. " (" .. _G.Value.Constant_Version .. ")!")

        _G.Value.Client_Player = _G.Value.Service_Players.LocalPlayer

        _G.Events.ConnectEvents()

        _G.Interface.Launch()

        _G.Logger.Info("Клиент запущен!")
    end

}

return nil