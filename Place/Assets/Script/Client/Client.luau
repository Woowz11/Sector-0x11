--!strict
--!optimize 2
--!native

_G.Client = {

    -- Запускает клиент
    Launch = function()
        _G.Value.Client_Player = _G.Value.Service_Players.LocalPlayer
        _G.Value.Client_Camera = workspace.CurrentCamera
        _G.Value.Input_Mouse   = _G.Value.Client_Player:GetMouse()

        _G.Client.RemoveDefault()

        _G.Events.ConnectEvents()

        _G.Interface.Launch()

        _G.Logger.Info("Клиент запущен!")

        _G.Net.Connect_StC(_G.Enum.PacketID_StC.CharacterCreated, _G.Client.CharacterCreated)

        _G.Net.Send_CtS(_G.Enum.PacketID_CtS.ClientReady)
    end,

    -- Удаляет некоторое дефолтное
    RemoveDefault = function()
        local PlayerScripts = _G.Instance.Get(_G.Value.Client_Player, "PlayerScripts")

        _G.Instance.Destroy(PlayerScripts:FindFirstChild("RbxCharacterSounds"))
    end,

    -- Вызывается при остановке
    Stopping = function()
        _G.Logger.Info("Клиент вышел!")

        _G.Value.Client_Player = nil
    end,

    -- Персонаж создался на сервере
    CharacterCreated = function(Character : Model)
        _G.Value.Character_Character = Character

        _G.Render.Setup_Camera()

        _G.Client.Update_CharacterPartsFlags()
        _G.Client.Update_AliveFlags()
    end,

    -- Обновляет части тела
    Update_CharacterPartsFlags = function()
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

    -- Обновляет информацию "игрок живой?"
    Update_AliveFlags = function()
        _G.Value.Client_HasCharacter = _G.Value.Character_Character ~= nil
        _G.Value.Client_Alive = _G.Value.Client_HasCharacter
        _G.Value.Client_Dead  = not _G.Value.Client_Alive
    end,

    -- Обновляет каждый тик
    Update = function(DT : number)

        if _G.Value.Client_Dead then return end
        _G.Client.Heartbeat(DT)
    end,

    -- Обновляет каждый тик, пока игрок жив
    Heartbeat = function(DT : number)
        
    end,

    -- Обновляет каждый кадр
    Update_Render = function(DT : number)
        _G.Input.MouseUpdate()
        _G.Interface.Update()

        if _G.Value.Client_Dead then return end
        _G.Client.Heartbeat_Render(DT)
    end,

    -- Обновляет каждый кадр, пока игрок жив
    Heartbeat_Render = function(DT : number)
        _G.Moving.Update(DT)
    end

}

return nil