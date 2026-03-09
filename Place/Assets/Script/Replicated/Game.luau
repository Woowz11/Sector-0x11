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

        _G.Logger.Info("Игра запущена!")
    end

}

return nil