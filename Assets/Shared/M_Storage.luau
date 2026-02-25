local Logger = nil

-- Работа с хранилищем

local Script = {}

-- Остальные системы
Script.__Systems = nil
local Systems = nil

-- Загрузка системы
Script.Init = function(Systems__)
    Logger = _G.Utills.Logger
    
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

    -- Клиент загрузился
    Script.RemoteCreate(Systems.Data.Remote_CtS_ClientLoaded, "CtS_ClientLoaded")

    -- Тело игрока создано
    Script.RemoteCreate(Systems.Data.Remote_StC_CharacterCreated, "StC_CharacterCreated")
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
        error("Не найден Remote [" .. (ID or "NIL") .. "]!")
    end
end

-- Ошибка, можно вызывать только с сервера!
Script.AssertServer = function(FuncName)
    assert(_G.Utills.InServer, "[" .. FuncName .. "] можно вызывать только с сервера!")
end

-- Ошибка, можно вызывать только с клиента!
Script.AssertClient = function(FuncName)
    assert(_G.Utills.InClient, "[" .. FuncName .. "] можно вызывать только с клиента!")
end

-- Присоеденить ивент к серверу (Игрок, Пакет)
Script.RemoteConnect_CtS = function(ID, Func)
    Script.AssertServer("RemoteConnect_CtS")
    Script.RemoteGet(ID).OnServerEvent:Connect(Func)
end

-- Присоеденить ивент к клиенту (Пакет)
Script.RemoteConnect_StC = function(ID, Func)
    Script.AssertClient("RemoteConnect_StC")
    Script.RemoteGet(ID).OnClientEvent:Connect(Func)
end

-- Отправляет пакет на сервер
Script.RemoteFire_CtS = function(ID, Packet)
    Script.AssertClient("RemoveFire_CtS")
    Script.RemoteGet(ID):FireServer(Packet)
end

-- Отправляет пакет клиенту
Script.RemoteFire_StC = function(ID, Player, Packet)
    Script.AssertServer("RemoveFire_StC")
    Script.RemoteGet(ID):FireClient(Player, Packet)
end

-- Отправляет пакет всем клиентам
Script.RemoteFire_StA = function(ID, Packet)
    Script.AssertServer("RemoveFire_StA")
    Script.RemoteGet(ID):FireAllClients(Packet)
end

return Script