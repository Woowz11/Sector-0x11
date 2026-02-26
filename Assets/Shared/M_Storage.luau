-- Работа с хранилищем

_G.Storage = {}

-- Получает объект из хранилища
_G.Storage.Get = function(Path)
    return _G.Service.ReplicatedStorage:WaitForChild(Path)
end

-- Папка с ивентами
_G.Storage.__RemoteFolder = nil

-- Ивенты
_G.Storage.Remotes = {}

-- Создание ивента
_G.Storage.RemoteCreate = function(ID, Name)
    if _G.Constant.InServer then
        local Remote = Instance.new("RemoteEvent", _G.Storage.__RemoteFolder)
        Remote.Name = Name
        _G.Storage.Remotes[ID] = Remote
    else
        local Remote = _G.Storage.__RemoteFolder:WaitForChild(Name)
        _G.Storage.Remotes[ID] = Remote
    end
end

-- Получение ивента
_G.Storage.RemoteGet = function(ID)
    local Remote = _G.Storage.Remotes[ID]
    if Remote then
        return Remote
    else
        _G.Logger.Error("Не найден Remote [" .. (ID or "NIL") .. "]!")
    end
end

-- Присоеденить ивент к серверу (Игрок, Пакет)
_G.Storage.RemoteConnect_CtS = function(ID, Func)
    _G.Base.AssertServer("RemoteConnect_CtS")
    _G.Storage.RemoteGet(ID).OnServerEvent:Connect(Func)
end

-- Присоеденить ивент к клиенту (Пакет)
_G.Storage.RemoteConnect_StC = function(ID, Func)
    _G.Base.AssertClient("RemoteConnect_StC")
    _G.Storage.RemoteGet(ID).OnClientEvent:Connect(Func)
end

-- Отправляет пакет на сервер
_G.Storage.RemoteFire_CtS = function(ID, Packet)
    _G.Base.AssertClient("RemoveFire_CtS")
    _G.Storage.RemoteGet(ID):FireServer(Packet)
end

-- Отправляет пакет клиенту
_G.Storage.RemoteFire_StC = function(ID, Player, Packet)
    _G.Base.AssertServer("RemoveFire_StC")
    _G.Storage.RemoteGet(ID):FireClient(Player, Packet)
end

-- Отправляет пакет всем клиентам
_G.Storage.RemoteFire_StA = function(ID, Packet)
    _G.Base.AssertServer("RemoveFire_StA")
    _G.Storage.RemoteGet(ID):FireAllClients(Packet)
end

-- Инициализиует все ивенты
_G.Storage.__CreateAllRemotes = function()
    if _G.Constant.InServer then
        _G.Storage.__RemoteFolder = Instance.new("Folder", _G.Service.ReplicatedStorage)
        _G.Storage.__RemoteFolder.Name = "Remotes"
    else
        _G.Storage.__RemoteFolder = _G.Service.ReplicatedStorage:WaitForChild("Remotes")
    end

    -- Создание Remotes
    for Key, Value in pairs(_G.Data.Remotes) do _G.Storage.RemoteCreate(Value, Key) end
    _G.Logger.Info("Создано [" .. _G.Table.Count(_G.Data.Remotes) .. "] Remotes!")
end

return nil