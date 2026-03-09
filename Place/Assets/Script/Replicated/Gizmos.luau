--!strict
--!optimize 2
--!native

local __Terrain = workspace.Terrain
local __Camera  = workspace.CurrentCamera

_G.Gizmos = {

    -- Создано элементов
    __Created = 0,

    -- Пул линий
    __LinePool   = {},
    -- Пул активных линий
    __LineActive = {},

    -- Получить линию из пула
    __GetLine = function() : LineHandleAdornment
        local Line = table.remove(_G.Gizmos.__LinePool)

        if Line then return Line end

        Line = _G.Instance.Create("LineHandleAdornment", _G.Game.Folders.Gizmos, "Line " .. _G.Gizmos.__Created)
        _G.Gizmos.__Created += 1

        Line.AlwaysOnTop = true
        Line.AdornCullingMode = Enum.AdornCullingMode.Automatic
        Line.Visible = false
        Line.Adornee = __Terrain
        Line.ZIndex = -1

        return Line
    end,

    -- Пул линий
    __PointPool   = {},
    -- Пул активных линий
    __PointActive = {},

    -- Получить линию из пула
    __GetPoint = function() : SphereHandleAdornment
        local Point = table.remove(_G.Gizmos.__PointPool)

        if Point then return Point end

        Point = _G.Instance.Create("SphereHandleAdornment", _G.Game.Folders.Gizmos, "Point " .. _G.Gizmos.__Created)
        _G.Gizmos.__Created += 1

        Point.AlwaysOnTop = true
        Point.AdornCullingMode = Enum.AdornCullingMode.Automatic
        Point.Visible = false
        Point.Adornee = __Terrain
        Point.ZIndex = -1

        return Point
    end,

    -- ===========================================================================

    -- Рисует линию
    Line = function(Start : Vector3, End : Vector3, Color : Color3?, Transparent : number?, Thickness : number?) : LineHandleAdornment
        local Line = _G.Gizmos.__GetLine()
        table.insert(_G.Gizmos.__LineActive, Line)

        Thickness = Thickness or 10
        Thickness *= 0.075

        local Distance = (__Camera.CFrame.Position - ((Start + End) * 0.5)).Magnitude
        Thickness *= Distance

        Line.Visible = true
        Line.Thickness = Thickness
        Line.Color3 = Color or Color3.new(1, 1, 1)
        Line.Transparency = Transparent or 0

        local Direction = End - Start
        Line.CFrame = CFrame.lookAt(Start, End)
        Line.Length = Direction.Magnitude

        return Line
    end,

    -- Рисует точку
    Point = function(Position : Vector3, Color : Color3?, Transparent : number?, Radius : number?) : SphereHandleAdornment
        local Point = _G.Gizmos.__GetPoint()
        table.insert(_G.Gizmos.__PointActive, Point)

        Radius = Radius or 10
        Radius *= 0.001

        local Distance = (__Camera.CFrame.Position - Position).Magnitude
        Radius *= Distance

        Point.Visible = true
        Point.Radius = Radius
        Point.Color3 = Color or Color3.new(1, 1, 1)
        Point.Transparency = Transparent or 0

        Point.CFrame = CFrame.new(Position)

        return Point
    end,

    -- Уничтожает всё нарисованное
    ClearAll = function()
        for i = 1, #_G.Gizmos.__LineActive do
            local Line = _G.Gizmos.__LineActive[i]
            Line.Visible = false
            table.insert(_G.Gizmos.__LinePool, Line)
        end
        table.clear(_G.Gizmos.__LineActive)

        for i = 1, #_G.Gizmos.__PointActive do
            local Point = _G.Gizmos.__PointActive[i]
            Point.Visible = false
            table.insert(_G.Gizmos.__PointPool, Point)
        end
        table.clear(_G.Gizmos.__PointActive)
    end

}

return nil