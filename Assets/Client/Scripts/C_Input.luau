-- Работа с нажатиями

_G.Input = {}

-- Клавиша нажата
_G.Input.KeyDown = function(Key)
    _G.Logger.Info("KEY DOWN " .. tostring(Key))
end

-- Клавиша отжата
_G.Input.KeyUp = function(Key)
    _G.Logger.Info("KEY UP " .. tostring(Key))
end

return nil