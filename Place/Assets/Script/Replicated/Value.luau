--!strict
--!optimize 2
--!native

_G.Value = {

    --#region Константы

        Info_Version = "0.0.4",
        Info_Name    = "Sector 0x11",

        Debug_Log_ResourceLoading = true,
        Debug_Log_PacketSend = 1,
        Debug_Log_PacketGet = 1,
        Debug_Draw_Raycast = false,

        Character_Rotation_Head_Limit = Vector2.new(-math.rad(70), math.rad(90)),
        Client_Sensitivity = 0.006,
        Client_JumpPower = 15,

    --#endregion

    Serivce_Game = game,

    Service_ReplicatedStorage = game:GetService("ReplicatedStorage"),
    Service_Players           = game:GetService("Players"          ),
    Service_Run               = game:GetService("RunService"       ),
    Service_StarterUI         = game:GetService("StarterGui"       ),
    Service_UserInput         = game:GetService("UserInputService" ),
    Service_ServerStorage     = game:GetService("ServerStorage"    ),

    Game_Players      = {},
    Game_Players_Sync = {},
    Game_Characters   = {},
    Game_ServerInfo   = {
        Clients = {}
    },

    Client_HasCharacter = false,
    Client_Alive = false,
    Client_Dead  = true,
    Client_Info = {},

    Interface_ShowCursor = true,
    Interface_CursorLock = false,

    Other_CursorLock = true,
    Other_CameraType = 0,

    Input_PressedKeys = {},

    Character_Rotation_Head = 0,
    Character_Rotation = 0,

    Game_Time = 0

} :: Type_Value

type Type_Value = {

    --#region Информация

        -- Название плейса
        Info_Name : string,
        -- Версия плейса
        Info_Version : string,

        -- Запущено на серверной стороне?
        Info_ServerSide : boolean,
        -- Запущено на клиентской стороне?
        Info_ClientSide : boolean,

        -- Время запуска
        Info_StartTime : number,

    --#endregion

    --#region Отладка

        -- Показывает загрузку ресурсов
        Debug_Log_ResourceLoading : boolean,

        -- Показывает отправку пакетов (0 - Ничего, 1 - Нечастые, 2 - Все)
        Debug_Log_PacketSend : number,
        -- Показывает получение пакетов (0 - Ничего, 1 - Нечастые, 2 - Все)
        Debug_Log_PacketGet : number,

        -- Отображать лучи
        Debug_Draw_Raycast : boolean,

    --#endregion

    --#region Сервисы

        -- Папка "ReplicatedStorage"
        Service_ReplicatedStorage : ReplicatedStorage,
        -- Папка "ServerStorage"
        Service_ServerStorage : ServerStorage,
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

    --#region Игра

        -- Игроки на плейсе
        Game_Players : {[number] : Player},

        -- Игроки на плейсе (синхронизировано между сервером и клиентом)
        Game_Players_Sync : {[number] : Player},

        -- Персонажы игроков
        Game_Characters : {[Player] : Model},

        -- Сколько секунд уже существует?
        Game_Time : number,

        -- Информация об сервере
        Game_Server : Type_ServerInfo,

    --#endregion

    --#region Ресурсы

        -- Объект тело игрока
        Resource_Character : Instance,

    --#endregion

    -- ===========================================================================
    -- Только на клиенте

    --#region Клиент

        -- Клиентский игрок
        Client_Player : Player,

        -- Камера
        Client_Camera : Camera,

        -- У игрока есть тело?
        Client_HasCharacter : boolean,

        -- Игрок живой?
        Client_Alive : boolean,
        -- Игрок мёртвый?
        Client_Dead : boolean,

        -- Направление движения
        Client_MovingAxis : Vector2,

        -- Направление движения (повёрнутое)
        Client_MovingAxisRotated : Vector3,

        -- Направление движения (финальное, с скоростью)
        Client_MovingDirection : Vector3,

        -- Игрок двигается?
        Client_Moving : boolean,

        -- Скорость игрока
        Client_MovingSpeed : number,

        -- Сила прыжка
        Client_JumpPower : number,

        -- Сенса мыши
        Client_Sensitivity : number,

        -- Пол под ногами игрока
        Client_Raycast_Ground : RaycastParams?,

        -- Градус пола
        Client_GroundAngle : number,

        -- Информация об клиенте
        Client_Info : Type_ClientInfo,

    --#endregion

    --#region Персонаж

        -- Тело игрока
        Character_Character : Model,

        -- Части тела
        Character_Head  : BasePart,
        Character_Neck  : BasePart,
        Character_BodyU : BasePart,
        Character_BodyD : BasePart,
        Character_ArmRU : BasePart,
        Character_ArmR  : BasePart,
        Character_ArmRD : BasePart,
        Character_ArmLU : BasePart,
        Character_ArmL  : BasePart,
        Character_ArmLD : BasePart,
        Character_LegRU : BasePart,
        Character_LegR  : BasePart,
        Character_LegRD : BasePart,
        Character_LegLU : BasePart,
        Character_LegL  : BasePart,
        Character_LegLD : BasePart,

        -- Коллайдеры
        Character_ColD : BasePart,
        Character_Col  : BasePart,

        -- Соеденения с частями тела
        Character_Motor_Head  : Motor6D,
        Character_Motor_Neck  : Motor6D,
        Character_Motor_BodyU : Motor6D,
        Character_Motor_BodyD : Motor6D,
        Character_Motor_ArmRU : Motor6D,
        Character_Motor_ArmR  : Motor6D,
        Character_Motor_ArmRD : Motor6D,
        Character_Motor_ArmLU : Motor6D,
        Character_Motor_ArmL  : Motor6D,
        Character_Motor_ArmLD : Motor6D,
        Character_Motor_LegRU : Motor6D,
        Character_Motor_LegR  : Motor6D,
        Character_Motor_LegRD : Motor6D,
        Character_Motor_LegLU : Motor6D,
        Character_Motor_LegL  : Motor6D,
        Character_Motor_LegLD : Motor6D,
        Character_Motor_Col   : Motor6D,

        -- Позиция глаз
        Character_Eyes : Attachment,

        -- Объект отвечающий за движение
        Character_MoveForce : LinearVelocity,

        -- Лимит поворота головы по Pitch
        Character_Rotation_Head_Limit : Vector2,

        -- Поворот головы Pitch
        Character_Rotation_Head : number,

        -- Поворот персонажа Yaw
        Character_Rotation : number,

    --#endregion

    --#region Интерфейс

        -- Отображать курсор?
        Interface_ShowCursor : boolean,

        -- Центрировать курсор?
        Interface_CursorLock : boolean,
    
    --#endregion

    --#region Управление

        -- Мышь
        Input_Mouse : Mouse,

        -- Нажатые клавиши
        Input_PressedKeys : {[Enum.KeyCode] : boolean},
        
        -- Позиция мыши
        Input_MousePosition : Vector2,

    --#endregion

    --#region Остальное

        -- Заблокировать курсор в центре?
        Other_CursorLock : boolean,
        -- Вид от камеры, 0 - Первое лицо, 1 - Третье лицо, 2 - Третье лицо спереди
        Other_CameraType : number,

    --#endregion

    -- ===========================================================================
    -- Только на сервере

    --#region Сервер

        -- бебе баба

    --#endregion
    
}

-- Пакет с информацией об клиенте
type Type_ClientInfo = {

}

-- Пакет с информацией об сервере
type Type_ServerInfo = {
    -- Клиенты
    Clients : {[number] : Type_ClientInfo},
}

return nil