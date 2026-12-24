-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.ParticleTools);
local TweenService = game:GetService("TweenService");

return function(p1) -- Line: 6, Name: run
    -- upvalues: TweenService (copy)
    local v2 = p1.Height or 50;
    local v3 = p1.Radius or 10;
    local v4 = p1.Dur or 0.5;

    if p1.Delay and p1.Delay > 0 then
        task.wait(p1.Delay);
    end;

    local v5 = v3 + v3;
    local Pos = p1.Pos;
    local Vector3_new_ret = Vector3.new(Pos.X, Pos.Y + v2, Pos.Z);
    local Vector3_new_ret2 = Vector3.new(Pos.X, Pos.Y, Pos.Z);

    if not p1.Reverse then
        local v6 = Vector3_new_ret;
        Vector3_new_ret = Vector3_new_ret2;
        Vector3_new_ret2 = v6;
    end;

    local Vector3_new_ret3 = Vector3.new(0.5, v5, v5);
    local Vector3_new_ret4 = Vector3.new(v2, v5, v5);
    local u7 = script.Spotlight:Clone();
    u7.Size = Vector3_new_ret3;
    u7.Position = Vector3_new_ret2;

    if p1.Rect then
        u7.Shape = "Block";
    end;

    if p1.Color then
        u7.Color = p1.Color;
    end;

    u7.Parent = game.Workspace.Particles;
    local u8 = TweenService:Create(u7, TweenInfo.new(v4, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
        Transparency = 1,
        Position = Vector3_new_ret
    });
    u8.Completed:Connect(function() -- Line: 67
        -- upvalues: u7 (copy), u8 (copy)
        u7:Destroy();
        u8:Destroy();
    end);
    u8:Play();
    local u9 = TweenService:Create(u7, TweenInfo.new(v4 * 0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, true), {
        Size = Vector3_new_ret4
    });
    u9.Completed:Connect(function() -- Line: 81
        -- upvalues: u9 (copy)
        u9:Destroy();
    end);
    u9:Play();
end;