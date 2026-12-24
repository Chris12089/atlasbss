-- Decompiled with Potassium's decompiler.

return {
    Name = "Shell Necklace",
    Unready = true,
    Description = "An engraved rubber bracelet that contributes to some cause.",
    Rarity = "Epic",
    EquipLimit = 1,
    Requirements = {
        Lvl = 18,
        Types = { "Basic", "Rad", "Exhausted", "Music", "Cobalt" }
    },
    Modifiers = { {
            Stat = "GatherWhiteMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.8, 2.2 }
        }, {
            Stat = "BubbleChance",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.2, 0.3 }
        }, {
            Stat = "AbilityRate",
            Resolution = 0.01,
            Chance = 1,
            Value = { 1.08, 1.15 }
        }, {
            Stat = "EnergyMul",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.5, 0.6 }
        } },
    HiveBonuses = { {
            Type = "ContainerSpaceMultiplier",
            Op = "Add",
            Resolution = 0.01,
            Value = { 0.06, 0.1 }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Resolution = 0.01,
            Chance = 1,
            Params = {
                Zone = "Coconut Field"
            },
            Value = { 0.18, 0.25 }
        }, {
            Type = "PollenBonus",
            Op = "Add",
            Resolution = 0.01,
            Chance = 1,
            Params = {
                Tag = "Bubble"
            },
            Value = { 0.1, 0.14 }
        } },
    Upgrades = {}
};