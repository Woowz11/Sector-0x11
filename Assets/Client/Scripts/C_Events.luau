-- Работа с клиенскими ивентами

_G.Events = {}

-- Соеденить все ивенты
_G.Events.Connect = function()
    -- Вызывается каждый кадр
    _G.Service.Run.Heartbeat:Connect(function(DT)
        _G.Life.Update(DT)

        _G.Events.__Timer01Sec += DT
        if _G.Events.__Timer01Sec >= 0.1 then
            _G.Events.__Timer01Sec -= 0.1
            _G.Events.Fire_ClientInfo()
        end
    end)
    _G.Events.__Timer01Sec = 0

    -- Вызывается каждый кадр рендера
    _G.Service.Run.RenderStepped:Connect(function()
        _G.Input.__MouseUpdate()
    end)

    -- Клавиша нажата
    _G.Service.UserInputService.InputBegan:Connect(function(Input, GameProcessedEvent)
        if Input.UserInputType == Enum.UserInputType.Keyboard then
            _G.Input.KeyDown(Input.KeyCode)
        end
    end)

    -- Клавиша отжата
    _G.Service.UserInputService.InputEnded:Connect(function(Input, GameProcessedEvent)
        if Input.UserInputType == Enum.UserInputType.Keyboard then
            _G.Input.KeyUp(Input.KeyCode)
        end
    end)

    -- Клавиша изменена
    _G.Service.UserInputService.InputChanged:Connect(function(Input)
        
    end)

    -- Персонаж создан
    _G.Storage.RemoteConnect_StC(_G.Data.Remote_StC_CharacterCreated, function(Packet)
        _G.Character.ApplyCharacter()
        _G.Events.Fire_ClientInfo()
    end)

    -- Отправляет информацию об игроке
    _G.Events.Fire_ClientInfo = function() _G.Storage.RemoteFire_CtS(_G.Data.Remote_CtS_ClientInfo, _G.Client.GenerateInfo()) end

    -- Получена информация об сервере
    _G.Storage.RemoteConnect_StC(_G.Data.Remote_StC_ServerInfo, function(Packet)
        _G.Client.ServerInfo = Packet

        local UserID__ = tostring(_G.Client.UserID)
        for UserID, ClientInfo in pairs(_G.Client.ServerInfo[1]) do
            if UserID ~= UserID__ then
                _G.Client.UpdateOtherPlayer(_G.Game.PlayerFromUserID(UserID), ClientInfo)
            end
        end
    end)

    _G.Logger.Info("Ивенты загружены!")
end

return nil