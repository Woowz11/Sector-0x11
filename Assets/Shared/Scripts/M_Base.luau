_G.Base = {}

-- Загрузка всего
_G.Base.__LoadAll = function(ThatServer : boolean)
    _G.Base.ThatServer = ThatServer
    _G.Base.__FolderScriptsRS = game:GetService("ReplicatedStorage"):WaitForChild("Scripts")
    _G.Base.__FolderScripts   = ThatServer and game:GetService("ServerScriptService"):WaitForChild("Scripts") or game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts"):WaitForChild("Scripts")

    _G.Base.LoadScript("Table"   , true)
    _G.Base.LoadScript("Service" , true)
    _G.Base.LoadScript("Constant", true)
    _G.Base.LoadScript("String"  , true)
    _G.Base.LoadScript("Logger"  , true)
    _G.Base.__LoggerLoaded = true

    _G.Logger.InfoAnyway("Добро пожаловать в " .. _G.Constant.PlaceName .. ", версия: " .. _G.Constant.PlaceVersion .. (_G.Constant.Dev and " (DEV)" or "") .. (_G.Constant.InStudio and " (STUDIO)" or ""))
    if not _G.Constant.ShowDebug then _G.Logger.WarnAnyway("Отключен вывод сообщений в консоль!") end

    _G.Logger.Info("[ --------- [ Загрузка скриптов (" .. (ThatServer and "S" or "C") .. ") ] --------- ]")

    _G.Base.__LoadScriptMessage("Base"    )
    _G.Base.__LoadScriptMessage("Table"   )
    _G.Base.__LoadScriptMessage("Service" )
    _G.Base.__LoadScriptMessage("Constant")
    _G.Base.__LoadScriptMessage("String"  )
    _G.Base.__LoadScriptMessage("Logger"  )

    _G.Base.LoadScript("Data"    , true)
    _G.Base.LoadScript("Storage" , true)
    _G.Base.LoadScript("CFrame"  , true)
    _G.Base.LoadScript("Joint"   , true)
    _G.Base.LoadScript("Game"    , true)
end

-- Вызывается после загрузки всего
_G.Base.AllLoaded = function()
    _G.Logger.Info("[ ----------- [ Скрипты загружены ] ----------- ]")

    _G.Storage.CreateWorld()
    _G.Storage.CreateAllRemotes()
    _G.Storage.LoadPrefabs()
end

-- Загружает скрипт
_G.Base.LoadScript = function(Script : string, Shared : boolean?)
    Shared = Shared or false
    local Prefix = Shared and "M" or (_G.Base.ThatServer and "S" or "C")
    local Script__ = (Shared and _G.Base.__FolderScriptsRS or _G.Base.__FolderScripts):FindFirstChild(Prefix .. "_" .. Script)
    if Script__ == nil then if _G.Base.__LoggerLoaded then _G.Logger.Error("Не найден скрипт [\"" .. Script .. "\", " .. tostring(Shared) .. "]!") else error("Не найден скрипт [\"" .. Script .. "\", " .. tostring(Shared) .. "]!") end end
    require(Script__)

    if _G.Base.__LoggerLoaded then _G.Base.__LoadScriptMessage(Script) end
end

-- Сообщение об загрузки скрипта
_G.Base.__LoadScriptMessage = function(Script : string)
    _G.Logger.Info("[" .. _G.String.__PadFast("\"" .. Script .. "\"", 15, ' ') .. "]")
end

-- Если (Variant == false or Variant == nil), тогда выдаёт ошибку
_G.Base.Assert = function(Variant : boolean?, ErrorMessage : string)
    if Variant == nil or Variant == false then _G.Logger.Error(ErrorMessage) end
end

-- Ошибка, можно вызывать только с сервера!
_G.Base.AssertServer = function(FuncName : string)
    _G.Base.Assert(_G.Constant.InServer, "[" .. FuncName .. "] можно вызывать только с сервера!")
end

-- Ошибка, можно вызывать только с клиента!
_G.Base.AssertClient = function(FuncName : string)
    _G.Base.Assert(_G.Constant.InClient, "[" .. FuncName .. "] можно вызывать только с клиента!")
end

-- Try/Catch, пример: Try(function() error("EXAMPLE ERROR") end):Cach(function(e) print(e) end)
_G.Try = function(Func)
    local Try = {}

    function Try:Catch(Catcher)
        local s, e = xpcall(Func, function(Message) return debug.traceback(Message) end)
        if not s then return Catcher(e) end
        return e
    end

    return Try
end

return _G.Base.__LoadAll