-- Различные функции

local Utills = {}

-- Константы

-- Плейс в разработке?
Utills.Dev = true

-- Название плейса
Utills.PlaceName = "Sector 0x11"

-- Версия плейса
Utills.PlaceVersion = "0.0.0"

Utills.Init = function(ThatServer)
    Utills.InServer =     ThatServer
    Utills.InClient = not ThatServer

    Utills.__ServiceRun  = game:GetService("RunService" )
    Utills.__ServiceTest = game:GetService("TestService")

    Utills.InStudio = Utills.__ServiceRun:IsStudio()

    Utills.ShowDebug = Utills.InStudio or Utills.Dev

    _G.Logger.AnywayInfo("Добро пожаловать на [\"" .. Utills.PlaceName .. " (" .. Utills.PlaceVersion .. ")\"]!")

    if(not Utills.ShowDebug)then
        _G.Logger.AnywayInfo("Отключены информационные сообщения! Что-бы их включить нужно прописать константу \"Utills.Dev = true\"!")
    end

    _G.Logger.AnywayInfo(_G.Logger.Line)

    _G.Try = Utills.Try
end

-- Область сервера?
Utills.InServer = nil

-- Обалсть клиента?
Utills.InClient = nil

-- Плейс запущен в студии?
Utills.InStudio = nil

-- Показывать отладку? (сообщения к примеру)
Utills.ShowDebug = nil

-- Сервис запуска
Utills.__ServiceRun = nil

-- Сервис теста
Utills.__ServiceTest = nil

-- Если (Variant == false or Variant == nil), тогда выдаёт ошибку
Utills.Assert = function(Variant, ErrorMessage)
    if Variant == nil or Variant == false then _G.Logger.Error(ErrorMessage) end
end

-- Ошибка, можно вызывать только с сервера!
Utills.AssertServer = function(FuncName)
    Utills.Assert(_G.Utills.InServer, "[" .. FuncName .. "] можно вызывать только с сервера!")
end

-- Ошибка, можно вызывать только с клиента!
Utills.AssertClient = function(FuncName)
    Utills.Assert(_G.Utills.InClient, "[" .. FuncName .. "] можно вызывать только с клиента!")
end

-- Try/Catch, пример: Try(function() error("EXAMPLE ERROR") end):Cach(function(e) print(e) end)
Utills.Try = function(Func)
    local Try = {}

    function Try:Catch(Catcher)
        local s, e = xpcall(Func, function(Message) return debug.traceback(Message) end)
        if not s then return Catcher(e) end
        return e
    end

    return Try
end

-- Логгер
_G.Logger = {}

-- Линия
_G.Logger.Line = string.rep("-", 128)

-- Информационное сообщение (показывается в любом случае)
_G.Logger.AnywayInfo = function(Message)
    Utills.__ServiceTest:Message(Message)
end

-- Информационное сообщение
_G.Logger.Info = function(Message)
    if Utills.ShowDebug then Utills.__ServiceTest:Message(Message) end
end

-- Предупреждение
_G.Logger.Warn = function(Message)
    if Utills.ShowDebug then warn(Message) end
end

-- Ошибка (остановит поток)
_G.Logger.Error = function(Message, e)
    error(Message .. "\n" .. e)
end

-- Фатальная ошибка (остановит поток)
_G.Logger.Fatal = function(Message, e)
    error(Message .. "\n" .. e)
end

-- Отладочное сообщение
_G.Logger.Debug = function(Message)
    if Utills.ShowDebug then print(Message) end
end

-- Выдаёт, сколько элементов в таблице (КАЖДЫЙ РАЗ ПЕРЕСЧИТЫВАЕТ!)
Utills.Count = function(Table)
    local C = 0
    for _, _ in pairs(Table) do C = C + 1 end
    return C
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