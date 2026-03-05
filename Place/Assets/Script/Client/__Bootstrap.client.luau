--!strict
--!optimize 2
--!native

local StartTime = os.clock()
require("@game/ReplicatedStorage/Script/Bootstrap")(false, StartTime, { "Client" })

_G.Client.Launch()