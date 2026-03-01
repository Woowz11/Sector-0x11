-- Работа с персонажем

_G.Character = {}

-- Персонаж загружен?
_G.Character.Loaded = false

-- Персонаж
_G.Character.Character = nil

-- Части тела
_G.Character.Head  = nil
_G.Character.Neck  = nil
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

-- Точки
_G.Character.Attachment_Eyes = nil

-- Коллайдер
_G.Character.Collider  = nil
_G.Character.ColliderD = nil

-- Соеденения
_G.Character.Motor_BodyD    = nil
_G.Character.Motor_BodyU    = nil
_G.Character.Motor_LegLU    = nil
_G.Character.Motor_LegRU    = nil
_G.Character.Motor_Collider = nil
_G.Character.Motor_ArmLU    = nil
_G.Character.Motor_ArmRU    = nil
_G.Character.Motor_Head     = nil
_G.Character.Motor_Neck     = nil
_G.Character.Motor_ArmLD    = nil
_G.Character.Motor_ArmL     = nil
_G.Character.Motor_ArmRD    = nil
_G.Character.Motor_ArmR     = nil
_G.Character.Motor_LegLD    = nil
_G.Character.Motor_LegL     = nil
_G.Character.Motor_LegRD    = nil
_G.Character.Motor_LegR     = nil

-- Вектор движения
_G.Character.MoveForce = nil

-- Применяет персонажа
_G.Character.ApplyCharacter = function()
    _G.Character.Character = _G.Client.Player.Character

    _G.Character.ColliderD = _G.Game.Get(_G.Character.Character, "Collider D")
    _G.Character.Collider  = _G.Game.Get(_G.Character.Character, "Collider"  )

    _G.Character.Head  = _G.Game.Get(_G.Character.Character, "Head"   )
    _G.Character.Neck  = _G.Game.Get(_G.Character.Character, "Neck"   )
    _G.Character.BodyU = _G.Game.Get(_G.Character.Character, "Body U" )
    _G.Character.BodyD = _G.Game.Get(_G.Character.Character, "Body D" )
    _G.Character.ArmRU = _G.Game.Get(_G.Character.Character, "Arm R U")
    _G.Character.ArmR  = _G.Game.Get(_G.Character.Character, "Arm R"  )
    _G.Character.ArmRD = _G.Game.Get(_G.Character.Character, "Arm R D")
    _G.Character.ArmLU = _G.Game.Get(_G.Character.Character, "Arm L U")
    _G.Character.ArmL  = _G.Game.Get(_G.Character.Character, "Arm L"  )
    _G.Character.ArmLD = _G.Game.Get(_G.Character.Character, "Arm L D")
    _G.Character.LegRU = _G.Game.Get(_G.Character.Character, "Leg R U")
    _G.Character.LegR  = _G.Game.Get(_G.Character.Character, "Leg R"  )
    _G.Character.LegRD = _G.Game.Get(_G.Character.Character, "Leg R D")
    _G.Character.LegLU = _G.Game.Get(_G.Character.Character, "Leg L U")
    _G.Character.LegL  = _G.Game.Get(_G.Character.Character, "Leg L"  )
    _G.Character.LegLD = _G.Game.Get(_G.Character.Character, "Leg L D")

    _G.Character.Attachment_Eyes = _G.Game.Get(_G.Character.Head, "Eyes")

    _G.Character.Motor_BodyU    = _G.Game.Get(_G.Character.ColliderD, "Motor Body U"  )
    _G.Character.Motor_LegLU    = _G.Game.Get(_G.Character.ColliderD, "Motor Leg L U" )
    _G.Character.Motor_LegRU    = _G.Game.Get(_G.Character.ColliderD, "Motor Leg R U" )
    _G.Character.Motor_Collider = _G.Game.Get(_G.Character.ColliderD, "Motor Collider")
    _G.Character.Motor_BodyD    = _G.Game.Get(_G.Character.ColliderD, "Motor Body D"  )
    _G.Character.Motor_ArmLU    = _G.Game.Get(_G.Character.ColliderD, "Motor Arm L U" )
    _G.Character.Motor_ArmRU    = _G.Game.Get(_G.Character.ColliderD, "Motor Arm R U" )
    _G.Character.Motor_Neck     = _G.Game.Get(_G.Character.ColliderD, "Motor Neck"    )
    _G.Character.Motor_Head     = _G.Game.Get(_G.Character.ColliderD, "Motor Head"    )
    _G.Character.Motor_ArmLD    = _G.Game.Get(_G.Character.ColliderD, "Motor Arm L D" )
    _G.Character.Motor_ArmL     = _G.Game.Get(_G.Character.ColliderD, "Motor Arm L"   )
    _G.Character.Motor_ArmRD    = _G.Game.Get(_G.Character.ColliderD, "Motor Arm R D" )
    _G.Character.Motor_ArmR     = _G.Game.Get(_G.Character.ColliderD, "Motor Arm R"   )
    _G.Character.Motor_LegLD    = _G.Game.Get(_G.Character.ColliderD, "Motor Leg L D" )
    _G.Character.Motor_LegL     = _G.Game.Get(_G.Character.ColliderD, "Motor Leg L"   )
    _G.Character.Motor_LegRD    = _G.Game.Get(_G.Character.ColliderD, "Motor Leg R D" )
    _G.Character.Motor_LegR     = _G.Game.Get(_G.Character.ColliderD, "Motor Leg R"   )

    _G.Character.MoveForce = _G.Game.Get(_G.Character.ColliderD, "Move Force")

    _G.Client.CreateCamera()

    _G.Character.Loaded = true
end

