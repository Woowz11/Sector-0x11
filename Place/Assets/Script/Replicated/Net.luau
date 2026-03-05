--!strict
--!optimize 2
--!native

_G.Net = {

    -- RemoteEvent (сервер -> клиент)
    RemoteEvent_StC = nil,
    -- RemoteEvent (клиент -> сервер)
    RemoteEvent_CtS = nil,

    -- События для RemoteEvent (сервер -> клиент)
    Handlers_StC = {} :: {[number] : (any) -> ()},
    -- События для RemoteEvent (клиент -> сервер)
    Handlers_CtS = {} :: {[number] : (Player, any) -> ()},

    -- Запускает синхронизацию
    Launch = function()
        _G.Net.RemoteEvent_StC = _G.Instance.CreateSync("RemoteEvent", "RemoteEvent_StC", _G.Game.Folders.Net)
        _G.Net.RemoteEvent_CtS = _G.Instance.CreateSync("RemoteEvent", "RemoteEvent_CtS", _G.Game.Folders.Net)

        if _G.Value.Constant_ServerSide then
            _G.Net.RemoteEvent_CtS.OnServerEvent:Connect(function(Player : Player, PacketID : number, Data : any)
                local Handler = _G.Net.Handlers_CtS[PacketID]
                if Handler then
                    Handler(Player, Data)
                else
                    _G.Logger.Error("Вызван ивент CtS [" .. PacketID .. "], но Handler на такой ивент нету!")
                end
            end)
        else
            _G.Net.RemoteEvent_StC.OnClientEvent:Connect(function(PacketID : number, Data : any)
                local Handler = _G.Net.Handlers_StC[PacketID]
                if Handler then
                    Handler(Data)
                else
                    _G.Logger.Error("Вызван ивент StC [" .. PacketID .. "], но Handler на такой ивент нету!")
                end
            end)
        end
    end,

    -- Сервер отправляет пакет клиенту
    Send_StC = function(Player : Player, PacketID : number, Data : any)
        _G.Net.RemoteEvent_StC:FireClient(Player, PacketID, Data)
    end,

    -- Сервер отправляет пакет ко всем клиентам
    Send_StA = function(PacketID : number, Data : any)
        _G.Net.RemoteEvent_StC:FireAllClients(PacketID, Data)
    end,

    -- Клиент отправляет пакет серверу
    Send_CtS = function(PacketID : number, Data : any)
        _G.Net.RemoteEvent_CtS:FireServer(PacketID, Data)
    end,

    -- Соеденяет получение пакета сервер -> клиент
    Connect_StC = function(PacketID : number, Callback : (any) -> ())
        _G.Net.Handlers_StC[PacketID] = Callback
    end,

    -- Соеденяет получение пакета клиент -> сервер
    Connect_CtS = function(PacketID : number, Callback : (Player, any) -> ())
        _G.Net.Handlers_CtS[PacketID] = Callback
    end

}

-- Пакеты (сервер -> клиент)
_G.Enum.PacketID_StC = table.freeze({

})

-- Пакеты (клиент -> сервер)
_G.Enum.PacketID_CtS = table.freeze({
    Test = 1
})

return nil