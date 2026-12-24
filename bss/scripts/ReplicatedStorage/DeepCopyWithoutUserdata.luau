-- Decompiled with Potassium's decompiler.

local function deepCopy(p1) -- Line: 1
    -- upvalues: deepCopy (copy)
    if type(p1) ~= "table" then
        if type(p1) == "userdata" then
            warn("trying to deepcopy userdata", debug.traceback());
        end;

        return p1;
    end;

    local v2 = {};

    for i, v in pairs(p1) do
        v2[i] = deepCopy(v);
    end;

    return v2;
end;

return deepCopy;