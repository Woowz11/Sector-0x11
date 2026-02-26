-- Различные функции

local Utills = {}

Utills.Init = function()
    _G.Logger.AnywayInfo("Добро пожаловать на [\"" .. Utills.PlaceName .. " (" .. Utills.PlaceVersion .. ")\"]!")

    if(not Utills.ShowDebug)then
        _G.Logger.AnywayInfo("Отключены информационные сообщения! Что-бы их включить нужно прописать константу \"Utills.Dev = true\"!")
    end

    _G.Logger.AnywayInfo(_G.Logger.Line)

    _G.Try = Utills.Try
end

-- Объеденяет два объекта с помощью WeldConstraint
Utills.Weld = function(A, B)
    local Weld  = Instance.new("WeldConstraint")
    Weld.Part0  = A
    Weld.Part1  = B
    Weld.Parent = A
    Weld.Name = "Weld (" .. A.Name .. " x " .. B.Name .. ")"
end

return Utills