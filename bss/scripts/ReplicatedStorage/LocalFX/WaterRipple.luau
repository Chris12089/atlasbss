-- Decompiled with Potassium's decompiler.

local ParticleTools = require(game.ReplicatedStorage.ParticleTools);

return function(p1) -- Line: 5, Name: run
    -- upvalues: ParticleTools (copy)
    local Radius = p1.Radius;
    local Vector3_new_ret = Vector3.new(Radius, Radius, 2);
    ParticleTools:MakeShockwave(p1.Pos, 48, 10, 2, game.ReplicatedStorage.ParticleTools.Ripple, Vector3.new(0.01, 0.01, 10), Vector3_new_ret);
end;