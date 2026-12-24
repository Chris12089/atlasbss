-- Decompiled with Potassium's decompiler.

local v1 = {
    MAX_PLAYERS = 4,
    FIRST_WAY_DELAY = 60,
    WAVE_TIME = 120,
    SUBWAVE_TIME_MIN = 6,
    SUBWAVE_TIME_MAX = 7,
    SUBWAVE_SPAWN_DUR_MAX = 35
};

local function nextBrickCost(p2) -- Line: 14
    local v3 = 10;
    local v4;

    if p2 < 50 then
        v4 = 1.2;
    elseif p2 < 100 then
        v4 = 1.5;
    elseif p2 < 250 then
        v4 = 1.75;
    elseif p2 < 1000 then
        v4 = 2;
    elseif p2 < 2000 then
        v3 = v3 * 2;
        v4 = 2;
    elseif p2 < 5000 then
        v3 = v3 * 3;
        v4 = 2;
    else
        v3 = v3 * 4;
        v4 = 2;
    end;

    local v5 = math.pow(p2, v4) * v3;

    return math.floor(v5);
end;

function v1.GetBrickCost(p6, p7) -- Line: 78
    -- upvalues: nextBrickCost (copy)
    local v8 = 0;

    for i = 0, p6 - 1 do
        v8 = v8 + nextBrickCost(p7 + i);
        local _ = i;
    end;

    return v8;
end;

return v1;