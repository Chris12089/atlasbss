-- Decompiled with Potassium's decompiler.

return {
    Name = "Candy Ring",
    Description = "Keeps some sugar on hand to satisfy on demand.",
    Rarity = "Epic",
    EquipLimit = 1,
    Requirements = {
        Lvl = 14,
        Types = { "Stubborn", "Bumble", "Honey", "Diamond", "Festive", "Gummy" }
    },
    Modifiers = { {
            Stat = "EnergyAdd",
            Resolution = 0.01,
            Chance = 1,
            Value = { 60, 80 }
        }, {
            Stat = "ConvertMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.2, 1.3 }
        }, {
            Stat = "AbilityRate",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.01, 1.02 }
        } },
    HiveBonuses = { {
            Type = "HoneyAtHive",
            Op = "Add",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.02, 0.05 }
        }, {
            Type = "HoneyPerGoo",
            Op = "Add",
            Value = 0.01,
            Resolution = 0.01,
            Chance = 1
        } },
    Upgrades = { {
            BeeStat = "EnergyAdd",
            Max = 20,
            Chance = 0.5,
            Value = {
                Resolution = 1,
                Value = { 6, 8 },
                Bias = { 2, 1 }
            }
        }, {
            BeeStat = "ConvertMul",
            Max = 10,
            Chance = 0.5,
            Value = {
                Resolution = 0.01,
                Value = { 0.03, 0.05 },
                Bias = { 2, 1 }
            }
        }, {
            BeeStat = "AbilityRate",
            CausticOnly = true,
            Value = 0.01,
            Max = 3,
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.1, 0.2 }
            }
        }, {
            HiveBonusStat = "HoneyAtHive",
            Op = "Add",
            Max = 10,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 3, 1 }
            },
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.01, 0.1 }
            }
        }, {
            HiveBonusStat = "HoneyPerGoo",
            Op = "Add",
            Max = 6,
            Value = 0.01,
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.005, 0.05 }
            }
        }, {
            HiveBonusStat = "HoneyFromTokens",
            Op = "Mul",
            CausticOnly = true,
            Max = 1,
            Value = 1.01,
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.00005, 0.0002 }
            }
        } }
};