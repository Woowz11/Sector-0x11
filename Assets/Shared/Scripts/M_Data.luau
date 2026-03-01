-- Работа с информацией

_G.Data = {}

-- Клиент загрузился
_G.Data.Remote_CtS_ClientLoaded = 0
-- Тело игрока создано
_G.Data.Remote_StC_CharacterCreated = 1
-- Отправляет информацю об клиенте
_G.Data.Remote_CtS_ClientInfo = 2
-- Отправляет информацию об сервере
_G.Data.Remote_StC_ServerInfo = 3

_G.Data.Remotes = {
    ["CtS_ClientLoaded"    ] = _G.Data.Remote_CtS_ClientLoaded,
    ["StC_CharacterCreated"] = _G.Data.Remote_StC_CharacterCreated,
    ["CtS_ClientInfo"      ] = _G.Data.Remote_CtS_ClientInfo,
    ["StC_ServerInfo"      ] = _G.Data.Remote_StC_ServerInfo
}

return nil