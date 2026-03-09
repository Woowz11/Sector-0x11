--!strict
--!optimize 2
--!native

_G.Physic = {

    -- Получает Part из модели или Part
    ModelPrimaryPartOrPart = function(Object : BasePart | Model) : BasePart?
        if Object:IsA("Model") then 
            if Object.PrimaryPart == nil then _G.Logger.Error("У модели нету PrimaryPart!") end
            return Object.PrimaryPart
        else return Object end
    end,

    -- Пускает луч
    Raycast = function(Start : Vector3, End : Vector3, Params : RaycastParams?, ColorBad : Color3?, ColorGood : Color3?) : RaycastResult
        local Result : RaycastResult? = workspace:Raycast(Start, End - Start, Params)
        if _G.Value.Debug_Draw_Raycast then
            _G.Gizmos.Line(Start, Result and Result.Position or End, Result and (ColorGood or Color3.new(0,1,0)) or (ColorBad or Color3.new(1,0,0)))
        end
        return Result
    end

}

return nil