-- Работа с выводом в консоль

_G.Logger = {}

-- Префикс
_G.Logger.Prefix = (_G.Constant.InServer and "🟧" or "🟦") .. " "

-- Создаёт сообщение
_G.Logger.MakeMessage = function(Message) : string return _G.Logger.Prefix .. tostring(Message) end

-- Информационное сообщение (показывается в любом случае)
_G.Logger.InfoAnyway = function(Message)
    print(_G.Logger.MakeMessage(Message))
end

-- Информационное сообщение
_G.Logger.Info = function(Message)
    if _G.Constant.ShowDebug then print(_G.Logger.MakeMessage(Message)) end
end

-- Предупреждение (показывается в любом случае)
_G.Logger.WarnAnyway = function(Message)
    warn(_G.Logger.MakeMessage(Message))
end

-- Предупреждение
_G.Logger.Warn = function(Message)
    if _G.Constant.ShowDebug then warn(_G.Logger.MakeMessage(Message)) end
end

-- Ошибка (остановит поток)
_G.Logger.Error = function(Message, e)
    error(_G.Logger.MakeMessage(Message .. (e and ("\n" .. e) or "")))
end

-- Фатальная ошибка (остановит поток)
_G.Logger.Fatal = function(Message, e)
    error(_G.Logger.MakeMessage(Message .. (e and ("\n" .. e) or "")))
end

-- Отладочное сообщение
_G.Logger.Debug = function(Message)
    if _G.Constant.ShowDebug then _G.Service.Test:Message(_G.Logger.MakeMessage(Message)) end
end

return nil