--!strict
--!optimize 2
--!native

_G.Instance = {

    -- Клонирует объект
    Clone = function(Original : Instance, NewParent : Instance?) : Instance
        local NewObject = Original:Clone()
        if NewParent ~= nil then NewObject.Parent = NewParent end
        return NewObject
    end,

    -- Создаёт объект
    Create = function(Object : string, Parent : Instance?) : Instance
        return Instance.new(Object, Parent)
    end,

    -- Создаёт объект на сервере, на клиенте получает
    CreateSync = function(Object : string, Name : string, Parent : Instance?) : Instance
        if _G.Value.Constant_ServerSide then
            local Object = _G.Instance.Create(Object, Parent)
            Object.Name = Name
            return Object
        else
            return Parent:WaitForChild(Name)
        end
    end,

    -- Получает объект у объекта, выдаёт ошибку если объекта нету
    Get = function(Object : Instance, Name : string) : Instance
        local Object__ = Object:FindFirstChild(Name)
        if Object__ == nil then _G.Logger.Error("Не найден объект [\"" .. Name .. "\"] у объекта [\"" .. tostring(Object) .. "\"]!") end
        return Object__
    end

}

return nil