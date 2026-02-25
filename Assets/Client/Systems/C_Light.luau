-- Работа со светом

local Script = {}

-- Остальные системы
Script.__Systems = nil
local Systems = nil

-- Загрузка системы
Script.Init = function(Systems__)
    Script.__Systems = Systems__
    Systems = Systems__
    Systems.Light = Script

    local S = game:GetService("Lighting")
    Script.__Service = S
    Script.__Bloom = S:WaitForChild("Bloom")

    -- Используется Realistic тип света!

    S.ClockTime = 14
    S.Brightness = 10
    S.OutdoorAmbient = Color3.new(0, 0, 0)
    S.EnvironmentSpecularScale = 1
    S.EnvironmentDiffuseScale = 0

    Script.__Bloom.Intensity = 0
end

-- Сервис света
Script.__Service = nil

-- Сервис Bloom
Script.__Bloom = nil

return Script