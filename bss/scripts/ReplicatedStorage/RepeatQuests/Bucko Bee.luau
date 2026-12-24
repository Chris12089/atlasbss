-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};

local function getNumCompletions(p3) -- Line: 10
    local QuestPoolCounts = p3.Totals.QuestPoolCounts;

    return QuestPoolCounts and (QuestPoolCounts["Bucko Bee"] or 0) or 0;
end;

local function resolveAmount(p4, p5) -- Line: 25
    local QuestPoolCounts = p5.Totals.QuestPoolCounts;
    local v6 = p4.Base + p4.Inc * (QuestPoolCounts and (QuestPoolCounts["Bucko Bee"] or 0) or 0);

    if p4.Resolution then
        v6 = math.floor(v6 / p4.Resolution) * p4.Resolution;
    end;

    return math.floor(v6 + 0.5);
end;

local u7 = {
    [3] = {
        Chance = 1,
        Category = "Eggs",
        Type = "MoonCharm",
        Amount = 5
    },
    [9] = {
        Chance = 1,
        Category = "Eggs",
        Type = "MoonCharm",
        Amount = 50
    },
    [25] = {
        Chance = 1,
        Category = "Eggs",
        Type = "StarJelly",
        Amount = 1
    },
    [50] = {
        Chance = 1,
        Category = "Eggs",
        Type = "GiftedGold",
        Amount = 1
    },
    [64] = {
        Chance = 1,
        Category = "Sticker",
        Type = "Basic Blue Hive Skin",
        Amount = 1
    },
    [75] = {
        Chance = 1,
        Category = "Eggs",
        Type = "MoonCharm",
        Amount = 50
    },
    [100] = {
        Chance = 1,
        Category = "Eggs",
        Type = "GiftedDiamond",
        Amount = 1
    },
    [111] = {
        Chance = 1,
        Category = "Eggs",
        Type = "Blueberry",
        Amount = 500
    },
    [125] = {
        Chance = 1,
        Category = "Eggs",
        Type = "MoonCharm",
        Amount = 50
    },
    [150] = {
        Chance = 1,
        Category = "Eggs",
        Type = "Glitter",
        Amount = 10
    },
    [175] = {
        Chance = 1,
        Category = "Eggs",
        Type = "MoonCharm",
        Amount = 50
    },
    [200] = {
        Chance = 1,
        Category = "Eggs",
        Type = "MoonCharm",
        Amount = 100
    },
    [222] = {
        Chance = 1,
        Category = "Eggs",
        Type = "MagicBean",
        Amount = 25
    },
    [250] = {
        Chance = 1,
        Category = "Eggs",
        Type = "GiftedDiamond",
        Amount = 1
    },
    [500] = {
        Chance = 1,
        Category = "Eggs",
        Type = "GiftedDiamond",
        Amount = 1
    },
    [750] = {
        Chance = 1,
        Category = "Eggs",
        Type = "GiftedDiamond",
        Amount = 1
    },
    [1000] = {
        Chance = 1,
        Category = "Eggs",
        Type = "GiftedDiamond",
        Amount = 1
    }
};

