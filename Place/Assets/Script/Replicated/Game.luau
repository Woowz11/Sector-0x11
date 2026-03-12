--!strict
--!optimize 2
--!native

_G.Game = {

    -- Дополнительные папки
    Folders = {},

    -- Запускает игру (вызывается до запуска сервера и клиента)
    Launch = function()
        _G.Logger.System("Добро пожаловать на " .. _G.Value.Info_Name .. " (" .. _G.Value.Info_Version .. ")!")

        --#region Создание временных папок

            -- Указывается камера для того, что-бы сервер автоматически не реплицировал содержимое на клиенты

            _G.Game.Folders.Data     = _G.Instance.GetOrCreate("Folder", "__Data"  , workspace                         )
            _G.Game.Folders.Players  = _G.Instance.GetOrCreate("Folder", "Players" , _G.Game.Folders.Data              )
            _G.Game.Folders.Net      = _G.Instance.GetOrCreate("Folder", "__Net"   , _G.Value.Service_ReplicatedStorage)
            _G.Game.Folders.StorageR = _G.Instance.GetOrCreate("Folder", "Storage" , _G.Value.Service_ReplicatedStorage)
            _G.Game.Folders.StorageS = _G.Instance.GetOrCreate("Folder", "Storage" , _G.Value.Service_ServerStorage    )
            _G.Game.Folders.Gizmos   = _G.Instance.GetOrCreate("Folder", "__Gizmos", workspace.CurrentCamera           )
            _G.Game.Folders.GizmosU  = _G.Instance.GetOrCreate("Folder", "Used"    , _G.Game.Folders.Gizmos            )

        --#endregion

        _G.Resource.LoadAll()

        _G.Net.Launch()

        _G.Game.Update(0)

        _G.Logger.Info("Игра запущена!")
    end,

    -- Обновляется на сервере и на клиенте
    Update = function(DT : number)
        _G.Value.Game_Time_Life += DT
        if _G.Value.Info_ServerSide then
            _G.Value.Game_Time_World += DT
            if _G.Value.Game_ServerInfo then
                _G.Value.Game_ServerInfo.WorldTime = _G.Value.Game_Time_World
            end
        else
            _G.Value.Game_Time_World = _G.Value.Game_ServerInfo.WorldTime or 0
        end

        local MS = tick()
        MS = math.floor((MS - math.floor(MS)) * 1000)

        _G.Value.Game_Time_UTC = os.date("!*t", os.time())
        _G.Value.Game_Time_UTC.ms = MS

        _G.Value.Game_Time_Moscow = _G.Game.TimeOffset(_G.Value.Game_Time_UTC, 3)

        _G.Value.Game_Time_Game = table.clone(_G.Value.Game_Time_Moscow)
        _G.Value.Game_Time_Game.year += 121

        _G.Value.Game_Time_Future = table.clone(_G.Value.Game_Time_Moscow)
        _G.Value.Game_Time_Future.year += 1686
    end,

    -- Сдвигает время
    TimeOffset = function(Time : {}, Hour : number) : {}
        local Result = table.clone(Time)
        Result.hour += Hour

        if Result.hour >= 24 then
            Result.hour -= 24
            Result.day += 1

            local DaysInMouth
            if Result.mouth == 2 then
                if (Result.year % 4 == 0 and Result.year % 100 ~= 0) or (Result.year % 400 == 0) then
                    DaysInMouth = 29
                else
                    DaysInMouth = 28
                end
            elseif Result.mouth == 4 or Result.mouth == 6 or Result.mouth == 9 or Result.mouth == 11 then
                DaysInMouth = 30
            else
                DaysInMouth = 31
            end

            if Result.day > DaysInMouth then
                Result.day = 1
                Result.mouth += 1
                if Result.mouth > 12 then
                    Result.mouth = 1
                    Result.year += 1
                end
            end
        end

        return Result
    end

}

return nil