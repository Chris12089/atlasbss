-- Decompiled with Potassium's decompiler.

local function getNumCompletions(p1) -- Line: 10
    local QuestPoolCounts = p1.Totals.QuestPoolCounts;

    return QuestPoolCounts and (QuestPoolCounts["Brown Bear 2"] or 0) or 0;
end;

local function resolveAmountFromNumCompleted(p2, p3) -- Line: 27
    local Max = p2.Max;
    local v4 = p2.Base + p3 * p2.Inc;
    local v5 = p3 / (p2.MaxAt or 1000);
    local v6;

    if v5 < 1 then
        v6 = math.pow(v5, 4);
    else
        v6 = math.pow(v5, 2);
    end;

    local v7 = v4 + (Max - v4) * v6;
    local math_log10_ret = math.log10(v7);
    local v8 = math.floor(math_log10_ret) - 1;
    local math_max_ret = math.max(1, v8);
    local math_pow_ret = math.pow(10, math_max_ret);

    return math.floor(v7 / math_pow_ret + 0.5) * math_pow_ret;
end;

local u9 = {};
local u10 = {
    Base = 2500,
    Inc = 5000,
    Max = 10000000000000,
    MaxAt = 1000
};
local BrownBearPrizes = require(game.ReplicatedStorage.Utils.BrownBearPrizes);

local function resolveHoney(p11) -- Line: 118
    -- upvalues: resolveAmountFromNumCompleted (copy), u10 (copy)
    local v12 = 1000 + 1000 * p11 + 0.15 * resolveAmountFromNumCompleted(u10, p11);
    local v13 = v12 < 5000 and 2500 or (v12 < 10000 and 5000 or (v12 < 50000 and 10000 or (v12 < 100000 and 25000 or (v12 < 500000 and 50000 or (v12 < 1000000 and 100000 or (v12 < 10000000 and 1000000 or 5000000))))));

    return math.floor(v12 / v13 + 0.5) * v13;
end;

local u14 = {
    [5] = 1,
    [15] = 2,
    [25] = 3,
    [30] = 5,
    [40] = 10,
    [50] = 20,
    [60] = 30,
    [75] = 50,
    [100] = 100,
    [110] = 125,
    [120] = 150,
    [125] = 250,
    [150] = 500,
    [200] = 750,
    [225] = 1000,
    [250] = 1500,
    [300] = 2000,
    [350] = 3000,
    [400] = 5000,
    [450] = 7500,
    [500] = 10000,
    [525] = 12500,
    [550] = 15000,
    [575] = 25000,
    [600] = 50000,
    [700] = 100000,
    [800] = 250000,
    [900] = 500000,
    [1000] = 1000000,
    [1250] = 1250000,
    [1500] = 1500000,
    [2000] = 2000000,
    [2250] = 2250000,
    [2500] = 2500000
};

local function resolveAmount(p15, p16) -- Line: 63
    -- upvalues: u9 (copy), resolveAmountFromNumCompleted (copy)
    local QuestPoolCounts = p16.Totals.QuestPoolCounts;
    local v17 = QuestPoolCounts and (QuestPoolCounts["Brown Bear 2"] or 0) or 0;

    if u9[p15] and u9[p15].NumCompleted == v17 then
        return u9[p15].Amount;
    end;

    local v18 = {
        NumCompleted = v17,
        Amount = resolveAmountFromNumCompleted(p15, v17)
    };
    u9[p15] = v18;

    return v18.Amount;
end;

local u19 = {};
local u20 = {};

local function pollenAmount(p21) -- Line: 96
    -- upvalues: u10 (copy)
    local v22 = math.floor(u10.Base * p21 + 0.5) / 100;
    local v23 = math.floor(v22) * 100;
    local v24 = math.floor(u10.Inc * p21 + 0.5) / 100;
    local v25 = math.floor(v24) * 100;
    local v26 = math.floor(u10.Max * p21 + 0.5) / 100;

    return {
        Base = v23,
        Inc = v25,
        Max = math.floor(v26) * 100,
        MaxAt = u10.MaxAt
    };
end;

for _, v in pairs(BrownBearPrizes) do
    v.IgnoreCap = true;
end;

