-- Decompiled with Potassium's decompiler.

return {
    Name = "Safety Cone",
    Unready = true,
    Description = "",
    Rarity = "Epic",
    EquipLimit = 1,
    Requirements = {
        Lvl = 8,
        Rarity = "Epic"
    },
    Modifiers = {},
    HiveBonuses = { {
            Type = "PlayerHP",
            Op = "Add",
            Resolution = 1,
            Chance = 1,
            Value = { 3, 4 }
        }, {
            Type = "ContainerSpaceMultiplier",
            Op = "Add",
            Resolution = 0.01,
            Value = { 0.04, 0.06 }
        }, {
            Type = "ContainerSpaceMultiplier",
            Op = "Add",
            Resolution = 0.01,
            Params = {
                Zone = "Pumpkin Patch"
            },
            Value = { 0.08, 0.12 }
        } },
    Upgrades = {}
};