-- Загрузка сервера
require("@game/ReplicatedStorage/Scripts/M_Base")(true)

_G.Base.LoadScript("Server")
_G.Base.LoadScript("Player")
_G.Base.LoadScript("Events")

_G.Base.AllLoaded()

_G.Player.SetParams()
_G.Events.Connect()