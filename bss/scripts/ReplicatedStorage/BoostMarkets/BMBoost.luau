-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local u2 = {};

function u1.Get(p3) -- Line: 9
    -- upvalues: u2 (copy)
    return u2[p3];
end;

function u1.new(p4) -- Line: 13
    -- upvalues: u1 (copy), u2 (copy)
    if not p4.Name then
        error("no BMBoost name");
    end;

    local v5 = u1.Get(p4.Name);

    if v5 then
        return v5;
    end;

    local v6 = {
        Name = p4.Name,
        DisplayName = p4.DisplayName or p4.Name,
        Cost = p4.Cost or 0,
        Buff = p4.Buff
    };
    u2[p4.Name] = v6;

    return v6;
end;

return u1;