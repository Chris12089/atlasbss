-- Decompiled with Potassium's decompiler.

local v1 = {};
table.insert(v1, {
    Name = "Black Bear: Just Red",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Color = "Red",
            Amount = 1000000
        } },
    Rewards = { {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Strawberry",
            Amount = 5
        }, {
            Category = "Honey",
            Amount = 500000
        }, {
            Category = "Eggs",
            Type = "RedExtract",
            Amount = 1,
            Chance = 0.2
        } }
});
table.insert(v1, {
    Name = "Black Bear: Just Blue",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Color = "Blue",
            Amount = 1000000
        } },
    Rewards = { {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Blueberry",
            Amount = 5
        }, {
            Category = "Honey",
            Amount = 500000
        }, {
            Category = "Eggs",
            Type = "BlueExtract",
            Amount = 1,
            Chance = 0.2
        } }
});
table.insert(v1, {
    Name = "Black Bear: Just White",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Color = "White",
            Amount = 1000000
        } },
    Rewards = { {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "SunflowerSeed",
            Amount = 5
        }, {
            Category = "Honey",
            Amount = 500000
        }, {
            Category = "Eggs",
            Type = "Glitter",
            Amount = 1,
            Chance = 0.1
        } }
});
table.insert(v1, {
    Name = "Black Bear: Any Pollen",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Amount = 2000000
        } },
    Rewards = { {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 1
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
        }, {
            Category = "Honey",
            Amount = 500000
        } }
});
table.insert(v1, {
    Name = "Black Bear: A Bit Of Both",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Color = "Red",
            Amount = 750000
        }, {
            Type = "Collect Pollen",
            Color = "Blue",
            Amount = 750000
        } },
    Rewards = { {
            Category = "Eggs",
            Type = "Strawberry",
            Amount = 15
        }, {
            Category = "Eggs",
            Type = "Blueberry",
            Amount = 15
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
        }, {
            Category = "Honey",
            Amount = 500000
        } }
});
table.insert(v1, {
    Name = "Black Bear: The Whole Lot",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Color = "Red",
            Amount = 1500000
        }, {
            Type = "Collect Pollen",
            Color = "Blue",
            Amount = 1500000
        }, {
            Type = "Collect Pollen",
            Color = "White",
            Amount = 1500000
        } },
    Rewards = { {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 3
        }, {
            Category = "Eggs",
            Type = "Pineapple",
            Amount = 10
        }, {
            Category = "Honey",
            Amount = 1500000
        }, {
            Category = "Eggs",
            Type = "Enzymes",
            Amount = 1,
            Chance = 0.1
        } }
});
table.insert(v1, {
    Name = "Black Bear: Fun In The Sunflowers",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Sunflower Field",
            Amount = 2000000
        } },
    Rewards = { {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 50
        }, {
            Category = "Honey",
            Amount = 1000000
        }, {
            Category = "Eggs",
            Type = "Oil",
            Amount = 1,
            Chance = 0.25
        } }
});
table.insert(v1, {
    Name = "Black Bear: Blue Flower Bliss",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Blue Flower Field",
            Amount = 2000000
        } },
    Rewards = { {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 50
        }, {
            Category = "Honey",
            Amount = 1000000
        }, {
            Category = "Eggs",
            Type = "BlueExtract",
            Amount = 1,
            Chance = 0.25
        } }
});
table.insert(v1, {
    Name = "Black Bear: Mission For Mushrooms",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Mushroom Field",
            Amount = 2000000
        } },
    Rewards = { {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 50
        }, {
            Category = "Honey",
            Amount = 1000000
        }, {
            Category = "Eggs",
            Type = "RedExtract",
            Amount = 1,
            Chance = 0.25
        } }
});
table.insert(v1, {
    Name = "Black Bear: Delve Into Dandelions",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Dandelion Field",
            Amount = 2000000
        } },
    Rewards = { {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 50
        }, {
            Category = "Honey",
            Amount = 1000000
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
    Name = "Black Bear: Leisurely Lowlands",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Sunflower Field",
            Amount = 1000000
        }, {
            Type = "Collect Pollen",
            Zone = "Dandelion Field",
            Amount = 1000000
        }, {
            Type = "Collect Pollen",
            Zone = "Mushroom Field",
            Amount = 1000000
        }, {
            Type = "Collect Pollen",
            Zone = "Blue Flower Field",
            Amount = 1000000
        } },
    Rewards = { {
            Category = "Eggs",
            Type = "Ticket",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 3
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 100
        }, {
            Category = "Honey",
            Amount = 2000000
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
    Name = "Black Bear: Stroll In The Strawberries",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Strawberry Field",
            Amount = 750000
        } },
    Rewards = { {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 25
        }, {
            Category = "Honey",
            Amount = 500000
        }, {
            Category = "Eggs",
            Type = "RedExtract",
            Amount = 1,
            Chance = 0.2
        } }
});
table.insert(v1, {
    Name = "Black Bear: Between The Bamboo",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Bamboo Field",
            Amount = 750000
        } },
    Rewards = { {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 25
        }, {
            Category = "Honey",
            Amount = 500000
        }, {
            Category = "Eggs",
            Type = "BlueExtract",
            Amount = 1,
            Chance = 0.2
        } }
});
table.insert(v1, {
    Name = "Black Bear: Play In The Pumpkins",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Pumpkin Patch",
            Amount = 750000
        } },
    Rewards = { {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 25
        }, {
            Category = "Honey",
            Amount = 500000
        }, {
            Category = "Eggs",
            Type = "Glue",
            Amount = 1,
            Chance = 0.2
        } }
});
table.insert(v1, {
    Name = "Black Bear: Plundering Pineapples",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Pineapple Patch",
            Amount = 750000
        } },
    Rewards = { {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 1
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 25
        }, {
            Category = "Honey",
            Amount = 500000
        }, {
            Category = "Eggs",
            Type = "Enzymes",
            Amount = 1,
            Chance = 0.25
        } }
});
table.insert(v1, {
    Name = "Black Bear: Mid-Level Mission",
    Repeatable = true,
    NPC = "Black Bear",
    Pool = "Black Bear",
    Requirements = {},
    Tasks = { {
            Type = "Collect Pollen",
            Zone = "Spider Field",
            Amount = 500000
        }, {
            Type = "Collect Pollen",
            Zone = "Strawberry Field",
            Amount = 500000
        }, {
            Type = "Collect Pollen",
            Zone = "Bamboo Field",
            Amount = 500000
        } },
    Rewards = { {
            Category = "Eggs",
            Type = "RoyalJelly",
            Amount = 3
        }, {
            Category = "Eggs",
            Type = "Treat",
            Amount = 50
        }, {
            Category = "Honey",
            Amount = 1000000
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
local v2 = {};

for _, v in ipairs(v1) do
    v.Hidden = true;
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