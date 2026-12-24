-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1, Name: Class
    local v2 = p1 or {};
    local u3 = {
        __metatable = v2,
        __index = v2
    };
    v2.new = v2.new or function(p4, p5) -- Line: 7, Name: new
        -- upvalues: u3 (copy)
        return setmetatable(p5 or {}, u3);
    end;
    v2.copy = v2.copy or function(p6, ...) -- Line: 10, Name: copy
        local v7 = p6:new(unpack(...));

        for i, v in pairs(p6) do
            v7[i] = v;
        end;

        return v7;
    end;

    return u3;
end;