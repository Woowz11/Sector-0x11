--!strict
--!optimize 2
--!native

_G.Render = {

    -- Обновляется каждый кадр
    Render = function(DT : number)
        _G.Render.Update_Camera()
    end,

    -- Устанавливает настройки для камеры
    Setup_Camera = function()
        _G.Value.Client_Camera.CameraSubject = nil
        _G.Value.Client_Camera.CameraType    = Enum.CameraType.Scriptable
    end,

    -- Обновляет камеру
    Update_Camera = function()
        if _G.Value.Client_Dead then return end

        _G.Value.Client_Camera.CFrame = _G.Value.Character_Eyes.WorldCFrame
    end

}

return nil