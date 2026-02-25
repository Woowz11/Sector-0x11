-- Различные функции

local Script = {}

-- Константы

-- Плейс в разработке?
Script.Dev = true

-- Название плейса
Script.PlaceName = "Sector 0x11"

-- Версия плейса
Script.PlaceVersion = "0.0.0"

Script.Init = function(ThatServer)
    Script.InServer =     ThatServer
    Script.InClient = not ThatServer

    Script.__ServiceRun  = game:GetService("RunService" )
    Script.__ServiceTest = game:GetService("TestService")

    Script.InStudio = Script.__ServiceRun:IsStudio()

    Script.ShowDebug = Script.InStudio or Script.Dev

    Script.Logger.AnywayInfo("Добро пожаловать на [\"" .. Script.PlaceName .. " (" .. Script.PlaceVersion .. ")\"]!")

    if(not Script.ShowDebug)then
        Script.Logger.AnywayInfo("Отключены информационные сообщения! Что-бы их включить нужно прописать константу \"Utills.Dev = true\"!")
    end

    Script.Logger.AnywayInfo(Script.Logger.Line)

    _G.Logger = Script.Logger
    _G.Try = Script.Try
end

-- Область сервера?
Script.InServer = nil

-- Обалсть клиента?
Script.InClient = nil

-- Плейс запущен в студии?
Script.InStudio = nil

-- Показывать отладку? (сообщения к примеру)
Script.ShowDebug = nil

-- Сервис запуска
Script.__ServiceRun = nil

-- Сервис теста
Script.__ServiceTest = nil

-- Если (Variant == false or Variant == nil), тогда выдаёт ошибку
Script.Assert = function(Variant, ErrorMessage)
    if Variant == nil or Variant == false then Script.Logger.Error(ErrorMessage) end
end

-- Ошибка, можно вызывать только с сервера!
Script.AssertServer = function(FuncName)
    Script.Assert(_G.Utills.InServer, "[" .. FuncName .. "] можно вызывать только с сервера!")
end

-- Ошибка, можно вызывать только с клиента!
Script.AssertClient = function(FuncName)
    Script.Assert(_G.Utills.InClient, "[" .. FuncName .. "] можно вызывать только с клиента!")
end

-- Try/Catch, пример: Try(function() error("EXAMPLE ERROR") end):Cach(function(e) print(e) end)
Script.Try = function(Func)
    local Try = {}

    function Try:Catch(Catcher)
        local s, e = xpcall(Func, function(Message) return debug.traceback(Message) end)
        if not s then return Catcher(e) end
        return e
    end

    return Try
end

-- Логгер
Script.Logger = {}

-- Линия
Script.Logger.Line = string.rep("-", 128)

-- Информационное сообщение (показывается в любом случае)
Script.Logger.AnywayInfo = function(Message)
    Script.__ServiceTest:Message(Message)
end

-- Информационное сообщение
Script.Logger.Info = function(Message)
    if Script.ShowDebug then Script.__ServiceTest:Message(Message) end
end

-- Предупреждение
Script.Logger.Warn = function(Message)
    if Script.ShowDebug then warn(Message) end
end

-- Ошибка (остановит поток)
Script.Logger.Error = function(Message, e)
    error(Message .. "\n" .. e)
end

-- Фатальная ошибка (остановит поток)
Script.Logger.Fatal = function(Message, e)
    error(Message .. "\n" .. e)
end

-- Отладочное сообщение
Script.Logger.Debug = function(Message)
    if Script.ShowDebug then print(Message) end
end

-- Выдаёт, сколько элементов в таблице (КАЖДЫЙ РАЗ ПЕРЕСЧИТЫВАЕТ!)
Script.Count = function(Table)
    local C = 0
    for _, _ in pairs(Table) do C = C + 1 end
    return C
end

-- Объеденяет два объекта с помощью WeldConstraint
Script.Weld = function(A, B)
    local Weld  = Instance.new("WeldConstraint")
    Weld.Part0  = A
    Weld.Part1  = B
    Weld.Parent = A
    Weld.Name = "Weld (" .. A.Name .. " x " .. B.Name .. ")"
end

return Script