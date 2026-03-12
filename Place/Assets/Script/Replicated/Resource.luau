-- By Woowz11

--!strict
--!optimize 2
--!native

_G.Resource = {

    -- Загружает объект
    LoadObject = function(Object : string, Server : boolean?) : Instance
        if Server == nil then Server = false end
        if Server and _G.Value.Info_ClientSide then return nil end

        if _G.Value.Debug_Log_ResourceLoading then _G.Logger.Debug("Загрузка ресурса объекта [\"" .. Object .. "\"]..." .. (Server and " (С сервера)" or "")) end
        local Object__ = (Server and _G.Game.Folders.StorageS or _G.Game.Folders.StorageR):FindFirstChild(Object)
        if Object__ == nil then _G.Logger.Error("Не найден ресурс [\"" .. Object .. "\"]!") end
        return Object__
    end,

    -- Загружает текстуру
    LoadTexture = function(URI : string) : string
        if _G.Value.Debug_Log_ResourceLoading then _G.Logger.Debug("Загрузка ресурса текстуры [\"" .. URI .. "\"]...") end

        return URI
    end,

    -- Загружает все ресурсы
    LoadAll = function()
        _G.Value.Resource_Object_Character = _G.Resource.LoadObject("Character", true)

        _G.Value.Resource_Texture_White = _G.Resource.LoadTexture("rbxassetid://93687479579595")

        _G.Logger.Info("Загружены все ресурсы!")
    end

}

return nil