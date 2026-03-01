-- Работа с серверными ивентами

_G.Events = {}

-- Соеденить все ивенты
_G.Events.Connect = function()
    -- Вызывается каждый кадр (физики)
    _G.Service.Run.Heartbeat:Connect(function(DT : number)
        _G.Events.__Timer01Sec += DT
        if _G.Events.__Timer01Sec >= 0.1 then
            _G.Events.__Timer01Sec -= 0.1
            _G.Events.Fire_ServerInfo()

            for UserID, ClientInfo in pairs(_G.Server.ClientInfo) do
                _G.Game.CharacterVisual(_G.Game.PlayerFromUserID(UserID).Character, ClientInfo[1][2])
            end
        end
    end)
    _G.Events.__Timer01Sec = 0

    -- Игрок зашёл на сервер
    _G.Service.Players.PlayerAdded:Connect(function(Player : Player)
        _G.Logger.Info("Игрок [\"" .. Player.Name .. "\"] зашёл!")

        _G.Storage.RemoteFire_StC(_G.Data.Remote_StC_ServerInfo, Player, _G.Server.GenerateInfo())

        _G.Player.CreateCharacter(Player)
    end)

    -- Игрок вышел с сервера
    _G.Service.Players.PlayerRemoving:Connect(function(Player : Player)
        _G.Logger.Info("Игрок [\"" .. Player.Name .. "\"] вышел!")

        _G.Server.ClientInfo[Player.UserId] = nil
        _G.Storage.RemoteFire_StC(_G.Data.Remote_StC_ServerInfo, Player, _G.Server.GenerateInfo())
    end)

    -- Вызывается когда плейс закрывается
    game:BindToClose(function()
        _G.Logger.Info("Завершение работы плейса...")
    end)

    -- Персонаж создан?
    _G.Events.Fire_CharacterCreated = function(Player : Player) _G.Storage.RemoteFire_StC(_G.Data.Remote_StC_CharacterCreated, Player) end

    -- Получена информация об клиенте
    _G.Storage.RemoteConnect_CtS(_G.Data.Remote_CtS_ClientInfo, function(Player, Packet) _G.Server.ClientInfo[Player.UserId] = Packet end)

    -- Отправляет информацию об сервере
    _G.Events.Fire_ServerInfo = function() _G.Storage.RemoteFire_StA(_G.Data.Remote_StC_ServerInfo, _G.Server.GenerateInfo()) end

    _G.Logger.Info("Ивенты загружены!")
end

return nil