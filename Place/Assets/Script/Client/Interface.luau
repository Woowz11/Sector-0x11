--!strict
--!optimize 2
--!native

_G.Interface = {

    -- Запускает интерфейс
    Launch = function()
        _G.Value.Service_StarterUI:SetCoreGuiEnabled(Enum.CoreGuiType.All, false) -- Отключает дефолтный интерфейс
    end,

    -- Обновляет интерфейс
    Update = function()
        _G.Value.Interface_CursorLock = _G.Value.Other_CursorLock
        _G.Value.Interface_ShowCursor = not _G.Value.Interface_CursorLock

        _G.Value.Service_UserInput.MouseIconEnabled = _G.Value.Interface_ShowCursor
        _G.Value.Service_UserInput.MouseBehavior = _G.Value.Interface_CursorLock and Enum.MouseBehavior.LockCenter or Enum.MouseBehavior.Default
    end

}

return nil