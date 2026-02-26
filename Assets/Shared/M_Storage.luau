-- Работа с хранилищем

local Storage = {}

-- Загрузка системы
Storage.Init = function()
    _G.Storage = Storage
    
    local S = game:GetService("ReplicatedStorage")
    Storage.__Service = S

    if _G.Utills.InServer then
        Storage.__RemoteFolder = Instance.new("Folder", S)
        Storage.__RemoteFolder.Name = "Remotes"
    else
        Storage.__RemoteFolder = S:WaitForChild("Remotes")
    end

    -- Создание Remotes
    for Key, Value in pairs(_G.Data.Remotes) do Storage.RemoteCreate(Value, Key) end
    _G.Logger.Info("Создано [" .. _G.Utills.Count(_G.Data.Remotes) .. "] Remotes!")
end

-- Сервис хранилища
Storage.__Service = nil

-- Получает объект из хранилища
Storage.Get = function(Path)
    return Storage.__Service:WaitForChild(Path)
end

-- Папка с ивентами
Storage.__RemoteFolder = nil

-- Ивенты
Storage.Remotes = {}

-- Создание ивента
Storage.RemoteCreate = function(ID, Name)
    if _G.Utills.InServer then
        local Remote = Instance.new("RemoteEvent", Storage.__RemoteFolder)
        Remote.Name = Name
        Storage.Remotes[ID] = Remote
    else
        local Remote = Storage.__RemoteFolder:WaitForChild(Name)
        Storage.Remotes[ID] = Remote
    end
end

-- Получение ивента
Storage.RemoteGet = function(ID)
    local Remote = Storage.Remotes[ID]
    if Remote then
        return Remote
    else
        _G.Logger.Error("Не найден Remote [" .. (ID or "NIL") .. "]!")
    end
end

-- Присоеденить ивент к серверу (Игрок, Пакет)
Storage.RemoteConnect_CtS = function(ID, Func)
    _G.Utills.AssertServer("RemoteConnect_CtS")
    Storage.RemoteGet(ID).OnServerEvent:Connect(Func)
end

-- Присоеденить ивент к клиенту (Пакет)
Storage.RemoteConnect_StC = function(ID, Func)
    _G.Utills.AssertClient("RemoteConnect_StC")
    Storage.RemoteGet(ID).OnClientEvent:Connect(Func)
end

-- Отправляет пакет на сервер
Storage.RemoteFire_CtS = function(ID, Packet)
    _G.Utills.AssertClient("RemoveFire_CtS")
    Storage.RemoteGet(ID):FireServer(Packet)
end

-- Отправляет пакет клиенту
Storage.RemoteFire_StC = function(ID, Player, Packet)
    _G.Utills.AssertServer("RemoveFire_StC")
    Storage.RemoteGet(ID):FireClient(Player, Packet)
end

-- Отправляет пакет всем клиентам
Storage.RemoteFire_StA = function(ID, Packet)
    _G.Utills.AssertServer("RemoveFire_StA")
    Storage.RemoteGet(ID):FireAllClients(Packet)
end

return Storage