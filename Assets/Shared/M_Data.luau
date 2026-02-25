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

Script.Remote_CtS_ClientLoaded     = 0
Script.Remote_StC_CharacterCreated = 1

return Script