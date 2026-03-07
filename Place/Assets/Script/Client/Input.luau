--!strict
--!optimize 2
--!native

_G.Input = {

    -- Нажатые клавиши
    __PressedKeys = {},

    -- Нажата клавиша
    Event_KeyPressDown = function(KeyCode : Enum.KeyCode)
        --#region Нажатие клавиши

        --#endregion

        if KeyCode == Enum.KeyCode.Unknown then return end
        _G.Input.__PressedKeys[KeyCode] = true
    end,

    -- Отжата клавиша
    Event_KeyPressUp = function(KeyCode : Enum.KeyCode)
        --#region Отжатие клавиши
        
        --#endregion

        if KeyCode == Enum.KeyCode.Unknown then return end
        _G.Input.__PressedKeys[KeyCode] = false
    end,

    -- Клавиша зажата?
    KeyPressed = function(KeyCode : Enum.KeyCode) : boolean return _G.Input.__PressedKeys[KeyCode] or false end

}

return nil