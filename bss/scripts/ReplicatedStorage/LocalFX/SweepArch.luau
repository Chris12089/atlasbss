-- Decompiled with Potassium's decompiler.

local SweepArch = require(game.ReplicatedStorage.Particles.SweepArch);

return function(p1) -- Line: 3, Name: run
    -- upvalues: SweepArch (copy)
    SweepArch.Make(p1.CF, p1.Length, p1.MinLength, p1.Angle, p1.Dur);
end;