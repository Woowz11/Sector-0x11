-- Работа с сервером

_G.Server = {}

-- Информация об клиентах
_G.Server.ClientInfo = {}

-- Создаёт информацию
_G.Server.GenerateInfo = function() : table
    return {
        [1 --[["ClientInfo"]]] = _G.Server.ClientInfo
    }
end

return nil