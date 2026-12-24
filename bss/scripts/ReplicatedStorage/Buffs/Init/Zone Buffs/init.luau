-- Decompiled with Potassium's decompiler.

local Children = game:GetService("Workspace"):WaitForChild("FlowerZones"):GetChildren();
local v1 = {
    White = Color3.fromRGB(250, 250, 250),
    Red = Color3.fromRGB(225, 51, 16),
    Blue = Color3.fromRGB(35, 114, 248)
};
local v2 = {};

for _, v in ipairs(Children) do
    local ColorGroup = v:FindFirstChild("ColorGroup");
    local _ = v1[not ColorGroup and "White" or ColorGroup.Value];
    local v3 = game.ReplicatedStorage.SmallFieldIcons:FindFirstChild(v.Name);

    if v3 then
        v3 = v3.Texture;
    end;

    v2[v.Name .. " Boost"] = {
        Dur = 900,
        Stack = "Combo",
        MaxCombo = 4,
        BackgroundTransparency = 0.4,
        StacksTracked = true,
        FieldBoost = true,
        Color = Color3.fromRGB(255, 228, 81),
        Icon = v3,
        IconColor = Color3.fromRGB(255, 255, 255),
        Mods = {
            {
                Type = "PollenBonus",
                Value = 1,
                Op = "Add",
                Params = {
                    Zone = v.Name
                }
            }
        }
    };
    v2[v.Name .. " Conversion"] = {
        Dur = 900,
        Stack = "Combo",
        MaxCombo = 9,
        BackgroundTransparency = 0.4,
        RBCDisable = true,
        Color = Color3.fromRGB(250, 201, 23),
        Icon = v3,
        IconColor = Color3.fromRGB(255, 255, 255),
        Mods = {
            {
                Type = "PollenConversion",
                Value = 0.1,
                Op = "Add",
                Params = {
                    Zone = v.Name
                }
            }
        }
    };
    v2[v.Name .. " Capacity"] = {
        Dur = 1800,
        Stack = "Combo",
        MaxCombo = 9,
        BackgroundTransparency = 0.4,
        RBCDisable = true,
        Color = Color3.fromRGB(170, 138, 109),
        Icon = v3,
        IconColor = Color3.fromRGB(255, 255, 255),
        Mods = {
            {
                Type = "ContainerSpaceMultiplier",
                Value = 1,
                Op = "Add",
                Params = {
                    Zone = v.Name
                }
            }
        }
    };
    v2[v.Name .. " Code Buff"] = {
        Dur = 1800,
        Stack = "Extend",
        BackgroundTransparency = 0.4,
        RBCDisable = true,
        Color = Color3.fromRGB(66, 255, 70),
        Icon = game.ReplicatedStorage.SmallFieldIcons[v.Name].Texture,
        IconColor = Color3.fromRGB(179, 255, 226),
        Mods = {
            {
                Type = "PollenBonus",
                Value = 1,
                Op = "Add",
                Params = {
                    Zone = v.Name
                }
            },
            {
                Type = "ContainerSpaceMultiplier",
                Value = 1,
                Op = "Add",
                Params = {
                    Zone = v.Name
                }
            }
        }
    };
    v2[v.Name .. " Code"] = {
        Dur = 1800,
        Stack = "Extend",
        BackgroundTransparency = 0.4,
        RBCDisable = true,
        Color = Color3.fromRGB(66, 255, 70),
        Icon = game.ReplicatedStorage.SmallFieldIcons[v.Name].Texture,
        IconColor = Color3.fromRGB(179, 255, 226),
        Mods = {
            {
                Type = "PollenBonus",
                Value = 1,
                Op = "Add",
                Params = {
                    Zone = v.Name
                }
            },
            {
                Type = "ContainerSpaceMultiplier",
                Value = 1,
                Op = "Add",
                Params = {
                    Zone = v.Name
                }
            }
        }
    };
    local v4 = {
        {
            Type = "ContainerSpaceMultiplier",
            Value = 1.5,
            Op = "Mul",
            Params = {
                Zone = v.Name
            }
        },
        {
            Type = "PollenBonus",
            Value = 1.25,
            Op = "Mul",
            Params = {
                Zone = v.Name
            }
        }
    };
    local v5 = ({
        ["Dandelion Field"] = { {
                Type = "BeeAbilityRate",
                Value = 0.1,
                Op = "Add"
            }, {
                Type = "ConversionAtHive",
                Value = 1.25,
                Op = "Mul"
            } },
        ["Sunflower Field"] = { {
                Type = "PollenBonus",
                Value = 1.05,
                Op = "Mul"
            }, {
                Type = "ConversionAtHive",
                Value = 1.25,
                Op = "Mul"
            } },
        ["Spider Field"] = { {
                Type = "MonsterCooldownReduction",
                Value = 0.05,
                Op = "Add"
            }, {
                Type = "ConversionAtHive",
                Value = 1.25,
                Op = "Mul"
            } },
        ["Pineapple Patch"] = { {
                Type = "PollenBonus",
                Value = 1.25,
                Op = "Mul",
                Params = {
                    Color = "White"
                }
            }, {
                Type = "ConversionAtHive",
                Value = 1.25,
                Op = "Mul"
            } },
        ["Pumpkin Patch"] = { {
                Type = "ContainerSpaceMultiplier",
                Value = 1.25,
                Op = "Mul"
            }, {
                Type = "BaseConversionRate",
                Value = 50,
                Op = "Add"
            } },
        ["Clover Field"] = { {
                Type = "BeePollenBonus",
                Value = 1.25,
                Op = "Mul"
            }, {
                Type = "Luck",
                Value = 0.15,
                Op = "Add"
            } },
        ["Mushroom Field"] = { {
                Type = "PollenBonus",
                Value = 1.1,
                Op = "Mul",
                Params = {
                    Color = "Red"
                }
            }, {
                Type = "ConversionAtHive",
                Value = 1.25,
                Op = "Mul"
            } },
        ["Blue Flower Field"] = { {
                Type = "PollenBonus",
                Value = 1.5,
                Op = "Mul",
                Params = {
                    Tag = "Bubble"
                }
            }, {
                Type = "ConversionAtHive",
                Value = 1.25,
                Op = "Mul"
            } },
        ["Bamboo Field"] = { {
                Type = "PollenBonus",
                Value = 1.1,
                Op = "Mul",
                Params = {
                    Color = "Blue"
                }
            }, {
                Type = "ConversionAtHive",
                Value = 1.25,
                Op = "Mul"
            } },
        ["Strawberry Field"] = { {
                Type = "PollenBonus",
                Value = 1.25,
                Op = "Mul",
                Params = {
                    Tag = "Red Bomb"
                }
            }, {
                Type = "ConversionAtHive",
                Value = 1.25,
                Op = "Mul"
            } },
        ["Rose Field"] = { {
                Type = "BeeAttackMultiplier",
                Value = 0.1,
                Op = "Add"
            }, {
                Type = "BaseConversionRate",
                Value = 50,
                Op = "Add"
            } },
        ["Pine Tree Forest"] = { {
                Type = "PollenBonus",
                Value = 1.25,
                Op = "Mul",
                Params = {
                    Tag = "Blue Bomb"
                }
            }, {
                Type = "ConversionAtHive",
                Value = 1.25,
                Op = "Mul"
            } },
        ["Coconut Field"] = { {
                Type = "CoconutPollen",
                Value = 2.5,
                Op = "Mul"
            }, {
                Type = "PollenBonus",
                Value = 1.1,
                Op = "Mul",
                Params = {
                    Color = "White"
                }
            } },
        ["Mountain Top Field"] = { {
                Type = "PollenBonus",
                Value = 0.25,
                Op = "Add",
                Params = {
                    Tag = "Tool"
                }
            }, {
                Type = "ConversionAtHive",
                Value = 1.25,
                Op = "Mul"
            } },
        ["Cactus Field"] = { {
                Type = "PollenBonus",
                Value = 1.5,
                Op = "Mul",
                Params = {
                    Tag = "Buzz Bomb"
                }
            }, {
                Type = "BaseConversionRate",
                Value = 50,
                Op = "Add"
            } },
        ["Stump Field"] = { {
                Type = "GooAmount",
                Value = 1.1,
                Op = "Mul"
            }, {
                Type = "ConversionAtHive",
                Value = 1.25,
                Op = "Mul"
            } },
        ["Pepper Patch"] = { {
                Type = "PollenBonus",
                Value = 1.25,
                Op = "Mul",
                Params = {
                    Tag = "Flame"
                }
            }, {
                Type = "ConversionAtHive",
                Value = 1.25,
                Op = "Mul"
            } }
    })[v.Name];
    local v6;

    if v5 then
        v6 = v;

        for _, v7 in ipairs(v5) do
            table.insert(v4, v7);
        end;
    else
        v6 = v;
    end;

    v2[v6.Name .. " Market Boost"] = {
        Dur = 1800,
        Stack = "Extend",
        BackgroundTransparency = 0.4,
        RBCDisable = true,
        Color = Color3.fromRGB(66, 255, 70),
        Icon = v3,
        IconColor = Color3.fromRGB(255, 255, 255),
        Mods = v4
    };
    local v7 = ({
        ["Dandelion Field"] = 0.06,
        ["Sunflower Field"] = 0.06,
        ["Mushroom Field"] = 0.06,
        ["Blue Flower Field"] = 0.06,
        ["Spider Field"] = 0.05,
        ["Pineapple Patch"] = 0.05,
        ["Pumpkin Patch"] = 0.05,
        ["Clover Field"] = 0.05,
        ["Bamboo Field"] = 0.04,
        ["Strawberry Field"] = 0.04,
        ["Rose Field"] = 0.04,
        ["Pine Tree Forest"] = 0.04,
        ["Cactus Field"] = 0.06,
        ["Stump Field"] = 0.03,
        ["Coconut Field"] = 0.03,
        ["Mountain Top Field"] = 0.03,
        ["Pepper Patch"] = 0.03
    })[v6.Name] or 0.1;
    v2[v6.Name .. " Winds"] = {
        Dur = 1800,
        Stack = "Combo",
        MaxCombo = 15,
        BackgroundTransparency = 0.4,
        Color = Color3.fromRGB(231, 248, 255),
        Icon = v3,
        IconColor = Color3.fromRGB(255, 255, 255),
        Mods = {
            {
                Type = "PollenConversion",
                MinValue = 0.2,
                ValuePerStack = 0.0214286,
                Op = "Add",
                Params = {
                    Zone = v6.Name
                }
            },
            {
                Type = "PollenBonus",
                Op = "Add",
                MinValue = 0.25 + v7,
                ValuePerStack = v7,
                Params = {
                    Zone = v6.Name
                }
            },
            {
                Type = "PollenBonus",
                MinValue = 0.01,
                ValuePerStack = 0.01,
                Op = "Add",
                Params = {
                    Color = "White"
                }
            }
        }
    };
end;

return v2;