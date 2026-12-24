-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 26
    -- upvalues: u1 (copy)
    local v2 = {
        BookSize = 20,
        Book = {},
        Inbox = {}
    };
    setmetatable(v2, u1);

    return v2;
end;

return u1;