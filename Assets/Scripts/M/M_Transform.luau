_G.Transform = {}

-- Поворачивает CFrame (поворот в радианах)
_G.Transform.Rotate = function(CFrame__ : CFrame, Rotate : Vector3, WorldSpace : boolean?) : CFrame
    if WorldSpace == nil then WorldSpace = false end

    if WorldSpace then
        return CFrame.Angles(Rotate.X, Rotate.Y, Rotate.Z) * CFrame.new(CFrame__.Position)
    else
        return CFrame__ * CFrame.Angles(Rotate.X, Rotate.Y, Rotate.Z)
    end
end

-- Умножает поворот CFrame
_G.Transform.AngleMultiply = function(CFrame__ : CFrame, Value : number) : CFrame
    local Position = CFrame__.Position
    local Rotation = CFrame__.Rotation
    local P, Y, R = Rotation:ToEulerAnglesXYZ()
    return CFrame.new(Position) * CFrame.Angles(P * Value, Y * Value, R * Value)
end

return nil