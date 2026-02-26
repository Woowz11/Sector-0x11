-- Работа с информацией

_G.Data = {}

-- Клиент загрузился
_G.Data.Remote_CtS_ClientLoaded     = 0
-- Тело игрока создано
_G.Data.Remote_StC_CharacterCreated = 1

_G.Data.Remotes = {
    ["CtS_ClientLoaded"    ] = _G.Data.Remote_CtS_ClientLoaded,
    ["StC_CharacterCreated"] = _G.Data.Remote_StC_CharacterCreated
}

return nil