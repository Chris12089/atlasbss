-- Decompiled with Potassium's decompiler.

local u1 = {
    ROUND_DURATION = 300,
    MAX_ROUND = 25,
    NUM_QUEST_OPTIONS = 2,
    MAX_QUEST_TASKS = 3,
    ROUND_REWARD_MIN = 10,
    ROUND_REWARD_MAX = 20,
    MAX_UPGRADE_OPTIONS = 4,
    STARTING_COGS = 10
};

function u1.RoundPercent(p2) -- Line: 18
    -- upvalues: u1 (copy)
    return (p2 - 1) / (u1.MAX_ROUND - 1);
end;

function u1.GetBeeRerollCost(p3, p4) -- Line: 22
    -- upvalues: u1 (copy)
    local v5 = 4 + 8 * u1.RoundPercent(p4);

    return math.floor(v5 + v5 * 0.5 * p3 + 0.5);
end;

function u1.GetUpgradeRerollCost(p6, p7) -- Line: 36
    -- upvalues: u1 (copy)
    local v8 = 4 + 8 * u1.RoundPercent(p7);

    return math.floor(v8 + v8 * 0.5 * p6 + 0.5);
end;

return u1;