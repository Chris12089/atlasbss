-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};

local function getNumCompletions(p3) -- Line: 10
    local QuestPoolCounts = p3.Totals.QuestPoolCounts;

    return QuestPoolCounts and (QuestPoolCounts["Honey Bee"] or 0) or 0;
end;

local function resolveAmount(p4, p5) -- Line: 25
    local QuestPoolCounts = p5.Totals.QuestPoolCounts;
    local v6 = p4.Base + p4.Inc * (QuestPoolCounts and (QuestPoolCounts["Honey Bee"] or 0) or 0);

    if p4.Resolution then
        v6 = math.floor(v6 / p4.Resolution) * p4.Resolution;
    end;

    return math.floor(v6 + 0.5);
end;

local u7 = {
    [10] = {
        Chance = 1,
        Category = "Eggs",
        Type = "StarJelly",
        Amount = 1
    },
    [20] = {
        Chance = 1,
        Category = "Eggs",
        Type = "StarJelly",
        Amount = 1
    },
    [30] = {
        Chance = 1,
        Category = "Eggs",
        Type = "StarJelly",
        Amount = 1
    },
    [40] = {
        Chance = 1,
        Category = "Eggs",
        Type = "StarJelly",
        Amount = 1
    },
    [50] = {
        Chance = 1,
        Category = "Eggs",
        Type = "StarJelly",
        Amount = 1
    },
    [60] = {
        Chance = 1,
        Category = "Eggs",
        Type = "StarJelly",
        Amount = 1
    },
    [70] = {
        Chance = 1,
        Category = "Eggs",
        Type = "StarJelly",
        Amount = 1
    },
    [80] = {
        Chance = 1,
        Category = "Eggs",
        Type = "StarJelly",
        Amount = 1
    },
    [90] = {
        Chance = 1,
        Category = "Eggs",
        Type = "StarJelly",
        Amount = 1
    },
    [100] = {
        Chance = 1,
        Category = "Eggs",
        Type = "StarJelly",
        Amount = 1
    }
};

local function resolveReward(p8) -- Line: 55
    -- upvalues: u7 (copy)
    local QuestPoolCounts = p8.Totals.QuestPoolCounts;
    local v9 = QuestPoolCounts and (QuestPoolCounts["Honey Bee"] or 0) or 0;
    local v10 = { {
            Category = "Buff",
            Type = "Conversion Boost",
            Amount = 2
        } };
    local v11 = u7[v9];

    if v11 then
        table.insert(v10, v11);
    else
        local math_pow_ret = math.pow(v9, 0.5);
        math.floor(math_pow_ret);
        local v12 = { {
                Chance = 1,
                Category = "Eggs",
                Type = "MagicBean",
                Amount = 1
            }, {
                Chance = 10,
                Category = "Eggs",
                Type = "Ticket",
                Amount = 1
            }, {
                Chance = 10,
                Category = "Eggs",
                Type = "Treat",
                Amount = 10
            }, {
                Chance = 10,
                Category = "Eggs",
                Type = "RoyalJelly",
                Amount = 1
            }, {
                Chance = 10,
                Category = "Eggs",
                Type = "SunflowerSeed",
                Amount = 5
            } };
        local v13 = 0;

        for _, v in ipairs(v12) do
            v13 = v13 + v.Chance;
        end;

        local math_random_ret = math.random(v13);
        local v14 = nil;

        for _, v in ipairs(v12) do
            math_random_ret = math_random_ret - v.Chance;

            if math_random_ret <= 0 then
                v14 = v;
                break;
            end;
        end;

        table.insert(v10, v14);
    end;

    local math_pow_ret = math.pow(v9, 2);
    local v15 = {
        Category = "Honey",
        Amount = math.floor(math_pow_ret) * 1000 + 10000
    };
    table.insert(v10, v15);

    return v10;
end;

(function(p16) -- Line: 119, Name: addQuest
    -- upvalues: resolveReward (copy), u1 (copy), u2 (copy)
    p16.Name = p16.Name;
    p16.Pool = "Honey Bee";
    p16.NPC = "Honey Bee";
    p16.Repeatable = true;
    p16.Rewards = resolveReward;

    for _, v in ipairs(p16.Tasks) do
        local Amount = v.Amount;

        if type(Amount) ~= "number" then
            function v.Amount(p17) -- Line: 134
                -- upvalues: Amount (copy)
                local v18 = Amount;
                local QuestPoolCounts = p17.Totals.QuestPoolCounts;
                local v19 = v18.Base + v18.Inc * (QuestPoolCounts and (QuestPoolCounts["Honey Bee"] or 0) or 0);

                if v18.Resolution then
                    v19 = math.floor(v19 / v18.Resolution) * v18.Resolution;
                end;

                return math.floor(v19 + 0.5);
            end;
        end;
    end;

    table.insert(u1, p16);
    table.insert(u2, p16.Name);
end)({
    Name = "Honey Bee\'s Honey Hunt",
    Tasks = { {
            Type = "Collect Tokens",
            Tag = "Honey",
            Amount = {
                Base = 500,
                Inc = 500
            }
        } }
});

return {
    Cooldown = 0,
    Quests = u1,
    QuestNames = u2
};