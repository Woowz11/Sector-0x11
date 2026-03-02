-- Отвечает жа жизнь игрока

_G.Life = {}

-- Игрок живой?
_G.Life.Alive = nil
_G.Life.Dead  = nil

-- Игрок может обновляться?
_G.Life.CanUpdate = function()
    _G.Life.Alive = _G.Player.Loaded
    _G.Life.Dead  = not _G.Life.Alive

    return _G.Life.Alive
end

-- Обновление
_G.Life.Update = function(DT : number)
    _G.Life.Speed = _G.Input.KeyPressed(Enum.KeyCode.LeftShift) and 2 or 1
end

-- Скорость игрока
_G.Life.Speed = 1

return nil