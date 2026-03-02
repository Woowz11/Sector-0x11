-- Загрузка клиента
require("@game/ReplicatedStorage/M_Bootstrap")(false, {
    "Client",
    "Input",
    "UI",
    "Light",
    "Player",
    "Movement",
    "Animation",
    "Events",
    "Life"
}, function()
    _G.UI.DisableCoreUI()
    _G.Events.Connect()
    _G.Light.DefaultLight()
end)