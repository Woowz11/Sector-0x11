--!strict
--!optimize 2
--!native

-- Пакеты (сервер -> клиент)
_G.Enum.PacketID_StC = table.freeze({
    CharacterCreated = 1
})

-- Пакеты (клиент -> сервер)
_G.Enum.PacketID_CtS = table.freeze({
    ClientReady = 1
})

local Enum_PacketID_StC_Invert = {}
for K, V in pairs(_G.Enum.PacketID_StC) do Enum_PacketID_StC_Invert[V] = K end
local Enum_PacketID_CtS_Invert = {}
for K, V in pairs(_G.Enum.PacketID_CtS) do Enum_PacketID_CtS_Invert[V] = K end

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
                if _G.Value.Debug_Log_PacketGet then _G.Logger.Debug("Получен   пакет [" .. Enum_PacketID_CtS_Invert[PacketID] .. "] C🟦 → S🟧 | " .. tostring(Data)) end
                local Handler = _G.Net.Handlers_CtS[PacketID]
                if Handler then
                    Handler(Player, Data)
                else
                    _G.Logger.Error("Вызван ивент CtS [" .. PacketID .. "], но Handler на такой ивент нету!")
                end
            end)
        else
            _G.Net.RemoteEvent_StC.OnClientEvent:Connect(function(PacketID : number, Data : any)
                if _G.Value.Debug_Log_PacketGet then _G.Logger.Debug("Получен   пакет [" .. Enum_PacketID_StC_Invert[PacketID] .. "] S🟧 → C🟦 | " .. tostring(Data)) end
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
        if _G.Value.Constant_ClientSide then _G.Logger.Error("Невозможно отправить пакет StC [" .. Enum_PacketID_StC_Invert[PacketID] .. "], потому-что вызывается на клиенте!") end
        if _G.Value.Debug_Log_PacketSend then _G.Logger.Debug("Отправлен пакет [" .. Enum_PacketID_StC_Invert[PacketID] .. "] S🟧 → C🟦 | " .. tostring(Data)) end
        _G.Net.RemoteEvent_StC:FireClient(Player, PacketID, Data)
    end,

    -- Клиент отправляет пакет серверу
    Send_CtS = function(PacketID : number, Data : any)
        if _G.Value.Constant_ServerSide then _G.Logger.Error("Невозможно отправить пакет CtS [" .. Enum_PacketID_StC_Invert[PacketID] .. "], потому-что вызывается на сервере!") end
        if _G.Value.Debug_Log_PacketSend then _G.Logger.Debug("Отправлен пакет [" .. Enum_PacketID_CtS_Invert[PacketID] .. "] C🟦 → S🟧 | " .. tostring(Data)) end
        _G.Net.RemoteEvent_CtS:FireServer(PacketID, Data)
    end,

    -- Соеденяет получение пакета сервер -> клиент
    Connect_StC = function(PacketID : number, Callback : (any) -> ())
        if _G.Value.Constant_ServerSide then _G.Logger.Error("Невозможно сделать получение пакета StC [" .. Enum_PacketID_StC_Invert[PacketID] .. "], потому-что вызывается на сервере!") end
        _G.Net.Handlers_StC[PacketID] = Callback
    end,

    -- Соеденяет получение пакета клиент -> сервер
    Connect_CtS = function(PacketID : number, Callback : (Player, any) -> ())
        if _G.Value.Constant_ClientSide then _G.Logger.Error("Невозможно сделать получение пакета CtS [" .. Enum_PacketID_StC_Invert[PacketID] .. "], потому-что вызывается на клиенте!") end
        _G.Net.Handlers_CtS[PacketID] = Callback
    end,

    -- Устанавливает владельца для обработки физики объекта
    SetPhysicOwner = function(Object : BasePart | Model, Player : Player?)
        Object = _G.Physic.ModelPrimaryPartOrPart(Object)

        if _G.Value.Constant_ClientSide then _G.Logger.Error("Владельца для обработки физики объекта можно устанавливать только на сервере!") end
        if Player == nil then
            Object:SetNetworkOwnershipAuto()
        else
            Object:SetNetworkOwner(Player)
        end
    end

}

return nil