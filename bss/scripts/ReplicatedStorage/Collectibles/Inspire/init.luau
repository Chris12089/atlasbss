-- Decompiled with Potassium's decompiler.

game:GetService("TweenService");
local v1 = {};
local Icon = script:WaitForChild("Icon");
local Texture = Icon.Texture;
local Color3 = Icon.Color3;

function v1.Validate(p2) -- Line: 11
    return p2.Type == "Inspire";
end;

function v1.Sound(p3) -- Line: 17
    return script.Sound:Clone();
end;

local function trigger(p4, p5) -- Line: 25
end;

TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false);
CFrame.fromEulerAnglesXYZ(0, 3.141592653589793, 0);
TweenInfo.new(3, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false);
TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false);
TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false);

local function spawnStar(p6, p7) -- Line: 50
    local StatModifiers = require(game.ReplicatedStorage.StatModifiers);
    local v8 = require(game.ReplicatedStorage.Buffs).Get("Inspire");
    local v9 = StatModifiers.Find(v8.Mods[1], p7, true);
    local v10 = not v9 and 0 or (not v9.Combo and 1 or v9.Combo);
    require(game.ReplicatedStorage.LocalFX).ServerRun("InspireStar", {
        Pos = p6,
        Combo = v10 or 1
    });
end;

function v1.Effect(p11, p12) -- Line: 98
    -- upvalues: spawnStar (copy)
    spawnStar(p11.Pos, p12.Stats);
    require(game.ReplicatedStorage.Buffs).Apply("Inspire", p12.Player);
end;

function v1.Description(p13) -- Line: 115
    return "";
end;

function v1.Visuals(p14) -- Line: 121
    -- upvalues: Texture (copy), Color3 (copy)
    return script.BombColor.Value, Texture, Color3;
end;

return v1;