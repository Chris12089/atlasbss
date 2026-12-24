-- Decompiled with Potassium's decompiler.

return {
    ["Retro Swarm Challenge Buff"] = {
        Stack = "Combo",
        MaxCombo = 1,
        Transient = true,
        BackgroundTransparency = 0.4,
        Color = Color3.fromRGB(236, 225, 66),
        Icon = script["Retro Swarm Challenge Buff Icon"].Texture,
        Mods = { {
                Type = "ContainerSpace",
                Value = 50000,
                Op = "Add"
            }, {
                Type = "BaseProductionRate",
                Value = 1,
                Op = "Add"
            }, {
                Type = "PlayerMovespeed",
                Value = 3,
                Op = "Add"
            }, {
                Type = "CriticalPower",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Color = "Blue"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Color = "White"
                }
            } }
    },
    Bloxiade = {
        Stack = "Combo",
        MaxCombo = 1,
        Transient = true,
        BackgroundTransparency = 0.4,
        StacksTracked = true,
        Color = Color3.fromRGB(236, 225, 66),
        Icon = script["Bloxiade Icon"].Texture,
        Mods = { {
                Type = "ContainerSpace",
                Value = 50000,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Color = "Blue"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Color = "White"
                }
            }, {
                Type = "CriticalChance",
                Value = 0.05,
                Op = "Add"
            }, {
                Type = "SuperCritChance",
                Value = 0.01,
                Op = "Add"
            }, {
                Type = "BeeAttack",
                Value = 1,
                Op = "Add"
            } }
    },
    ["Bloxy Cola"] = {
        Stack = "Combo",
        MaxCombo = 1,
        Transient = true,
        BackgroundTransparency = 0.4,
        StacksTracked = true,
        Color = Color3.fromRGB(236, 225, 66),
        Icon = script["Bloxy Cola Icon"].Texture,
        Mods = { {
                Type = "ContainerSpace",
                Value = 100000,
                Op = "Add"
            }, {
                Type = "PlayerMovespeed",
                Value = 1.05,
                Op = "Mul"
            }, {
                Type = "BeeMovespeedMultiplier",
                Value = 0.05,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Tag = "Bee Gather"
                }
            }, {
                Type = "CriticalPower",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "BeeAttack",
                Value = 1,
                Op = "Add"
            } }
    },
    ["Chez Burger"] = {
        Stack = "Combo",
        MaxCombo = 1,
        Transient = true,
        BackgroundTransparency = 0.4,
        StacksTracked = true,
        Color = Color3.fromRGB(236, 225, 66),
        Icon = script["Chez Burger Icon"].Texture,
        Mods = { {
                Type = "ContainerSpace",
                Value = 200000,
                Op = "Add"
            }, {
                Type = "BaseProductionRate",
                Value = 2.5,
                Op = "Add"
            }, {
                Type = "CriticalChance",
                Value = 0.05,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.5,
                Op = "Add",
                Params = {
                    Color = "White"
                }
            }, {
                Type = "BeeAttackMultiplier",
                Value = 0.1,
                Op = "Add"
            } }
    },
    Pizza = {
        Stack = "Combo",
        MaxCombo = 1,
        Transient = true,
        BackgroundTransparency = 0.4,
        StacksTracked = true,
        Color = Color3.fromRGB(236, 225, 66),
        Icon = script["Pizza Icon"].Texture,
        Mods = { {
                Type = "ContainerSpace",
                Value = 300000,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.5,
                Op = "Add"
            }, {
                Type = "PollenBonus",
                Value = 0.5,
                Op = "Add",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "CriticalPower",
                Value = 0.25,
                Op = "Add"
            }, {
                Type = "BeeAttackMultiplier",
                Value = 0.2,
                Op = "Add"
            } }
    }
};