-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
game:GetService("Debris");
local SoundTools = require(game.ReplicatedStorage.SoundTools);

return function(p1) -- Line: 12, Name: run
    -- upvalues: TweenService (copy), SoundTools (copy)
    local Pos = p1.Pos;

    if not Pos then
        return;
    end;

    local v2 = p1.Dur or 0.6;
    local v3 = p1.Radius or 10;
    local v4 = p1.Delay or 1.5;
    local v5 = Pos + Vector3.new(0, 6 * v3, 0);
    local v6 = Pos - Vector3.new(0, 1 * v3, 0);
    local v7 = true;
    local LocalPlayer = game:GetService("Players").LocalPlayer;
    local v8;

    if p1.Target then
        v8 = LocalPlayer == p1.Target;
    else
        v8 = p1.Friendly and true or v7;
    end;

    if v8 then
        local v9;

        if p1.Friendly then
            v9 = Color3.fromRGB(50, 255, 50);
        else
            v9 = nil;
        end;

        require(game.ReplicatedStorage.ParticleTools).MakeWarningDisk(Pos + Vector3.new(0, 3, 0), v3, v4 + v2 * 0.66, v9);
    end;

    task.wait(v4);
    local u10 = script.Coal:Clone();
    local v11 = v3 + v3;
    u10.Size = Vector3.new(v11, v11, v11);
    u10.CFrame = CFrame.new(v5);
    u10.Parent = game.Workspace.Particles;
    local v12 = TweenService:Create(u10, TweenInfo.new(v2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Transparency = 0,
        CFrame = CFrame.new(v6)
    });
    v12:Play();
    v12.Completed:Connect(function() -- Line: 74
        -- upvalues: u10 (copy)
        u10:Destroy();
    end);
    task.wait(v2 * 0.8);
    local Sound = Instance.new("Sound");
    Sound.SoundId = "rbxassetid://5127159216";
    Sound.PlaybackSpeed = 0.7 + math.random() * 0.5;
    Sound.Volume = 2;
    SoundTools.Play(Sound, Pos);
    require(game.ReplicatedStorage.ParticleTools):MakeShockwave(Pos, v3 * 4, 16, 0.4, nil);
end;