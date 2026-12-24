-- Decompiled with Potassium's decompiler.

return {
    Name = "Pan Lid",
    Description = "",
    Rarity = "Epic",
    EquipLimit = 1,
    Requirements = {
        Lvl = 9,
        Types = { "Brave", "Fire", "Bubble", "Music", "Lion", "Cobalt" }
    },
    Modifiers = { {
            Stat = "AttackAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 4, 6 }
        }, {
            Stat = "AttackMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.15, 1.25 }
        }, {
            Stat = "ConvertAdd",
            Resolution = 0.01,
            Chance = 1,
            Value = { 80, 100 }
        }, {
            Stat = "EnergyMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.7, 0.8 }
        } },
    HiveBonuses = { {
            Type = "PlayerHP",
            Op = "Add",
            Resolution = 1,
            Chance = 1,
            Value = { 8, 12 }
        }, {
            Type = "DamageReduction",
            Op = "Add",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.01, 0.02 }
        }, {
            Type = "BaseProductionRate",
            Op = "Add",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.4, 0.6 }
        }, {
            Type = "BattleBondMultiplier",
            Op = "Add",
            Resolution = 0.01,
            Value = { 0.1, 0.25 },
            Chance = {
                ScalingPower = 2,
                Value = { 0.01, 0.1 }
            }
        } },
    Upgrades = { {
            BeeStat = "AttackMul",
            Value = 0.01,
            Max = 10,
            Chance = 0.5
        }, {
            BeeStat = "ConvertAdd",
            Max = 15,
            Chance = 0.5,
            Value = {
                Resolution = 1,
                Value = { 6, 10 },
                Bias = { 2, 1 }
            }
        }, {
            BeeStat = "AttackAdd",
            Value = 1,
            Max = 5,
            Chance = {
                Linear = true,
                Value = { 0.2, 0.3 }
            }
        }, {
            HiveBonusStat = "PlayerHP",
            Op = "Add",
            Max = 5,
            Value = 1,
            Chance = {
                ScalingPower = 2,
                Value = { 0.25, 0.5 }
            }
        }, {
            HiveBonusStat = "BaseProductionRate",
            Op = "Add",
            Max = 8,
            Value = {
                Resolution = 0.01,
                Value = { 0.03, 0.05 }
            },
            Chance = {
                Linear = true,
                Value = { 0.25, 0.5 }
            }
        }, {
            HiveBonusStat = "BattleBondMultiplier",
            Op = "Add",
            Max = 10,
            Chance = 0.1,
            Value = {
                Resolution = 0.01,
                Value = { 0.05, 0.1 }
            }
        }, {
            HiveBonusStat = "DamageReduction",
            Op = "Add",
            Max = 1,
            CausticOnly = true,
            Value = 0.01,
            Chance = {
                ScalingPower = 2,
                Value = { 0.05, 0.1 }
            }
        }, {
            HiveBonusStat = "DodgeChance",
            Op = "Add",
            Max = 1,
            Value = 0.01,
            CausticOnly = true,
            Chance = {
                ScalingPower = 2,
                Value = { 0.05, 0.1 }
            }
        } }
};