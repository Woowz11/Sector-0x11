-- Работа со строками

_G.String = {}

-- Быстро заполняет символами справа, определённой длины
_G.String.__PadFast = function(String : string, TargetLength : number, FillChar : symbol) : string
    FillChar = FillChar or " "
    String = tostring(String)
    local PadCount = TargetLength - _G.String.Length(String)
    if PadCount <= 0 then return String end
    return String .. string.rep(FillChar, PadCount)
end

-- Считает длину строки (с учётом юникода)
_G.String.Length = function(String : string) : number return utf8.len(tostring(String)) or #tostring(String) end

return nil