--!strict
--!optimize 2
--!native

_G.Value = {
    Constant_Version = "0.0.3",
    Constant_Name    = "Sector 0x11"
} :: G_Value

type G_Value = {
    -- Название плейса
    Constant_Name : string,
    -- Версия плейса
    Constant_Version : string,

    -- Запущено на серверной стороне?
    Constant_ServerSide : boolean,
    -- Запущено на клиентской стороне?
    Constant_ClientSide : boolean
}

return nil