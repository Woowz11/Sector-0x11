--!strict
--!optimize 2
--!native

_G.Value = {
    Constant_Version = "0.0.3",
    Constant_Name    = "Sector 0x11",

    Debug_Log_ResourceLoading = true,

    Serivce_Game = game,

    Service_ReplicatedStorage = game:GetService("ReplicatedStorage"),
    Service_Players           = game:GetService("Players"          ),
    Service_Run               = game:GetService("RunService"       ),
    Service_StarterUI         = game:GetService("StarterGui"       ),

    Game_Players = {}
} :: G_Value

type G_Value = {
    --#region Константы

        -- Название плейса
        Constant_Name : string,
        -- Версия плейса
        Constant_Version : string,

        -- Запущено на серверной стороне?
        Constant_ServerSide : boolean,
        -- Запущено на клиентской стороне?
        Constant_ClientSide : boolean,

        -- Время запуска
        Constant_StartTime : number,

    --#endregion

    --#region Отладка

        -- Показывает загрузку ресурсов
        Debug_Log_ResourceLoading : boolean,

    --#endregion

    --#region Сервисы

        -- Папка "ReplicatedStorage"
        Service_ReplicatedStorage : ReplicatedStorage,
        -- Игроки
        Service_Players : Players,
        -- Запуск
        Service_Run : RunService,
        -- Игра
        Serivce_Game : DataModel,
        -- Папка "StarterGUI"
        Service_StarterUI : StarterGui,

    --#endregion

    --#region Клиент

        -- Клиентский игрок
        Client_Player : Player,

    --#endregion

    --#region Сервер

        -- бебе баба

    --#endregion

    --#region Игра

        -- Игроки на плейсе
        Game_Players : {[number] : Player},

    --#endregion

    --#region Ресурсы

        -- Объект тело игрока
        Resource_Character : Instance

    --#endregion
}

return nil