-- Decompiled with Potassium's decompiler.

return {
    Name = "Monster Finger Puppet",
    Unready = true,
    Description = "",
    Rarity = "Epic",
    EquipLimit = 1,
    Requirements = {
        Lvl = 12,
        Mutation = true,
        Types = { "Rascal", "Fire", "Shocked", "Gummy", "Vicious" }
    },
    Modifiers = { {
            Stat = "AttackMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.1, 1.2 }
        }, {
            Stat = "FlameChance",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.11, 0.15 }
        }, {
            Stat = "InstantConversion",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.1, 0.2 }
        } },
    HiveBonuses = { {
            Type = "BondFromBattle",
            Op = "Add",
            Resolution = 1,
            Chance = 1,
            Value = { 0.3, 0.4 }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Chance = 1,
            Params = {
                Tag = "Flame"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.04, 0.06 },
                Bias = { 3, 1 }
            }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Params = {
                Zone = "Mushroom Field"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.04, 0.06 },
                Bias = { 3, 1 }
            },
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.05, 0.25 }
            }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Params = {
                Zone = "Blue Flower Field"
            },
            Value = {
                Resolution = 0.01,
                Value = { 0.04, 0.06 },
                Bias = { 3, 1 }
            },
            Chance = {
                ScalingPower = 1.5,
                Value = { 0.05, 0.25 }
            }
        } },
    Upgrades = { {
            HiveBonusStat = "PollenBonus",
            Op = "Add",
            Max = 1,
            Value = 0.01,
            CausticOnly = true,
            Params = {
                Tag = "Mythic Bee"
            },
            Chance = {
                ScalingPower = 2,
                Value = { 0.005, 0.05 }
            }
        } }
};