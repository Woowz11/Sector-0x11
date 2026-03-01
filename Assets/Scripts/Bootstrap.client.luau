-- Загрузка клиента
require("@game/ReplicatedStorage/M_Bootstrap")(false, {
    "Client",
    "Input",
    "UI",
    "Light",
    "Character",
    "Events",
    "Life"
})

_G.UI.DisableCoreUI()
_G.Events.Connect()
_G.Light.DefaultLight()