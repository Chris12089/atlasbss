-- Decompiled with Potassium's decompiler.

return {
    Name = "Camphor Lip Balm",
    Description = "Soothes chapped lips with a slight cooling sensation.",
    Rarity = "Epic",
    EquipLimit = 1,
    Requirements = {
        Lvl = 12,
        Types = { "Cool", "Stubborn", "Commander", "Bubble", "Crimson" }
    },
    Modifiers = { {
            Stat = "GatherAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 20, 30 }
        }, {
            Stat = "CriticalPower",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.5, 0.7 }
        } },
    HiveBonuses = { {
            Type = "PollenBonus",
            Op = "Mul",
            Resolution = 0.01,
            Chance = 1,
            Params = {
                Zone = "Pepper Patch"
            },
            Value = { 1.03, 1.05 }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Resolution = 0.01,
            Chance = 1,
            Params = {
                Tag = "Bubble"
            },
            Value = { 0.1, 0.15 }
        } },
    Upgrades = { {
            BeeStat = "GatherAdd",
            Max = 15,
            Chance = 0.5,
            Value = {
                Resolution = 1,
                Value = { 2, 3 },
                Bias = { 3, 1 }
            }
        }, {
            BeeStat = "CriticalPower",
            Max = 15,
            Chance = 0.5,
            Value = {
                Resolution = 0.01,
                Value = { 0.03, 0.05 },
                Bias = { 3, 1 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Mul",
            Value = 0.01,
            Max = 3,
            Params = {
                Zone = "Pepper Patch"
            },
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.02, 0.08 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Value = 0.01,
            Max = 10,
            Params = {
                Tag = "Bubble"
            },
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.1, 0.25 }
            }
        }, {
            HiveBonusStat = "PollenBonus",
            CausticOnly = true,
            Op = "Add",
            Max = 4,
            Params = {
                Tag = "Gold Bubble"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.03 },
                Bias = { 3, 1 }
            },
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.01, 0.1 }
            }
        }, {
            HiveBonusStat = "HoneyFromInstantConversion",
            Op = "Add",
            CausticOnly = true,
            Max = 1,
            Value = 0.01,
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.001, 0.01 }
            }
        } }
};