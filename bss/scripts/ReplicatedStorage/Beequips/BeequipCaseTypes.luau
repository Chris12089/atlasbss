-- Decompiled with Potassium's decompiler.

local u1 = {
    None = {
        Size = 0
    },
    Basic = {
        Size = 6
    },
    Snazzy = {
        Size = 12
    },
    Polished = {
        Size = 18
    },
    Industrial = {
        Size = 24
    },
    Diamond = {
        Size = 30
    }
};
local v2 = {};

for i, v in pairs(u1) do
    v.Name = i;
end;

function v2.Get(p3) -- Line: 40
    -- upvalues: u1 (copy)
    return u1[p3];
end;

function v2.GetSize(p4) -- Line: 44
    -- upvalues: u1 (copy)
    local v5 = u1[p4];

    return not v5 and 0 or v5.Size;
end;

return v2;