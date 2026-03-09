--!strict
--!optimize 2
--!native

local Animation_Walk_Time = 0
local Animation_Arm_Right = CFrame.new()
local Animation_Arm_Left  = CFrame.new()
local Animation_Leg_Right = CFrame.new()
local Animation_Leg_Left  = CFrame.new()

_G.Character = {

    -- Создаёт персонажа гуманоида
    CreateCharacter_Humanoid = function() : Instance
        local Character = _G.Instance.Clone(_G.Value.Resource_Character, workspace)
        return Character
    end,

    -- Создаёт персонажа игрока
    CreateCharacter_Player = function(Player : Player) : Instance
        local Character = _G.Character.CreateCharacter_Humanoid()
        Character.Name = Player.Name
        return Character
    end,

    -- ===========================================================================
    -- Персонаж игрока

    -- Обновляет части персонажа игрока
    CharacterUpdateParts_Player = function()
        local Get = function(Name : string) : BasePart return _G.Instance.Get(_G.Value.Character_Character, Name) end

        _G.Value.Character_Head  = Get("Head"   )
        _G.Value.Character_Neck  = Get("Neck"   )
        _G.Value.Character_BodyU = Get("Body U" )
        _G.Value.Character_BodyD = Get("Body D" )
        _G.Value.Character_ArmRU = Get("Arm R U")
        _G.Value.Character_ArmR  = Get("Arm R"  )
        _G.Value.Character_ArmRD = Get("Arm R D")
        _G.Value.Character_ArmLU = Get("Arm L U")
        _G.Value.Character_ArmL  = Get("Arm L"  )
        _G.Value.Character_ArmLD = Get("Arm L D")
        _G.Value.Character_LegRU = Get("Leg R U")
        _G.Value.Character_LegR  = Get("Leg R"  )
        _G.Value.Character_LegRD = Get("Leg R D")
        _G.Value.Character_LegLU = Get("Leg L U")
        _G.Value.Character_LegL  = Get("Leg L"  )
        _G.Value.Character_LegLD = Get("Leg L D")

        _G.Value.Character_ColD  = Get("Collider D")
        _G.Value.Character_Col   = Get("Collider"  )

        local GetMotor = function(Name : string) : Motor6D return _G.Instance.Get(_G.Value.Character_ColD, Name) end

        _G.Value.Character_Motor_Head  = GetMotor("Motor Head"    )
        _G.Value.Character_Motor_Neck  = GetMotor("Motor Neck"    )
        _G.Value.Character_Motor_BodyU = GetMotor("Motor Body U"  )
        _G.Value.Character_Motor_BodyD = GetMotor("Motor Body D"  )
        _G.Value.Character_Motor_ArmRU = GetMotor("Motor Arm R U" )
        _G.Value.Character_Motor_ArmR  = GetMotor("Motor Arm R"   )
        _G.Value.Character_Motor_ArmRD = GetMotor("Motor Arm R D" )
        _G.Value.Character_Motor_ArmLU = GetMotor("Motor Arm L U" )
        _G.Value.Character_Motor_ArmL  = GetMotor("Motor Arm L"   )
        _G.Value.Character_Motor_ArmLD = GetMotor("Motor Arm L D" )
        _G.Value.Character_Motor_LegRU = GetMotor("Motor Leg R U" )
        _G.Value.Character_Motor_LegR  = GetMotor("Motor Leg R"   )
        _G.Value.Character_Motor_LegRD = GetMotor("Motor Leg R D" )
        _G.Value.Character_Motor_LegLU = GetMotor("Motor Leg L U" )
        _G.Value.Character_Motor_LegL  = GetMotor("Motor Leg L"   )
        _G.Value.Character_Motor_LegLD = GetMotor("Motor Leg L D" )
        _G.Value.Character_Motor_Col   = GetMotor("Motor Collider")

        _G.Value.Character_Eyes = _G.Instance.Get(_G.Value.Character_Head, "Eyes")

        _G.Value.Character_MoveForce = _G.Instance.Get(_G.Value.Character_ColD, "Move Force")
    end,

    -- Анимирует руку персонажа игрока
    CharacterAnimation_Player_Arm = function(Motor_ArmU : Motor6D, Motor_Arm : Motor6D, Motor_ArmD : Motor6D, Right : boolean, DT : number)
        local AnimationSpeed = 0.01

        local Time = Right and _G.Value.Game_Time or (_G.Value.Game_Time + 10)

        local Time1 = Time * (Right and 1.1 or 1)
        local Time2 = Time * (Right and 1 or 1.1)

        Motor_ArmU.Transform = _G.Transform.SimulateChildMotor6D(Motor_ArmU, _G.Value.Character_Motor_BodyU)

        local MovingRotation = CFrame.Angles(0, 0, 0)
        if _G.Value.Character_ColD.AssemblyLinearVelocity.Magnitude > 2 then
            MovingRotation = CFrame.Angles(math.sin(Animation_Walk_Time * 0.005) * 0.5 * (Right and -1 or 1), 0, 0)
        end

        if Right then
            Animation_Arm_Right = Animation_Arm_Right:Lerp(MovingRotation, DT * 10)
        else
            Animation_Arm_Left = Animation_Arm_Left:Lerp(MovingRotation, DT * 10)
        end

        Motor_ArmU.Transform = _G.Transform.RotatePYR(Motor_ArmU.Transform, math.sin(Time1) * AnimationSpeed, math.cos(Time2) * AnimationSpeed, 0) * (Right and Animation_Arm_Right or Animation_Arm_Left)

        Motor_Arm .Transform = _G.Transform.SimulateChildMotor6D(Motor_Arm, Motor_ArmU)

        Motor_Arm.Transform = _G.Transform.RotatePYR(Motor_Arm.Transform, ((math.sin(Time2) + 0.5) * 2) * AnimationSpeed, math.cos(Time1) * AnimationSpeed, 0)

        Motor_ArmD.Transform = _G.Transform.SimulateChildMotor6D(Motor_ArmD, Motor_Arm )
    end,

    -- Анимирует ногу персонажа игрока
    CharacterAnimation_Player_Leg = function(Motor_LegU : Motor6D, Motor_Leg : Motor6D, Motor_LegD : Motor6D, Right : boolean, DT : number)
        Motor_LegU.Transform = _G.Transform.SimulateChildMotor6D(Motor_LegU, _G.Value.Character_Motor_BodyD)

        local MovingRotation = CFrame.Angles(0, 0, 0)
        if _G.Value.Character_ColD.AssemblyLinearVelocity.Magnitude > 2 then
            MovingRotation = CFrame.Angles(math.sin(Animation_Walk_Time * 0.005) * 1.25 * (Right and 1 or -1), 0, 0)
        end

        if Right then
            Animation_Leg_Right = Animation_Leg_Right:Lerp(MovingRotation, DT * 10)
        else
            Animation_Leg_Left = Animation_Leg_Left:Lerp(MovingRotation, DT * 10)
        end
        Motor_LegU.Transform *= Right and Animation_Leg_Right or Animation_Leg_Left

        Motor_Leg .Transform = _G.Transform.SimulateChildMotor6D(Motor_Leg , Motor_LegU )
        Motor_LegD.Transform = _G.Transform.SimulateChildMotor6D(Motor_LegD, Motor_Leg  )
    end,

    -- Анимирует персонажа игрока
    CharacterAnimation_Player = function(DT : number)
        _G.Value.Character_ColD.AssemblyAngularVelocity = Vector3.zero
        _G.Value.Character_ColD.CFrame = _G.Transform.SetRotationPYR(_G.Value.Character_ColD.CFrame, 0, 0, 0)

        local HeadRotation = _G.Transform.RotationPYR(0, _G.Value.Character_Rotation, 0)

        --#region Вращение тела

            local _, HeadYaw, _ = HeadRotation:ToEulerAnglesYXZ()
            local _, BodyYaw, _ = _G.Value.Character_Motor_BodyD.Transform:ToEulerAnglesYXZ()
            local YawDifference = HeadYaw - BodyYaw
            while YawDifference > math.pi  do YawDifference -= 2 * math.pi end
            while YawDifference < -math.pi do YawDifference += 2 * math.pi end

            local Limit = math.rad(45)
            local YawStep = 0
            if YawDifference > Limit then
                YawStep = YawDifference - Limit
            elseif YawDifference < -Limit then
                YawStep = YawDifference + Limit
            end

            _G.Value.Character_Motor_BodyD.Transform = _G.Transform.RotatePYR(_G.Value.Character_Motor_BodyD.Transform, 0, YawStep, 0)

            if _G.Value.Client_Moving then
                _G.Value.Character_Motor_BodyD.Transform = _G.Value.Character_Motor_BodyD.Transform:Lerp(_G.Transform.SetRotationPYR(_G.Value.Character_Motor_BodyD.Transform, 0, _G.Value.Character_Rotation, 0), DT * 10)
            end

            _G.Value.Character_Motor_BodyU.Transform = _G.Value.Character_Motor_BodyD.Transform
            _G.Value.Character_Motor_Neck .Transform = _G.Value.Character_Motor_BodyU.Transform

            if _G.Value.Client_Raycast_Ground ~= nil then
                Animation_Walk_Time += _G.Value.Character_ColD.AssemblyLinearVelocity.Magnitude
            end

            _G.Character.CharacterAnimation_Player_Arm(_G.Value.Character_Motor_ArmRU, _G.Value.Character_Motor_ArmR, _G.Value.Character_Motor_ArmRD, true , DT)
            _G.Character.CharacterAnimation_Player_Arm(_G.Value.Character_Motor_ArmLU, _G.Value.Character_Motor_ArmL, _G.Value.Character_Motor_ArmLD, false, DT)

            _G.Character.CharacterAnimation_Player_Leg(_G.Value.Character_Motor_LegRU, _G.Value.Character_Motor_LegR, _G.Value.Character_Motor_LegRD, true , DT)
            _G.Character.CharacterAnimation_Player_Leg(_G.Value.Character_Motor_LegLU, _G.Value.Character_Motor_LegL, _G.Value.Character_Motor_LegLD, false, DT)

        --#endregion

        _G.Value.Character_Motor_Head.Transform = HeadRotation * _G.Transform.RotationPYR(_G.Value.Character_Rotation_Head, 0, 0)
    end
}

return nil