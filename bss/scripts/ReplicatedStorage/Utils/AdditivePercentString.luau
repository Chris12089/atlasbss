-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1, Name: percentStr
    local v2 = math.abs(p1) * 10000 + 0.5;
    local v3 = math.floor(v2) / 100;

    if p1 < 0 then
        return "-" .. v3 .. "%";
    end;

    return "+" .. v3 .. "%";
end;