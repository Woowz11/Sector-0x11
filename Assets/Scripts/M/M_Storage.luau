_G.Storage = {}

-- Загруженные модели
_G.Storage.Prefabs = {}

-- Папка с объектами
_G.Storage.__FolderObjects = _G.Service.ReplicatedStorage:WaitForChild("Objects")

-- Загружает объект в модели
_G.Storage.Load = function(Name : string)
    local Prefab = _G.Storage.__FolderObjects:FindFirstChild(Name)
    if not Prefab then _G.Logger.Error("Не найден префаб [\"" .. Name .. "\"] для загрузки!") end
    _G.Storage.Prefabs[Name] = Prefab
end

-- Загружает модели
_G.Storage.LoadPrefabs = function()
    _G.Logger.Info("Загрузка моделей...")

    _G.Storage.Load("Character")

    _G.Logger.Info("Модели загружены!")
end

-- Получает объект из хранилища
_G.Storage.Get = function(Name : string)
    local Prefab = _G.Storage.Prefabs[Name]
    if Prefab then return Prefab else _G.Logger.Error("Не найден префаб [\"" .. Name .. "\"]!") end
end

-- Папка для персонажей
_G.Storage.__FolderPlayers = {}

-- Создаёт папку (учитывая клиент или сервер)
_G.Storage.CreateFolder = function(Name : string, Parent : Instance) : Folder
    if _G.Info.InServer then
        local Folder = Instance.new("Folder", Parent)
        Folder.Name = Name
        return Folder
    else
        return Parent:WaitForChild(Name)
    end
end

-- Создаёт недостоющие объекты в мире
_G.Storage.CreateWorld = function()
    _G.Net.__FolderRemotes = _G.Storage.CreateFolder("Remotes", _G.Service.ReplicatedStorage)

    _G.Storage.__FolderPlayers = _G.Storage.CreateFolder("Players", workspace)
end

return nil