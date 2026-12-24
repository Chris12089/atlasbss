-- Decompiled with Potassium's decompiler.

local Children = game:GetService("Workspace"):WaitForChild("FlowerZones"):GetChildren();
local v1 = {};

for _, v in ipairs(Children) do
    local v2 = game.ReplicatedStorage.SmallFieldIcons:FindFirstChild(v.Name);

    if v2 then
        v2 = v2.Texture;
    end;

    v1[v.ShortName.Value .. " Mini-Boost"] = {
        Dur = 60,
        Stack = "Extend",
        MaxCombo = 5,
        BackgroundTransparency = 0.5,
        Transient = true,
        Color = Color3.fromRGB(128, 255, 35),
        Icon = v2,
        IconColor = Color3.fromRGB(207, 237, 250),
        Mods = {
            {
                Type = "PollenBonus",
                Value = 1.5,
                Op = "Mul",
                Params = {
                    Zone = v.Name
                }
            }
        }
    };
end;

return v1;