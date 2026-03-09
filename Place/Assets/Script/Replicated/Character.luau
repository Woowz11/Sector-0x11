--!strict
--!optimize 2
--!native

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
            _G.Value.Character_Motor_BodyU.Transform = _G.Value.Character_Motor_BodyD.Transform
            _G.Value.Character_Motor_Neck .Transform = _G.Value.Character_Motor_BodyU.Transform

            _G.Value.Character_Motor_ArmRU.Transform = _G.Transform.SimulateChildMotor6D(_G.Value.Character_Motor_ArmRU, _G.Value.Character_Motor_BodyU)

            _G.Value.Character_Motor_ArmRU.Transform = _G.Transform.RotatePYR(_G.Value.Character_Motor_ArmRU.Transform, math.sin(_G.Value.Game_Time / 5) / 10, math.cos(_G.Value.Game_Time / 5 * 1.1) / 10, 0)

            _G.Value.Character_Motor_ArmR .Transform = _G.Transform.SimulateChildMotor6D(_G.Value.Character_Motor_ArmR , _G.Value.Character_Motor_ArmRU)

            _G.Value.Character_Motor_ArmR.Transform = _G.Transform.RotatePYR(_G.Value.Character_Motor_ArmR.Transform, ((math.sin(_G.Value.Game_Time) + 0.5) * 2) / 20, math.cos(_G.Value.Game_Time * 1.1) / 10, 0)

            _G.Value.Character_Motor_ArmRD.Transform = _G.Transform.SimulateChildMotor6D(_G.Value.Character_Motor_ArmRD, _G.Value.Character_Motor_ArmR )

            _G.Value.Character_Motor_ArmLU.Transform = _G.Transform.SimulateChildMotor6D(_G.Value.Character_Motor_ArmLU, _G.Value.Character_Motor_BodyU)

            _G.Value.Character_Motor_ArmLU.Transform = _G.Transform.RotatePYR(_G.Value.Character_Motor_ArmLU.Transform, math.sin(_G.Value.Game_Time * 1.1) / 10, math.cos(_G.Value.Game_Time) / 10, 0)

            _G.Value.Character_Motor_ArmL .Transform = _G.Transform.SimulateChildMotor6D(_G.Value.Character_Motor_ArmL , _G.Value.Character_Motor_ArmLU)

            _G.Value.Character_Motor_ArmL.Transform = _G.Transform.RotatePYR(_G.Value.Character_Motor_ArmL.Transform, ((math.sin(_G.Value.Game_Time / 5 * 1.1) + 0.5) * 2) / 20, math.cos(_G.Value.Game_Time / 5) / 10, 0)

            _G.Value.Character_Motor_ArmLD.Transform = _G.Transform.SimulateChildMotor6D(_G.Value.Character_Motor_ArmLD, _G.Value.Character_Motor_ArmL )

            _G.Value.Character_Motor_LegRU.Transform = _G.Transform.SimulateChildMotor6D(_G.Value.Character_Motor_LegRU, _G.Value.Character_Motor_BodyD)
            _G.Value.Character_Motor_LegR .Transform = _G.Transform.SimulateChildMotor6D(_G.Value.Character_Motor_LegR , _G.Value.Character_Motor_LegRU)
            _G.Value.Character_Motor_LegRD.Transform = _G.Transform.SimulateChildMotor6D(_G.Value.Character_Motor_LegRD, _G.Value.Character_Motor_LegR )

            _G.Value.Character_Motor_LegLU.Transform = _G.Transform.SimulateChildMotor6D(_G.Value.Character_Motor_LegLU, _G.Value.Character_Motor_BodyD)
            _G.Value.Character_Motor_LegL .Transform = _G.Transform.SimulateChildMotor6D(_G.Value.Character_Motor_LegL , _G.Value.Character_Motor_LegLU)
            _G.Value.Character_Motor_LegLD.Transform = _G.Transform.SimulateChildMotor6D(_G.Value.Character_Motor_LegLD, _G.Value.Character_Motor_LegL )

        --#endregion

        _G.Value.Character_Motor_Head.Transform = HeadRotation * _G.Transform.RotationPYR(_G.Value.Character_Rotation_Head, 0, 0)
    end
}

return nil