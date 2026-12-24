-- Decompiled with Potassium's decompiler.

local function adjustHueSpeed(p1, p2) -- Line: 2
    if p1 < 0.15 or p1 >= 0.65 and p1 < 0.85 then
        return p2 * 0.5;
    end;

    return p2;
end;

local v3 = time();
local v4 = 0;

local function checkReduceStrobing() -- Line: 20
    return require(game.ReplicatedStorage.ClientStatTools).GetSetting("HideGlitchFX", false);
end;

local v5;

if require(game.ReplicatedStorage.ClientStatTools).GetSetting("HideGlitchFX", false) then
    v5 = 0.2;
else
    v5 = 0.8;
end;

while task.wait(0.03333333333333333) do
    local v6 = time();
    v4 = (v4 + (v6 - v3) * v5) % 1;
    script.Parent.BackgroundColor3 = Color3.fromHSV(v4, 0.6, 1);
    v3 = v6;
end;