-- Decompiled with Potassium's decompiler.

game:GetService("TweenService");

return function(p1) -- Line: 6, Name: run
    local u2 = p1.Length or 50;
    local v3 = p1.Radius or 10;
    local _ = p1.Dur or 0.5;

    if p1.Delay and p1.Delay > 0 then
        task.wait(p1.Delay);
    end;

    local u4 = v3 + v3;
    local _ = p1.Pos;
    local Start = p1.Start;
    local Goal = p1.Goal;
    local v5 = Goal - Start;
    local v6 = v5:Dot(v5);

    if v6 <= 0.1 then
        return;
    end;

    local math_pow_ret = math.pow(v6, 0.5);
    local v7 = 1 / math_pow_ret;
    local Vector3_new_ret = Vector3.new(v5.X * v7, v5.Y * v7, v5.Z * v7);
    local v8 = u2 * 0.5 * Vector3_new_ret;
    local u9 = Start + v8;
    local u10 = Goal - v8;
    local u11 = script.Spotlight:Clone();

    if p1.Color then
        u11.Color = p1.Color;
    end;

    u11.Parent = workspace;
    local u12 = u2 / math_pow_ret;
    local u13 = 1 / u12;
    local CFrame_Angles_ret = CFrame.Angles(0, 1.5707963267948966, 0);

    local function updateProgression(p14) -- Line: 56
        -- upvalues: u12 (copy), u13 (copy), u2 (copy), Start (copy), Vector3_new_ret (copy), u11 (copy), u4 (copy), Goal (copy), CFrame_Angles_ret (copy), u9 (copy), u10 (copy)
        if p14 < u12 then
            local v15 = p14 * u13 * u2;
            u11.Size = Vector3.new(v15, u4, u4);
            u11.CFrame = CFrame.new(Start + v15 * 0.5 * Vector3_new_ret, Goal) * CFrame_Angles_ret;

            return;
        end;

        if 1 - u12 >= p14 then
            local v16 = u9:Lerp(u10, (p14 - u12) / (1 - 2 * u12));
            u11.Size = Vector3.new(u2, u4, u4);
            u11.CFrame = CFrame.new(v16, Goal + Vector3_new_ret) * CFrame_Angles_ret;

            return;
        end;

        local v17 = (1 - (p14 - (1 - u12)) * u13) * u2;
        u11.Size = Vector3.new(v17, u4, u4);
        u11.CFrame = CFrame.new(Goal - v17 * 0.5 * Vector3_new_ret, Goal + Vector3_new_ret) * CFrame_Angles_ret;
    end;

    updateProgression(0);
    require(game.ReplicatedStorage.NumberTween).new({
        Start = 0,
        Goal = 1,
        Dur = p1.Dur or 1,
        EasingStyle = Enum.EasingStyle.Linear,
        EasingDir = Enum.EasingDirection.Out,
        OnUpdate = updateProgression,

        OnComplete = function() -- Line: 99, Name: OnComplete
            -- upvalues: u11 (copy)
            u11:Destroy();
        end
    }):Play();
end;