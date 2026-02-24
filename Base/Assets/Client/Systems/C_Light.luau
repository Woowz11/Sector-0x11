-- Работа со светом

local Script = {}

-- Остальные системы
Script.__Systems = nil

-- Загрузка системы
Script.Init = function(Systems)
    Script.__Systems = Systems
    Systems.Light = Script

    -- Используется Realistic тип света!

    local S = Script.__Service
    Script.__Bloom = S:WaitForChild("Bloom")

    S.ClockTime = 0
    S.OutdoorAmbient = Color3.new(0, 0, 0)
    S.EnvironmentSpecularScale = 1
    S.EnvironmentDiffuseScale = 0

    Script.__Bloom.Intensity = 0
end

-- Сервис света
Script.__Service = game:GetService("Lighting")

-- Сервис Bloom
Script.__Bloom = nil

return Script