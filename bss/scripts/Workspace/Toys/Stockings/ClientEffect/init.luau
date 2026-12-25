-- Decompiled with Potassium's decompiler.

return function() -- Line: 4, Name: run
    local LocalFX = require(game.ReplicatedStorage.LocalFX);
    local Platform = script.Parent.Platform;
    local v1 = {};

    for i = 1, 3 do
        local v2 = Platform:FindFirstChild("RewardSpawn" .. i);
        local v3 = Platform:FindFirstChild("RewardPos" .. i);
        local WorldPosition = v2.WorldPosition;
        local WorldPosition2 = v3.WorldPosition;
        local SoundPop = v2:FindFirstChild("SoundPop");

        if not SoundPop then
            SoundPop = script.SoundPop:Clone();
            SoundPop.Parent = v2;
            SoundPop.PlaybackSpeed = (i - 1) * 0.14285714285714285 + 1;
            SoundPop.Volume = 1;
        end;

        v1[i] = {
            Start = WorldPosition,
            End = WorldPosition2
        };
        local u4 = (i - 1) * 0.3;
        task.spawn(function() -- Line: 38
            -- upvalues: u4 (copy), SoundPop (ref), LocalFX (copy), WorldPosition (copy)
            task.wait(u4);
            SoundPop:Play();
            LocalFX.ClientRun("OrbExplode", {
                Radius = 8,
                Dur = 0.9,
                Pos = WorldPosition,
                Color = Color3.fromRGB(239, 241, 150)
            });
        end);
        local _ = i;
    end;
end;