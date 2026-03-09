--!strict
--!optimize 2
--!native

_G.Moving = {

    -- Обновляет движения
    Update = function(DT : number)
        _G.Moving.Raycasts()

        local W = _G.Input.KeyPressed(Enum.KeyCode.W)
        local S = _G.Input.KeyPressed(Enum.KeyCode.S)
        local D = _G.Input.KeyPressed(Enum.KeyCode.D)
        local A = _G.Input.KeyPressed(Enum.KeyCode.A)

        _G.Value.Client_MovingAxis = Vector2.new(((D and A) and 0 or (D and 1 or (A and -1 or 0))), ((W and S) and 0 or (W and -1 or (S and 1 or 0))))
        
        _G.Value.Client_MovingAxisRotated = _G.Transform.RotationPYR(0, _G.Value.Character_Rotation, 0):VectorToWorldSpace(Vector3.new(_G.Value.Client_MovingAxis.X, 0, _G.Value.Client_MovingAxis.Y))

        _G.Value.Client_MovingSpeed = _G.Input.KeyPressed(Enum.KeyCode.LeftShift) and 30 or 10

        _G.Value.Client_MovingDirection = _G.Value.Client_MovingAxisRotated * _G.Value.Client_MovingSpeed

        --_G.Value.Character_MoveForce.VectorVelocity = _G.Value.Character_ColD.AssemblyLinearVelocity + _G.Value.Client_MovingDirection

        
    end,

    -- Создаёт лучи
    Raycasts = function()
        -- Детект пола
        _G.Value.Client_Raycast_Ground = _G.Physic.SpherecastSingle((_G.Transform.OffsetLocal(_G.Value.Character_ColD.CFrame, 0, 0.1, 0)).Position, Vector3.new(0, -0.2, 0), _G.Value.Character_ColD.Size.X, _G.Physic.IgnoreParams({_G.Value.Character_Character}))
        _G.Logger.Info(_G.Value.Client_Raycast_Ground)
    end,

    -- Двигать голову и тело с помощью мыши
    Mouse = function(Delta : Vector2)
        if not _G.Value.Interface_CursorLock then return end

        _G.Value.Character_Rotation_Head -= Delta.Y * _G.Value.Client_Sensitivity
        _G.Value.Character_Rotation_Head = math.clamp(_G.Value.Character_Rotation_Head, -_G.Value.Character_Rotation_Head_Limit, _G.Value.Character_Rotation_Head_Limit)

        _G.Value.Character_Rotation -= Delta.X * _G.Value.Client_Sensitivity
    end

}

return nil