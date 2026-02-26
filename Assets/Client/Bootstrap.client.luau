-- Загрузка клиента
require("./Shared/M_Base")(false)

_G.Base.LoadScript("UI"   )
_G.Base.LoadScript("Light")

_G.Base.AllLoaded()

_G.UI.DisableCoreUI()