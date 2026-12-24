-- Decompiled with Potassium's decompiler.

local v1 = {};
local Icon = script:WaitForChild("Icon");
local Texture = Icon.Texture;
local Color32 = Icon.Color3;

function v1.Validate(p2) -- Line: 10
    return p2.Type == "Glob";
end;

function v1.Sound(p3) -- Line: 16
    return script.Sound:Clone();
end;

function v1.Effect(p4, p5) -- Line: 22
    local v6 = require(game.ReplicatedStorage.BeeStats).HasTrait(p4.Bee.File, "Gifted");
    local v7, v8, v9;

    if v6 then
        v7 = Color3.fromRGB(33, 255, 172);
        v8 = 24;
        v9 = 0.6;
    else
        v7 = Color3.fromRGB(242, 129, 255);
        v8 = 16;
        v9 = 0.5;
    end;

    require(game.ReplicatedStorage.LocalFX).ServerRun("OrbExplode", {
        Pos = p4.Pos,
        Radius = v8,
        Color = v7,
        Dur = v9
    });
    require(game.ServerStorage.FlowerGoo).ApplyStamp(v6 and "Circle5" or "Circle4", p4.Pos - Vector3.new(0, 2, 0));
end;

function v1.Description(p10) -- Line: 72
    return "";
end;

function v1.Visuals(p11) -- Line: 78
    -- upvalues: Texture (copy), Color32 (copy)
    return script.BombColor.Value, Texture, Color32;
end;

return v1;