-- Отвечает жа жизнь игрока

_G.Life = {}

-- Игрок живой?
_G.Life.Alive = nil
_G.Life.Dead  = nil

-- Обновление
_G.Life.Update = function(DT : number)
    _G.Life.Alive = _G.Character.Loaded
    _G.Life.Dead  = not _G.Life.Alive

    if _G.Life.Dead then return end

    _G.Life.Speed = _G.Input.KeyPressed(Enum.KeyCode.LeftShift) and 2 or 1

    _G.Life.Move()
    _G.Character.Animate(DT)
    _G.Character.ApplyTransform()
    _G.Client.UpdateCamera()
end

-- Скорость игрока
_G.Life.Speed = 1

-- Направление движения
_G.Life.MovingDirection = nil

-- Направление движения (повёрнутое)
_G.Life.MovingRotatedDirection = nil

-- Игрок двигается?
_G.Life.Moving = false

-- Финальное движение
_G.Life.MovingFinal = nil

-- Финальная скорость
_G.Life.SpeedFinal = 1

-- Движение игрока
_G.Life.Move = function()
    local KeyW = _G.Input.KeyPressed(Enum.KeyCode.W)
    local KeyS = _G.Input.KeyPressed(Enum.KeyCode.S)
    local KeyD = _G.Input.KeyPressed(Enum.KeyCode.D)
    local KeyA = _G.Input.KeyPressed(Enum.KeyCode.A)

    _G.Life.MovingDirection = Vector2.new(
        (KeyD and KeyA) and 0 or (KeyD and 1 or (KeyA and -1 or 0)),
        (KeyW and KeyS) and 0 or (KeyW and 1 or (KeyS and -1 or 0))
    )

    _G.Life.Moving = not (_G.Life.MovingDirection.X == 0 and _G.Life.MovingDirection.Y == 0)

    _G.Life.MovingRotatedDirection = _G.Character.ColliderD.CFrame:VectorToWorldSpace(Vector3.new(_G.Life.MovingDirection.X, 0, -_G.Life.MovingDirection.Y))

    _G.Life.MovingFinal = _G.Life.MovingRotatedDirection * 10 * _G.Life.Speed
    _G.Life.SpeedFinal  = _G.Life.MovingFinal.Magnitude

    _G.Character.MoveForce.VectorVelocity = _G.Life.MovingFinal
end

-- Поворот игрока
_G.Life.CharacterYaw = 0

-- Поворот тела
_G.Life.BodyYaw = 0

-- Поворот головы
_G.Life.HeadPitch = 0

-- Лимит поворота головы
_G.Life.HeadPitch_Limit = math.rad(80)

-- Мышь двигается
_G.Life.MouseMoving = function(Delta : Vector2)
    if _G.Input.MouseBehaviour ~= Enum.MouseBehavior.LockCenter then return end

    local Sensitivity = 0.006

    _G.Life.HeadPitch -= Delta.Y * Sensitivity
    _G.Life.HeadPitch = math.clamp(_G.Life.HeadPitch, -_G.Life.HeadPitch_Limit, _G.Life.HeadPitch_Limit)

    _G.Life.CharacterYaw -= Delta.X * Sensitivity
end

return nil