--!strict
--!optimize 2
--!native

_G.Logger = {
    
    -- Префикс сообщения
    __Prefix = (_G.Value.Info_ServerSide and "S🟧" or "C🟦") .. " : ",

    -- Превращает сообщение в свой стиль
    __Message = function(Prefix : string, ... : any)
        local Objects = table.pack(...)
        local Messages = {}
        for i = 1, Objects.n do
            Messages[i] = tostring(Objects[i])
        end

        local Message = table.concat(Messages, ", ")
        Message = Message:gsub("\n", "\n  ~~:~~:~~.~~~  " .. Prefix) -- сделать что-бы он делал по другому если запущено вне студии
        return Prefix .. Message
    end,

    -- Системное сообщение (отображается в любом случае)
    System = function(... : any)
        print(_G.Logger.__Message(_G.Logger.__Prefix, ...))
    end,

    -- Информационное сообщение
    Info = function(... : any)
        print(_G.Logger.__Message(_G.Logger.__Prefix, ...))
    end,

    -- Ошибка
    Error = function(... : any)
        error(_G.Logger.__Message(_G.Logger.__Prefix, ...))
    end,

    -- Отладочное сообщение
    Debug = function(... : any)
        print(_G.Logger.__Message(_G.Logger.__Prefix .. "🟣 : ", ...))
    end

}

return nil