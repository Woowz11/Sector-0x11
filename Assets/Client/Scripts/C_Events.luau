-- Работа с клиенскими ивентами

_G.Events = {}

-- Соеденить все ивенты
_G.Events.Connect = function()
    -- Вызывается каждый кадр
    _G.Service.Run.Heartbeat:Connect(function(DT)
        _G.Life.Update(DT)
    end)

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
    end)

    _G.Logger.Info("Ивенты загружены!")
end

return nil