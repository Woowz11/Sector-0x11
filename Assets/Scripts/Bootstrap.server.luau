-- Загрузка сервера
require("@game/ReplicatedStorage/M_Bootstrap")(true, {
    "Server",
    "Player",
    "Events"
}, function()
    _G.Player.SetParams()
    _G.Events.Connect()
end)