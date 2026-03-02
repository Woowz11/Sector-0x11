_G.Bootstrap = {}

-- Загрузка остальных скриптов
return function(SideServer : boolean, Scripts : table, Function_LoadOther)
    _G.Bootstrap.SideServer = SideServer
    
    local Folder_ReplicatedStorage = game:GetService("ReplicatedStorage")
    local Folder_Scripts           = SideServer and game:GetService("ServerScriptService") or game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts")

    local Message_Load = function(Script : string) _G.Logger.Info("[" .. _G.String.__PadFast("\"" .. Script .. "\"", 15, ' ') .. "]") end

    local Loaded_Logger = false

    local Loaded = {"Bootstrap"}
    local Load = function(ScriptName : string, Shared : boolean)
        local Prefix = Shared and "M" or (_G.Bootstrap.SideServer and "S" or "C")
        local Script = (Shared and Folder_ReplicatedStorage or Folder_Scripts):FindFirstChild(Prefix .. "_" .. ScriptName)
        if Script == nil then
            local ErrorMessage = "Не найден скрипт [\"" .. ScriptName .. "\", " .. tostring(Shared) .. "]!"
            if Loaded_Logger then _G.Logger.Error(ErrorMessage) else error(ErrorMessage) end
        end

        table.insert(Loaded, ScriptName)

        -- Сама загрузка скрипта
        require(Script)

        if Loaded_Logger then Message_Load(ScriptName) end
    end

    local Message_Start = function()
        Loaded_Logger = true

        _G.Logger.InfoAnyway("Добро пожаловать в " .. _G.Info.PlaceName .. ", версия: " .. _G.Info.PlaceVersion .. (_G.Info.Dev and " (DEV)" or "") .. (_G.Info.InStudio and " (STUDIO)" or ""))
        if not _G.Info.ShowDebug then _G.Logger.WarnAnyway("Отключен вывод сообщений в консоль!") end

        _G.Logger.Info("[ --------- [ Загрузка скриптов (" .. (SideServer and "S" or "C") .. ") ] --------- ]")

        for _, ScriptName in ipairs(Loaded) do Message_Load(ScriptName) end
    end

    local Message_End = function()
        _G.Logger.Info("[ ----------- [ Скрипты загружены ] ----------- ]")

        _G.Game.Load()
        Function_LoadOther()
    end

    local Load_Other = function()
        for _, Script in ipairs(Scripts) do
            Load(Script, false)
        end
    end

    -- -------------------------------------------------------------------------------------

    Load("Math"     , true)
    Load("String"   , true)
    Load("Table"    , true)
    Load("Service"  , true)
    Load("Info"     , true)
    Load("Main"     , true)
    Load("Logger"   , true) Message_Start()
    Load("Net"      , true)
    Load("Storage"  , true)
    Load("Transform", true)
    Load("Physic"   , true)
    Load("Game"     , true)
    Load_Other()            Message_End()
end