local function resolveReward(p27) -- Line: 222
    -- upvalues: resolveHoney (copy), u14 (copy), BrownBearPrizes (copy)
    local QuestPoolCounts = p27.Totals.QuestPoolCounts;
    local v28 = QuestPoolCounts and (QuestPoolCounts["Brown Bear 2"] or 0) or 0;
    local v29 = {};
    local v30 = {
        Category = "Honey",
        Amount = resolveHoney(v28)
    };
    table.insert(v29, v30);
    local v31 = 0;
    local v32 = 1;

    for i, v in pairs(u14) do
        if v31 < i and i <= v28 then
            v32 = v;
            v31 = i;
        end;
    end;

    table.insert(v29, {
        Category = "Eggs",
        Type = "RoyalJelly",
        Amount = v32
    });
    table.insert(v29, {
        Category = "Eggs",
        Type = "Ticket",
        Amount = 1
    });

    if v28 % 3 == 0 then
        table.insert(v29, {
            Category = "Eggs",
            Type = "JellyBeans",
            Amount = 1
        });
    end;

    local v33 = BrownBearPrizes[v28];

    if v33 then
        table.insert(v29, v33);
    end;

    return v29;
end;

local function addQuest(p34) -- Line: 289
    -- upvalues: resolveReward (copy), resolveAmount (copy), u19 (copy), u20 (copy)
    p34.Name = "Brown Bear: " .. p34.Name;

    if p34.ReqBees > 0 then
        p34.Requirements = {
            {
                Type = "Have Bees",
                Amount = p34.ReqBees
            }
        };
    end;

    p34.Pool = "Brown Bear 2";
    p34.NPC = "Brown Bear";
    p34.Repeatable = true;
    p34.Rewards = resolveReward;

    for _, v in ipairs(p34.Tasks) do
        local Amount = v.Amount;

        if type(Amount) ~= "number" then
            function v.Amount(p35) -- Line: 311
                -- upvalues: resolveAmount (ref), Amount (copy)
                return resolveAmount(Amount, p35);
            end;
        end;
    end;

    table.insert(u19, p34);
    table.insert(u20, p34.Name);
end;

