--!strict
--!optimize 2
--!native

_G.Value = {
    Constant_Version = "0.0.3",
    Constant_Name    = "Sector 0x11",

    Service_ReplicatedStorage = game:GetService("ReplicatedStorage")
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

    --#endregion

    --#region Сервисы

        -- Папка "ReplicatedStorage"
        Service_ReplicatedStorage : ReplicatedStorage

    --#endregion
}

return nil