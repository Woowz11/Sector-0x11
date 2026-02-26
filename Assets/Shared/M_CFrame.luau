-- Для работы с CFrame

_G.CFrame = {}

-- Поворачивает CFrame (поворот в радианах)
_G.CFrame.Rotate = function(CFrame__ : CFrame, Rotate : Vector3, WorldSpace : boolean?) : CFrame
    if WorldSpace == nil then WorldSpace = false end

    if WorldSpace then
        return CFrame.Angles(Rotate.X, Rotate.Y, Rotate.Z) * CFrame.new(CFrame__.Position)
    else
        return CFrame__ * CFrame.Angles(Rotate.X, Rotate.Y, Rotate.Z)
    end
end

return nil