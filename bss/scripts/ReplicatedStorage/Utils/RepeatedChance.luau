-- Decompiled with Potassium's decompiler.

local u1 = {};

local function logOneMinus(p2) -- Line: 9
    local v3 = 1 - p2;

    if v3 == 1 then
        return -p2;
    end;

    return math.log(v3) * -p2 / (v3 - 1);
end;

function u1.NextSuccess(p4) -- Line: 21
    if p4 >= 1 then
        return 1;
    end;

    if p4 <= 0 then
        return (1 / 0);
    end;

    local math_random_ret = math.random();

    while math_random_ret <= 0 do
        math_random_ret = math.random();
    end;

    local math_log_ret = math.log(math_random_ret);
    local v5 = 1 - p4;
    local v6;

    if v5 == 1 then
        v6 = -p4;
    else
        v6 = math.log(v5) * -p4 / (v5 - 1);
    end;

    return math.floor(math_log_ret / v6) + 1;
end;

function u1.CountSuccesses(p7, p8) -- Line: 39
    -- upvalues: u1 (copy)
    if p8 >= 1 then
        return p7;
    end;

    local v9 = u1.NextSuccess(p8);
    local v10 = 0;

    while v9 <= p7 do
        v10 = v10 + 1;
        v9 = v9 + u1.NextSuccess(p8);
    end;

    return v10;
end;

return u1;