-- Decompiled with Potassium's decompiler.

game:GetService("TweenService");
local u1 = { true, true, true };

return function(p2) -- Line: 9, Name: run
    -- upvalues: u1 (copy)
    local LocalFX = require(game.ReplicatedStorage.LocalFX);
    local Start = p2.Start;
    local Goal = p2.Goal;
    local v3 = p2.Scale or 1;
    local v4 = {
        Purple = Color3.fromRGB(100, 50, 175),
        Orange = Color3.fromRGB(175, 74, 56),
        Red = Color3.fromRGB(223, 25, 32)
    };

    if p2.SoundSpeed then
        local SoundTools = require(game.ReplicatedStorage.SoundTools);
        local v5 = script.ShotSound:Clone();
        v5.PlaybackSpeed = p2.SoundSpeed;

        if p2.Volume then
            v5.Volume = p2.Volume;
        end;

        SoundTools.Play(v5, p2.Start);
    end;

    local v6 = p2.AC or u1;

    if v6[3] then
        LocalFX.ClientRun("BeamShot", {
            Dur = 0.192,
            Start = Start,
            Goal = Goal,
            Color = v4.Purple,
            Length = 4 * v3,
            Radius = 2.25 * v3
        });
    end;

    if v6[2] then
        LocalFX.ClientRun("BeamShot", {
            Dur = 0.36,
            Start = Start,
            Goal = Goal,
            Color = v4.Orange,
            Length = 14 * v3,
            Radius = 0.5 * v3
        });
    end;

    if v6[1] then
        LocalFX.ClientRun("BeamShot", {
            Dur = 0.264,
            Start = Start,
            Goal = Goal,
            Color = v4.Red,
            Length = 10 * v3,
            Radius = 1.2 * v3
        });
    end;
end;