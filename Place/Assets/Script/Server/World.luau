--!strict
--!optimize 2
--!native

_G.World = {

    -- Загружает мир
    Launch = function()
        -- Рост игрока 5 stud = 2 метра
        workspace.Gravity = 24.5

        for _, Object in ipairs(workspace:GetDescendants()) do
            if Object:IsA("BasePart") then
                
                _G.World.TransformParts.TryAdd(Object)

            end
        end

        _G.Logger.Info("Мир загружен!")
    end,

    -- Выгружает мир
    Stop = function()
        _G.World.TransformParts.Stop()
    end,

    -- Обновляет мир
    Step = function(DT : number)
        _G.World.TransformParts.Step(DT)
    end
}

return nil