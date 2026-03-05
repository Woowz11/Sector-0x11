--!strict
--!optimize 2
--!native

local StartTime = os.clock()
require("@game/ReplicatedStorage/Script/Bootstrap")(true, StartTime, { "Server" })

_G.Server.Launch()