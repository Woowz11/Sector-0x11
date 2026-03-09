--!strict
--!optimize 2
--!native

_G.Transform = {

    -- Устанавливает поворот (Pitch, Yaw, Roll)
    SetRotationPYR = function(Transform : CFrame, Pitch : number | Vector3, Yaw : number?, Roll : number?) : CFrame
        local Rotation = _G.Transform.RotationPYR(Pitch, Yaw, Roll)
        return CFrame.new(Transform.Position) * Rotation
    end,

    -- Возвращает поворот (Pitch, Yaw, Roll)
    GetRotationPYR = function(Transform : CFrame) : Vector3
        local P, Y, R = Transform:ToEulerAnglesXYZ()
        return Vector3.new(P, Y, R)
    end,

    -- Создаёт поворот (Pitch, Yaw, Roll)
    RotationPYR = function(Pitch : number | Vector3, Yaw : number?, Roll : number?) : CFrame
        if typeof(Pitch) == "Vector3" then return CFrame.Angles(Pitch.X, Pitch.Y, Pitch.Z) end
        return CFrame.Angles(Pitch, Yaw or 0, Roll or 0)
    end

}

return nil