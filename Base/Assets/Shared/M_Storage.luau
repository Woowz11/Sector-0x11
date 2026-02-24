-- Работа с хранилищем

local Script = {}

-- Остальные системы
Script.__Systems = nil

-- Загрузка системы
Script.Init = function(Systems, ThatServer)
    Script.__Systems = Systems
    Systems.Storage = Script

    Script.ThatServer = ThatServer
    Script.ThatClient = not ThatServer
    
    local S = game:GetService("ReplicatedStorage")
    Script.__Service = S

    if ThatServer then
        Script.__RemoteFolder = Instance.new("Folder", S)
        Script.__RemoteFolder.Name = "Remotes"
    else
        Script.__RemoteFolder = S:WaitForChild("Remotes")
    end

    -- Клиент загрузился
    Script.RemoteCreate("CtS_ClientLoaded")

    -- Тело игрока создано
    Script.RemoteCreate("StC_CharacterCreated")
end

-- Сервис хранилища
Script.__Service = nil

-- Это сервер?
Script.ThatServer = nil
-- Это клиент?
Script.ThatClient = nil

-- Получает объект из хранилища
Script.Get = function(Path)
    return Script.__Service:WaitForChild(Path)
end

-- Папка с ивентами
Script.__RemoteFolder = nil

-- Ивенты
Script.Remotes = {}

-- Создание ивента
Script.RemoteCreate = function(Name)
    if Script.ThatServer then
        local Remote = Instance.new("RemoteEvent", Script.__RemoteFolder)
        Remote.Name = Name
        Script.Remotes[Name] = Remote
    else
        local Remote = Script.__RemoteFolder:WaitForChild(Name)
        Script.Remotes[Name] = Remote
    end
end

-- Получение ивента
Script.RemoteGet = function(Name)
    local Remote = Script.Remotes[Name]
    if Remote then
        return Remote
    else
        error("Не найден Remote [" .. Name .. "]!")
    end
end

-- Ошибка, можно вызывать только с сервера!
Script.AssertServer = function(FuncName)
    assert(Script.ThatServer, "[" .. FuncName .. "] можно вызывать только с сервера!")
end

-- Ошибка, можно вызывать только с клиента!
Script.AssertClient = function(FuncName)
    assert(Script.ThatClient, "[" .. FuncName .. "] можно вызывать только с клиента!")
end

-- Присоеденить ивент к серверу (Игрок, Пакет)
Script.RemoteConnect_CtS = function(Name, Func)
    Script.AssertServer("RemoteConnect_CtS")
    Script.RemoteGet(Name).OnServerEvent:Connect(Func)
end

-- Присоеденить ивент к клиенту (Пакет)
Script.RemoteConnect_StC = function(Name, Func)
    Script.AssertClient("RemoteConnect_StC")
    Script.RemoteGet(Name).OnClientEvent:Connect(Func)
end

-- Отправляет пакет на сервер
Script.RemoteFire_CtS = function(Name, Packet)
    Script.AssertClient("RemoveFire_CtS")
    Script.RemoteGet(Name):FireServer(Packet)
end

-- Отправляет пакет клиенту
Script.RemoteFire_StC = function(Name, Player, Packet)
    Script.AssertServer("RemoveFire_StC")
    Script.RemoteGet(Name):FireClient(Player, Packet)
end

-- Отправляет пакет всем клиентам
Script.RemoteFire_StA = function(Name, Packet)
    Script.AssertServer("RemoveFire_StA")
    Script.RemoteGet(Name):FireAllClients(Packet)
end

return Script