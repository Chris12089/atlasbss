-- Decompiled with Potassium's decompiler.

local v1 = { { "Sunflower Field", "Dandelion Field", "Clover Field", "Mushroom Field", "Blue Flower Field" }, { "Strawberry Field", "Bamboo Field", "Spider Field", "Pineapple Patch" }, { "Pumpkin Patch", "Cactus Field", "Pine Tree Forest", "Rose Field" }, {}, {} };
local v2 = {};

for i = 1, #v1 do
    local v3 = i;

    for _, v in ipairs(v1[i]) do
        v2[v] = v3;
    end;
end;

local v4 = {};
local v5 = { 0, 5, 15, 25, 30 };
local v6 = {
    { {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        } },
    { {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        }, {
            Category = "Honey",
            Amount = 10000
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 10,
            Chance = 0.2
        } },
    { {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        }, {
            Category = "Honey",
            Amount = 20000
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 25,
            Chance = 0.2
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 1,
            Chance = 0.1
        } },
    { {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 2
        }, {
            Category = "Honey",
            Amount = 50000
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 50,
            Chance = 0.2
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 1,
            Chance = 0.2
        } },
    { {
            Category = "Eggs",
            Type = "StarJelly",
            Amount = 1,
            Chance = 0.02
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 2
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 100,
            Chance = 0.2
        }, {
            Category = "Eggs",
            Type = "MagicBean",
            Amount = 1,
            Chance = 0.2
        }, {
            Category = "Honey",
            Amount = 200000
        } }
};
local v7 = {};
local v8 = { 5000, 8500, 15000, 100000, 250000 };

for i = 1, 5 do
    local v9 = i;
    local v10 = {};

    for i2 = 1, i do
        local _ = i2;

        for _, v in ipairs(v1[i2]) do
            table.insert(v10, v);
        end;
    end;

    local v11 = {};

    if v5[v9] > 0 then
        table.insert(v11, {
            Type = "Have Bees",
            Amount = v5[v9]
        });
    end;

    if v9 < 5 then
        table.insert(v11, {
            Type = "Have Fewer Bees",
            Amount = v5[v9 + 1]
        });
    end;

    for _, v in ipairs(v10) do
        local v12 = "Brown Bear: " .. v;

        if v9 > 1 then
            v12 = v12 .. " " .. v9;
        end;

        local v13 = v;
        local v14 = {};

        for i2, v3 in pairs(v6[v9]) do
            v14[i2] = v3;
        end;

        local v15 = {
            Hidden = true,
            Repeatable = true,
            NPC = "Brown Bear",
            Pool = "Brown Bear",
            Name = v12,
            Requirements = v11,
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Zone = v13,
                    Amount = v8[v9] * v2[v13]
                }
            },
            Rewards = v14
        };
        table.insert(v4, v15);
        table.insert(v7, v15.Name);
    end;
end;

return {
    Cooldown = 14400,
    Quests = v4,
    QuestNames = v7
};