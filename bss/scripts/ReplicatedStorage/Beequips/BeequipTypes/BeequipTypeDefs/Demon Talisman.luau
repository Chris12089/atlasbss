-- Decompiled with Potassium's decompiler.

return {
    Name = "Demon Talisman",
    Description = "An ornament trying hard to look conventionally evil.",
    Rarity = "Mythic",
    EquipLimit = 1,
    Requirements = {
        Lvl = 13,
        Color = "Red",
        Mutation = true,
        Types = { "Demon" }
    },
    Modifiers = { {
            Stat = "AttackMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.5, 1.7 }
        }, {
            Stat = "GatherMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.5, 1.7 }
        }, {
            Stat = "AbilityPollen",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.5, 1.7 }
        }, {
            Stat = "FlameChance",
            Resolution = 0.01,
            Value = { 0.1, 0.15 },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.5 }
            }
        }, {
            Stat = "SuperCritChance",
            Resolution = 0.01,
            Value = { 0.05, 0.1 },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.5 }
            }
        }, {
            Stat = "MovespeedMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.6, 0.7 }
        }, {
            Stat = "EnergyMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.2, 0.3 }
        } },
    HiveBonuses = { {
            Type = "PollenBonus",
            Op = "Add",
            Params = {
                Tag = "Red Bomb"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.07, 0.13 },
                Bias = { 2, 1 }
            }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Params = {
                Tag = "Flame"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.07, 0.13 },
                Bias = { 2, 1 }
            }
        }, {
            Type = "PollenConversion",
            Op = "Add",
            Chance = 1,
            Params = {
                Tag = "Red Bomb"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.06, 0.09 },
                Bias = { 2, 1 }
            }
        }, {
            Type = "PollenConversion",
            Op = "Add",
            Chance = 1,
            Params = {
                Tag = "Flame"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.06, 0.09 },
                Bias = { 2, 1 }
            }
        }, {
            Type = "PollenConversion",
            Op = "Add",
            Value = 0.1,
            Chance = 1,
            Params = {
                Tag = "Demon Bee"
            }
        }, {
            Type = "MaxBeeEnergy",
            Op = "Add",
            Value = {
                Resolution = 0.01,
                Value = { -0.25, -0.2 },
                Bias = { 3, 1 }
            }
        }, {
            Type = "PlayerMovespeed",
            Op = "Add",
            Value = -5
        }, {
            Type = "PollenBonus",
            Op = "Mul",
            Value = 0.5,
            Params = {
                Color = "Blue"
            }
        } },
    Upgrades = {
        {
            BeeStat = "AttackMul",
            Max = 5,
            Chance = 0.33,
            Value = {
                Resolution = 0.01,
                Value = { 0.03, 0.05 },
                Bias = { 2, 1 }
            }
        },
        {
            BeeStat = "GatherMul",
            Max = 15,
            Chance = 0.166,
            Value = {
                Resolution = 0.01,
                Value = { 0.04, 0.06 },
                Bias = { 2, 1 }
            }
        },
        {
            BeeStat = "AbilityPollen",
            Max = 15,
            Chance = 0.166,
            Value = {
                Resolution = 0.01,
                Value = { 0.04, 0.06 },
                Bias = { 2, 1 }
            }
        },
        {
            BeeStat = "FlameChance",
            Max = 3,
            Chance = 0.23,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 3, 1 }
            }
        },
        {
            BeeStat = "SuperCritChance",
            Value = 0.02,
            Max = 10,
            Chance = 0.1
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 11,
            Params = {
                Tag = "Red Bomb"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 3, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.4, 0.6 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 11,
            Params = {
                Tag = "Flame"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 3, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.4, 0.6 }
            }
        },
        {
            HiveBonusStat = "PollenConversion",
            Op = "Add",
            Max = 5,
            Value = 0.01,
            Params = {
                Tag = "Red Bomb"
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.25 }
            }
        },
        {
            HiveBonusStat = "PollenConversion",
            Op = "Add",
            Max = 5,
            Value = 0.01,
            Params = {
                Tag = "Flame"
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.25 }
            }
        },
        {
            HiveBonusStat = "SuperCritPower",
            Op = "Add",
            Max = 5,
            CausticOnly = true,
            Value = 0.02,
            Chance = {
                ScalingPower = 2,
                Value = { 0.05, 0.2 }
            }
        },
        {
            BeeAbility = "Inferno",
            CausticOnly = true,
            Max = 1,
            Value = 1,
            Chance = {
                ScalingPower = 0.5,
                Value = { 0.000125, 0.001 }
            }
        }
    }
};