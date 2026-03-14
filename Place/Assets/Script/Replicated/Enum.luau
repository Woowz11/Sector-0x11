-- By Woowz11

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
    Creator = 2,
    -- Друг
    Friend = 3
})

-- Языки
_G.Enum.Language = table.freeze({
    Russian = 0,
    English = 1
})

-- Тип уведомления
_G.Enum.NotifyType = table.freeze({
    -- Обычное уведомление
    Default = 0
})

-- Типы значений в буфере
_G.Enum.BufferValue = table.freeze({
    -- 0 .. 255
    U8 = table.freeze({
        Size = 1,
        Write = buffer.writeu8,
        Read  = buffer.readu8
    }),

    -- -128 .. 127
    I8 = table.freeze({
        Size = 1,
        Write = buffer.writei8,
        Read  = buffer.readi8
    }),

    -- 0 .. 65535
    U16 = table.freeze({
        Size = 2,
        Write = buffer.writeu16,
        Read  = buffer.readu16
    }),

    -- -32768 .. 32767
    I16 = table.freeze({
        Size = 2,
        Write = buffer.writei16,
        Read  = buffer.readi16
    }),

    -- 0 .. 4294967295
    U32 = table.freeze({
        Size = 4,
        Write = buffer.writeu32,
        Read  = buffer.readu32
    }),

    -- -2147483648 .. 2147483647
    I32 = table.freeze({
        Size = 4,
        Write = buffer.writei32,
        Read  = buffer.readi32
    }),

    -- ±3.4028235e+38 (7 знаков)
    F32 = table.freeze({
        Size = 4,
        Write = buffer.writef32,
        Read  = buffer.readf32
    }),

    -- ±1.7976931348623157e+308 (15 знаков)
    F64 = table.freeze({
        Size = 8,
        Write = buffer.writef64,
        Read  = buffer.readf64
    }),
})

return nil