--!strict
--!optimize 2
--!native

_G.Client = {

    -- Запускает клиент
    Launch = function()
        _G.Value.Client_Player = _G.Value.Service_Players.LocalPlayer

        _G.Events.ConnectEvents()

        _G.Interface.Launch()

        _G.Logger.Info("Клиент запущен!")

        _G.Net.Send_CtS(_G.Enum.PacketID_CtS.Test, "hi")
    end,

    -- Вызывается при остановке
    Stopping = function()
        _G.Logger.Info("Клиент вышел!")

        _G.Value.Client_Player = nil
    end

}

return nil