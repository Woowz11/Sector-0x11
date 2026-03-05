--!strict
--!optimize 2
--!native

_G.Game = {

    -- Дополнительные папки
    Folders = {},

    -- Запускает игру (вызывается до запуска сервера и клиента)
    Launch = function()
        _G.Logger.System("Добро пожаловать на " .. _G.Value.Constant_Name .. " (" .. _G.Value.Constant_Version .. ")!")

        --#region Создание временных папок

            _G.Game.Folders.Data    = _G.Instance.CreateSync("Folder", "__Data" , workspace                         )
            _G.Game.Folders.Players = _G.Instance.CreateSync("Folder", "Players", _G.Game.Folders.Data              )
            _G.Game.Folders.Net     = _G.Instance.CreateSync("Folder", "__Net"  , _G.Value.Service_ReplicatedStorage)

        --#endregion

        _G.Resource.LoadAll()

        _G.Net.Launch()

        _G.Logger.Info("Игра запущена!")
    end

}

return nil