-- Работа с управлением

_G.Input = {}

--[[

УПРАВЛЕНИЕ:

W,S,A,D - Ходьба
M - Разблокировать/Заблокировать мышь

]]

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

    if Key == Enum.KeyCode.M then _G.UI.MouseLock = not _G.UI.MouseLock end

    if Key == Enum.KeyCode.C then _G.TEST.TEST = not _G.TEST.TEST end
end
_G.TEST = {}

-- Клавиша отжата (ивент)
_G.Input.KeyUp = function(Key : Enum.KeyCode)
    _G.Input.__Keys[Key] = false
end

-- Состояние мыши
_G.Input.MouseBehaviour = nil

-- Обновляет мышь
_G.Input.MouseUpdate = function()
    _G.Input.MousePosition = Vector2.new(_G.Input.Mouse.X, _G.Input.Mouse.Y)

    local Delta = _G.Input.MousePosition - _G.Input.__MouseUpdate_LastMousePosition
    _G.Input.__MouseUpdate_LastMousePosition = _G.Input.MousePosition

    _G.Input.MouseBehaviour = (_G.UI.MouseLock) and Enum.MouseBehavior.LockCenter or Enum.MouseBehavior.Default
    _G.Service.UserInputService.MouseBehavior = _G.Input.MouseBehaviour

    if (Delta.X == 0 and Delta.Y == 0) or _G.Service.UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then return end
    _G.Movement.MouseMoving(Delta)
end
_G.Input.__MouseUpdate_LastMousePosition = _G.Input.MousePosition

return nil