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

    _G.Character.Collider  = _G.Character.Character:WaitForChild("Collider"  )
    _G.Character.ColliderD = _G.Character.Character:WaitForChild("Collider D")

    _G.Character.Head  = _G.Character.Character:WaitForChild("Head"   )
    _G.Character.Neck  = _G.Character.Character:WaitForChild("Neck"   )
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

    _G.Character.Attachment_Eyes = _G.Character.Head:WaitForChild("Eyes")

    _G.Character.Motor_BodyU    = _G.Character.BodyD    :WaitForChild("Motor Body U"  )
    _G.Character.Motor_LegLU    = _G.Character.BodyD    :WaitForChild("Motor Leg L U" )
    _G.Character.Motor_LegRU    = _G.Character.BodyD    :WaitForChild("Motor Leg R U" )
    _G.Character.Motor_Collider = _G.Character.ColliderD:WaitForChild("Motor Collider")
    _G.Character.Motor_BodyD    = _G.Character.ColliderD:WaitForChild("Motor Body D"  )
    _G.Character.Motor_ArmLU    = _G.Character.BodyU    :WaitForChild("Motor Arm L U" )
    _G.Character.Motor_ArmRU    = _G.Character.BodyU    :WaitForChild("Motor Arm R U" )
    _G.Character.Motor_Neck     = _G.Character.BodyU    :WaitForChild("Motor Neck"    )
    _G.Character.Motor_Head     = _G.Character.Neck     :WaitForChild("Motor Head"    )
    _G.Character.Motor_ArmLD    = _G.Character.ArmL     :WaitForChild("Motor Arm L D" )
    _G.Character.Motor_ArmL     = _G.Character.ArmLU    :WaitForChild("Motor Arm L"   )
    _G.Character.Motor_ArmRD    = _G.Character.ArmR     :WaitForChild("Motor Arm R D" )
    _G.Character.Motor_ArmR     = _G.Character.ArmRU    :WaitForChild("Motor Arm R"   )
    _G.Character.Motor_LegLD    = _G.Character.LegL     :WaitForChild("Motor Leg L D" )
    _G.Character.Motor_LegL     = _G.Character.LegLU    :WaitForChild("Motor Leg L"   )
    _G.Character.Motor_LegRD    = _G.Character.LegR     :WaitForChild("Motor Leg R D" )
    _G.Character.Motor_LegR     = _G.Character.LegRU    :WaitForChild("Motor Leg R"   )

    _G.Character.MoveForce = _G.Character.ColliderD:WaitForChild("Move Force")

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