-- Работа со светом

_G.Light = {}

-- Свечение
_G.Light.Bloom = nil

_G.Light.DefaultLight = function()
    -- Используется Realistic тип света!
    -- PrioritizeLightingQuality = true

    _G.Service.Lighting.ClockTime = 14
    _G.Service.Lighting.Brightness = 10
    _G.Service.Lighting.OutdoorAmbient = Color3.new(0, 0, 0)
    _G.Service.Lighting.Ambient = Color3.new(0, 0, 0)
    _G.Service.Lighting.EnvironmentSpecularScale = 1
    _G.Service.Lighting.EnvironmentDiffuseScale = 0
    _G.Service.Lighting.ShadowSoftness = 0

    _G.Light.Bloom = _G.Service.Lighting:WaitForChild("Bloom")
    if _G.Light.Bloom == nil then _G.Logger.Error("У света должен быть Bloom!") end
    _G.Light.Bloom.Intensity = 1
    _G.Light.Bloom.Size      = 56
    _G.Light.Bloom.Threshold = 3
end

return nil