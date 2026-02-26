-- Работа с персонажем

_G.Character = {}

-- Персонаж загружен?
_G.Character.Loaded = false

-- Персонаж
_G.Character.Character = nil

-- Части тела
_G.Character.Head  = nil
_G.Character.BodyU = nil
_G.Character.BodyD = nil
_G.Character.ArmRU = nil
_G.Character.ArmR  = nil
_G.Character.ArmRD = nil
_G.Character.ArmLU = nil
_G.Character.ArmL  = nil
_G.Character.ArmLD = nil
_G.Character.LegRU = nil
_G.Character.LegR  = nil
_G.Character.LegRD = nil
_G.Character.LegLU = nil
_G.Character.LegL  = nil
_G.Character.LegLD = nil

-- Коллайдер
_G.Character.Collider = nil

-- Применяет персонажа
_G.Character.ApplyCharacter = function()
    _G.Character.Character = _G.Client.Player.Character

    _G.Character.Collider = _G.Character.Character:WaitForChild("Collider")

    _G.Character.Head  = _G.Character.Character:WaitForChild("Head"   )
    _G.Character.BodyU = _G.Character.Character:WaitForChild("Body U" )
    _G.Character.BodyD = _G.Character.Character:WaitForChild("Body D" )
    _G.Character.ArmRU = _G.Character.Character:WaitForChild("Arm R U")
    _G.Character.ArmR  = _G.Character.Character:WaitForChild("Arm R"  )
    _G.Character.ArmRD = _G.Character.Character:WaitForChild("Arm R D")
    _G.Character.ArmLU = _G.Character.Character:WaitForChild("Arm L U")
    _G.Character.ArmL  = _G.Character.Character:WaitForChild("Arm L"  )
    _G.Character.ArmLD = _G.Character.Character:WaitForChild("Arm L D")
    _G.Character.LegRU = _G.Character.Character:WaitForChild("Leg R U")
    _G.Character.LegR  = _G.Character.Character:WaitForChild("Leg R"  )
    _G.Character.LegRD = _G.Character.Character:WaitForChild("Leg R D")
    _G.Character.LegLU = _G.Character.Character:WaitForChild("Leg L U")
    _G.Character.LegL  = _G.Character.Character:WaitForChild("Leg L"  )
    _G.Character.LegLD = _G.Character.Character:WaitForChild("Leg L D")

    _G.Client.CreateCamera()

    _G.Character.Loaded = true
end

return nil