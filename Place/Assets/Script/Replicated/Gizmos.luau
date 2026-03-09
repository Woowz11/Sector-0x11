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
    Line = function(Start : Vector3, End : Vector3, Color : Color3?, Transparent : number?, Thickness : number?, CameraAutoSize : boolean?) : LineHandleAdornment
        local Line = _G.Gizmos.__GetLine()
        Line.Parent = _G.Game.Folders.GizmosU
        table.insert(_G.Gizmos.__LineActive, Line)

        Thickness = Thickness or 10

        if CameraAutoSize == nil then CameraAutoSize = true end

        if CameraAutoSize then
            Thickness *= 0.075
            Thickness *= (__Camera.CFrame.Position - ((Start + End) * 0.5)).Magnitude
        end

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
    Point = function(Position : Vector3, Color : Color3?, Transparent : number?, Diameter : number?, CameraAutoSize : boolean?) : SphereHandleAdornment
        local Point = _G.Gizmos.__GetPoint()
        Point.Parent = _G.Game.Folders.GizmosU
        table.insert(_G.Gizmos.__PointActive, Point)

        Diameter = Diameter or 10

        if CameraAutoSize == nil then CameraAutoSize = true end
        
        if CameraAutoSize then
            Diameter *= 0.001
            Diameter *=(__Camera.CFrame.Position - Position).Magnitude
        end

        Point.Visible = true
        Point.Radius = Diameter * 0.5
        Point.Color3 = Color or Color3.new(1, 1, 1)
        Point.Transparency = Transparent or 0

        Point.CFrame = CFrame.new(Position)

        return Point
    end,

    -- Рисует RaycastResult
    CastResult = function(CastResult : RaycastResult?, Color : Color3?, Transparent : number?, Size : number?, NormalColor : Color3?, NormalLength : number?, CameraAutoSize : boolean?)
        if CastResult == nil then return end

        if CameraAutoSize == nil then CameraAutoSize = false end
        
        Size = Size or 0.1
        NormalLength = Size * (NormalLength or 10)
        
        --[[if CameraAutoSize then
            NormalLength *= 0.001
            NormalLength *= (__Camera.CFrame.Position - CastResult.Position).Magnitude
        end]]

        _G.Gizmos.Point(CastResult.Position, Color, Transparent, Size, CameraAutoSize)
        _G.Gizmos.Line (CastResult.Position, CastResult.Position + CastResult.Normal * NormalLength, NormalColor or Color3.new(0,0,1), Transparent, Size * 100, CameraAutoSize)
    end,

    -- Уничтожает всё нарисованное
    ClearAll = function()
        for i = 1, #_G.Gizmos.__LineActive do
            local Line = _G.Gizmos.__LineActive[i]
            Line.Visible = false
            Line.Parent = _G.Game.Folders.Gizmos
            table.insert(_G.Gizmos.__LinePool, Line)
        end
        table.clear(_G.Gizmos.__LineActive)

        for i = 1, #_G.Gizmos.__PointActive do
            local Point = _G.Gizmos.__PointActive[i]
            Point.Visible = false
            Point.Parent = _G.Game.Folders.Gizmos
            table.insert(_G.Gizmos.__PointPool, Point)
        end
        table.clear(_G.Gizmos.__PointActive)
    end

}

return nil