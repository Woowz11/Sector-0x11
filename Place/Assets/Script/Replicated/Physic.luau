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
    end

}

return nil