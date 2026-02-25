-- Работа с информацией

local Script = {}

-- Остальные системы
Script.__Systems = nil
local Systems = nil

-- Загрузка системы
Script.Init = function(Systems__)
    Script.__Systems = Systems__
    Systems = Systems__
    Systems.Data = Script
end

-- Клиент загрузился
Script.Remote_CtS_ClientLoaded     = 0
-- Тело игрока создано
Script.Remote_StC_CharacterCreated = 1

Script.Remotes = {
    ["CtS_ClientLoaded"    ] = Script.Remote_CtS_ClientLoaded,
    ["StC_CharacterCreated"] = Script.Remote_StC_CharacterCreated
}

return Script