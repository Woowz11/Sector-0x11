-- Работа с константами

_G.Constant = {}

-- Плейс в разработке?
_G.Constant.Dev = true

-- Название плейса
_G.Constant.PlaceName = "Sector 0x11"

-- Версия плейса
_G.Constant.PlaceVersion = "0.0.2"

-- В студии?
_G.Constant.InStudio = _G.Service.Run:IsStudio()

-- Показывать отладку?
_G.Constant.ShowDebug = _G.Constant.InStudio or _G.Constant.Dev

-- Показывать отправку пакетов?
_G.Constant.Debug_ShowPackets = _G.Constant.ShowDebug and false

-- На сервере?
_G.Constant.InServer = _G.Bootstrap.SideServer

-- На клиенте?
_G.Constant.InClient = not _G.Constant.InServer

-- Что-бы нельзя было изменять
_G.Table.MakeConstantTable(_G.Constant)
return nil