-- Анимирует персонажа
_G.Character.Animate = function(DT : number)
    _G.Character.Animation_LifeTimer += DT

    if _G.Life.Moving then
        _G.Character.Animation_WalkTimer += DT * _G.Life.SpeedFinal * 0.5
    else
        _G.Character.Animation_WalkTimer = 0
    end

    local WalkBack = _G.Life.MovingDirection.Y < 0 and -1 or 1

    local Yaw = 0
    local WalkFront = _G.Life.MovingDirection.Y ~= 0 and 30 or 60
    if _G.Life.MovingDirection.X < 0 then
        Yaw = math.rad( WalkFront * WalkBack)
    elseif _G.Life.MovingDirection.X > 0 then
        Yaw = math.rad(-WalkFront * WalkBack)
    end

    local Rotated = CFrame.Angles(0, Yaw, 0)

    local Step = math.sin(_G.Character.Animation_WalkTimer) * WalkBack

    local Idle = math.sin(_G.Character.Animation_LifeTimer * 0.5) * 0.05

    local LerpSpeed = _G.Game.DeltaLerp(DT)

    _G.Character.Motor_LegLU.Transform = _G.Character.Motor_LegLU.Transform:Lerp(Rotated * CFrame.Angles(Step, 0, 0), LerpSpeed)
    _G.Character.Motor_LegRU.Transform = _G.Character.Motor_LegRU.Transform:Lerp(Rotated * CFrame.Angles(-Step, 0, 0), LerpSpeed)

local function ConvertMotorLocalSpace(FromMotor: Motor6D, ToMotor: Motor6D): CFrame
    -- Bind CFrame
    local FromBind = FromMotor.C0 * FromMotor.C1:Inverse()
    local ToBind = ToMotor.C0 * ToMotor.C1:Inverse()
    
    -- Смещение между From и To
    local OffsetFromTo = ToBind:Inverse() * FromBind
    
    -- Итоговый Transform учитывает Transform ToMotor
    local NewTransform = ToMotor.Transform * (OffsetFromTo * FromMotor.Transform * OffsetFromTo:Inverse())
    
    return NewTransform
end

-- Новая функция цепочки, использующая ConvertMotorLocalSpace
local function ApplyMotorChainLocalSpace(FromMotor: Motor6D, Targets: {Motor6D})
    if not FromMotor then return end

    local CurrentTransform = FromMotor.Transform

    for _, ToMotor in ipairs(Targets) do
        if ToMotor then
            -- используем рабочую формулу
            local NewTransform = ConvertMotorLocalSpace({ Transform = CurrentTransform, C0 = FromMotor.C0, C1 = FromMotor.C1, Part0 = FromMotor.Part0 }, ToMotor)
            CurrentTransform = NewTransform
        end
    end

    -- применяем итог только к FromMotor
    FromMotor.Transform = CurrentTransform
end

ApplyMotorChainLocalSpace(_G.Character.Motor_LegL, {
    _G.Character.Motor_LegLU
})

ApplyMotorChainLocalSpace(_G.Character.Motor_LegR, {
    _G.Character.Motor_LegRU
})

ApplyMotorChainLocalSpace(_G.Character.Motor_LegLD, {
    _G.Character.Motor_LegLU,
    _G.Character.Motor_LegL
})

ApplyMotorChainLocalSpace(_G.Character.Motor_LegRD, {
    _G.Character.Motor_LegRU,
    _G.Character.Motor_LegR
})

    _G.Character.Motor_ArmLU.Transform = _G.Character.Motor_ArmLU.Transform:Lerp(Rotated * CFrame.Angles( Idle + -Step, 0, -Idle), LerpSpeed)
    _G.Character.Motor_ArmRU.Transform = _G.Character.Motor_ArmRU.Transform:Lerp(Rotated * CFrame.Angles(-Idle +  Step, 0,  Idle), LerpSpeed)

    _G.Character.Motor_BodyU.Transform = _G.Character.Motor_BodyU.Transform:Lerp(_G.CFrame.AngleMultiply(Rotated, 0.25), LerpSpeed)

    local ForceInstant = false
    local Limit = math.rad(45)
    if _G.Life.Moving then
        _G.Life.BodyYaw = _G.Life.CharacterYaw
    end

    local YawDifference = _G.Life.CharacterYaw - _G.Life.BodyYaw

    if math.abs(YawDifference) > Limit then
        local Excess = YawDifference - (Limit * math.sign(YawDifference))

        _G.Life.BodyYaw += Excess
        ForceInstant = true
    end

    if ForceInstant then
        _G.Character.Animation_BodyRotation = CFrame.Angles(0, _G.Life.BodyYaw, 0)
    else
        _G.Character.Animation_BodyRotation = _G.Character.Animation_BodyRotation:Lerp(CFrame.Angles(0, _G.Life.BodyYaw, 0), LerpSpeed)
    end
end

-- Таймер ходьбы
_G.Character.Animation_WalkTimer = 0

-- Таймер жизни
_G.Character.Animation_LifeTimer = 0

-- Поворот тела
_G.Character.Animation_BodyRotation = CFrame.Angles(0, 0, 0)

-- Применяет позиции и повороты
_G.Character.ApplyTransform = function()
    local CharacterRotation = CFrame.Angles(0, _G.Life.CharacterYaw, 0)

    _G.Character.ColliderD.CFrame = CFrame.new(_G.Character.ColliderD.Position) * CharacterRotation

    _G.Character.Motor_BodyD.Transform = CharacterRotation:Inverse() * _G.Character.Animation_BodyRotation

    _G.Character.Motor_Head.Transform = _G.Character.Motor_BodyD.Transform.Rotation:Inverse() * _G.Character.Motor_BodyU.Transform.Rotation:Inverse() * _G.Character.Motor_Neck.Transform.Rotation:Inverse() * CFrame.Angles(_G.Life.HeadPitch, 0, 0)
end

return nil