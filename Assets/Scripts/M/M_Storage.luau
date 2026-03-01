-- Работа с хранилищем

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

-- Папка с ивентами
_G.Storage.__FolderRemotes = nil

-- Ивенты
_G.Storage.Remotes = {}

-- Создание ивента
_G.Storage.RemoteCreate = function(ID : number, Name : string)
    if _G.Constant.InServer then
        local Remote = Instance.new("RemoteEvent", _G.Storage.__FolderRemotes)
        Remote.Name = "[" .. ID .. "] " .. Name
        _G.Storage.Remotes[ID] = Remote
    else
        local Remote = _G.Storage.__FolderRemotes:WaitForChild("[" .. ID .. "] " .. Name)
        _G.Storage.Remotes[ID] = Remote
    end
end

-- Получение ивента
_G.Storage.RemoteGet = function(ID : number)
    local Remote = _G.Storage.Remotes[ID]
    if Remote then
        return Remote
    else
        _G.Logger.Error("Не найден Remote [" .. tostring(ID) .. "]!")
    end
end

-- Присоеденить ивент к серверу (Игрок, Пакет)
_G.Storage.RemoteConnect_CtS = function(ID : number, Func)
    _G.Base.AssertServer("RemoteConnect_CtS")
    _G.Storage.RemoteGet(ID).OnServerEvent:Connect(function(Player, Packet)
        if _G.Constant.Debug_ShowPackets then _G.Logger.Debug("Получен   пакет C -> S [" .. ID .. "]") end
        Func(Player, Packet)
    end)
end

-- Присоеденить ивент к клиенту (Пакет)
_G.Storage.RemoteConnect_StC = function(ID : number, Func)
    _G.Base.AssertClient("RemoteConnect_StC")
    _G.Storage.RemoteGet(ID).OnClientEvent:Connect(function(Packet)
        if _G.Constant.Debug_ShowPackets then _G.Logger.Debug("Получен   пакет S -> C [" .. ID .. "]") end
        Func(Packet)
    end)
end

-- Отправляет пакет на сервер
_G.Storage.RemoteFire_CtS = function(ID : number, Packet)
    if _G.Constant.Debug_ShowPackets then _G.Logger.Debug("Отправлен пакет C -> S [" .. ID .. "]") end
    _G.Base.AssertClient("RemoveFire_CtS")
    _G.Storage.RemoteGet(ID):FireServer(Packet)
end

-- Отправляет пакет клиенту
_G.Storage.RemoteFire_StC = function(ID : number, Player, Packet)
    if _G.Constant.Debug_ShowPackets then _G.Logger.Debug("Отправлен пакет S -> C [" .. ID .. "]") end
    _G.Base.AssertServer("RemoveFire_StC")
    _G.Storage.RemoteGet(ID):FireClient(Player, Packet)
end

-- Отправляет пакет всем клиентам
_G.Storage.RemoteFire_StA = function(ID : number, Packet)
    if _G.Constant.Debug_ShowPackets then _G.Logger.Debug("Отправлен пакет S -> A [" .. ID .. "]") end
    _G.Base.AssertServer("RemoveFire_StA")
    _G.Storage.RemoteGet(ID):FireAllClients(Packet)
end

-- Инициализиует все ивенты
_G.Storage.CreateAllRemotes = function()
    -- Создание Remotes
    for Key, Value in pairs(_G.Data.Remotes) do _G.Storage.RemoteCreate(Value, Key) end
    _G.Logger.Info("Создано [" .. _G.Table.Count(_G.Data.Remotes) .. "] Remotes!")
end

-- Папка для персонажей
_G.Storage.__FolderPlayers = {}

-- Создаёт папку (учитывая клиент или сервер)
_G.Storage.CreateFolder = function(Name : string, Parent : Instance) : Folder
    if _G.Constant.InServer then
        local Folder = Instance.new("Folder", Parent)
        Folder.Name = Name
        return Folder
    else
        return Parent:WaitForChild(Name)
    end
end

-- Создаёт недостоющие объекты в мире
_G.Storage.CreateWorld = function()
    _G.Storage.__FolderRemotes = _G.Storage.CreateFolder("Remotes", _G.Service.ReplicatedStorage)

    _G.Storage.__FolderPlayers = _G.Storage.CreateFolder("Players", workspace)
end

return nil