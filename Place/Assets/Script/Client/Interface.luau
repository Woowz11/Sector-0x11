--!strict
--!optimize 2
--!native

_G.Interface = {

    -- Запускает интерфейс
    Launch = function()
        task.spawn(_G.Interface.DisableCore) -- Вызов на фоне

        _G.Value.Interface_UI = _G.Instance.Clone(_G.Instance.Get(_G.Value.Service_StarterUI, "UI"), _G.Value.Client_PlayerUI)
        _G.Value.Interface_UI.Enabled = true

        _G.Interface.Translate(_G.Instance.Get(_G.Value.Interface_UI, "Warning"))

        _G.Interface.Init_MainMenu()
        
        _G.Interface.Open_MainMenu()
    end,

    -- Отключает дефолтный интерфейс
    DisableCore = function()
        _G.Value.Service_StarterUI:SetCoreGuiEnabled(Enum.CoreGuiType.All, false) -- Отключает дефолтный интерфейс

        -- Отключает Core правильно
        local DisableCore = function(Core : string)
            repeat
                local Success = pcall(function() _G.Value.Service_StarterUI:SetCore(Core, false) end)
                task.wait(1)
            until Success
        end

        DisableCore("ResetButtonCallback") -- Отключает кнопку респавна
    end,

    -- Обновляет интерфейс
    Update = function()
        _G.Value.Interface_CursorLock = _G.Value.Other_CursorLock and not _G.Value.Interface_InMainMenu
        _G.Value.Interface_ShowCursor = not _G.Value.Interface_CursorLock

        _G.Value.Service_UserInput.MouseIconEnabled = _G.Value.Interface_ShowCursor
        _G.Value.Service_UserInput.MouseBehavior = _G.Value.Interface_CursorLock and Enum.MouseBehavior.LockCenter or Enum.MouseBehavior.Default
    end,

    -- Переводит содержимое TextLabel
    Translate = function(TextLabel : TextLabel)
        TextLabel.Text = _G.Translate.Translate(TextLabel.Text)
    end,

    --#region Главное меню

        -- Инициализирует главное меню
        Init_MainMenu = function()
            _G.Value.Interface_MainMenu = _G.Instance.Get(_G.Value.Interface_UI, "MainMenu")

            _G.Interface.Translate(_G.Instance.Get(_G.Value.Interface_MainMenu, "PlaceName"))

            _G.Instance.Get(_G.Value.Interface_MainMenu, "PlayButton").Activated:Connect(function()
                _G.Interface.Close_MainMenu()
            end)
        end,

        -- Открывает главное меню
        Open_MainMenu = function()
            if _G.Value.Interface_InMainMenu then return end

            _G.Value.Interface_MainMenu.Visible = true
            _G.Value.Interface_InMainMenu       = true
        end,

        -- Закрывает главное меню
        Close_MainMenu = function()
            if not _G.Value.Interface_InMainMenu then return end

            _G.Value.Interface_MainMenu.Visible = false
            _G.Value.Interface_InMainMenu       = false
        end

    --#endregion

}

return nil