-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 4, Name: run
    local Character = p1.Player.Character;

    if not Character then
        return;
    end;

    local lookVector = Character.PrimaryPart.CFrame.lookVector;
    local v2;

    if math.abs(lookVector.X) > math.abs(lookVector.Z) then
        local math_sign_ret = math.sign(lookVector.X);
        v2 = Vector3.new(math_sign_ret, 0, 0);
    else
        local math_sign_ret = math.sign(lookVector.Z);
        v2 = Vector3.new(0, 0, math_sign_ret);
    end;

    local CFrame = p1.CFrame;
    local v3 = CFrame + v2 * 8 + Vector3.new(0, 8.5, 0);
    local u4 = CFrame + v2 * 3;
    local u5 = script.Rake:Clone();
    u5.CFrame = v3;
    u5.Parent = game.Workspace.Camera;
    local TweenService = game:GetService("TweenService");
    local CFrameValue = Instance.new("CFrameValue");
    CFrameValue.Value = v3;
    CFrameValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 45
        -- upvalues: u5 (copy), CFrameValue (copy)
        u5.CFrame = CFrameValue.Value;
    end);
    local v6 = TweenService:Create(CFrameValue, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
        Value = CFrame + v2 * 40
    });
    v6:Play();
    v6.Completed:Connect(function() -- Line: 60
        -- upvalues: TweenService (copy), CFrameValue (copy), u4 (copy), u5 (copy)
        task.wait(0.1);
        local v7 = TweenService:Create(CFrameValue, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
            Value = u4
        });
        v7:Play();
        v7.Completed:Connect(function() -- Line: 75
            -- upvalues: u5 (ref)
            u5:Destroy();
        end);
    end);
end;