local function resolveReward(p8) -- Line: 63
    -- upvalues: u7 (copy)
    local QuestPoolCounts = p8.Totals.QuestPoolCounts;
    local v9 = QuestPoolCounts and (QuestPoolCounts["Bucko Bee"] or 0) or 0;
    local v10 = { {
            Category = "Eggs",
            Type = "BlueExtract",
            Amount = 1
        } };
    local v11 = u7[v9];

    if v11 then
        table.insert(v10, v11);
    elseif v9 % 25 == 0 then
        table.insert(v10, {
            Chance = 1,
            Category = "Eggs",
            Type = "StarJelly",
            Amount = 1
        });
    elseif v9 % 5 == 0 or math.random() < 0.05 then
        local v12 = {};
        local v13 = {
            Chance = 200,
            Category = "Eggs",
            Type = "Treat"
        };
        local math_pow_ret = math.pow(v9, 0.5);
        v13.Amount = (math.floor(math_pow_ret) + 1) * 25;
        local v14 = {
            Chance = 150,
            Category = "Eggs",
            Type = "RoyalJelly"
        };
        local math_pow_ret2 = math.pow(v9, 0.5);
        v14.Amount = (math.floor(math_pow_ret2) + 1) * 5;
        local v15 = {
            Chance = 100,
            Category = "Eggs",
            Type = "Blueberry"
        };
        local math_pow_ret3 = math.pow(v9, 0.25);
        v15.Amount = (math.floor(math_pow_ret3) + 1) * 10;
        v12[1], v12[2], v12[3], v12[4], v12[5], v12[6], v12[7], v12[8], v12[9], v12[10], v12[11] = v13, v14, {
    Chance = 100,
    Category = "Eggs",
    Type = "Gumdrops",
    Amount = 25
}, v15, {
    Chance = 100,
    Category = "Eggs",
    Type = "Ticket",
    Amount = 5
}, {
    Chance = 100,
    Category = "Eggs",
    Type = "MoonCharm",
    Amount = 20
}, {
    Chance = 100,
    Category = "Eggs",
    Type = "MagicBean",
    Amount = 3
}, {
    Chance = 10,
    Category = "Eggs",
    Type = "MoonCharm",
    Amount = 50
}, {
    Chance = 1,
    Category = "Eggs",
    Type = "BlueExtract",
    Amount = 10
}, {
    Chance = 1,
    Category = "Eggs",
    Type = "Oil",
    Amount = 10
}, {
    Chance = 1,
    Category = "Eggs",
    Type = "MoonCharm",
    Amount = 100
};
        local v16 = 0;

        for _, v in ipairs(v12) do
            v16 = v16 + v.Chance;
        end;

        local math_random_ret = math.random(v16);
        local v17 = nil;

        for _, v in ipairs(v12) do
            math_random_ret = math_random_ret - v.Chance;

            if math_random_ret <= 0 then
                v17 = v;
                break;
            end;
        end;

        table.insert(v10, v17);
    end;

    local v18;

    if v9 % 5 == 0 then
        if v9 % 100 == 0 then
            v18 = 25000000 * v9;
        else
            local math_pow_ret = math.pow(v9, 0.95);
            v18 = math.floor(math_pow_ret) * 2500000;
        end;
    else
        local math_pow_ret = math.pow(v9, 0.9);
        v18 = math.floor(math_pow_ret) * 1000000;
    end;

    table.insert(v10, {
        Category = "Honey",
        Amount = v18
    });

    return v10;
end;

local function addQuest(u19) -- Line: 148
    -- upvalues: resolveReward (copy), u1 (copy), u2 (copy)
    u19.Name = "Bucko Bee" .. ": " .. u19.Name;
    u19.Requirements = { {
            Type = "Have Flags",
            Flags = { "BuckoBeeTranslated" }
        } };
    u19.Pool = "Bucko Bee";
    u19.NPC = "Bucko Bee";
    u19.Repeatable = true;

    if u19.ExtraRewards then
        function u19.Rewards(p20) -- Line: 163
            -- upvalues: resolveReward (ref), u19 (copy)
            local v21 = resolveReward(p20);
            local DeepCopy = require(game.ReplicatedStorage.DeepCopy);

            for _, v in pairs(u19.ExtraRewards) do
                local v22 = DeepCopy(v);
                table.insert(v21, v22);
            end;

            return v21;
        end;
    else
        u19.Rewards = resolveReward;
    end;

    for _, v in ipairs(u19.Tasks) do
        local Amount = v.Amount;

        if type(Amount) ~= "number" then
            function v.Amount(p23) -- Line: 191
                -- upvalues: Amount (copy)
                local v24 = Amount;
                local QuestPoolCounts = p23.Totals.QuestPoolCounts;
                local v25 = v24.Base + v24.Inc * (QuestPoolCounts and (QuestPoolCounts["Bucko Bee"] or 0) or 0);

                if v24.Resolution then
                    v25 = math.floor(v25 / v24.Resolution) * v24.Resolution;
                end;

                return math.floor(v25 + 0.5);
            end;
        end;
    end;

    table.insert(u1, u19);
    table.insert(u2, u19.Name);
