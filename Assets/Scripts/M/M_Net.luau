_G.Net = {}


-- Папка с ивентами
_G.Net.__FolderRemotes = nil

-- Ивенты
_G.Net.Remotes = {}

-- Создание ивента
_G.Net.RemoteCreate = function(ID : number, Name : string)
    if _G.Info.InServer then
        local Remote = Instance.new("RemoteEvent", _G.Net.__FolderRemotes)
        Remote.Name = "[" .. ID .. "] " .. Name
        _G.Net.Remotes[ID] = Remote
    else
        local Remote = _G.Net.__FolderRemotes:WaitForChild("[" .. ID .. "] " .. Name)
        _G.Net.Remotes[ID] = Remote
    end
end

-- Получение ивента
_G.Net.RemoteGet = function(ID : number)
    local Remote = _G.Net.Remotes[ID]
    if Remote then
        return Remote
    else
        _G.Logger.Error("Не найден Remote [" .. tostring(ID) .. "]!")
    end
end

-- Присоеденить ивент к серверу (Игрок, Пакет)
_G.Net.RemoteConnect_CtS = function(ID : number, Func)
    _G.Main.AssertServer("RemoteConnect_CtS")
    _G.Net.RemoteGet(ID).OnServerEvent:Connect(function(Player, Packet)
        if _G.Info.Debug_ShowPackets then _G.Logger.Debug("Получен   пакет C -> S [" .. ID .. "]") end
        Func(Player, Packet)
    end)
end

-- Присоеденить ивент к клиенту (Пакет)
_G.Net.RemoteConnect_StC = function(ID : number, Func)
    _G.Main.AssertClient("RemoteConnect_StC")
    _G.Net.RemoteGet(ID).OnClientEvent:Connect(function(Packet)
        if _G.Info.Debug_ShowPackets then _G.Logger.Debug("Получен   пакет S -> C [" .. ID .. "]") end
        Func(Packet)
    end)
end

-- Отправляет пакет на сервер
_G.Net.RemoteFire_CtS = function(ID : number, Packet)
    if _G.Info.Debug_ShowPackets then _G.Logger.Debug("Отправлен пакет C -> S [" .. ID .. "]") end
    _G.Main.AssertClient("RemoveFire_CtS")
    _G.Net.RemoteGet(ID):FireServer(Packet)
end

-- Отправляет пакет клиенту
_G.Net.RemoteFire_StC = function(ID : number, Player, Packet)
    if _G.Info.Debug_ShowPackets then _G.Logger.Debug("Отправлен пакет S -> C [" .. ID .. "]") end
    _G.Main.AssertServer("RemoveFire_StC")
    _G.Net.RemoteGet(ID):FireClient(Player, Packet)
end

-- Отправляет пакет всем клиентам
_G.Net.RemoteFire_StA = function(ID : number, Packet)
    if _G.Info.Debug_ShowPackets then _G.Logger.Debug("Отправлен пакет S -> A [" .. ID .. "]") end
    _G.Main.AssertServer("RemoveFire_StA")
    _G.Net.RemoteGet(ID):FireAllClients(Packet)
end

-- Инициализиует все ивенты
_G.Net.CreateAllRemotes = function()
    -- Создание Remotes
    for Key, Value in pairs(_G.Info.Remotes) do _G.Net.RemoteCreate(Value, Key) end
    _G.Logger.Info("Создано [" .. _G.Table.Count(_G.Info.Remotes) .. "] Remotes!")
end

return nil