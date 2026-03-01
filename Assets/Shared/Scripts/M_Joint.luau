-- Работа с крепежами

_G.Joint = {}

-- Выдаёт информацию мотора
_G.Joint.MotorInfo = function(Motor : Motor6D) : table
    if Motor == nil then return {
        Vector3.zero,
        Vector3.zero
    } end
    
    local Transform = Motor.Transform
    local P, Y, R = Transform:ToEulerAnglesXYZ()
    return {
        Transform.Position,
        Vector3.new(P, Y, R)
    }
end

-- Применяет информацию об моторе
_G.Joint.MotorInfo_Set = function(Motor : Motor6D, MotorInfo : table, Lerp : boolean, DeltaLerp : number)
    local Position = MotorInfo[1]
    local Rotation = MotorInfo[2]

    local NewTransform = CFrame.new(Position) * CFrame.Angles(Rotation.X, Rotation.Y, Rotation.Z)

    if Lerp then
        Motor.Transform = Motor.Transform:Lerp(NewTransform, DeltaLerp)
    else
        Motor.Transform = NewTransform
    end
end

return nil