_G.Animation = {}

-- Анимирует персонажа
_G.Animation.Animate = function(DT : number)
    --[[

    _G.Animation.Animation_LifeTimer += DT

    if _G.Movement.Moving then
        _G.Animation.Animation_WalkTimer += DT * _G.Movement.SpeedFinal * 0.5
    else
        _G.Animation.Animation_WalkTimer = 0
    end

    local WalkBack = _G.Movement.MovingDirection.Y < 0 and -1 or 1

    local Yaw = 0
    local WalkFront = _G.Movement.MovingDirection.Y ~= 0 and 30 or 60
    if _G.Movement.MovingDirection.X < 0 then
        Yaw = math.rad( WalkFront * WalkBack)
    elseif _G.Movement.MovingDirection.X > 0 then
        Yaw = math.rad(-WalkFront * WalkBack)
    end

    local Rotated = CFrame.Angles(0, Yaw, 0)

    local Step = math.sin(_G.Animation.Animation_WalkTimer) * WalkBack

    local Idle = math.sin(_G.Animation.Animation_LifeTimer * 0.5) * 0.05

    local LerpSpeed = _G.Game.DeltaLerp(DT)

    _G.Player.Motor_LegLU.Transform = _G.Player.Motor_LegLU.Transform:Lerp(Rotated * CFrame.Angles(Step, 0, 0), LerpSpeed)
    _G.Player.Motor_LegRU.Transform = _G.Player.Motor_LegRU.Transform:Lerp(Rotated * CFrame.Angles(-Step, 0, 0), LerpSpeed)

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

ApplyMotorChainLocalSpace(_G.Player.Motor_LegL, {
    _G.Player.Motor_LegLU
})

ApplyMotorChainLocalSpace(_G.Player.Motor_LegR, {
    _G.Player.Motor_LegRU
})

ApplyMotorChainLocalSpace(_G.Player.Motor_LegLD, {
    _G.Player.Motor_LegLU,
    _G.Player.Motor_LegL
})

ApplyMotorChainLocalSpace(_G.Player.Motor_LegRD, {
    _G.Player.Motor_LegRU,
    _G.Player.Motor_LegR
})

    _G.Player.Motor_ArmLU.Transform = _G.Player.Motor_ArmLU.Transform:Lerp(Rotated * CFrame.Angles( Idle + -Step, 0, -Idle), LerpSpeed)
    _G.Player.Motor_ArmRU.Transform = _G.Player.Motor_ArmRU.Transform:Lerp(Rotated * CFrame.Angles(-Idle +  Step, 0,  Idle), LerpSpeed)

    _G.Player.Motor_BodyU.Transform = _G.Player.Motor_BodyU.Transform:Lerp(_G.Transform.AngleMultiply(Rotated, 0.25), LerpSpeed)

    local ForceInstant = false
    local Limit = math.rad(45)
    if _G.Movement.Moving then
        _G.Movement.BodyYaw = _G.Movement.CharacterYaw
    end

    local YawDifference = _G.Movement.CharacterYaw - _G.Movement.BodyYaw

    if math.abs(YawDifference) > Limit then
        local Excess = YawDifference - (Limit * math.sign(YawDifference))

        _G.Movement.BodyYaw += Excess
        ForceInstant = true
    end

    if ForceInstant then
        _G.Animation.Animation_BodyRotation = CFrame.Angles(0, _G.Movement.BodyYaw, 0)
    else
        _G.Animation.Animation_BodyRotation = _G.Animation.Animation_BodyRotation:Lerp(CFrame.Angles(0, _G.Movement.BodyYaw, 0), LerpSpeed)
    end]]
end

-- Таймер ходьбы
_G.Animation.Animation_WalkTimer = 0

-- Таймер жизни
_G.Animation.Animation_LifeTimer = 0

-- Поворот тела
_G.Animation.Animation_BodyRotation = CFrame.Angles(0, 0, 0)

return nil