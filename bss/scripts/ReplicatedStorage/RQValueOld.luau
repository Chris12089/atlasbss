-- Decompiled with Potassium's decompiler.

local v1 = {};
local RandomBias = require(game.ReplicatedStorage.RandomBias);

local function _resolveValueFromQ(p2, p3, p4) -- Line: 16
    -- upvalues: _resolveValueFromQ (copy), RandomBias (copy)
    local v5 = p4 or math.random;

    if type(p2) == "number" then
        return p2;
    end;

    local Chance = p2.Chance;

    if Chance then
        local v6 = _resolveValueFromQ(Chance, p3, v5);

        if not v6 then
            return nil;
        end;

        if v6 <= v5() then
            return nil;
        end;
    end;

    local v7 = p2.Value or p2;

    if type(v7) == "number" then
        return v7;
    end;

    local v8 = v7[1];
    local v9 = v7[2];
    local v10;

    if p2.Linear then
        local v11 = type(p2.Linear) == "boolean" and 1 or p2.Linear;
        v10 = v8 + (v9 - v8) * math.min(1, p3 / v11);
    else
        local v12 = p2.Bias or { 1, 1 };
        local v13 = v12[2] * p3 / math.max(1, v12[1] * (1 - p3));
        v10 = RandomBias(v8, v9, v8 + (v9 - v8) * v13, 1, v5);
    end;

    local Resolution = p2.Resolution;

    if Resolution then
        v10 = math.floor(v10 / Resolution + 0.5) * Resolution;
    end;

    return v10;
end;

v1.Resolve = _resolveValueFromQ;

return v1;