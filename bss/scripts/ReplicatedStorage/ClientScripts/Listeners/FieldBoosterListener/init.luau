-- Decompiled with Potassium's decompiler.

local Events = require(game.ReplicatedStorage.Events);
local u1 = {};
Events.ClientListen("FieldBoosterEvent", function(p2, p3) -- Line: 8
    -- upvalues: u1 (copy)
    local v4 = game:GetService("Workspace"):FindFirstChild("FlowerZones"):FindFirstChild(p2);

    if not v4 then
        return;
    end;

    local v5 = script.ParticleEmitter:Clone();
    v5.Parent = v4;
    local v6 = tick();
    u1[p2] = v6;
    task.wait(p3);

    if math.abs(u1[p2] - v6) < 1e-6 then
        v5:Destroy();
    end;
end);
Events.ClientListen("FieldBoosterUpdateEvent", function() -- Line: 34
    require(game.ReplicatedStorage.LocalFlowerTools).UpdateFieldBoostParticles();
end);

return {};