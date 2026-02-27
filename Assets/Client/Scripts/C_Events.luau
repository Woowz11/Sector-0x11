-- Работа с клиенскими ивентами

_G.Events = {}

-- Соеденить все ивенты
_G.Events.Connect = function()
    -- Вызывается каждый кадр
    _G.Service.Run.Heartbeat:Connect(function(DT : number)
        _G.Life.Update(DT)
        _G.Client.ForPlayers(DT)

        _G.Events.__Timer01Sec += DT
        if _G.Events.__Timer01Sec >= 0.1 then
            _G.Events.__Timer01Sec -= 0.1
            _G.Events.Fire_ClientInfo()
        end
    end)
    _G.Events.__Timer01Sec = 0

    -- Вызывается каждый кадр рендера
    _G.Service.Run.RenderStepped:Connect(function()
        _G.Input.MouseUpdate()
        _G.UI.Update()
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
        if Input.UserInputType == Enum.UserInputType.MouseMovement and _G.Service.UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
            if Input.Delta.X == 0 and Input.Delta.Y == 0 then return end
            _G.Life.MouseMoving(Vector2.new(Input.Delta.X, Input.Delta.Y))
        end
    end)

    -- Персонаж создан
    _G.Storage.RemoteConnect_StC(_G.Data.Remote_StC_CharacterCreated, function(Packet)
        _G.Character.ApplyCharacter()
        _G.Events.Fire_ClientInfo()
    end)

    -- Отправляет информацию об игроке
    _G.Events.Fire_ClientInfo = function() _G.Storage.RemoteFire_CtS(_G.Data.Remote_CtS_ClientInfo, _G.Client.GenerateInfo()) end

    -- Получена информация об сервере
    _G.Storage.RemoteConnect_StC(_G.Data.Remote_StC_ServerInfo, function(Packet) _G.Client.ServerInfo = Packet end)

    _G.Logger.Info("Ивенты загружены!")
end

return nil