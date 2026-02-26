-- Работа с интерфейсом

_G.UI = {}

-- Отключает Roblox интерфейс
_G.UI.DisableCoreUI = function()
    _G.Service.StarterGUI:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
end

return nil