-- Decompiled with Potassium's decompiler.

return {
    Run = function(p1) -- Line: 6, Name: Run
        local BoundsMin = p1.BoundsMin;
        local BoundsMax = p1.BoundsMax;
        local StartY = p1.StartY;
        local EndY = p1.EndY;
        local Color3_fromRGB_ret = Color3.fromRGB(248, 248, 248);
        local LocalFX = require(game.ReplicatedStorage.LocalFX);
        task.spawn(function() -- Line: 20
            -- upvalues: LocalFX (copy), BoundsMin (copy), BoundsMax (copy), StartY (copy), EndY (copy), Color3_fromRGB_ret (copy)
            task.wait();

            for i = 1, 10 do
                LocalFX.ClientRun("RectPulse", {
                    TransEnd = 0.75,
                    Dur = 2.5,
                    BoundsMin = BoundsMin,
                    BoundsMax = BoundsMax,
                    StartY = StartY,
                    EndY = EndY,
                    Color = Color3_fromRGB_ret
                });
                local v2 = math.pow(i / 10, 1.5) * -0.9 + 1;
                task.wait(v2);
                local _ = i;
            end;

            for i = 10, 65 do
                LocalFX.ClientRun("RectPulse", {
                    TransEnd = 0.92,
                    Dur = 3.5,
                    BoundsMin = BoundsMin,
                    BoundsMax = BoundsMax,
                    StartY = StartY,
                    EndY = EndY,
                    Color = Color3_fromRGB_ret
                });
                task.wait(1);
                local _ = i;
            end;
        end);
    end
};