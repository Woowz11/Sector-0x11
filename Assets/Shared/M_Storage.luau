local Logger = nil

-- Работа с хранилищем

local Script = {}

-- Остальные системы
Script.__Systems = nil
local Systems = nil

-- Загрузка системы
Script.Init = function(Systems__)
    Logger = _G.Logger
    
    Script.__Systems = Systems__
    Systems = Systems__
    Systems.Storage = Script
    
    local S = game:GetService("ReplicatedStorage")
    Script.__Service = S

    if _G.Utills.InServer then
        Script.__RemoteFolder = Instance.new("Folder", S)
        Script.__RemoteFolder.Name = "Remotes"
    else
        Script.__RemoteFolder = S:WaitForChild("Remotes")
    end

    -- Создание Remotes
    for Key, Value in pairs(Systems.Data.Remotes) do Script.RemoteCreate(Value, Key) end
    Logger.Info("Создано [" .. _G.Utills.Count(Systems.Data.Remotes) .. "] Remotes!")
end

-- Сервис хранилища
Script.__Service = nil

-- Получает объект из хранилища
Script.Get = function(Path)
    return Script.__Service:WaitForChild(Path)
end

-- Папка с ивентами
Script.__RemoteFolder = nil

-- Ивенты
Script.Remotes = {}

-- Создание ивента
Script.RemoteCreate = function(ID, Name)
    if _G.Utills.InServer then
        local Remote = Instance.new("RemoteEvent", Script.__RemoteFolder)
        Remote.Name = Name
        Script.Remotes[ID] = Remote
    else
        local Remote = Script.__RemoteFolder:WaitForChild(Name)
        Script.Remotes[ID] = Remote
    end
end

-- Получение ивента
Script.RemoteGet = function(ID)
    local Remote = Script.Remotes[ID]
    if Remote then
        return Remote
    else
        Logger.Error("Не найден Remote [" .. (ID or "NIL") .. "]!")
    end
end

-- Присоеденить ивент к серверу (Игрок, Пакет)
Script.RemoteConnect_CtS = function(ID, Func)
    _G.Utills.AssertServer("RemoteConnect_CtS")
    Script.RemoteGet(ID).OnServerEvent:Connect(Func)
end

-- Присоеденить ивент к клиенту (Пакет)
Script.RemoteConnect_StC = function(ID, Func)
    _G.Utills.AssertClient("RemoteConnect_StC")
    Script.RemoteGet(ID).OnClientEvent:Connect(Func)
end

-- Отправляет пакет на сервер
Script.RemoteFire_CtS = function(ID, Packet)
    _G.Utills.AssertClient("RemoveFire_CtS")
    Script.RemoteGet(ID):FireServer(Packet)
end

-- Отправляет пакет клиенту
Script.RemoteFire_StC = function(ID, Player, Packet)
    _G.Utills.AssertServer("RemoveFire_StC")
    Script.RemoteGet(ID):FireClient(Player, Packet)
end

-- Отправляет пакет всем клиентам
Script.RemoteFire_StA = function(ID, Packet)
    _G.Utills.AssertServer("RemoveFire_StA")
    Script.RemoteGet(ID):FireAllClients(Packet)
end

return Script