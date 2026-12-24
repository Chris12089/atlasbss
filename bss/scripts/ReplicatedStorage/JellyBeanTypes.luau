-- Decompiled with Potassium's decompiler.

local u1 = {};
local v2 = { "rbxassetid://3081464022", "rbxassetid://3081469216", "rbxassetid://3081472818", "rbxassetid://3081472987", "rbxassetid://3081473780" };
u1.Red = {
    Odds = 1,
    Color = Color3.fromRGB(237, 49, 22),
    Mod = {
        Type = "PollenBonus",
        Value = 0.25,
        ValuePerStack = 0.125,
        Op = "Add",
        Params = {
            Color = "Red"
        }
    },
    Sound = v2[1]
};
u1.Blue = {
    Odds = 1,
    Color = Color3.fromRGB(121, 180, 240),
    Mod = {
        Type = "PollenBonus",
        Value = 0.25,
        ValuePerStack = 0.125,
        Op = "Add",
        Params = {
            Color = "Blue"
        }
    },
    Sound = v2[2]
};
u1.White = {
    Odds = 1,
    Color = Color3.fromRGB(245, 239, 245),
    Mod = {
        Type = "PollenBonus",
        Value = 0.25,
        ValuePerStack = 0.125,
        Op = "Add",
        Params = {
            Color = "White"
        }
    },
    Sound = v2[3]
};
u1.Yellow = {
    Odds = 0.3,
    Color = Color3.fromRGB(246, 244, 69),
    Mod = {
        Type = "BaseProductionRate",
        Value = 1.1,
        ValuePerStack = 0.05,
        Op = "Mul"
    },
    Sound = v2[4]
};
u1.Green = {
    Odds = 0.3,
    Color = Color3.fromRGB(26, 203, 23),
    Mod = {
        Type = "CriticalChance",
        Value = 0.03,
        ValuePerStack = 0.01,
        Op = "Add"
    },
    Sound = v2[4]
};
u1.Pink = {
    Odds = 0.15,
    Color = Color3.fromRGB(244, 115, 233),
    Mod = {
        Type = "PollenConversion",
        Value = 0.25,
        ValuePerStack = 0.05,
        Op = "Add",
        Params = {
            Tag = "Bee Gather"
        }
    },
    Sound = v2[5]
};
u1.Teal = {
    Odds = 0.15,
    Color = Color3.fromRGB(74, 247, 186),
    Mod = {
        Type = "PollenConversion",
        Value = 0.25,
        ValuePerStack = 0.05,
        Op = "Add",
        Params = {
            Tag = "Tool"
        }
    },
    Sound = v2[5]
};
u1.Brown = {
    Odds = 0.15,
    Color = Color3.fromRGB(147, 86, 53),
    Mod = {
        Type = "PollenConversion",
        Value = 0.25,
        ValuePerStack = 0.05,
        Op = "Add",
        Params = {
            Tag = "Bomb"
        }
    },
    Sound = v2[5]
};
u1.Black = {
    Odds = 0.15,
    Color = Color3.fromRGB(50, 50, 50),
    Mod = {
        Type = "PollenBonus",
        Value = 0.25,
        ValuePerStack = 0.125,
        Op = "Add",
        Params = {
            Tag = "Bomb"
        }
    },
    Sound = v2[5]
};
u1.Navy = {
    Glow = true,
    Odds = 0.03,
    Color = Color3.fromRGB(45, 46, 145),
    Mod = {
        Type = "PollenConversion",
        Value = 0.1,
        ValuePerStack = 0.025,
        Op = "Add",
        Params = {
            Color = "Blue"
        }
    },
    Sound = v2[5]
};
u1.Maroon = {
    Glow = true,
    Odds = 0.03,
    Color = Color3.fromRGB(157, 34, 54),
    Mod = {
        Type = "PollenConversion",
        Value = 0.1,
        ValuePerStack = 0.025,
        Op = "Add",
        Params = {
            Color = "Red"
        }
    },
    Sound = v2[5]
};
u1.Slate = {
    Glow = true,
    Odds = 0.03,
    Color = Color3.fromRGB(163, 186, 202),
    Mod = {
        Type = "PollenConversion",
        Value = 0.1,
        ValuePerStack = 0.025,
        Op = "Add",
        Params = {
            Color = "White"
        }
    },
    Sound = v2[5]
};
u1.Periwinkle = {
    Glow = true,
    Odds = 0.01,
    Color = Color3.fromRGB(183, 162, 219),
    Mod = {
        Type = "PollenBonus",
        Value = 0.25,
        ValuePerStack = 0.125,
        Op = "Add"
    },
    Sound = v2[5]
};
u1.Merigold = {
    Glow = true,
    Odds = 0.01,
    Color = Color3.fromRGB(218, 168, 28),
    Mod = {
        Type = "PollenConversion",
        Value = 0.1,
        ValuePerStack = 0.025,
        Op = "Add"
    },
    Sound = v2[5]
};
u1.Spoiled = {
    Glow = true,
    MaxCombo = 1,
    Odds = 0.001,
    Color = Color3.fromRGB(209, 255, 211),
    Mod = {
        Type = "BeeMovespeedMultiplier",
        Value = -0.3,
        ValuePerStack = -0.2,
        Op = "Add"
    },
    Sound = v2[5]
};
local v3 = 0;
local v4 = 0;
local v5 = {};

for _, v in pairs(u1) do
    if not v.MaxCombo then
        v.MaxCombo = 3;
    end;

    v3 = v3 + v.Odds;

    if v.Glow then
        v4 = v4 + v.Odds;
    end;
end;

function v5.GetTypes() -- Line: 151
    -- upvalues: u1 (copy)
    return u1;
end;

function v5.GetType(p6) -- Line: 156
    -- upvalues: u1 (copy)
    return u1[p6];
end;

function v5.RandomPick() -- Line: 161
    -- upvalues: u1 (copy)
    local v7 = 0;

    for _, v in pairs(u1) do
        v7 = v7 + v.Odds;
    end;

    local v8 = math.random() * v7;

    for i, v in pairs(u1) do
        v8 = v8 - v.Odds;

        if v8 <= 0 then
            return i;
        end;
    end;

    return "Red";
end;

return v5;