_G.Movement = {}

-- Направление движения
_G.Movement.MovingDirection = nil

-- Направление движения (повёрнутое)
_G.Movement.MovingRotatedDirection = nil

-- Игрок двигается?
_G.Movement.Moving = false

-- Финальное движение
_G.Movement.MovingFinal = nil

-- Финальная скорость
_G.Movement.SpeedFinal = 1

-- Движение игрока
_G.Movement.Move = function()
    local KeyW = _G.Input.KeyPressed(Enum.KeyCode.W)
    local KeyS = _G.Input.KeyPressed(Enum.KeyCode.S)
    local KeyD = _G.Input.KeyPressed(Enum.KeyCode.D)
    local KeyA = _G.Input.KeyPressed(Enum.KeyCode.A)

    _G.Movement.MovingDirection = Vector2.new(
        (KeyD and KeyA) and 0 or (KeyD and 1 or (KeyA and -1 or 0)),
        (KeyW and KeyS) and 0 or (KeyW and 1 or (KeyS and -1 or 0))
    )

    _G.Movement.Moving = not (_G.Movement.MovingDirection.X == 0 and _G.Movement.MovingDirection.Y == 0)

    _G.Movement.MovingRotatedDirection = _G.Player.ColliderD.CFrame:VectorToWorldSpace(Vector3.new(_G.Movement.MovingDirection.X, 0, -_G.Movement.MovingDirection.Y))

    _G.Movement.MovingFinal = _G.Movement.MovingRotatedDirection * 10 * _G.Life.Speed
    _G.Movement.SpeedFinal  = _G.Movement.MovingFinal.Magnitude

    _G.Player.MoveForce.VectorVelocity = _G.Movement.MovingFinal
end

-- Поворот игрока
_G.Movement.CharacterYaw = 0

-- Поворот тела
_G.Movement.BodyYaw = 0

-- Поворот головы
_G.Movement.HeadPitch = 0

-- Лимит поворота головы
_G.Movement.HeadPitch_Limit = math.rad(80)

-- Мышь двигается
_G.Movement.MouseMoving = function(Delta : Vector2)
    if _G.Input.MouseBehaviour ~= Enum.MouseBehavior.LockCenter then return end

    local Sensitivity = 0.006

    _G.Movement.HeadPitch -= Delta.Y * Sensitivity
    _G.Movement.HeadPitch = math.clamp(_G.Movement.HeadPitch, -_G.Movement.HeadPitch_Limit, _G.Movement.HeadPitch_Limit)

    _G.Movement.CharacterYaw -= Delta.X * Sensitivity
end

return nil