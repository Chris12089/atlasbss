-- Decompiled with Potassium's decompiler.

return {
    Name = "Rose Headband",
    Description = "Compliments a bee\'s rosy complexion and flower-esque fleeting youth.",
    Rarity = "Epic",
    EquipLimit = 1,
    Requirements = {
        Lvl = 13,
        Types = { "Basic", "Rascal", "Riley", "Diamond", "Windy", "Vicious" }
    },
    Modifiers = { {
            Stat = "AttackAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 2, 4 }
        }, {
            Stat = "ConvertMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.4, 1.6 }
        }, {
            Stat = "GatherPollinationChance",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.1, 0.15 }
        }, {
            Stat = "AbilityRate",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.01, 1.02 },
            Bias = { 2, 1 }
        }, {
            Stat = "CriticalChance",
            Resolution = 0.01,
            Value = { 0.05, 0.1 },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.25 }
            }
        } },
    HiveBonuses = { {
            Type = "ContainerSpace",
            Op = "Add",
            Resolution = 1000,
            Chance = 1,
            Value = { 20000, 30000 },
            Bias = { 2, 1 }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Resolution = 0.01,
            Params = {
                Zone = "Rose Field"
            },
            Value = { 0.14, 0.2 }
        }, {
            Type = "ContainerSpaceMultiplier",
            Op = "Add",
            Resolution = 0.01,
            Params = {
                Color = "Red"
            },
            Value = { 0.06, 0.1 }
        } },
    Upgrades = {
        {
            BeeStat = "ConvertMul",
            Max = 20,
            Chance = 0.5,
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.04 },
                Bias = { 1, 1 }
            }
        },
        {
            BeeStat = "GatherPollinationChance",
            Value = 0.01,
            Max = 5,
            Chance = {
                Linear = true,
                Value = { 0.15, 0.25 }
            }
        },
        {
            BeeStat = "CriticalChance",
            Value = 0.02,
            Max = 5,
            Chance = {
                Linear = true,
                Value = { 0.15, 0.25 }
            }
        },
        {
            BeeStat = "AttackAdd",
            Value = 1,
            Max = 3,
            Chance = {
                Linear = true,
                Value = { 0.15, 0.25 }
            }
        },
        {
            HiveBonusStat = "ContainerSpace",
            Op = "Add",
            Max = 5,
            Value = {
                Resolution = 500,
                Value = { 2500, 5000 },
                Bias = { 2, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.3 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Params = {
                Zone = "Rose Field"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 10, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.3 }
            }
        },
        {
            HiveBonusStat = "ContainerSpaceMultiplier",
            Op = "Add",
            Value = 0.01,
            Max = 10,
            Params = {
                Color = "Red"
            },
            Chance = {
                Linear = true,
                Value = { 0.06, 0.3 }
            }
        },
        {
            HiveBonusStat = "PollenConversion",
            Op = "Add",
            CausticOnly = true,
            Value = 0.02,
            Max = 3,
            Params = {
                Zone = "Rose Field"
            },
            Chance = {
                Linear = true,
                Value = { 0.01, 0.08 }
            }
        },
        {
            HiveBonusStat = "BeeAttackMultiplier",
            Op = "Add",
            CausticOnly = true,
            Max = 3,
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.03 },
                Bias = { 4, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.001, 0.01 }
            }
        }
    }
};