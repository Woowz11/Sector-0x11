--!strict
--!optimize 2
--!native

_G.Enum = {}

-- Тип игрока
_G.Enum.PlayerType = table.freeze({
    -- Обычный пользователь
    Default = 0,
    -- Разработчик
    Developer = 1,
    -- Создатель
    Creator = 2
})

return nil