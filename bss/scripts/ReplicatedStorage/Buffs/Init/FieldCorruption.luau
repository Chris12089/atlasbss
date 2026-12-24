-- Decompiled with Potassium's decompiler.

return {
    ["Field Corruption"] = {
        Stack = "Combo",
        Mute = true,
        Transient = true,
        LostOnDeath = true,
        LostOnLeavingField = true,
        Icon = "http://www.roblox.com/asset/?id=5877939956",
        BackgroundTransparency = 0.4,
        DisplayAsPercent = true,
        MaxCombo = 1000,
        Color = Color3.fromRGB(0, 0, 0),
        IconColor = Color3.fromRGB(255, 0, 255),
        Mods = { {
                Type = "AbilityDupeChance",
                MinValue = 0.08,
                MaxValue = 0.2,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                MinValue = 1.1,
                MaxValue = 3,
                Op = "Mul",
                Params = {
                    Tag = "Duped Ability"
                }
            }, {
                Type = "PollenConversion",
                MinValue = 0.2,
                MaxValue = 0.9,
                Op = "Add",
                Params = {
                    Tag = "Duped Ability"
                }
            } }
    }
};