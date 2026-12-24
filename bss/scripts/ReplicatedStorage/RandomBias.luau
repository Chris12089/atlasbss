-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5) -- Line: 3, Name: randomBias
    local v6 = p5 or math.random;
    local v7 = v6() * (p2 - p1) + p1;
    local v8 = v6() * p4;

    return v7 * (1 - v8) + p3 * v8;
end;