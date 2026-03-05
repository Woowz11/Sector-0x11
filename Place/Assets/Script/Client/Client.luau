--!strict
--!optimize 2
--!native

_G.Client = {

    -- Запускает клиент
    Launch = function()
        _G.Value.Client_Player = _G.Value.Service_Players.LocalPlayer
        _G.Value.Client_Camera = workspace.CurrentCamera

        _G.Events.ConnectEvents()

        _G.Interface.Launch()

        _G.Logger.Info("Клиент запущен!")

        _G.Net.Connect_StC(_G.Enum.PacketID_StC.CharacterCreated, _G.Client.CharacterCreated)

        _G.Net.Send_CtS(_G.Enum.PacketID_CtS.ClientReady)
    end,

    -- Вызывается при остановке
    Stopping = function()
        _G.Logger.Info("Клиент вышел!")

        _G.Value.Client_Player = nil
    end,

    -- Персонаж создался на сервере
    CharacterCreated = function(Character : Model)
        _G.Value.Client_Character = Character
        
        _G.Value.Client_Camera.CameraSubject = _G.Value.Client_Character:FindFirstChild("Head")
        _G.Value.Client_Camera.CameraType = Enum.CameraType.Custom

       _G.Client.Update_AliveFlags()
    end,

    -- Обновляет части тела
    Update_CharacterPartsFlags = function()
        local Get = function(Name : string) : BasePart
            local Part = _G.Value.Client_Character:FindFirstChild(Name)
            if Part == nil then _G.Logger.Error("Не найдена часть тела [\"" .. Name .. "\"]!") end
            return Part
        end

        _G.Value.Client_Head  = Get("Head"   )
        _G.Value.Client_Neck  = Get("Neck"   )
        _G.Value.Client_BodyU = Get("Body U" )
        _G.Value.Client_BodyD = Get("Body D" )
        _G.Value.Client_ArmRU = Get("Arm R U")
        _G.Value.Client_ArmR  = Get("Arm R"  )
        _G.Value.Client_ArmRD = Get("Arm R D")
        _G.Value.Client_ArmLU = Get("Arm L U")
        _G.Value.Client_ArmL  = Get("Arm L"  )
        _G.Value.Client_ArmLD = Get("Arm L D")
        _G.Value.Client_LegRU = Get("Leg R U")
        _G.Value.Client_LegR  = Get("Leg R"  )
        _G.Value.Client_LegRD = Get("Leg R D")
        _G.Value.Client_LegLU = Get("Leg L U")
        _G.Value.Client_LegL  = Get("Leg L"  )
        _G.Value.Client_LegLD = Get("Leg L D")

        _G.Value.Client_ColD  = Get("Collider D")
        _G.Value.Client_Col   = Get("Collider"  )

        local GetMotor = function(Name : string) : Motor6D
            local Part = _G.Value.Client_ColD:FindFirstChild(Name)
            if Part == nil then _G.Logger.Error("Не найдена часть соеденения с телом [\"" .. Name .. "\"]!") end
            return Part
        end

        _G.Value.Client_Motor_Head  = GetMotor("Motor Head"   )
        _G.Value.Client_Motor_Neck  = GetMotor("Motor Neck"   )
        _G.Value.Client_Motor_BodyU = GetMotor("Motor Body U" )
        _G.Value.Client_Motor_BodyD = GetMotor("Motor Body D" )
        _G.Value.Client_Motor_ArmRU = GetMotor("Motor Arm R U")
        _G.Value.Client_Motor_ArmR  = GetMotor("Motor Arm R"  )
        _G.Value.Client_Motor_ArmRD = GetMotor("Motor Arm R D")
        _G.Value.Client_Motor_ArmLU = GetMotor("Motor Arm L U")
        _G.Value.Client_Motor_ArmL  = GetMotor("Motor Arm L"  )
        _G.Value.Client_Motor_ArmLD = GetMotor("Motor Arm L D")
        _G.Value.Client_Motor_LegRU = GetMotor("Motor Leg R U")
        _G.Value.Client_Motor_LegR  = GetMotor("Motor Leg R"  )
        _G.Value.Client_Motor_LegRD = GetMotor("Motor Leg R D")
        _G.Value.Client_Motor_LegLU = GetMotor("Motor Leg L U")
        _G.Value.Client_Motor_LegL  = GetMotor("Motor Leg L"  )
        _G.Value.Client_Motor_LegLD = GetMotor("Motor Leg L D")
        _G.Value.Client_Motor_Col   = GetMotor("Motor Collider"  )
    end,

    -- Обновляет информацию "игрок живой?"
    Update_AliveFlags = function()
        _G.Value.Client_HasCharacter = _G.Value.Client_Character ~= nil
        _G.Value.Client_Alive = _G.Client.HasCharacter
        _G.Value.Client_Dead  = not _G.Client.Alive
    end

}

return nil