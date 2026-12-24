-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 4, Name: effect
    local Pos = p1.Pos;

    if not Pos then
        return;
    end;

    local v2 = p1.Radius or 16;
    local v3 = p1.GoalRadius or v2;
    local v4 = p1.Dur or 0.25;
    local v5 = p1.Height or 0.1;
    local u6 = Pos + Vector3.new(0, v5 * 0.5, 0);
    local v7 = p1.GoalHeight or 4;
    local v8 = p1.Color or Color3.fromRGB(255, 255, 255);
    local v9 = v2 * 2;
    local Vector3_new_ret = Vector3.new(v5, v9, v9);
    local v10 = v3 * 2;
    local Vector3_new_ret2 = Vector3.new(v7, v10, v10);
    local u11 = 1 - (p1.Opacity or 0);
    local u12 = 1 - (p1.GoalOpacity or 1);
    local u13 = script.Ring:Clone();
    u13.Transparency = u11;
    u13.Color = v8;
    u13.Size = Vector3_new_ret;
    u13.Position = u6;
    local u14 = Pos + Vector3.new(0, v7 * 0.5, 0);
    u13.Parent = game.Workspace.Particles;
    local NumberTween = require(game.ReplicatedStorage.NumberTween);
    local u15 = p1.GrowDur or 0.5;
    local v24 = NumberTween.new({
        Dur = v4,
        EasingDir = Enum.EasingDirection.In,
        EasingStyle = Enum.EasingStyle.Sine,

        OnUpdate = function(p16) -- Line: 83, Name: OnUpdate
            -- upvalues: u15 (copy), u12 (copy), u11 (copy), Vector3_new_ret2 (copy), Vector3_new_ret (copy), u14 (copy), u6 (copy), u13 (copy)
            local v17, v18, v19, v20, v21, v22, v23;

            if u15 < p16 then
                v17 = u12;
                v18 = u11;
                v19 = (p16 - u15) / (1 - u15);
                v20 = Vector3_new_ret2;
                v21 = Vector3_new_ret;
                v22 = u14;
                v23 = u6;
            else
                v17 = u11;
                v18 = u12;
                v19 = p16 / u15;
                v20 = Vector3_new_ret;
                v21 = Vector3_new_ret2;
                v22 = u6;
                v23 = u14;
            end;

            u13.Transparency = v17 + (v18 - v17) * v19;
            u13.Size = v20:Lerp(v21, v19);
            u13.Position = v22:Lerp(v23, v19);
        end,

        OnComplete = function() -- Line: 113, Name: OnComplete
            -- upvalues: u13 (copy)
            u13:Destroy();
        end
    });

    if p1.Delay then
        task.wait(p1.Delay);
    end;

    v24:Play();
end;