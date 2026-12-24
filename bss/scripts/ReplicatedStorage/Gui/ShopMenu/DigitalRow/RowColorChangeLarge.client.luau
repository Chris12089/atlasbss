-- Decompiled with Potassium's decompiler.

local v1 = {};
local script_Parent = script.Parent;
local script_Parent2 = script.Parent;
v1.Frame = script_Parent.BackgroundColor3;
v1.DescBackground = script_Parent2.BackgroundColor3;
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local v2 = math.random() * 50;

while task.wait(0.03333333333333333) do
    local v3 = (math.sin(v2 * 25 + 11.1) + 1) * 127.5;
    local v4 = (math.cos(v2 * 11.5213) + 1) * 127.5;
    local v5 = (math.sin(v2 * 6.1415) + 1) * 127.5;
    local v6 = (v3 + v4 + v5) / 3;
    script_Parent.BackgroundColor3 = Color3.fromRGB(v6, v6, v6):Lerp(v1.Frame, 0.5):Lerp(Color3_fromRGB_ret, 0.05);
    script_Parent2.BackgroundColor3 = Color3.fromRGB(v6, v6, v6):Lerp(v1.DescBackground, 0.5):Lerp(Color3_fromRGB_ret, 0.05);
    v2 = v2 + 0.0064516129032258064;
end;