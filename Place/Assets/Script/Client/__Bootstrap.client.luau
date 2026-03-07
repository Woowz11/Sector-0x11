--!strict
--!optimize 2
--!native

-- Запуск клиента (НЕ ИЗМЕНЯТЬ)

local StartTime = os.clock()
require("@game/ReplicatedStorage/Script/Bootstrap")(false, StartTime, { "EventsC", "Interface", "Render", "Input", "Moving", "Client" })

_G.Client.Launch()