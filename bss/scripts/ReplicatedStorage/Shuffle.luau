-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1, Name: shuffle
    local v2 = #p1;

    for i = v2, 1, -1 do
        local math_random_ret = math.random(v2);
        local v3 = p1[i];
        p1[i] = p1[math_random_ret];
        p1[math_random_ret] = v3;
        local _ = i;
    end;

    return p1;
end;