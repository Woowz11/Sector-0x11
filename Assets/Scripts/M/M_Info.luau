_G.Info = {}

-- Плейс в разработке?
_G.Info.Dev = true

-- Название плейса
_G.Info.PlaceName = "Sector 0x11"

-- Версия плейса
_G.Info.PlaceVersion = "0.0.2"

-- В студии?
_G.Info.InStudio = _G.Service.Run:IsStudio()

-- Показывать отладку?
_G.Info.ShowDebug = _G.Info.InStudio or _G.Info.Dev

-- Показывать отправку пакетов?
_G.Info.Debug_ShowPackets = _G.Info.ShowDebug and false

-- На сервере?
_G.Info.InServer = _G.Bootstrap.SideServer

-- На клиенте?
_G.Info.InClient = not _G.Info.InServer

-- -------------------------------------------------------------------------------------

-- Клиент загрузился
_G.Info.Remote_CtS_ClientLoaded = 0
-- Тело игрока создано
_G.Info.Remote_StC_CharacterCreated = 1
-- Отправляет информацю об клиенте
_G.Info.Remote_CtS_ClientInfo = 2
-- Отправляет информацию об сервере
_G.Info.Remote_StC_ServerInfo = 3

_G.Info.Remotes = {
    ["CtS_ClientLoaded"    ] = _G.Info.Remote_CtS_ClientLoaded,
    ["StC_CharacterCreated"] = _G.Info.Remote_StC_CharacterCreated,
    ["CtS_ClientInfo"      ] = _G.Info.Remote_CtS_ClientInfo,
    ["StC_ServerInfo"      ] = _G.Info.Remote_StC_ServerInfo
}

-- Что-бы нельзя было изменять
_G.Table.MakeConstantTable(_G.Info)
return nil