-- Работа с нажатиями

_G.Input = {}

-- Нажатые клавиши
_G.Input.__Keys = {}

-- Клавиша зажата?
_G.Input.KeyPressed = function(Key : Enum.KeyCode) : boolean return _G.Input.__Keys[Key] or false end

-- Клавиша нажата (ивент)
_G.Input.KeyDown = function(Key : Enum.KeyCode)
    _G.Input.__Keys[Key] = true
end

-- Клавиша отжата (ивент)
_G.Input.KeyUp = function(Key : Enum.KeyCode)
    _G.Input.__Keys[Key] = false
end

return nil