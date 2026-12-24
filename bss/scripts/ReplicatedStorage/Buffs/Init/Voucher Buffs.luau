-- Decompiled with Potassium's decompiler.

return {
    ["x2 Bee Gather Voucher"] = {
        Stack = "Refresh",
        DisplayPermanent = true,
        BackgroundTransparency = 1,
        Mute = true,
        Icon = "rbxassetid://1537260771",
        Color = Color3.fromRGB(255, 241, 128),
        Overrides = { "x2 Bee Pollen" },
        Mods = { {
                Type = "PollenBonus",
                Value = 2,
                Op = "Mul",
                Params = {
                    Tag = "Bee Gather"
                }
            } }
    },
    ["x2 Convert Speed Voucher"] = {
        Stack = "Refresh",
        BackgroundTransparency = 1,
        DisplayPermanent = true,
        Mute = true,
        Icon = "rbxassetid://1537235536",
        Color = Color3.fromRGB(255, 241, 128),
        Overrides = { "x2 Honey Speed" },
        Mods = { {
                Type = "HoneymakingSpeed",
                Value = 2,
                Op = "Mul"
            } }
    }
};