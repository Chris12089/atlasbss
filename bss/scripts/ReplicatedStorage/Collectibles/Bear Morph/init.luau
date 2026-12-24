-- Decompiled with Potassium's decompiler.

local v1 = {};
local Icon = script:WaitForChild("Icon");
local Texture = Icon.Texture;
local Color3 = Icon.Color3;

function v1.Validate(p2) -- Line: 10
    return p2.Type == "Bear Morph";
end;

function v1.Sound(p3) -- Line: 16
    return script.Sound:Clone();
end;

function v1.Effect(p4, p5) -- Line: 22
    local v6 = require(game.ReplicatedStorage.BeeStats).HasTrait(p4.Bee.File, "Gifted") and "Circle5" or "Circle4";
    require(game.ServerStorage.FlowerGoo).ApplyStamp(v6, p4.Pos - Vector3.new(0, 2, 0));
end;

function v1.Description(p7) -- Line: 48
    return "";
end;

function v1.Visuals(p8) -- Line: 54
    -- upvalues: Texture (copy), Color3 (copy)
    return script.BombColor.Value, Texture, Color3;
end;

return v1;