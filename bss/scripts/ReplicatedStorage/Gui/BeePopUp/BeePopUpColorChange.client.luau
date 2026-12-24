-- Decompiled with Potassium's decompiler.

local v1 = {};
local script_Parent = script.Parent;
local DescBackground = script.Parent.DescBackground;
local Action = script.Parent.Action;
v1.Frame = script_Parent.BackgroundColor3;
v1.DescBackground = DescBackground.BackgroundColor3;
v1.Action = Action.BackgroundColor3;
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local v2 = 0;

while task.wait(0.03333333333333333) do
    local v3 = (math.sin(v2 * 25 + 11.1) + 1) * 127.5;
    local v4 = (math.cos(v2 * 11.5213) + 1) * 127.5;
    local v5 = (math.sin(v2 * 6.1415) + 1) * 127.5;
    script_Parent.BackgroundColor3 = Color3.fromRGB(v3, v4, v5):Lerp(v1.Frame, 0.5):Lerp(Color3_fromRGB_ret, 0.3);
    DescBackground.BackgroundColor3 = Color3.fromRGB(v3, v4, v5):Lerp(v1.DescBackground, 0.5):Lerp(Color3_fromRGB_ret, 0.3);
    Action.BackgroundColor3 = Color3.fromRGB(v3, v4, v5):Lerp(v1.Action, 0.5):Lerp(Color3_fromRGB_ret, 0.3);
    v2 = v2 + 0.016666666666666666;
end;