-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new(p2, p3, p4) -- Line: 7
    -- upvalues: u1 (copy)
    local v5 = p4 or {
        Name = p2,
        Age = p3
    };
    setmetatable(v5, u1);

    return v5;
end;

function u1.SetAge(p6, p7) -- Line: 30
    p6.Age = p7;
end;

function u1.GetHash(p8) -- Line: 35
    return p8.Name .. "_" .. tostring(p8.Age);
end;

return u1;