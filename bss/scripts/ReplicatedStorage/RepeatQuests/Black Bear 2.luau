-- Decompiled with Potassium's decompiler.

local v1 = {};
table.insert(v1, {
    Name = "BlkB:JR",
    DisplayName = "Black Bear: Just Red",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Color = "Red",
            Amount = 250000000
        } },
    Rewards = { {
            Category = "Honey",
            Amount = 100000000
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Strawberry",
            Amount = 10
        }, {
            Category = "Eggs",
            Type = "RedExtract",
            Amount = 1,
            Chance = 0.2
        } }
});
table.insert(v1, {
    Name = "BlkB:JB",
    DisplayName = "Black Bear: Just Blue",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Color = "Blue",
            Amount = 250000000
        } },
    Rewards = { {
            Category = "Honey",
            Amount = 100000000
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Blueberry",
            Amount = 10
        }, {
            Category = "Eggs",
            Type = "BlueExtract",
            Amount = 1,
            Chance = 0.2
        } }
});
table.insert(v1, {
    Name = "BlkB:JW",
    DisplayName = "Black Bear: Just White",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Color = "White",
            Amount = 250000000
        } },
    Rewards = { {
            Category = "Honey",
            Amount = 100000000
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "SunflowerSeed",
            Amount = 10
        }, {
            Category = "Eggs",
            Type = "Glitter",
            Amount = 1,
            Chance = 0.1
        } }
});
table.insert(v1, {
    Name = "BlkB:AP",
    DisplayName = "Black Bear: Any Pollen",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Amount = 500000000
        } },
    Rewards = { {
            Category = "Honey",
            Amount = 100000000
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 50
        }, {
            Category = "Eggs",
            Type = "Oil",
            Amount = 1,
            Chance = 0.1
        }, {
            Category = "Eggs",
            Type = "Enzymes",
            Amount = 1,
            Chance = 0.1
        } }
});
table.insert(v1, {
    Name = "BlkB:ABOB",
    DisplayName = "Black Bear: A Bit Of Both",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Color = "Red",
            Amount = 75000000
        }, {
            Type = "Collect Pollen",
            Color = "Blue",
            Amount = 75000000
        } },
    Rewards = { {
            Category = "Honey",
            Amount = 50000000
        }, {
            Category = "Eggs",
            Type = "Strawberry",
            Amount = 20
        }, {
            Category = "Eggs",
            Type = "Blueberry",
            Amount = 20
        }, {
            Category = "Eggs",
            Type = "RedExtract",
            Amount = 1,
            Chance = 0.1
        }, {
            Category = "Eggs",
            Type = "BlueExtract",
            Amount = 1,
            Chance = 0.1
        } }
});
table.insert(v1, {
    Name = "BlkB:TWL",
    DisplayName = "Black Bear: The Whole Lot",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Color = "Red",
            Amount = 150000000
        }, {
            Type = "Collect Pollen",
            Color = "Blue",
            Amount = 150000000
        }, {
            Type = "Collect Pollen",
            Color = "White",
            Amount = 150000000
        } },
    Rewards = { {
            Category = "Honey",
            Amount = 150000000
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 2
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "Pineapple",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "Enzymes",
            Amount = 1,
            Chance = 0.1
        } }
});
table.insert(v1, {
    Name = "BlkB:FITS",
    DisplayName = "Black Bear: Fun In The Sunflowers",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Sunflower Field",
            Amount = 200000000
        } },
    Rewards = { {
            Category = "Honey",
            Amount = 100000000
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 2
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 2500
        }, {
            Category = "Eggs",
            Type = "SunflowerSeed",
            Amount = 15
        }, {
            Category = "Eggs",
            Type = "Oil",
            Amount = 1,
            Chance = 0.25
        } }
});
table.insert(v1, {
    Name = "BlkB:BFB",
    DisplayName = "Black Bear: Blue Flower Bliss",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Blue Flower Field",
            Amount = 200000000
        } },
    Rewards = { {
            Category = "Honey",
            Amount = 100000000
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 2
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 2500
        }, {
            Category = "Eggs",
            Type = "Blueberry",
            Amount = 15
        }, {
            Category = "Eggs",
            Type = "BlueExtract",
            Amount = 1,
            Chance = 0.25
        } }
});
table.insert(v1, {
    Name = "BlkB:MFM",
    DisplayName = "Black Bear: Mission For Mushrooms",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Mushroom Field",
            Amount = 200000000
        } },
    Rewards = { {
            Category = "Honey",
            Amount = 100000000
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 2
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 2500
        }, {
            Category = "Eggs",
            Type = "Strawberry",
            Amount = 15
        }, {
            Category = "Eggs",
            Type = "RedExtract",
            Amount = 1,
            Chance = 0.25
        } }
});
table.insert(v1, {
    Name = "BlkB:DID",
    DisplayName = "Black Bear: Delve Into Dandelions",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Dandelion Field",
            Amount = 200000000
        } },
    Rewards = { {
            Category = "Honey",
            Amount = 100000000
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 2
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 2500
        }, {
            Category = "Eggs",
            Type = "MoonCharm",
            Amount = 10
        }, {
            Category = "Eggs",
            Type = "Glue",
            Amount = 1,
            Chance = 0.25
        }, {
            Category = "Eggs",
            Type = "Glitter",
            Amount = 1,
            Chance = 0.05
        } }
});
table.insert(v1, {
    Name = "BlkB:LL",
    DisplayName = "Black Bear: Leisurely Lowlands",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Sunflower Field",
            Amount = 100000000
        }, {
            Type = "Collect Pollen",
            Zone = "Dandelion Field",
            Amount = 100000000
        }, {
            Type = "Collect Pollen",
            Zone = "Mushroom Field",
            Amount = 100000000
        }, {
            Type = "Collect Pollen",
            Zone = "Blue Flower Field",
            Amount = 100000000
        } },
    Rewards = { {
            Category = "Honey",
            Amount = 200000000
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 3
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 2500
        }, {
            Category = "Eggs",
            Type = "Glue",
            Amount = 1,
            Chance = 0.2
        }, {
            Category = "Eggs",
            Type = "StarJelly",
            Amount = 1,
            Chance = 0.01
        } }
});
table.insert(v1, {
    Name = "BlkB:SITS",
    DisplayName = "Black Bear: Stroll In The Strawberries",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Color = "Red",
            Amount = 150000000
        }, {
            Type = "Collect Pollen",
            Zone = "Strawberry Field",
            Amount = 75000000
        } },
    Rewards = { {
            Category = "Honey",
            Amount = 100000000
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1,
            Chance = 0.25
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 10
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 1000
        }, {
            Category = "Eggs",
            Type = "Strawberry",
            Amount = 15
        }, {
            Category = "Eggs",
            Type = "RedExtract",
            Amount = 1,
            Chance = 0.2
        } }
});
table.insert(v1, {
    Name = "BlkB:BTB",
    DisplayName = "Black Bear: Between The Bamboo",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Color = "Blue",
            Amount = 150000000
        }, {
            Type = "Collect Pollen",
            Zone = "Bamboo Field",
            Amount = 75000000
        } },
    Rewards = { {
            Category = "Honey",
            Amount = 100000000
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1,
            Chance = 0.25
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 10
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 1000
        }, {
            Category = "Eggs",
            Type = "Blueberry",
            Amount = 15
        }, {
            Category = "Eggs",
            Type = "BlueExtract",
            Amount = 1,
            Chance = 0.2
        } }
});
table.insert(v1, {
    Name = "BlkB:PITP",
    DisplayName = "Black Bear: Play In The Pumpkins",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Color = "White",
            Amount = 150000000
        }, {
            Type = "Collect Pollen",
            Zone = "Pumpkin Patch",
            Amount = 75000000
        } },
    Rewards = { {
            Category = "Honey",
            Amount = 100000000
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1,
            Chance = 0.25
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 10
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 1000
        }, {
            Category = "Eggs",
            Type = "Gumdrops",
            Amount = 10
        }, {
            Category = "Eggs",
            Type = "Glue",
            Amount = 1,
            Chance = 0.2
        } }
});
table.insert(v1, {
    Name = "BlkB:PP",
    DisplayName = "Black Bear: Plundering Pineapples",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Amount = 250000000
        }, {
            Type = "Collect Pollen",
            Zone = "Pineapple Patch",
            Amount = 75000000
        } },
    Rewards = { {
            Category = "Honey",
            Amount = 100000000
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1,
            Chance = 0.25
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 10
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 1000
        }, {
            Category = "Eggs",
            Type = "Pineapple",
            Amount = 15
        }, {
            Category = "Eggs",
            Type = "Enzymes",
            Amount = 1,
            Chance = 0.25
        } }
});
table.insert(v1, {
    Name = "BlkB:MLM",
    DisplayName = "Black Bear: Mid-Level Mission",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Spider Field",
            Amount = 50000000
        }, {
            Type = "Collect Pollen",
            Zone = "Strawberry Field",
            Amount = 50000000
        }, {
            Type = "Collect Pollen",
            Zone = "Bamboo Field",
            Amount = 50000000
        } },
    Rewards = { {
            Category = "Honey",
            Amount = 100000000
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 2500
        }, {
            Category = "Eggs",
            Type = "RedExtract",
            Amount = 1,
            Chance = 0.1
        }, {
            Category = "Eggs",
            Type = "BlueExtract",
            Amount = 1,
            Chance = 0.1
        } }
});
table.insert(v1, {
    Name = "BlkB:PepP",
    DisplayName = "Black Bear: Pepper Patrol",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Pepper Patch",
            Amount = 400000000
        } },
    Rewards = { {
            Category = "Honey",
            Amount = 150000000
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 2500
        }, {
            Category = "Eggs",
            Type = "Bitterberry",
            Amount = 10
        }, {
            Category = "Eggs",
            Type = "Stinger",
            Amount = 1,
            Chance = 0.25
        }, {
            Category = "Eggs",
            Type = "RedExtract",
            Amount = 1,
            Chance = 0.1
        } }
});
table.insert(v1, {
    Name = "BlkB:TT",
    DisplayName = "Black Bear: Triple Treck",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Mountain Top Field",
            Amount = 150000000
        }, {
            Type = "Collect Pollen",
            Zone = "Pepper Patch",
            Amount = 150000000
        }, {
            Type = "Collect Pollen",
            Zone = "Coconut Field",
            Amount = 150000000
        } },
    Rewards = { {
            Category = "Honey",
            Amount = 200000000
        }, {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1,
            Chance = 0.25
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 25
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 2500
        }, {
            Category = "Eggs",
            Type = "Neonberry",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "TropicalDrink",
            Amount = 1,
            Chance = 0.1
        }, {
            Category = "Eggs",
            Type = "Glitter",
            Amount = 1,
            Chance = 0.1
        } }
});
local v2 = {};

for _, v in ipairs(v1) do
    v.Pool = "Black Bear 2";
    table.insert(v.Rewards, {
        Category = "Eggs",
        Type = "MagicBean",
        Amount = 1,
        Chance = 0.05
    });
    table.insert(v2, v.Name);
end;

return {
    Cooldown = 3600,
    Quests = v1,
    QuestNames = v2
};