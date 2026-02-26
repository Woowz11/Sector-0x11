-- Загрузка сервера
require("./Shared/M_Base")(true)

_G.Base.LoadScript("Player")

_G.Base.AllLoaded()

_G.Player.SetEvents()