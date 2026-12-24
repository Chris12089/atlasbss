-- Decompiled with Potassium's decompiler.

return {
    Name = "Pink Eraser",
    Description = "Unmarks your marks.",
    Rarity = "Rare",
    EquipLimit = 1,
    Requirements = {
        Lvl = 12,
        MutationGroup = "Convert Rate"
    },
    Modifiers = { {
            Stat = "ConvertAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 20, 40 }
        }, {
            Stat = "InstantConversion",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.15, 0.2 }
        }, {
            Stat = "MarkDur",
            Value = 0.1,
            Resolution = 0.01,
            Chance = 1
        } },
    HiveBonuses = { {
            Type = "PollenConversion",
            Op = "Add",
            Chance = 1,
            Params = {
                Tag = "Red Bomb"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.07, 0.1 },
                Bias = { 2, 1 }
            }
        }, {
            Type = "PollenConversion",
            Op = "Add",
            Chance = 1,
            Params = {
                Tag = "Bee Gather"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.03, 0.05 },
                Bias = { 2, 1 }
            }
        }, {
            Type = "HoneyFromInstantConversion",
            Op = "Add",
            Value = {
                Resolution = 0.001,
                Value = { 0.005, 0.01 },
                Bias = { 5, 1 }
            },
            Chance = { 0.1, 0.5 }
        } },
    Upgrades = { {
            BeeStat = "ConvertAdd",
            Max = 20,
            Chance = 0.5,
            Value = {
                ScalingPower = 2,
                Value = { 2, 3 }
            }
        }, {
            BeeStat = "InstantConversion",
            Value = 0.01,
            Max = 10,
            Chance = 0.5
        }, {
            HiveBonusStat = "PollenConversion",
            Op = "Add",
            Max = 5,
            Value = 0.01,
            Params = {
                Tag = "Red Bomb"
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.2 }
            }
        }, {
            HiveBonusStat = "PollenConversion",
            Op = "Add",
            Max = 3,
            Value = 0.01,
            Params = {
                Tag = "Bee Gather"
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.2 }
            }
        }, {
            HiveBonusStat = "HoneyFromInstantConversion",
            Op = "Add",
            CausticOnly = true,
            Max = 6,
            Value = 0.005,
            Chance = {
                Linear = true,
                Value = { 0.0002, 0.002 }
            }
        }, {
            HiveBonusStat = "PollenPreserved",
            Op = "Mul",
            CausticOnly = true,
            Max = 1,
            Value = {
                Resolution = 0.01,
                ScalingPower = 2,
                Value = { 0.99, 0.95 }
            },
            Chance = {
                Linear = true,
                Value = { 0.0002, 0.001 }
            }
        } }
};