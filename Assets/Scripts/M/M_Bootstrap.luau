_G.Bootstrap = {}

-- Загрузка остальных скриптов
return function(SideServer : boolean, Scripts : table)
    _G.Bootstrap.SideServer = SideServer
    
    _G.Bootstrap.Folder_ReplicatedStorage = game:GetService("ReplicatedStorage")
    _G.Bootstrap.Folder_Scripts           = SideServer and game:GetService("ServerScriptService") or game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts")

    local LoadMessage = function(Script : string) _G.Logger.Info("[" .. _G.String.__PadFast("\"" .. Script .. "\"", 15, ' ') .. "]") end

    local Load = function(ScriptName : string, Shared : boolean)
        local Prefix = Shared and "M" or (_G.Bootstrap.SideServer and "S" or "C")
        local Script = (Shared and _G.Bootstrap.Folder_ReplicatedStorage or _G.Bootstrap.Folder_Scripts):FindFirstChild(Prefix .. "_" .. ScriptName)
        if Script == nil then
            local ErrorMessage = "Не найден скрипт [\"" .. ScriptName .. "\", " .. tostring(Shared) .. "]!"
            if _G.Bootstrap.Loaded_Logger then _G.Logger.Error(ErrorMessage) else error(ErrorMessage) end
        end

        require(Script)

        if _G.Bootstrap.Loaded_Logger then LoadMessage(ScriptName) end
    end

    Load("Main"    , true)
    Load("Table"   , true)
    Load("Service" , true)
    Load("Constant", true)
    Load("String"  , true)
    Load("Logger"  , true)
    _G.Bootstrap.Loaded_Logger = true

    _G.Logger.InfoAnyway("Добро пожаловать в " .. _G.Constant.PlaceName .. ", версия: " .. _G.Constant.PlaceVersion .. (_G.Constant.Dev and " (DEV)" or "") .. (_G.Constant.InStudio and " (STUDIO)" or ""))
    if not _G.Constant.ShowDebug then _G.Logger.WarnAnyway("Отключен вывод сообщений в консоль!") end

    _G.Logger.Info("[ --------- [ Загрузка скриптов (" .. (SideServer and "S" or "C") .. ") ] --------- ]")

    LoadMessage("Bootstrap")
    LoadMessage("Main"     )
    LoadMessage("Table"    )
    LoadMessage("Service"  )
    LoadMessage("Constant" )
    LoadMessage("String"   )
    LoadMessage("Logger"   )

    Load("Data"    , true)
    Load("Storage" , true)
    Load("CFrame"  , true)
    Load("Joint"   , true)
    Load("Game"    , true)

    for _, Script in ipairs(Scripts) do
        Load(Script, false)
    end

    _G.Logger.Info("[ ----------- [ Скрипты загружены ] ----------- ]")

    _G.Storage.CreateWorld()
    _G.Storage.CreateAllRemotes()
    _G.Storage.LoadPrefabs()
end