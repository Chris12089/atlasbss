-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 3, Name: effect
    if not p1.Player.Character then
        return;
    end;

    local u2 = script.Dipper:Clone();
    local CFrame2 = p1.CFrame;
    local u3 = CFrame2 - Vector3.new(0, 8, 0);
    local u4 = (CFrame2 + Vector3.new(0, 4, 0)) * CFrame.fromEulerAnglesXYZ(0, 6.265732014659643, 0);
    u2:SetPrimaryPartCFrame(u3);
    u2.Parent = game.Workspace.Particles;
    local SoundTools = require(game.ReplicatedStorage.SoundTools);
    local v5 = script.Sound:Clone();
    v5.Name = "PDipperSound";
    SoundTools.Play(v5, u4.Position);
    local TweenService = game:GetService("TweenService");
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = 0;
    NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 36
        -- upvalues: u3 (copy), u4 (ref), NumberValue (copy), u2 (copy)
        u2:SetPrimaryPartCFrame(u3:Lerp(u4, NumberValue.Value) * CFrame.fromEulerAnglesXYZ(0, math.rad(720 * NumberValue.Value), 0));
    end);
    local v6 = TweenService:Create(NumberValue, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Value = 1
    });
    v6:Play();
    v6.Completed:Connect(function() -- Line: 56
        -- upvalues: NumberValue (copy), u2 (copy), CFrame2 (copy), TweenService (copy)
        NumberValue:Destroy();
        u2.Honey.Material = Enum.Material.Neon;
        task.wait(0.1);
        local v7 = script.Spotlight:Clone();
        local Y = v7.Size.Y;
        v7.Position = Vector3.new(CFrame2.Position.X, CFrame2.Position.Y + Y * 2, CFrame2.Position.Z);
        v7.Parent = game.Workspace.Particles;
        TweenService:Create(v7, TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            Transparency = 1,
            Position = CFrame2.Position - Vector3.new(0, Y * 1.5, 0)
        }):Play();
        task.wait(0.2);
        u2:Destroy();
        task.wait(0.4);
        v7:Destroy();
    end);
end;