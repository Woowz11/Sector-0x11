-- Работа со светом

local Light = {}

-- Загрузка системы
Light.Init = function()
    _G.Light = Light

    local S = game:GetService("Lighting")
    Light.__Service = S
    Light.__Bloom = S:WaitForChild("Bloom")

    -- Используется Realistic тип света!

    S.ClockTime = 14
    S.Brightness = 10
    S.OutdoorAmbient = Color3.new(0, 0, 0)
    S.EnvironmentSpecularScale = 1
    S.EnvironmentDiffuseScale = 0

    Light.__Bloom.Intensity = 0
end

-- Сервис света
Light.__Service = nil

-- Bloom
Light.__Bloom = nil

return Light