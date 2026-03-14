-- By Woowz11

--!strict
--!optimize 2
--!native



_G.Buffer = {

    -- Запись
    Write = {
        Base = function()

        end,

        Physic_Action = function(Type : number)

        end,

        Physic_Action_Impulse = function(Object : BasePart, Impulse : Vector3)
            return _G.Buffer.Write.Physic_Action(0, {}, {Object, Impulse.X, Impulse.Y, Impulse.Z})
        end
    },

    -- Чтение
    Read = {
        Base = function()

        end,

        Physic_Action_Impulse = function()

        end
    }

}

return nil