-- Decompiled with Potassium's decompiler.

local u1 = {};
local Types = require(game.ReplicatedStorage.NectarTypes).GetTypes();

local function addNectarType(p2, p3) -- Line: 15
    -- upvalues: u1 (copy)
    local v4 = {
        MaxCombo = 1,
        Stack = "Extend",
        FillDur = true,
        ScaleModsWithDur = true,
        HideText = true,
        MinDurInc = 0,
        Dur = 0.1,
        MaxDur = 86400,
        Mods = p3.Mods,
        Color = Color3.fromRGB(0, 0, 0):Lerp(p3.Color, 0.7),
        Icon = p3.Icon,
        IconColor = p3.Color,
        Name = p2 .. " Nectar"
    };
    u1[v4.Name] = v4;
end;

for i, v in pairs(Types) do
    addNectarType(i, v);
end;

return u1;