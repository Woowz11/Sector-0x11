-- Работа с сервисами Roblox

_G.Service = {}

-- Загрузка сервиса
_G.Service.__Load = function(Service) return game:GetService(Service) end

_G.Service.Run               = _G.Service.__Load("RunService"       )
_G.Service.Test              = _G.Service.__Load("TestService"      )
_G.Service.Players           = _G.Service.__Load("Players"          )
_G.Service.Lighting          = _G.Service.__Load("Lighting"         )
_G.Service.StarterGUI        = _G.Service.__Load("StarterGui"       )
_G.Service.UserInputService  = _G.Service.__Load("UserInputService" )
_G.Service.ReplicatedStorage = _G.Service.__Load("ReplicatedStorage")

-- Что-бы нельзя было изменять
_G.Table.MakeConstantTable(_G.Service)
return nil