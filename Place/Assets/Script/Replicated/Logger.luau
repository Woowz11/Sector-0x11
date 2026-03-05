--!strict
--!optimize 2
--!native

_G.Logger = {
    -- Префикс сообщения
    __Prefix = (_G.Value.Constant_ServerSide and "🟧" or "🟦") .. " : ",

    -- Превращает сообщение в свой стиль
    __Message = function(... : any)
        local Objects = table.pack(...)
        local Messages = {}
        for i = 1, Objects.n do
            Messages[i] = tostring(Objects[i])
        end

        local Message = table.concat(Messages, ", ")
        Message = Message:gsub("\n", "\n  ~~:~~:~~.~~~  " .. _G.Logger.__Prefix) -- сделать что-бы он делал по другому если запущено вне студии
        return _G.Logger.__Prefix .. Message
    end,

    -- Системное сообщение (отображается в любом случае)
    System = function(... : any)
        print(_G.Logger.__Message(...))
    end,

    -- Информационное сообщение
    Info = function(... : any)
        print(_G.Logger.__Message(...))
    end,

    Error = function(... : any)
        error(_G.Logger.__Message(...))
    end
}

return nil