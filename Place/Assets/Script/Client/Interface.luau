--!strict
--!optimize 2
--!native

_G.Interface = {

    -- Запускает интерфейс
    Launch = function()
        _G.Value.Service_StarterUI:SetCoreGuiEnabled(Enum.CoreGuiType.All, false) -- Отключает дефолтный интерфейс
    end

}

return nil