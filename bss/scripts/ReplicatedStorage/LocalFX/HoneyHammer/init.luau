-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 4, Name: run
    local Character = u1.Player.Character;

    if not Character then
        return;
    end;

    local CFrame2 = u1.CFrame;
    local v2 = CFrame2:ToWorldSpace(CFrame.Angles(0, -1.5707963267948966, 0));
    local v3 = v2:ToWorldSpace(CFrame.Angles(0, 0, 1.5707963267948966));
    local v4 = Character:FindFirstChild("Honey Hammer");

    if v4 then
        v4.Head.SurfaceGui.ImageLabel.Image = script.FaceShocked.Texture;
    end;

    local v5 = v2 + Vector3.new(0, 8, 0);
    local u6 = v3 + CFrame2.lookVector * 25;
    local SoundTools = require(game.ReplicatedStorage.SoundTools);
    local v7 = script.Sound:Clone();
    v7.Name = "HHSound";
    v7.PlaybackSpeed = 0.95;
    SoundTools.Play(v7, u6.Position);
    local u8 = script.Hammer:Clone();
    u8:SetPrimaryPartCFrame(v5);
    u8.Parent = game.Workspace.Camera;
    local u9 = {};

    local function storeTransparencies(p10) -- Line: 51
        -- upvalues: u9 (copy), storeTransparencies (copy)
        if p10:IsA("BasePart") then
            u9[p10] = p10.Transparency;
        end;

        for _, child in ipairs(p10:GetChildren()) do
            storeTransparencies(child);
        end;
    end;

    storeTransparencies(u8);

    local function propegateTransparency(p11, p12) -- Line: 67
        -- upvalues: u9 (copy), propegateTransparency (copy)
        if p11:IsA("BasePart") then
            local v13 = u9[p11];
            p11.Transparency = v13 + (1 - v13) * p12;
        end;

        for _, child in ipairs(p11:GetChildren()) do
            propegateTransparency(child, p12);
        end;
    end;

    local TweenService = game:GetService("TweenService");
    local CFrameValue = Instance.new("CFrameValue");
    CFrameValue.Value = v5;
    CFrameValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 92
        -- upvalues: u8 (copy), CFrameValue (copy)
        u8:SetPrimaryPartCFrame(CFrameValue.Value);
    end);
    local v14 = TweenService:Create(CFrameValue, TweenInfo.new(0.7, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Value = u6
    });
    v14:Play();
    v14.Completed:Connect(function() -- Line: 107
        -- upvalues: u6 (ref), CFrame2 (copy), u8 (copy), u1 (copy)
        require(game.ReplicatedStorage.ParticleTools):MakeShockwave(u6.Position + CFrame2.lookVector * 15, 40, 20, 0.5);
        u8:Destroy();
        local Player = u1.Player;

        if Player.Parent and (Player.Character and Player.Character.PrimaryPart) then
        end;
    end);
    task.wait(1);

    if v4 then
        v4.Head.SurfaceGui.ImageLabel.Image = script.FaceDefault.Texture;
    end;
end;