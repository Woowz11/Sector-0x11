-- Загрузка клиента
require("@game/ReplicatedStorage/Scripts/M_Base")(false)

_G.Base.LoadScript("Client"   )
_G.Base.LoadScript("Input"    )
_G.Base.LoadScript("UI"       )
_G.Base.LoadScript("Light"    )
_G.Base.LoadScript("Character")
_G.Base.LoadScript("Events"   )
_G.Base.LoadScript("Life"     )

_G.Base.AllLoaded()

_G.UI.DisableCoreUI()
_G.Events.Connect()
_G.Light.DefaultLight()