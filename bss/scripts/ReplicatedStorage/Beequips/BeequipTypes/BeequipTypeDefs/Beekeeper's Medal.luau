-- Decompiled with Potassium's decompiler.

return {
    Name = "Beekeeper\'s Medal",
    Description = "No rookie honeymaker, you.",
    Rarity = "Mythic",
    EquipLimit = 1,
    Requirements = {
        Lvl = 20,
        Gifted = true,
        Rarities = { "Common", "Rare", "Epic" }
    },
    Modifiers = { {
            Stat = "AttackMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.5, 2 }
        }, {
            Stat = "ConvertMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.5, 2 }
        }, {
            Stat = "GatherMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.5, 2 }
        }, {
            Stat = "AbilityRate",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.1, 1.2 },
            Bias = { 2, 1 }
        } },
    HiveBonuses = {
        {
            Type = "PollenBonus",
            Op = "Add",
            Chance = 1,
            Params = {
                Tag = "Gifted Bee"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.03, 0.05 },
                Bias = { 3, 1 }
            }
        },
        {
            Type = "BaseProductionRate",
            Op = "Add",
            Chance = 1,
            Params = {
                Color = "Red"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.05, 0.08 },
                Bias = { 2, 1 }
            }
        },
        {
            Type = "BaseProductionRate",
            Op = "Add",
            Chance = 1,
            Params = {
                Color = "White"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.05, 0.08 },
                Bias = { 2, 1 }
            }
        },
        {
            Type = "BaseProductionRate",
            Op = "Add",
            Chance = 1,
            Params = {
                Color = "Blue"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.05, 0.08 },
                Bias = { 2, 1 }
            }
        },
        {
            Type = "ContainerSpaceMultiplier",
            Op = "Add",
            Chance = 1,
            Params = {
                Color = "Red"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.05, 0.08 },
                Bias = { 2, 1 }
            }
        },
        {
            Type = "ContainerSpaceMultiplier",
            Op = "Add",
            Chance = 1,
            Params = {
                Color = "White"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.05, 0.08 },
                Bias = { 2, 1 }
            }
        },
        {
            Type = "ContainerSpaceMultiplier",
            Op = "Add",
            Chance = 1,
            Params = {
                Color = "Blue"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.05, 0.08 },
                Bias = { 2, 1 }
            }
        }
    },
    Upgrades = {
        {
            BeeStat = "AttackMul",
            Max = 10,
            Chance = 0.33333,
            Value = {
                Resolution = 0.01,
                Value = { 0.05, 0.1 },
                Bias = { 2, 1 }
            }
        },
        {
            BeeStat = "ConvertMul",
            Max = 10,
            Chance = 0.3333,
            Value = {
                Resolution = 0.01,
                Value = { 0.05, 0.1 },
                Bias = { 2, 1 }
            }
        },
        {
            BeeStat = "GatherMul",
            Max = 10,
            Chance = 0.3333,
            Value = {
                Resolution = 0.01,
                Value = { 0.05, 0.1 },
                Bias = { 2, 1 }
            }
        },
        {
            BeeStat = "AbilityRate",
            Max = 4,
            Chance = 0.1,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 2, 1 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            CausticOnly = true,
            Max = 5,
            Value = 0.01,
            Params = {
                Tag = "Gifted Bee"
            },
            Chance = {
                ScalingPower = 2,
                Value = { 0.1, 0.25 }
            }
        },
        {
            HiveBonusStat = "BaseProductionRate",
            Op = "Add",
            Max = 10,
            Params = {
                Color = "Red"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 1, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.2, 0.5 }
            }
        },
        {
            HiveBonusStat = "BaseProductionRate",
            Op = "Add",
            Max = 10,
            Params = {
                Color = "White"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 1, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.2, 0.5 }
            }
        },
        {
            HiveBonusStat = "BaseProductionRate",
            Op = "Add",
            Max = 10,
            Params = {
                Color = "Blue"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 1, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.2, 0.5 }
            }
        },
        {
            HiveBonusStat = "ContainerSpaceMultiplier",
            Op = "Add",
            Max = 10,
            Params = {
                Color = "Red"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 1, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.2, 0.5 }
            }
        },
        {
            HiveBonusStat = "ContainerSpaceMultiplier",
            Op = "Add",
            Max = 10,
            Params = {
                Color = "White"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 1, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.2, 0.5 }
            }
        },
        {
            HiveBonusStat = "ContainerSpaceMultiplier",
            Op = "Add",
            Max = 10,
            Params = {
                Color = "Blue"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 1, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.2, 0.5 }
            }
        }
    }
};