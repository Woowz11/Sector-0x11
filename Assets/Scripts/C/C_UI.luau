-- Работа с интерфейсом

_G.UI = {}

-- Заблокировать мышь?
_G.UI.MouseLock = true

-- Рендерить мышь?
_G.UI.MouseVisible = nil

-- Отключает Roblox интерфейс
_G.UI.DisableCoreUI = function()
    _G.Service.StarterGUI:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
end

-- Обновляет интерфейс
_G.UI.Update = function(DT)
    _G.UI.MouseVisible = not _G.UI.MouseLock
    _G.Service.UserInputService.MouseIconEnabled = _G.UI.MouseVisible
end

return nil