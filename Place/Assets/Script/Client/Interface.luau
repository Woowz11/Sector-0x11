--!strict
--!optimize 2
--!native

local GameOverlay_Date : TextLabel = nil

_G.Interface = {

    -- Запускает интерфейс
    Launch = function()
        task.spawn(_G.Interface.DisableCore) -- Вызов на фоне

        _G.Value.Interface_UI = _G.Instance.Clone(_G.Instance.Get(_G.Value.Service_StarterUI, "UI"), _G.Value.Client_PlayerUI)
        _G.Value.Interface_UI.Enabled = true

        _G.Interface.Init_MainMenu()
        _G.Interface.Init_GameOverlay()
        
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
        _G.Value.Interface_CursorLock = _G.Value.Other_CursorLock and not _G.Value.Interface_MainMenu.Visible
        _G.Value.Interface_ShowCursor = not _G.Value.Interface_CursorLock

        _G.Value.Service_UserInput.MouseIconEnabled = _G.Value.Interface_ShowCursor
        _G.Value.Service_UserInput.MouseBehavior = _G.Value.Interface_CursorLock and Enum.MouseBehavior.LockCenter or Enum.MouseBehavior.Default

        if _G.Value.Interface_GameOverlay.Visible then
            GameOverlay_Date.Text = string.format(
            "%02d:%02d:%02d.%03d %02d.%02d.%04d",
            _G.Value.Game_Time_Game.hour, _G.Value.Game_Time_Game.min, _G.Value.Game_Time_Game.sec, _G.Value.Game_Time_Game.ms,
            _G.Value.Game_Time_Game.day, _G.Value.Game_Time_Game.month, _G.Value.Game_Time_Game.year
        )
        end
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
                _G.Interface.Open_GameOverlay()

                _G.Client.Spawn()
            end)
        end,

        -- Открывает главное меню
        Open_MainMenu = function()
            if _G.Value.Interface_MainMenu.Visible then return end

            _G.Value.Interface_MainMenu.Visible = true
        end,

        -- Закрывает главное меню
        Close_MainMenu = function()
            if not _G.Value.Interface_MainMenu.Visible then return end

            _G.Value.Interface_MainMenu.Visible = false
        end,

    --#endregion

    --#region Игровой оверлей

        -- Инициализирует игровой оверлей
        Init_GameOverlay = function()
            _G.Value.Interface_GameOverlay = _G.Instance.Get(_G.Value.Interface_UI, "GameOverlay")
            _G.Value.Interface_GameOverlay.Visible = false

            _G.Interface.Translate(_G.Instance.Get(_G.Value.Interface_GameOverlay, "Warning"))

            GameOverlay_Date = _G.Instance.Get(_G.Value.Interface_GameOverlay, "Date")
        end,

        -- Открывает игровой оверлей
        Open_GameOverlay = function()
            if _G.Value.Interface_GameOverlay.Visible then return end

            _G.Value.Interface_GameOverlay.Visible = true
        end,

        -- Закрывает игровой оверлей
        Close_GameOverlay = function()
            if not _G.Value.Interface_InMainMenu then return end

            _G.Value.Interface_GameOverlay.Visible = false
        end

    --#endregion

}

return nil