addQuest({
    Name = "Sun-Dand",
    ReqBees = 0,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Sunflower Field",
            Amount = pollenAmount(0.3)
        },
        {
            Type = "Collect Pollen",
            Zone = "Dandelion Field",
            Amount = pollenAmount(0.3)
        }
    }
});
addQuest({
    Name = "Mush-Clove",
    ReqBees = 0,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Clover Field",
            Amount = pollenAmount(0.5)
        },
        {
            Type = "Collect Pollen",
            Zone = "Mushroom Field",
            Amount = pollenAmount(0.3)
        }
    }
});
addQuest({
    Name = "Bluf-Clove",
    ReqBees = 0,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Clover Field",
            Amount = pollenAmount(0.6)
        },
        {
            Type = "Collect Pollen",
            Zone = "Blue Flower Field",
            Amount = pollenAmount(0.3)
        }
    }
});
addQuest({
    Name = "White-Mush",
    ReqBees = 0,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "White",
            Amount = pollenAmount(0.6)
        },
        {
            Type = "Collect Pollen",
            Zone = "Mushroom Field",
            Amount = pollenAmount(0.3)
        }
    }
});
addQuest({
    Name = "White-Bluf",
    ReqBees = 0,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "White",
            Amount = pollenAmount(0.6)
        },
        {
            Type = "Collect Pollen",
            Zone = "Blue Flower Field",
            Amount = pollenAmount(0.3)
        }
    }
});
addQuest({
    Name = "Solo-Clove",
    ReqBees = 15,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Clover Field",
            Amount = pollenAmount(1)
        }
    }
});
addQuest({
    Name = "Straw-Spide",
    ReqBees = 5,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Strawberry Field",
            Amount = pollenAmount(0.5)
        },
        {
            Type = "Collect Pollen",
            Zone = "Spider Field",
            Amount = pollenAmount(0.5)
        }
    }
});
addQuest({
    Name = "Bamb-Spide",
    ReqBees = 5,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Bamboo Field",
            Amount = pollenAmount(0.5)
        },
        {
            Type = "Collect Pollen",
            Zone = "Spider Field",
            Amount = pollenAmount(0.5)
        }
    }
});
addQuest({
    Name = "White-Bamb-Mush",
    ReqBees = 5,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "White",
            Amount = pollenAmount(0.6)
        },
        {
            Type = "Collect Pollen",
            Zone = "Bamboo Field",
            Amount = pollenAmount(0.4)
        },
        {
            Type = "Collect Pollen",
            Zone = "Mushroom Field",
            Amount = pollenAmount(0.3)
        }
    }
});
addQuest({
    Name = "Red-Straw-Sun",
    ReqBees = 5,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "Red",
            Amount = pollenAmount(0.6)
        },
        {
            Type = "Collect Pollen",
            Zone = "Strawberry Field",
            Amount = pollenAmount(0.3)
        },
        {
            Type = "Collect Pollen",
            Zone = "Sunflower Field",
            Amount = pollenAmount(0.2)
        }
    }
});
addQuest({
    Name = "Blue-Clov-Spide",
    ReqBees = 5,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "Blue",
            Amount = pollenAmount(0.6)
        },
        {
            Type = "Collect Pollen",
            Zone = "Clover Field",
            Amount = pollenAmount(0.3)
        },
        {
            Type = "Collect Pollen",
            Zone = "Spider Field",
            Amount = pollenAmount(0.2)
        }
    }
});
addQuest({
    Name = "Solo-Spide",
    ReqBees = 5,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Spider Field",
            Amount = pollenAmount(1.1)
        }
    }
});
addQuest({
    Name = "Solo-Straw",
    ReqBees = 5,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Strawberry Field",
            Amount = pollenAmount(1.1)
        }
    }
});
addQuest({
    Name = "Solo-Bamb",
    ReqBees = 5,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Bamboo Field",
            Amount = pollenAmount(1.1)
        }
    }
});
addQuest({
    Name = "Blue-Pinap-Clov",
    ReqBees = 10,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "Blue",
            Amount = pollenAmount(0.8)
        },
        {
            Type = "Collect Pollen",
            Zone = "Pineapple Patch",
            Amount = pollenAmount(0.6)
        },
        {
            Type = "Collect Pollen",
            Zone = "Clover Field",
            Amount = pollenAmount(0.3)
        }
    }
});
addQuest({
    Name = "Red-Pinap-Dand",
    ReqBees = 10,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "Red",
            Amount = pollenAmount(0.8)
        },
        {
            Type = "Collect Pollen",
            Zone = "Pineapple Patch",
            Amount = pollenAmount(0.6)
        },
        {
            Type = "Collect Pollen",
            Zone = "Dandelion Field",
            Amount = pollenAmount(0.2)
        }
    }
});
addQuest({
    Name = "Pinap-Bamb",
    ReqBees = 10,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Pineapple Patch",
            Amount = pollenAmount(0.6)
        },
        {
            Type = "Collect Pollen",
            Zone = "Bamboo Field",
            Amount = pollenAmount(0.5)
        }
    }
});
addQuest({
    Name = "Pinap-Straw",
    ReqBees = 10,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Pineapple Patch",
            Amount = pollenAmount(0.6)
        },
        {
            Type = "Collect Pollen",
            Zone = "Strawberry Field",
            Amount = pollenAmount(0.5)
        }
    }
});
addQuest({
    Name = "Solo-Cact",
    ReqBees = 15,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Cactus Field",
            Amount = pollenAmount(1.1)
        }
    }
});
addQuest({
    Name = "White-Cact-Sun",
    ReqBees = 15,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "White",
            Amount = pollenAmount(0.8)
        },
        {
            Type = "Collect Pollen",
            Zone = "Cactus Field",
            Amount = pollenAmount(0.6)
        },
        {
            Type = "Collect Pollen",
            Zone = "Sunflower Field",
            Amount = pollenAmount(0.3)
        }
    }
});
addQuest({
    Name = "Blue-Pump-Bluf",
    ReqBees = 15,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "Blue",
            Amount = pollenAmount(0.8)
        },
        {
            Type = "Collect Pollen",
            Zone = "Pumpkin Patch",
            Amount = pollenAmount(0.6)
        },
        {
            Type = "Collect Pollen",
            Zone = "Blue Flower Field",
            Amount = pollenAmount(0.3)
        }
    }
});
addQuest({
    Name = "Red-Cact-Rose",
    ReqBees = 15,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "Red",
            Amount = pollenAmount(0.8)
        },
        {
            Type = "Collect Pollen",
            Zone = "Cactus Field",
            Amount = pollenAmount(0.5)
        },
        {
            Type = "Collect Pollen",
            Zone = "Rose Field",
            Amount = pollenAmount(0.5)
        }
    }
});
addQuest({
    Name = "Blue-Pine-Mush",
    ReqBees = 15,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "Blue",
            Amount = pollenAmount(0.8)
        },
        {
            Type = "Collect Pollen",
            Zone = "Pine Tree Forest",
            Amount = pollenAmount(0.6)
        },
        {
            Type = "Collect Pollen",
            Zone = "Mushroom Field",
            Amount = pollenAmount(0.4)
        }
    }
});
addQuest({
    Name = "White-Pine-Straw",
    ReqBees = 15,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "White",
            Amount = pollenAmount(0.8)
        },
        {
            Type = "Collect Pollen",
            Zone = "Pine Tree Forest",
            Amount = pollenAmount(0.6)
        },
        {
            Type = "Collect Pollen",
            Zone = "Strawberry Field",
            Amount = pollenAmount(0.4)
        }
    }
});
addQuest({
    Name = "White-Rose-Bamb",
    ReqBees = 15,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "White",
            Amount = pollenAmount(0.8)
        },
        {
            Type = "Collect Pollen",
            Zone = "Rose Field",
            Amount = pollenAmount(0.6)
        },
        {
            Type = "Collect Pollen",
            Zone = "Bamboo Field",
            Amount = pollenAmount(0.4)
        }
    }
});
addQuest({
    Name = "Red-Pump-Dand",
    ReqBees = 15,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "Red",
            Amount = pollenAmount(0.8)
        },
        {
            Type = "Collect Pollen",
            Zone = "Pumpkin Patch",
            Amount = pollenAmount(0.6)
        },
        {
            Type = "Collect Pollen",
            Zone = "Dandelion Field",
            Amount = pollenAmount(0.4)
        }
    }
});
addQuest({
    Name = "Red-Mount-Mush",
    ReqBees = 25,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "Red",
            Amount = pollenAmount(0.8)
        },
        {
            Type = "Collect Pollen",
            Zone = "Mountain Top Field",
            Amount = pollenAmount(0.7)
        },
        {
            Type = "Collect Pollen",
            Zone = "Mushroom Field",
            Amount = pollenAmount(0.4)
        }
    }
});
addQuest({
    Name = "Blue-Mount-Bluf",
    ReqBees = 25,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "Blue",
            Amount = pollenAmount(0.8)
        },
        {
            Type = "Collect Pollen",
            Zone = "Mountain Top Field",
            Amount = pollenAmount(0.7)
        },
        {
            Type = "Collect Pollen",
            Zone = "Blue Flower Field",
            Amount = pollenAmount(0.4)
        }
    }
});
addQuest({
    Name = "Solo-Mount",
    ReqBees = 25,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Mountain Top Field",
            Amount = pollenAmount(1.2)
        }
    }
});
addQuest({
    Name = "Mount-Spide-Rose-Pinap",
    ReqBees = 25,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Mountain Top Field",
            Amount = pollenAmount(0.4)
        },
        {
            Type = "Collect Pollen",
            Zone = "Spider Field",
            Amount = pollenAmount(0.2)
        },
        {
            Type = "Collect Pollen",
            Zone = "Rose Field",
            Amount = pollenAmount(0.2)
        },
        {
            Type = "Collect Pollen",
            Zone = "Pineapple Patch",
            Amount = pollenAmount(0.2)
        }
    }
});
addQuest({
    Name = "Mount-Bamb-Pump-Sun",
    ReqBees = 25,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Mountain Top Field",
            Amount = pollenAmount(0.4)
        },
        {
            Type = "Collect Pollen",
            Zone = "Bamboo Field",
            Amount = pollenAmount(0.2)
        },
        {
            Type = "Collect Pollen",
            Zone = "Pumpkin Patch",
            Amount = pollenAmount(0.2)
        },
        {
            Type = "Collect Pollen",
            Zone = "Sunflower Field",
            Amount = pollenAmount(0.2)
        }
    }
});
addQuest({
    Name = "Blue-Coco-Bluf",
    ReqBees = 35,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "Blue",
            Amount = pollenAmount(0.8)
        },
        {
            Type = "Collect Pollen",
            Zone = "Coconut Field",
            Amount = pollenAmount(0.7)
        },
        {
            Type = "Collect Pollen",
            Zone = "Blue Flower Field",
            Amount = pollenAmount(0.4)
        }
    }
});
addQuest({
    Name = "Red-Coco-Mush",
    ReqBees = 35,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "Red",
            Amount = pollenAmount(0.8)
        },
        {
            Type = "Collect Pollen",
            Zone = "Coconut Field",
            Amount = pollenAmount(0.7)
        },
        {
            Type = "Collect Pollen",
            Zone = "Mushroom Field",
            Amount = pollenAmount(0.4)
        }
    }
});
addQuest({
    Name = "White-Pepp-Pinap",
    ReqBees = 35,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "White",
            Amount = pollenAmount(0.8)
        },
        {
            Type = "Collect Pollen",
            Zone = "Pepper Patch",
            Amount = pollenAmount(0.7)
        },
        {
            Type = "Collect Pollen",
            Zone = "Pineapple Patch",
            Amount = pollenAmount(0.4)
        }
    }
});
addQuest({
    Name = "White-Pepp-Bamb",
    ReqBees = 35,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "White",
            Amount = pollenAmount(0.8)
        },
        {
            Type = "Collect Pollen",
            Zone = "Pepper Patch",
            Amount = pollenAmount(0.7)
        },
        {
            Type = "Collect Pollen",
            Zone = "Bamboo Field",
            Amount = pollenAmount(0.4)
        }
    }
});
addQuest({
    Name = "Coco-Pepp-Clove-Pine",
    ReqBees = 35,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Coconut Field",
            Amount = pollenAmount(0.3)
        },
        {
            Type = "Collect Pollen",
            Zone = "Pepper Patch",
            Amount = pollenAmount(0.3)
        },
        {
            Type = "Collect Pollen",
            Zone = "Clover Field",
            Amount = pollenAmount(0.3)
        },
        {
            Type = "Collect Pollen",
            Zone = "Pine Tree Forest",
            Amount = pollenAmount(0.3)
        }
    }
});
addQuest({
    Name = "Coco-Mount-Cact-Rose",
    ReqBees = 35,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Coconut Field",
            Amount = pollenAmount(0.3)
        },
        {
            Type = "Collect Pollen",
            Zone = "Mountain Top Field",
            Amount = pollenAmount(0.3)
        },
        {
            Type = "Collect Pollen",
            Zone = "Cactus Field",
            Amount = pollenAmount(0.3)
        },
        {
            Type = "Collect Pollen",
            Zone = "Rose Field",
            Amount = pollenAmount(0.3)
        }
    }
});
addQuest({
    Name = "Solo-Coco",
    ReqBees = 35,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Coconut Field",
            Amount = pollenAmount(1.2)
        }
    }
});
addQuest({
    Name = "Solo-Stump",
    ReqBees = 40,
    Tasks = {
        {
            Type = "Collect Pollen",
            Zone = "Stump Field",
            Amount = pollenAmount(1.2)
        }
    }
});
addQuest({
    Name = "Red-Stump-Mush",
    ReqBees = 40,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "Red",
            Amount = pollenAmount(0.8)
        },
        {
            Type = "Collect Pollen",
            Zone = "Stump Field",
            Amount = pollenAmount(0.7)
        },
        {
            Type = "Collect Pollen",
            Zone = "Mushroom Field",
            Amount = pollenAmount(0.3)
        }
    }
});
addQuest({
    Name = "Blue-Stump-Rose",
    ReqBees = 40,
    Tasks = {
        {
            Type = "Collect Pollen",
            Color = "Blue",
            Amount = pollenAmount(0.8)
        },
        {
            Type = "Collect Pollen",
            Zone = "Stump Field",
            Amount = pollenAmount(0.7)
        },
        {
            Type = "Collect Pollen",
            Zone = "Rose Field",
            Amount = pollenAmount(0.3)
        }
    }
});

return {
    Cooldown = 3600,
    Quests = u19,
    QuestNames = u20
};