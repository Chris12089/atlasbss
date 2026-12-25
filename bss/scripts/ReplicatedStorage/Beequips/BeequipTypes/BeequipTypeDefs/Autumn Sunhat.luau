-- Decompiled with Potassium's decompiler.

return {
    Name = "Autumn Sunhat",
    Description = "A lovely straw hat made from 100% fall-sourced materials.",
    Rarity = "Epic",
    EquipLimit = 1,
    Requirements = {
        Lvl = 16,
        Types = { "Hasty", "Bumble", "Looker", "Exhausted", "Diamond", "Puppy" }
    },
    Modifiers = { {
            Stat = "ConvertAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 60, 80 }
        }, {
            Stat = "ConvertMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.15, 1.2 }
        }, {
            Stat = "GatherWhiteMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.4, 1.6 }
        }, {
            Stat = "AbilityRate",
            Resolution = 0.01,
            Value = { 1.08, 1.15 },
            Chance = {
                Linear = true,
                Value = { 0.1, 1 }
            }
        } },
    HiveBonuses = { {
            Type = "ContainerSpace",
            Op = "Add",
            Resolution = 1000,
            Chance = 1,
            Value = { 40000, 60000 },
            Bias = { 2, 1 }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Resolution = 0.01,
            Chance = 1,
            Params = {
                Zone = "Sunflower Field"
            },
            Value = { 0.18, 0.24 }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Resolution = 0.01,
            Chance = 1,
            Params = {
                Zone = "Pumpkin Patch"
            },
            Value = { 0.18, 0.24 }
        }, {
            Type = "ContainerSpaceMultiplier",
            Op = "Add",
            Resolution = 0.01,
            Chance = 1,
            Params = {
                Color = "White"
            },
            Value = { 0.06, 0.1 }
        } },
    Upgrades = {
        {
            BeeStat = "ConvertAdd",
            Max = 20,
            Chance = 0.33,
            Value = {
                Resolution = 1,
                Value = { 4, 6 },
                Bias = { 2, 1 }
            }
        },
        {
            BeeStat = "ConvertMul",
            Max = 10,
            Chance = 0.33,
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.04 },
                Bias = { 2, 1 }
            }
        },
        {
            BeeStat = "GatherWhiteMul",
            Max = 10,
            Chance = 0.33,
            Value = {
                Resolution = 0.01,
                Value = { 0.03, 0.05 },
                Bias = { 2, 1 }
            }
        },
        {
            BeeStat = "AbilityRate",
            Max = 10,
            Value = 0.01,
            Chance = 0.1
        },
        {
            HiveBonusStat = "ContainerSpace",
            Op = "Add",
            Max = 5,
            Value = {
                Resolution = 500,
                Value = { 4000, 8000 },
                Bias = { 2, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.2, 0.333 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Params = {
                Zone = "Pumpkin Patch"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 2, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.2, 0.333 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Params = {
                Zone = "Sunflower Field"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 2, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.2, 0.333 }
            }
        },
        {
            HiveBonusStat = "ContainerSpaceMultiplier",
            Op = "Add",
            Value = 0.01,
            Max = 12,
            Params = {
                Color = "White"
            },
            Chance = {
                Linear = true,
                Value = { 0.15, 0.25 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            CausticOnly = true,
            Op = "Add",
            Max = 10,
            Params = {
                Color = "White"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.03 },
                Bias = { 3, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.1 }
            }
        }
    }
};