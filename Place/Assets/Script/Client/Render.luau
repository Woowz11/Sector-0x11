--!strict
--!optimize 2
--!native

_G.Render = {

    -- Обновляется каждый кадр
    Render = function(DT : number)
        _G.Render.Update_Camera()
    end,

    -- Обновляет камеру
    Update_Camera = function()
        if _G.Value.Client_Dead then return end

        --_G.Value.Client_Camera
    end

}

return nil