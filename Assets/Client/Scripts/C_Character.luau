-- Работа с персонажем

_G.Character = {}

-- Персонаж загружен?
_G.Character.Loaded = false

-- Персонаж
_G.Character.Character = nil

-- Части тела
_G.Character.Head  = nil
_G.Character.BodyU = nil
_G.Character.BodyD = nil
_G.Character.ArmRU = nil
_G.Character.ArmR  = nil
_G.Character.ArmRD = nil
_G.Character.ArmLU = nil
_G.Character.ArmL  = nil
_G.Character.ArmLD = nil
_G.Character.LegRU = nil
_G.Character.LegR  = nil
_G.Character.LegRD = nil
_G.Character.LegLU = nil
_G.Character.LegL  = nil
_G.Character.LegLD = nil

-- Коллайдер
_G.Character.Collider = nil

-- Соеденения
_G.Character.Motor_BodyU    = nil
_G.Character.Motor_LegLU    = nil
_G.Character.Motor_LegRU    = nil
_G.Character.Motor_Collider = nil
_G.Character.Motor_ArmLU    = nil
_G.Character.Motor_ArmRU    = nil
_G.Character.Motor_Head     = nil
_G.Character.Motor_ArmLD    = nil
_G.Character.Motor_ArmL     = nil
_G.Character.Motor_ArmRD    = nil
_G.Character.Motor_ArmR     = nil
_G.Character.Motor_LegLD    = nil
_G.Character.Motor_LegL     = nil
_G.Character.Motor_LegRD    = nil
_G.Character.Motor_LegR     = nil

-- Применяет персонажа
_G.Character.ApplyCharacter = function()
    _G.Character.Character = _G.Client.Player.Character

    _G.Character.Collider = _G.Character.Character:WaitForChild("Collider")

    _G.Character.Head  = _G.Character.Character:WaitForChild("Head"   )
    _G.Character.BodyU = _G.Character.Character:WaitForChild("Body U" )
    _G.Character.BodyD = _G.Character.Character:WaitForChild("Body D" )
    _G.Character.ArmRU = _G.Character.Character:WaitForChild("Arm R U")
    _G.Character.ArmR  = _G.Character.Character:WaitForChild("Arm R"  )
    _G.Character.ArmRD = _G.Character.Character:WaitForChild("Arm R D")
    _G.Character.ArmLU = _G.Character.Character:WaitForChild("Arm L U")
    _G.Character.ArmL  = _G.Character.Character:WaitForChild("Arm L"  )
    _G.Character.ArmLD = _G.Character.Character:WaitForChild("Arm L D")
    _G.Character.LegRU = _G.Character.Character:WaitForChild("Leg R U")
    _G.Character.LegR  = _G.Character.Character:WaitForChild("Leg R"  )
    _G.Character.LegRD = _G.Character.Character:WaitForChild("Leg R D")
    _G.Character.LegLU = _G.Character.Character:WaitForChild("Leg L U")
    _G.Character.LegL  = _G.Character.Character:WaitForChild("Leg L"  )
    _G.Character.LegLD = _G.Character.Character:WaitForChild("Leg L D")

    _G.Character.Motor_BodyU    = _G.Character.BodyD:WaitForChild("Motor Body U"  )
    _G.Character.Motor_LegLU    = _G.Character.BodyD:WaitForChild("Motor Leg L U" )
    _G.Character.Motor_LegRU    = _G.Character.BodyD:WaitForChild("Motor Leg R U" )
    _G.Character.Motor_Collider = _G.Character.BodyD:WaitForChild("Motor Collider")
    _G.Character.Motor_ArmLU    = _G.Character.BodyU:WaitForChild("Motor Arm L U" )
    _G.Character.Motor_ArmRU    = _G.Character.BodyU:WaitForChild("Motor Arm R U" )
    _G.Character.Motor_Head     = _G.Character.BodyU:WaitForChild("Motor Head"    )
    _G.Character.Motor_ArmLD    = _G.Character.ArmL :WaitForChild("Motor Arm L D" )
    _G.Character.Motor_ArmL     = _G.Character.ArmLU:WaitForChild("Motor Arm L"   )
    _G.Character.Motor_ArmRD    = _G.Character.ArmR :WaitForChild("Motor Arm R D" )
    _G.Character.Motor_ArmR     = _G.Character.ArmRU:WaitForChild("Motor Arm R"   )
    _G.Character.Motor_LegLD    = _G.Character.LegL :WaitForChild("Motor Leg L D" )
    _G.Character.Motor_LegL     = _G.Character.LegLU:WaitForChild("Motor Leg L"   )
    _G.Character.Motor_LegRD    = _G.Character.LegR :WaitForChild("Motor Leg R D" )
    _G.Character.Motor_LegR     = _G.Character.LegRU:WaitForChild("Motor Leg R"   )

    _G.Client.CreateCamera()

    _G.Character.Loaded = true
end

-- Выдаёт информацию мотора
_G.Character.MotorInfo = function(Motor : Motor6D) : table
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
_G.Character.MotorInfo_Set = function(Motor : Motor6D, MotorInfo : table)
    local Position = MotorInfo[1]
    local Rotation = MotorInfo[2]

    Motor.Transform = CFrame.new(Position) * CFrame.Angles(Rotation.X, Rotation.Y, Rotation.Z)
end

-- Обновляет других персонажей, не игрока
_G.Character.UpdateOtherCharacter = function(Character, Motors)
    local BodyU = Character:FindFirstChild("Body U")
    local Motor_Head = BodyU:FindFirstChild("Motor Head")

    _G.Character.MotorInfo_Set(Motor_Head, Motors[1])
end

return nil