end;

addQuest({
    Name = "Flowers",
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Blue Flower Field",
            Amount = {
                Base = 3000000,
                Inc = 3000000
            }
        } }
});
addQuest({
    Name = "Bamboo",
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Bamboo Field",
            Amount = {
                Base = 5000000,
                Inc = 5000000
            }
        } }
});
addQuest({
    Name = "Pine Trees",
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Pine Tree Forest",
            Amount = {
                Base = 7500000,
                Inc = 7500000
            }
        } }
});
addQuest({
    Name = "Pollen",
    Tasks = { {
            Type = "Collect Pollen",
            Color = "Blue",
            Amount = {
                Base = 10000000,
                Inc = 10000000
            }
        } }
});
addQuest({
    Name = "Skirmish",
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Blue Flower Field",
            Amount = {
                Base = 1250000,
                Inc = 1250000
            }
        }, {
            Type = "Defeat Monsters",
            MonsterType = "Rhino Beetle",
            Amount = 10
        } }
});
addQuest({
    Name = "Tango",
    Tasks = { {
            Type = "Collect Pollen",
            Color = "Blue",
            Amount = {
                Base = 2500000,
                Inc = 2500000
            }
        }, {
            Type = "Collect Tokens",
            Tag = "Blue Ability",
            Amount = {
                Base = 500,
                Inc = 5
            }
        }, {
            Type = "Defeat Monsters",
            MonsterType = "Mantis",
            Amount = 5
        } }
});
addQuest({
    Name = "Scavenge",
    Tasks = { {
            Type = "Collect Pollen",
            Color = "Blue",
            Amount = {
                Base = 2500000,
                Inc = 2500000
            }
        }, {
            Type = "Collect Tokens",
            Tag = "Blue Ability",
            Amount = {
                Base = 500,
                Inc = 5
            }
        }, {
            Type = "Collect Tokens",
            Tag = "Blueberry",
            Amount = {
                Base = 25,
                Inc = 1,
                Resolution = 5
            }
        } }
});
addQuest({
    Name = "Tour",
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Blue Flower Field",
            Amount = {
                Base = 1000000,
                Inc = 1000000
            }
        }, {
            Type = "Collect Pollen",
            Zone = "Bamboo Field",
            Amount = {
                Base = 1000000,
                Inc = 1000000
            }
        }, {
            Type = "Collect Pollen",
            Zone = "Pine Tree Forest",
            Amount = {
                Base = 1000000,
                Inc = 1000000
            }
        }, {
            Type = "Defeat Monsters",
            MonsterType = "Rhino Beetle",
            Amount = 5
        }, {
            Type = "Defeat Monsters",
            MonsterType = "Mantis",
            Amount = 3
        } }
});
addQuest({
    Name = "Picnic",
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Blue Flower Field",
            Amount = {
                Base = 1000000,
                Inc = 1000000
            }
        }, {
            Type = "Collect Tokens",
            Tag = "Blueberry",
            Amount = {
                Base = 25,
                Inc = 0.5,
                Resolution = 5
            }
        }, {
            Type = "Use Items",
            Item = "Blueberry",
            Amount = {
                Base = 25,
                Inc = 0.1,
                Resolution = 5
            }
        }, {
            Type = "Defeat Monsters",
            MonsterType = "Ant",
            Amount = {
                Base = 10,
                Inc = 0.5,
                Resolution = 5
            }
        }, {
            Type = "Defeat Monsters",
            MonsterType = "Army Ant",
            Amount = {
                Base = 5,
                Inc = 0.5,
                Resolution = 5
            }
        } }
});
addQuest({
    Name = "Bombard",
    Tasks = { {
            Type = "Collect Tokens",
            Tag = "Bomb",
            Amount = {
                Base = 400,
                Inc = 5,
                Resolution = 10
            }
        }, {
            Type = "Defeat Monsters",
            MonsterType = "Rhino Beetle",
            Amount = 10
        }, {
            Type = "Defeat Monsters",
            MonsterType = "Ant",
            Amount = {
                Base = 20,
                Inc = 0.2,
                Resolution = 5
            }
        }, {
            Type = "Defeat Monsters",
            MonsterType = "Army Ant",
            Amount = {
                Base = 10,
                Inc = 0.2,
                Resolution = 5
            }
        } }
});
addQuest({
    Name = "Abilities",
    Tasks = { {
            Type = "Collect Tokens",
            Tag = "Blue Ability",
            Amount = {
                Base = 1000,
                Inc = 15
            }
        } }
});
addQuest({
    Name = "Booster",
    Tasks = { {
            Type = "Collect Tokens",
            Tag = "Blue Boost",
            Amount = {
                Base = 500,
                Inc = 5,
                Resolution = 10
            }
        }, {
            Type = "Use Toy",
            Toy = "Blue Field Booster",
            Amount = 1
        } }
});
addQuest({
    Name = "Clean-up",
    Tasks = { {
            Type = "Collect Goo",
            Zone = "Blue Flower Field",
            Amount = {
                Base = 250000,
                Inc = 250000
            }
        }, {
            Type = "Collect Goo",
            Zone = "Bamboo Field",
            Amount = {
                Base = 250000,
                Inc = 250000
            }
        }, {
            Type = "Collect Goo",
            Zone = "Pine Tree Forest",
            Amount = {
                Base = 250000,
                Inc = 250000
            }
        } }
});
addQuest({
    Name = "Goo",
    Tasks = { {
            Type = "Collect Goo",
            Color = "Blue",
            Amount = {
                Base = 2500000,
                Inc = 2500000
            }
        } }
});
addQuest({
    Name = "Medley",
    Tasks = { {
            Type = "Collect Tokens",
            Tag = "Blue Ability",
            Amount = {
                Base = 250,
                Inc = 5,
                Resolution = 5
            }
        }, {
            Type = "Collect Goo",
            Zone = "Bamboo Field",
            Amount = {
                Base = 500000,
                Inc = 500000
            }
        }, {
            Type = "Collect Pollen",
            Zone = "Pine Tree Forest",
            Amount = {
                Base = 3000000,
                Inc = 3000000
            }
        } }
});
addQuest({
    Name = "Extraction",
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Clover Field",
            Color = "Blue",
            Amount = {
                Base = 1000000,
                Inc = 1000000
            }
        }, {
            Type = "Collect Pollen",
            Zone = "Cactus Field",
            Color = "Blue",
            Amount = {
                Base = 1000000,
                Inc = 1000000
            }
        }, {
            Type = "Collect Pollen",
            Zone = "Pumpkin Patch",
            Color = "Blue",
            Amount = {
                Base = 1000000,
                Inc = 1000000
            }
        } }
});
addQuest({
    Name = "Petals",
    Tasks = { {
            Type = "Have Total",
            Temporary = true,
            OverrideDesc = "Catch %amount Blue Bloom Petals.",
            Tag = { "Petals", "Caught", "Blue" },
            Amount = {
                Base = 250,
                Inc = 2.5,
                Resolution = 10
            }
        }, {
            Type = "Have Total",
            Temporary = true,
            OverrideDesc = "Catch %amount Blue Bloom Petals in the Clover Field.",
            Tag = { "Petals", "Caught", "InByColor", "Clover Field", "Blue" },
            Amount = {
                Base = 10,
                Inc = 0.25,
                Resolution = 5
            }
        }, {
            Type = "Have Total",
            Temporary = true,
            Amount = 1,
            OverrideDesc = "Catch a Blue Bloom Petal in the Pineapple Patch.",
            Tag = { "Petals", "Caught", "InByColor", "Pineapple Patch", "Blue" }
        } },
    ExtraRewards = { {
            Category = "Eggs",
            Type = "BloomShaker",
            Amount = 1
        } }
});

return {
    Cooldown = 0,
    Quests = u1,
    QuestNames = u2
};