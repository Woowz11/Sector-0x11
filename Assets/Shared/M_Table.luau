-- Работа с таблицами

_G.Table = {}

-- Превращает таблицу в неизменяемую таблицу
_G.Table.MakeConstantTable = function(Table : table) table.freeze(Table) end

-- Выдаёт, сколько элементов в таблице (КАЖДЫЙ РАЗ ПЕРЕСЧИТЫВАЕТ!)
_G.Table.Count = function(Table : table) : number
    local C = 0
    for _, _ in pairs(Table) do C = C + 1 end
    return C
end

return nil