--!strict
--!optimize 2
--!native

-- Запуск сервера (НЕ ИЗМЕНЯТЬ)

local StartTime = os.clock()
require("@game/ReplicatedStorage/Script/Bootstrap")(true, StartTime, { "Server" })

_G.Server.Launch()