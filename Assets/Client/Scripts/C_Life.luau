-- Отвечает жа жизнь игрока

_G.Life = {}

-- Игрок живой?
_G.Life.Alive = nil
_G.Life.Dead  = nil

-- Обновление
_G.Life.Update = function(DT)
    _G.Life.Alive = _G.Character.Loaded
    _G.Life.Dead  = not _G.Life.Alive

    if _G.Life.Dead then return end

    _G.Life.Moving()
    _G.Client.UpdateCamera()
end

-- Направление движения
_G.Life.MovingDirection = nil

-- Направление движения (с учётом поворота)
_G.Life.MovingRotatedDirection = nil

-- Движение игрока
_G.Life.Moving = function()
    local KeyW = _G.Input.KeyPressed(Enum.KeyCode.W)
    local KeyS = _G.Input.KeyPressed(Enum.KeyCode.S)
    local KeyD = _G.Input.KeyPressed(Enum.KeyCode.D)
    local KeyA = _G.Input.KeyPressed(Enum.KeyCode.A)

    _G.Life.MovingDirection = Vector2.new(
        (KeyD and KeyA) and 0 or (KeyD and 1 or (KeyA and -1 or 0)),
        (KeyW and KeyS) and 0 or (KeyW and 1 or (KeyS and -1 or 0))
    )

    _G.Life.MovingRotatedDirection = _G.Character.BodyD.CFrame:VectorToWorldSpace(Vector3.new(_G.Life.MovingDirection.X, 0, _G.Life.MovingDirection.Y))
end

-- Мышь двигается
_G.Life.MouseMoving = function(Delta : Vector2)
    local Sensitivity = 0.01

    _G.Character.BodyD.CFrame = _G.CFrame.Rotate(_G.Character.BodyD.CFrame, Vector3.new(0, -Delta.X * Sensitivity, 0))
end

return nil