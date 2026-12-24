-- Decompiled with Potassium's decompiler.

local u1 = {
    New = function() -- Line: 8, Name: New
        return 0;
    end
};

local function indexFlag(p2) -- Line: 13
    return math.pow(2, p2);
end;

local function flagsSmall(p3, p4) -- Line: 17
    return p3 % p4;
end;

local function flagsLarge(p5, p6) -- Line: 21
    local v7 = p6 + p6;

    return math.floor(p5 / v7 + 0.01) * v7;
end;

function u1.Add(p8, p9) -- Line: 29
    -- upvalues: u1 (copy)
    if u1.Check(p8, p9) then
        return p8;
    end;

    return p8 + math.pow(2, p9);
end;

function u1.Remove(p10, p11) -- Line: 35
    -- upvalues: u1 (copy)
    if not u1.Check(p10, p11) then
        return p10;
    end;

    local math_pow_ret = math.pow(2, p11);
    local v12 = math_pow_ret + math_pow_ret;

    return p10 % math_pow_ret + math.floor(p10 / v12 + 0.01) * v12;
end;

function u1.Check(p13, p14) -- Line: 45
    local v15 = p13 / math.pow(2, p14) + 0.01;

    return math.floor(v15) % 2 == 1;
end;

function u1.Count(p16, p17) -- Line: 58
    -- upvalues: u1 (copy)
    local v18 = 1;
    local v19 = 0;

    while v18 <= (p17 or 32) do
        if u1.Check(p16, v18) then
            v19 = v19 + 1;
        end;

        v18 = v18 + 1;
    end;

    return v19;
end;

return u1;