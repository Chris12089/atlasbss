-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.ParticleTools);
local Easing = require(game.ReplicatedStorage.Utils.Easing);

local function elasticEaseOut(p1) -- Line: 8
    -- upvalues: Easing (copy)
    return Easing.inElastic();
end;

local u2 = nil;

local function pushOrb(p3) -- Line: 35
    -- upvalues: u2 (ref)
    table.insert(u2, p3);
end;

local function updateOrbs(p4) -- Line: 42
    -- upvalues: u2 (ref), Easing (copy)
    local v5 = {};

    for _, v in ipairs(u2) do
        local v6 = v.Age + p4;
        v.Age = v6;
        local Dur = v.Dur;

        if Dur < v6 then
            v.Orb:Destroy();
            v.ForceField:Destroy();
        else
            local _ = v6 / v.Dur;
            local v7 = Easing.outElastic(v6, 0, 1, Dur * 0.6, 0.05, 0.4);
            local v8 = v.Diameter * (0.1 + 0.9 * v7);
            v.ForceField.Size = Vector3.new(v8, v8, v8);
            local ForceField = v.ForceField;
            local math_pow_ret = math.pow(v6 / (Dur * 0.6), 0.1);
            ForceField.Transparency = math.min(1, math_pow_ret);
            local v9 = Easing.outQuint(v6, 0, 1, Dur);
            local v10 = v.Diameter * 0.8 * (0.1 + 0.9 * v9);
            v.Orb.Size = Vector3.new(v10, v10, v10);
            v.Orb.Transparency = v9;
            table.insert(v5, v);
        end;
    end;

    u2 = v5;
end;

local function initiate() -- Line: 90
    -- upvalues: u2 (ref), updateOrbs (copy)
    u2 = {};
    game:GetService("RunService").RenderStepped:Connect(updateOrbs);
end;

return function(p11) -- Line: 102, Name: run
    -- upvalues: u2 (ref), updateOrbs (copy)
    if not u2 then
        u2 = {};
        game:GetService("RunService").RenderStepped:Connect(updateOrbs);
    end;

    local Pos = p11.Pos;
    local v12 = p11.Color or Color3.fromRGB(255, 255, 255);
    local v13 = p11.Radius or 20;
    local v14 = v13 + v13;
    local v15 = script.Orb:Clone();
    v15.Color = v12;
    v15.Size = Vector3.new(v14 * 0.8 * 0.1, v14 * 0.8 * 0.1, v14 * 0.8 * 0.1);
    v15.Position = Pos;
    v15.Material = Enum.Material.Neon;
    v15.Parent = game.Workspace.Particles;
    local v16 = script.Orb:Clone();
    v16.Color = v12;
    v16.Size = Vector3.new(v14 * 0.1, v14 * 0.1, v14 * 0.1);
    v16.Position = Pos;
    v16.Parent = game.Workspace.Particles;
    table.insert(u2, {
        Age = 0,
        Dur = p11.Dur or 2,
        Diameter = v14,
        Orb = v15,
        ForceField = v16
    });
end;