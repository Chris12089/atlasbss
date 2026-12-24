-- Decompiled with Potassium's decompiler.

function round(p1, p2)
    if not p2 or p2 <= 0 then
        return math.floor(p1 + 0.5);
    end;

    local v3 = 10 ^ p2;

    return math.floor(p1 * v3 + 0.5) / v3;
end;

return round;