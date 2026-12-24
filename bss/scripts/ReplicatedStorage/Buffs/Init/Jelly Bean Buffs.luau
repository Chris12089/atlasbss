-- Decompiled with Potassium's decompiler.

local JellyBeanTypes = require(game.ReplicatedStorage.JellyBeanTypes);
local v1 = {};

for i, v in pairs(JellyBeanTypes.GetTypes()) do
    local v2 = v;
    local v3 = {};

    for i2, v4 in pairs(v.Mod) do
        v3[i2] = v4;
    end;

    local Color = v2.Color;
    local v4 = Color:Lerp(Color3.fromRGB(255, 255, 255), 0.5);
    v1[i .. " Jelly Bean"] = {
        Dur = 60,
        Stack = "Combo",
        BackgroundTransparency = 0.5,
        Transient = false,
        Icon = "rbxassetid://3080529618",
        MaxCombo = v2.MaxCombo,
        Color = v4,
        SparkleColor = Color,
        IconColor = Color,
        Mods = { v3 }
    };
end;

return v1;