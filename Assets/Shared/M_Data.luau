-- Работа с информацией

local Data = {}

-- Загрузка системы
Data.Init = function()
    _G.Data = Data
end

-- Клиент загрузился
Data.Remote_CtS_ClientLoaded     = 0
-- Тело игрока создано
Data.Remote_StC_CharacterCreated = 1

Data.Remotes = {
    ["CtS_ClientLoaded"    ] = Data.Remote_CtS_ClientLoaded,
    ["StC_CharacterCreated"] = Data.Remote_StC_CharacterCreated
}

return Data