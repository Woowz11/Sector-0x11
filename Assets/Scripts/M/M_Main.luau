_G.Main = {}

-- Если (Variant == false or Variant == nil), тогда выдаёт ошибку
_G.Main.Assert = function(Variant : boolean?, ErrorMessage : string)
    if Variant == nil or Variant == false then _G.Logger.Error(ErrorMessage) end
end

-- Ошибка, можно вызывать только с сервера!
_G.Main.AssertServer = function(FuncName : string)
    _G.Main.Assert(_G.Constant.InServer, "[" .. FuncName .. "] можно вызывать только с сервера!")
end

-- Ошибка, можно вызывать только с клиента!
_G.Main.AssertClient = function(FuncName : string)
    _G.Main.Assert(_G.Constant.InClient, "[" .. FuncName .. "] можно вызывать только с клиента!")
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

return nil