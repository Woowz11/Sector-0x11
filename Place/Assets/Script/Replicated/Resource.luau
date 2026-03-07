--!strict
--!optimize 2
--!native

_G.Resource = {

    -- Папка "ReplicatedStorage/Object"
    __Object_Folder = _G.Value.Service_ReplicatedStorage:WaitForChild("Object"),

    -- Загружает ресурс
    Load = function(Object : string) : Instance
        if _G.Value.Debug_Log_ResourceLoading then _G.Logger.Debug("Загрузка ресурса [\"" .. Object .. "\"]...") end
        local Object__ = _G.Resource.__Object_Folder:FindFirstChild(Object)
        if Object__ == nil then _G.Logger.Error("Не найден ресурс [\"" .. Object .. "\"]!") end
        return Object__
    end,

    -- Загружает все ресурсы
    LoadAll = function()
        _G.Value.Resource_Character = _G.Resource.Load("Character")

        _G.Logger.Info("Загружены все ресурсы!")
    end

}

return nil