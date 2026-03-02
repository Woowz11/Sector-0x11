_G.Player = {}

-- Обновляет игрока
_G.Player.Update = function(DT : number)
    if not _G.Life.CanUpdate() then return end

    _G.Life.Update(DT)

    _G.Movement.Move()
    _G.Animation.Animate(DT)
    _G.Player.ApplyTransform()
    _G.Player.UpdateCamera()
end

-- Создаёт камеру
_G.Player.CreateCamera = function()
    _G.Client.Camera.CameraType = Enum.CameraType.Scriptable
    _G.Client.Camera.CameraSubject = nil
    _G.Client.Camera.FieldOfView = 90
end

-- Обновляет камеру
_G.Player.UpdateCamera = function()
    _G.Client.Camera.CFrame = _G.TEST.TEST and _G.Player.Attachment_Eyes.WorldCFrame * CFrame.new(0, 0, 5) or _G.Player.Attachment_Eyes.WorldCFrame
end

-- Персонаж загружен?
_G.Player.Loaded = false

-- Персонаж
_G.Player.Character = nil

-- Части тела
_G.Player.Head  = nil
_G.Player.Neck  = nil
_G.Player.BodyU = nil
_G.Player.BodyD = nil
_G.Player.ArmRU = nil
_G.Player.ArmR  = nil
_G.Player.ArmRD = nil
_G.Player.ArmLU = nil
_G.Player.ArmL  = nil
_G.Player.ArmLD = nil
_G.Player.LegRU = nil
_G.Player.LegR  = nil
_G.Player.LegRD = nil
_G.Player.LegLU = nil
_G.Player.LegL  = nil
_G.Player.LegLD = nil

-- Точки
_G.Player.Attachment_Eyes = nil

-- Коллайдер
_G.Player.Collider  = nil
_G.Player.ColliderD = nil

-- Соеденения
_G.Player.Motor_BodyD    = nil
_G.Player.Motor_BodyU    = nil
_G.Player.Motor_LegLU    = nil
_G.Player.Motor_LegRU    = nil
_G.Player.Motor_Collider = nil
_G.Player.Motor_ArmLU    = nil
_G.Player.Motor_ArmRU    = nil
_G.Player.Motor_Head     = nil
_G.Player.Motor_Neck     = nil
_G.Player.Motor_ArmLD    = nil
_G.Player.Motor_ArmL     = nil
_G.Player.Motor_ArmRD    = nil
_G.Player.Motor_ArmR     = nil
_G.Player.Motor_LegLD    = nil
_G.Player.Motor_LegL     = nil
_G.Player.Motor_LegRD    = nil
_G.Player.Motor_LegR     = nil

-- Вектор движения
_G.Player.MoveForce = nil

-- Применяет персонажа
_G.Player.ApplyCharacter = function()
    _G.Player.Character = _G.Client.Player.Character

    _G.Player.ColliderD = _G.Game.Get(_G.Player.Character, "Collider D")
    _G.Player.Collider  = _G.Game.Get(_G.Player.Character, "Collider"  )

    _G.Player.Head  = _G.Game.Get(_G.Player.Character, "Head"   )
    _G.Player.Neck  = _G.Game.Get(_G.Player.Character, "Neck"   )
    _G.Player.BodyU = _G.Game.Get(_G.Player.Character, "Body U" )
    _G.Player.BodyD = _G.Game.Get(_G.Player.Character, "Body D" )
    _G.Player.ArmRU = _G.Game.Get(_G.Player.Character, "Arm R U")
    _G.Player.ArmR  = _G.Game.Get(_G.Player.Character, "Arm R"  )
    _G.Player.ArmRD = _G.Game.Get(_G.Player.Character, "Arm R D")
    _G.Player.ArmLU = _G.Game.Get(_G.Player.Character, "Arm L U")
    _G.Player.ArmL  = _G.Game.Get(_G.Player.Character, "Arm L"  )
    _G.Player.ArmLD = _G.Game.Get(_G.Player.Character, "Arm L D")
    _G.Player.LegRU = _G.Game.Get(_G.Player.Character, "Leg R U")
    _G.Player.LegR  = _G.Game.Get(_G.Player.Character, "Leg R"  )
    _G.Player.LegRD = _G.Game.Get(_G.Player.Character, "Leg R D")
    _G.Player.LegLU = _G.Game.Get(_G.Player.Character, "Leg L U")
    _G.Player.LegL  = _G.Game.Get(_G.Player.Character, "Leg L"  )
    _G.Player.LegLD = _G.Game.Get(_G.Player.Character, "Leg L D")

    _G.Player.Attachment_Eyes = _G.Game.Get(_G.Player.Head, "Eyes")

    _G.Player.Motor_BodyU    = _G.Game.Get(_G.Player.ColliderD, "Motor Body U"  )
    _G.Player.Motor_LegLU    = _G.Game.Get(_G.Player.ColliderD, "Motor Leg L U" )
    _G.Player.Motor_LegRU    = _G.Game.Get(_G.Player.ColliderD, "Motor Leg R U" )
    _G.Player.Motor_Collider = _G.Game.Get(_G.Player.ColliderD, "Motor Collider")
    _G.Player.Motor_BodyD    = _G.Game.Get(_G.Player.ColliderD, "Motor Body D"  )
    _G.Player.Motor_ArmLU    = _G.Game.Get(_G.Player.ColliderD, "Motor Arm L U" )
    _G.Player.Motor_ArmRU    = _G.Game.Get(_G.Player.ColliderD, "Motor Arm R U" )
    _G.Player.Motor_Neck     = _G.Game.Get(_G.Player.ColliderD, "Motor Neck"    )
    _G.Player.Motor_Head     = _G.Game.Get(_G.Player.ColliderD, "Motor Head"    )
    _G.Player.Motor_ArmLD    = _G.Game.Get(_G.Player.ColliderD, "Motor Arm L D" )
    _G.Player.Motor_ArmL     = _G.Game.Get(_G.Player.ColliderD, "Motor Arm L"   )
    _G.Player.Motor_ArmRD    = _G.Game.Get(_G.Player.ColliderD, "Motor Arm R D" )
    _G.Player.Motor_ArmR     = _G.Game.Get(_G.Player.ColliderD, "Motor Arm R"   )
    _G.Player.Motor_LegLD    = _G.Game.Get(_G.Player.ColliderD, "Motor Leg L D" )
    _G.Player.Motor_LegL     = _G.Game.Get(_G.Player.ColliderD, "Motor Leg L"   )
    _G.Player.Motor_LegRD    = _G.Game.Get(_G.Player.ColliderD, "Motor Leg R D" )
    _G.Player.Motor_LegR     = _G.Game.Get(_G.Player.ColliderD, "Motor Leg R"   )

    _G.Player.MoveForce = _G.Game.Get(_G.Player.ColliderD, "Move Force")

    _G.Player.CreateCamera()

    _G.Player.Loaded = true
end

-- Применяет позиции и повороты
_G.Player.ApplyTransform = function()
    local CharacterRotation = CFrame.Angles(0, _G.Movement.CharacterYaw, 0)

    _G.Player.ColliderD.CFrame = CFrame.new(_G.Player.ColliderD.Position) * CharacterRotation

    _G.Player.Motor_BodyD.Transform = _G.Animation.Animation_BodyRotation

    _G.Player.Motor_Head.Transform = CFrame.Angles(_G.Movement.HeadPitch, 0, 0)
end

return nil