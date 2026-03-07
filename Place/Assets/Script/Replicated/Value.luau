--!strict
--!optimize 2
--!native

_G.Value = {
    Constant_Version = "0.0.3",
    Constant_Name    = "Sector 0x11",

    Debug_Log_ResourceLoading = false,
    Debug_Log_PacketSend = true,
    Debug_Log_PacketGet = true,

    Serivce_Game = game,

    Service_ReplicatedStorage = game:GetService("ReplicatedStorage"),
    Service_Players           = game:GetService("Players"          ),
    Service_Run               = game:GetService("RunService"       ),
    Service_StarterUI         = game:GetService("StarterGui"       ),
    Service_UserInput         = game:GetService("UserInputService" ),

    Game_Players      = {},
    Game_Players_Sync = {},

    Client_HasCharacter = false,
    Client_Alive = false,
    Client_Dead  = true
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

        -- Показывает отправку пакетов
        Debug_Log_PacketSend : boolean,
        -- Показывает получение пакетов
        Debug_Log_PacketGet : boolean,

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
        -- Управление
        Service_UserInput : UserInputService,

    --#endregion

    --#region Клиент (только на клиенте)

        -- Клиентский игрок
        Client_Player : Player,

        -- Камера
        Client_Camera : Camera,

        --#region Персонаж

            -- Тело игрока
            Client_Character : Model,

            -- Части тела
            Client_Head  : BasePart,
            Client_Neck  : BasePart,
            Client_BodyU : BasePart,
            Client_BodyD : BasePart,
            Client_ArmRU : BasePart,
            Client_ArmR  : BasePart,
            Client_ArmRD : BasePart,
            Client_ArmLU : BasePart,
            Client_ArmL  : BasePart,
            Client_ArmLD : BasePart,
            Client_LegRU : BasePart,
            Client_LegR  : BasePart,
            Client_LegRD : BasePart,
            Client_LegLU : BasePart,
            Client_LegL  : BasePart,
            Client_LegLD : BasePart,

            -- Коллайдеры
            Client_ColD : BasePart,
            Client_Col  : BasePart,

            -- Соеденения с частями тела
            Client_Motor_Head  : Motor6D,
            Client_Motor_Neck  : Motor6D,
            Client_Motor_BodyU : Motor6D,
            Client_Motor_BodyD : Motor6D,
            Client_Motor_ArmRU : Motor6D,
            Client_Motor_ArmR  : Motor6D,
            Client_Motor_ArmRD : Motor6D,
            Client_Motor_ArmLU : Motor6D,
            Client_Motor_ArmL  : Motor6D,
            Client_Motor_ArmLD : Motor6D,
            Client_Motor_LegRU : Motor6D,
            Client_Motor_LegR  : Motor6D,
            Client_Motor_LegRD : Motor6D,
            Client_Motor_LegLU : Motor6D,
            Client_Motor_LegL  : Motor6D,
            Client_Motor_LegLD : Motor6D,
            Client_Motor_Col   : Motor6D,

            -- Объект отвечающий за движение
            Client_MoveForce : LinearVelocity,

        --#endregion

        -- У игрока есть тело?
        Client_HasCharacter : boolean,

        -- Игрок живой?
        Client_Alive : boolean,
        -- Игрок мёртвый?
        Client_Dead : boolean,

        -- Направление движения
        Client_MovingAxis : Vector2,

        -- Скорость игрока
        Client_MovingSpeed : number,

    --#endregion

    --#region Сервер (только на сервере)

        -- бебе баба

    --#endregion

    --#region Игра

        -- Игроки на плейсе
        Game_Players : {[number] : Player},

        -- Игроки на плейсе (синхронизировано между сервером и клиентом)
        Game_Players_Sync : {[number] : Player},

    --#endregion

    --#region Ресурсы

        -- Объект тело игрока
        Resource_Character : Instance

    --#endregion
}

return nil