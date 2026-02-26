-- Работа с выводом в консоль

_G.Logger = {}

-- Пробел
_G.Logger.Space = ' '

-- Длина Pad
_G.Logger.PadLength = 64

-- Применяет Pad сообщению
_G.Logger.PadMessage = function(Message) : string return _G.String.__PadFast(Message, _G.Logger.PadLength, _G.Logger.Space) end

-- Информационное сообщение (показывается в любом случае)
_G.Logger.InfoAnyway = function(Message)
    _G.Service.Test:Message(_G.Logger.PadMessage(Message))
end

-- Информационное сообщение
_G.Logger.Info = function(Message)
    if _G.Constant.ShowDebug then _G.Service.Test:Message(_G.Logger.PadMessage(Message)) end
end

-- Предупреждение (показывается в любом случае)
_G.Logger.WarnAnyway = function(Message)
    warn(_G.Logger.PadMessage(Message))
end

-- Предупреждение
_G.Logger.Warn = function(Message)
    if _G.Constant.ShowDebug then warn(_G.Logger.PadMessage(Message)) end
end

-- Ошибка (остановит поток)
_G.Logger.Error = function(Message, e)
    error(Message .. "\n" .. e)
end

-- Фатальная ошибка (остановит поток)
_G.Logger.Fatal = function(Message, e)
    error(Message .. "\n" .. e)
end

-- Отладочное сообщение
_G.Logger.Debug = function(Message)
    if _G.Constant.ShowDebug then print(_G.Logger.PadMessage(Message)) end
end

return nil