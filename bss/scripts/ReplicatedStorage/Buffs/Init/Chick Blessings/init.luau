-- Decompiled with Potassium's decompiler.

return {
    ["Commando Chick Blessing"] = {
        Dur = 900,
        Stack = "Refresh",
        BackgroundTransparency = 0.4,
        Color = Color3.fromRGB(231, 248, 255),
        IconColor = Color3.fromRGB(255, 255, 255),
        Mods = { {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "ConversionAtHive",
                Value = 0.5,
                Op = "Add"
            }, {
                Type = "CriticalPower",
                Value = 0.25,
                Op = "Add"
            } }
    },
    ["Mondo Chick Blessing"] = {
        Dur = 2700,
        Stack = "Combo",
        MaxCombo = 10,
        StacksTracked = true,
        BackgroundTransparency = 0.4,
        Color = Color3.fromRGB(236, 198, 212),
        Icon = script["Mondo Chick Blessing"].Texture,
        IconColor = Color3.fromRGB(255, 255, 255),
        Mods = { {
                Type = "ContainerSpaceMultiplier",
                Value = 1.02,
                Op = "Mul"
            }, {
                Type = "ConversionAtHive",
                Value = 1.02,
                Op = "Mul"
            }, {
                Type = "PollenBonus",
                Value = 0.1,
                Op = "Add",
                Constant = true
            } }
    },
    ["Ultimate Mondo Chick Blessing"] = {
        Dur = 2700,
        Stack = "Combo",
        MaxCombo = 10,
        BackgroundTransparency = 0.4,
        Color = Color3.fromRGB(231, 248, 255),
        IconColor = Color3.fromRGB(255, 255, 255),
        Mods = { {
                Type = "ContainerSpaceMultiplier",
                Value = 1.15,
                Op = "Mul"
            }, {
                Type = "ConversionAtHive",
                Value = 1.5,
                Op = "Mul"
            }, {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add",
                Constant = true
            }, {
                Type = "CriticalChance",
                Value = 0.05,
                Op = "Add"
            } }
    },
    ["Spirit Chick Blessing"] = {
        Dur = 900,
        Stack = "Refresh",
        BackgroundTransparency = 0.4,
        Color = Color3.fromRGB(231, 248, 255),
        IconColor = Color3.fromRGB(255, 255, 255),
        Mods = { {
                Type = "ContainerSpaceMultiplier",
                Value = 0.75,
                Op = "Add"
            }, {
                Type = "ConversionAtHive",
                Value = 1.25,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.5,
                Op = "Add",
                Params = {
                    Color = "White"
                }
            } }
    },
    ["Hostage Chick Blessing"] = {
        Dur = 900,
        Stack = "Refresh",
        BackgroundTransparency = 0.4,
        Color = Color3.fromRGB(231, 248, 255),
        IconColor = Color3.fromRGB(255, 255, 255),
        Mods = { {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "ConversionAtHive",
                Value = 0.5,
                Op = "Add"
            }, {
                Type = "HoneyFromTokens",
                Value = 0.25,
                Op = "Add"
            } }
    },
    ["Blue Chick Blessing"] = {
        Dur = 900,
        Stack = "Refresh",
        BackgroundTransparency = 0.4,
        Color = Color3.fromRGB(231, 248, 255),
        IconColor = Color3.fromRGB(255, 255, 255),
        Mods = { {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "ConversionAtHive",
                Value = 0.5,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Color = "Blue"
                }
            } }
    },
    ["Red Chick Blessing"] = {
        Dur = 900,
        Stack = "Refresh",
        BackgroundTransparency = 0.4,
        Color = Color3.fromRGB(231, 248, 255),
        IconColor = Color3.fromRGB(255, 255, 255),
        Mods = { {
                Type = "ContainerSpaceMultiplier",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "ConversionAtHive",
                Value = 0.5,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Color = "Red"
                }
            } }
    },
    ["Swarming Egg of the Hive"] = {
        Dur = 900,
        Stack = "Refresh",
        BackgroundTransparency = 0.4,
        Color = Color3.fromRGB(231, 248, 255),
        IconColor = Color3.fromRGB(255, 255, 255),
        Mods = { {
                Type = "ContainerSpaceMultiplier",
                Value = 1.05,
                Op = "Mul"
            }, {
                Type = "BaseProductionRate",
                Value = 1.05,
                Op = "Mul"
            }, {
                Type = "ConversionAtHive",
                Value = 1.05,
                Op = "Add"
            } }
    }
};