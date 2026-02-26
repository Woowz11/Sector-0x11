-- Работа с управлением

_G.Input = {}

-- Мышь
_G.Input.Mouse = _G.Client.Player:GetMouse()

-- Позиция мыши
_G.Input.MousePosition = Vector2.new(_G.Input.Mouse.X, _G.Input.Mouse.Y)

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

-- Двигается мышь (ивент)
_G.Input.MouseMove = function(Delta : Vector2)
    _G.Life.MouseMoving(Delta)
end

-- Обновляет мышь
_G.Input.__MouseUpdate = function()
    _G.Input.MousePosition = Vector2.new(_G.Input.Mouse.X, _G.Input.Mouse.Y)

    local Delta = _G.Input.MousePosition - _G.Input.__MouseUpdate_LastMousePosition
    _G.Input.__MouseUpdate_LastMousePosition = _G.Input.MousePosition

    if Delta.X == 0 and Delta.Y == 0 then return end
    _G.Input.MouseMove(Delta)
end
_G.Input.__MouseUpdate_LastMousePosition = _G.Input.MousePosition

return nil