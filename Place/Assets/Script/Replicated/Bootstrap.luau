--!strict
--!optimize 2
--!native

return function(ServerSide : boolean)
    local Scripts_Replicated = { "Value" }

    print("<—————————— ( Загрузка " .. (ServerSide and "S" or "C") .. " ) ——————————>")
    print("")

    -- Загружает скрипт
    local Load = function(Script : string, Parent : string)
        print(Script)
        require(Parent .. "/" .. Script)
    end

    --#region Загрузка скриптов из Replicated
        print("Bootstrap") -- Bootstrap типо загрузился
        for _, Script in ipairs(Scripts_Replicated) do
            Load(Script, "@game/ReplicatedStorage/Script")
        end
    --#endregion

    _G.Value.Constant_ServerSide =     ServerSide
    _G.Value.Constant_ClientSide = not ServerSide

    print("")
    print("<————————————————————————————————————>")
end