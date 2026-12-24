-- Decompiled with Potassium's decompiler.

local PetalTypes = require(game.ReplicatedStorage.PetalTypes);
local v1 = {};

for i, v in pairs(PetalTypes) do
    local Color = v.Color;
    local v2 = Color:Lerp(Color3.fromRGB(255, 255, 255), 0.5);
    v1[i .. " Petal"] = {
        Dur = 8,
        Stack = "Combo",
        MaxCombo = 100,
        BackgroundTransparency = 0.5,
        Transient = true,
        Icon = "rbxassetid://79506050397237",
        IconColor = Color,
        Color = v2,
        SparkleColor = v2,
        Mods = v.BuffMods
    };
end;

return v1;