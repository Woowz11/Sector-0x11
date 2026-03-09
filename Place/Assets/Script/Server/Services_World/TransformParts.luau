--!strict
--!optimize 2
--!native

--[[

Rotate       [bool]   - Вращает объект каждый тик
Rotate_Pitch [number] - Скорость вращения по Pitch
Rotate_Yaw   [number] - Скорость вращения по Yaw
Rotate_Roll  [number] - Скорость вращения по Roll

]]

local S_Rotate = {}

_G.World.TransformParts = {

    -- Пытается добавить объект в систему
    TryAdd = function(Object : BasePart)
        if Object:GetAttribute("Rotate") ~= nil then table.insert(S_Rotate, Object) Object.Anchored = true end
    end,

    -- Пытается удалить объект из системы
    TryRemove = function(Object : BasePart)
        if Object:GetAttribute("Rotate") ~= nil then table.remove(S_Rotate, Object) end
    end,

    -- Очищает всю систему
    ClearAll = function()
        table.clear(S_Rotate)
    end,

    -- Обновляет систему
    Step = function(DT : number)
        for _, Object : BasePart in ipairs(S_Rotate) do
            if Object:GetAttribute("Rotate") then
                local OldCFrame = Object.CFrame
                Object.CFrame = _G.Transform.RotatePYR(OldCFrame, (Object:GetAttribute("Rotate_Pitch") or 0) * DT, (Object:GetAttribute("Rotate_Yaw") or 0) * DT, (Object:GetAttribute("Rotate_Roll") or 0) * DT)
                
                -- Симулирование вращения для физики
                local Axis, Angle = OldCFrame:ToObjectSpace(Object.CFrame):ToAxisAngle()
                Object.AssemblyAngularVelocity = Axis * (Angle / DT)
            end
        end
    end

}

return nil