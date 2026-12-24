-- Decompiled with Potassium's decompiler.

return {
    Name = "Charity Bracelet",
    Unready = true,
    Description = "An engraved rubber bracelet that contributes to some cause.",
    Rarity = "Epic",
    EquipLimit = 1,
    Requirements = {
        Lvl = 10,
        Types = { "Basic", "Hasty", "Cool", "Bucko", "Riley", "Festive" }
    },
    Modifiers = { {
            Stat = "InstantConversion",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.1, 0.2 }
        } },
    HiveBonuses = { {
            Type = "ContainerSpaceMultiplier",
            Op = "Add",
            Resolution = 0.01,
            Chance = 1,
            Value = { 0.05, 0.08 }
        }, {
            Type = "HoneyAtHive",
            Op = "Add",
            Chance = 1,
            Value = { 0.02, 0.03 }
        } },
    Upgrades = { {
            HiveBonusStat = "HoneyAtHive",
            Op = "Add",
            Max = 8,
            Value = {
                Resolution = 0.01,
                Value = { 0.01, 0.02 },
                Bias = { 3, 1 }
            },
            Chance = {
                Linear = true,
                Value = { 0.05, 0.2 }
            }
        } }
};