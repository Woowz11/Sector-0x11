-- Работа со светом

_G.Light = {}

_G.Light.DefaultLight = function()
    -- Используется Realistic тип света!

    _G.Service.Lighting.ClockTime = 14
    _G.Service.Lighting.Brightness = 10
    _G.Service.Lighting.OutdoorAmbient = Color3.new(0, 0, 0)
    _G.Service.Lighting.Ambient = Color3.new(0, 0, 0)
    _G.Service.Lighting.EnvironmentSpecularScale = 1
    _G.Service.Lighting.EnvironmentDiffuseScale = 0

    _G.Service.Lighting:WaitForChild("Bloom").Intensity = 0
end

return nil