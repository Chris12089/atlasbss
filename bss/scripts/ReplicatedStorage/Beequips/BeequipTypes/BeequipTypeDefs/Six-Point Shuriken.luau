-- Decompiled with Potassium's decompiler.

return {
    Name = "Six-Point Shuriken",
    Description = "",
    Rarity = "Mythic",
    EquipLimit = 1,
    Requirements = {
        Lvl = 16,
        Color = "Blue",
        Gifted = true,
        Mutation = true,
        Types = { "Ninja" }
    },
    Modifiers = { {
            Stat = "AttackAdd",
            Resolution = 1,
            Chance = 1,
            Value = { 8, 12 }
        }, {
            Stat = "MovespeedMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.15, 1.2 }
        }, {
            Stat = "SuperCritChance",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.15, 0.2 }
        }, {
            Stat = "SuperCritPower",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.75, 1.1 }
        }, {
            Stat = "EnergyMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.5, 0.6 }
        } },
    HiveBonuses = { {
            Type = "BeeAttackMultiplier",
            Op = "Add",
            Resolution = 0.01,
            Chance = 1,
            Params = {
                Color = "Blue"
            },
            Value = { 0.06, 0.08 }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Resolution = 0.01,
            Chance = 1,
            Params = {
                Zone = "Bamboo Field"
            },
            Value = { 0.1, 0.15 }
        }, {
            Type = "CriticalPower",
            Op = "Add",
            Resolution = 0.01,
            Value = { 0.08, 0.12 },
            Chance = { 0.1, 0.3 }
        } },
    Upgrades = {
        {
            BeeStat = "AttackAdd",
            Value = 1,
            Max = 5,
            Chance = 0.25
        },
        {
            BeeStat = "MovespeedMul",
            Max = 12,
            Chance = 0.333,
            Value = {
                Resolution = 0.01,
                Value = { 0.02, 0.03 },
                Bias = { 1, 1 }
            }
        },
        {
            BeeStat = "SuperCritChance",
            Max = 12,
            Chance = 0.333,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 1, 1 }
            }
        },
        {
            BeeStat = "SuperCritPower",
            Max = 12,
            Chance = 0.333,
            Value = {
                Resolution = 0.01,
                Value = { 0.07, 0.1 },
                Bias = { 1, 1 }
            }
        },
        {
            HiveBonusStat = "BeeAttackMultiplier",
            Op = "Add",
            Value = 0.01,
            Max = 10,
            Params = {
                Color = "Blue"
            },
            Chance = {
                Linear = true,
                Value = { 0.02, 0.15 }
            }
        },
        {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Value = 0.01,
            Max = 10,
            Params = {
                Zone = "Bamboo Field"
            },
            Chance = {
                Linear = true,
                Value = { 0.1, 0.25 }
            }
        },
        {
            HiveBonusStat = "CriticalPower",
            Op = "Add",
            Value = 0.01,
            Max = 10,
            Chance = {
                Linear = true,
                Value = { 0.1, 0.2 }
            }
        },
        {
            HiveBonusStat = "BeeAttack",
            CausticOnly = true,
            Op = "Mul",
            Value = 0.5,
            Max = 1,
            Params = {
                Color = "Blue"
            },
            Chance = {
                ScalingPower = 2,
                Value = { 0.01, 0.05 }
            }
        },
        {
            HiveBonusStat = "BeeMovespeedMultiplier",
            CausticOnly = true,
            Op = "Add",
            Value = 0.01,
            Max = 1,
            Chance = {
                ScalingPower = 2,
                Value = { 0.01, 0.05 }
            }
        }
    }
};