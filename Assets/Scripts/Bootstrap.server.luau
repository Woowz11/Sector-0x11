-- Загрузка сервера
require("@game/ReplicatedStorage/M_Bootstrap")(true, {
    "Server",
    "Player",
    "Events"
})

_G.Player.SetParams()
_G.Events.Connect()