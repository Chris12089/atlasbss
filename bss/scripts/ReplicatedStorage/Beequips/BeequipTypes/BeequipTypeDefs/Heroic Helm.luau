-- Decompiled with Potassium's decompiler.

return {
    Name = "Heroic Helm",
    Description = "",
    Rarity = "Mythic",
    EquipLimit = 1,
    Requirements = {
        Lvl = 15,
        Gifted = true,
        Mutation = true,
        Types = { "Brave" }
    },
    Modifiers = { {
            Stat = "AttackAdd",
            Resolution = 0.01,
            Chance = 1,
            Value = { 40, 50 }
        }, {
            Stat = "ConvertMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 2.6, 3.1 }
        }, {
            Stat = "EnergyMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.6, 0.75 }
        }, {
            Stat = "MovespeedMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.6, 0.75 }
        } },
    HiveBonuses = { {
            Type = "ContainerSpace",
            Op = "Add",
            Resolution = 500,
            Value = { 40000, 50000 }
        }, {
            Type = "PlayerHP",
            Op = "Add",
            Resolution = 1,
            Chance = 1,
            Value = { 5, 7 }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Chance = 1,
            Params = {
                Tag = "Rare Bee"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.1, 0.15 },
                Bias = { 2, 1 }
            }
        }, {
            Type = "PollenConversion",
            Op = "Add",
            Chance = 1,
            Params = {
                Tag = "Rare Bee"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.08, 0.1 },
                Bias = { 2, 1 }
            }
        }, {
            Type = "BeeAttackMultiplier",
            Op = "Add",
            Chance = 1,
            Params = {
                Tag = "Rare Bee"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.2, 0.3 },
                Bias = { 2, 1 }
            }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Params = {
                Color = "White"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.03, 0.05 },
                Bias = { 2, 1 }
            },
            Chance = { 0.1, 0.5 }
        } },
    Upgrades = {
        {
            BeeStat = "AttackAdd",
            Max = 15,
            Chance = 0.5,
            Value = {
                Resolution = 0.01,
                Value = { 1, 2 },
                Bias = { 2, 1 }
            }
        },
        {
            BeeStat = "ConvertMul",
            Max = 15,
            Chance = 0.5,
            Value = {
                Resolution = 0.01,
                Value = { 0.05, 0.1 },
                Bias = { 2, 1 }
            }
        },
        {
            BeeStat = "MovespeedMul",
            Max = 5,
            Chance = 0.5,
            Value = {
                Resolution = 0.01,
                Value = { 0.03, 0.05 },
                Bias = { 2, 1 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Value = 0.01,
            Params = {
                Tag = "Rare Bee"
            },
            Chance = {
                ScalingPower = 2,
                Value = { 0.1, 0.3333 }
            }
        },
        {
            HiveBonusStat = "PollenConversion",
            Op = "Add",
            Max = 10,
            Value = 0.01,
            Params = {
                Tag = "Rare Bee"
            },
            Chance = {
                ScalingPower = 2,
                Value = { 0.1, 0.3333 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 10,
            Value = 0.01,
            Params = {
                Color = "White"
            },
            Chance = {
                ScalingPower = 2,
                Value = { 0.05, 0.1 }
            }
        },
        {
            HiveBonusStat = "BeeAttack",
            Op = "Add",
            Max = 3,
            Value = 0.01,
            Params = {
                Rarity = "Rare"
            },
            Chance = {
                ScalingPower = 2,
                Value = { 0.05, 0.1 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            CausticOnly = true,
            Max = 3,
            Value = 0.01,
            Params = {
                Tag = "Gifted Bee"
            },
            Chance = {
                ScalingPower = 2,
                Value = { 0.001, 0.05 }
            }
        },
        {
            HiveBonusStat = "BeeAttack",
            Op = "Add",
            CausticOnly = true,
            Max = 3,
            Value = 0.5,
            Params = {
                Color = "Colorless"
            },
            Chance = {
                ScalingPower = 2,
                Value = { 0.01, 0.05 }
            }
        }
    }
};