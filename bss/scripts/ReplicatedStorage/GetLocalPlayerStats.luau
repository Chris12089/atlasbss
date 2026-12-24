-- Decompiled with Potassium's decompiler.

local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);

return function() -- Line: 3, Name: get
    -- upvalues: ClientStatCache (copy)
    local v1 = ClientStatCache:Get();

    if v1 then
        return v1;
    end;

    while v1 == nil do
        v1 = ClientStatCache:Get();
    end;

    return v1;
end;