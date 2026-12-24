-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
game:GetService("Debris");
require(game.ReplicatedStorage.SoundTools);
local Unit = (Vector3.new(1, 2, 1)).Unit;
local Color3_fromRGB_ret = Color3.fromRGB(50, 255, 50);

return function(p1) -- Line: 15, Name: run
    -- upvalues: Unit (copy), Color3_fromRGB_ret (copy), TweenService (copy)
    local Pos = p1.Pos;

    if not Pos then
        return;
    end;

    local v2 = p1.Dur or 0.4;
    local v3 = p1.Radius or 4;
    local v4 = p1.Delay or 1.6;
    local v5 = Pos - Vector3.new(0, 1 * v3, 0);
    local v6 = true;
    local LocalPlayer = game:GetService("Players").LocalPlayer;
    local v7;

    if p1.Target then
        v7 = LocalPlayer == p1.Target;
    else
        v7 = p1.Friendly and true or v6;
    end;

    if v7 then
        require(game.ReplicatedStorage.ParticleTools).MakeWarningDisk(Pos, v3, v4 + v2, Color3_fromRGB_ret);
    end;

    task.wait(v4);
    local u8 = script.Star:Clone();
    local _ = v3 + v3;
    u8.CFrame = CFrame.new(Pos + Unit * 40, v5);
    u8.Parent = game.Workspace.Particles;
    u8.Sound.PlaybackSpeed = 0.8571428571428572 + (math.random(3) - 1) * 0.14285714285714285;
    u8.Sound:Play();
    local v9 = TweenService:Create(u8, TweenInfo.new(v2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Transparency = 0,
        CFrame = CFrame.new(v5, v5 - Unit)
    });
    v9:Play();
    v9.Completed:Connect(function() -- Line: 75
        -- upvalues: u8 (copy)
        u8.Sparkles.Enabled = false;
        u8.Transparency = 1;
        task.wait(1.5);
        u8:Destroy();
    end);
    task.wait(v2 * 0.8);
    require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
        Radius = 4,
        Dur = 1,
        Pos = Pos,
        Color = Color3.fromRGB(252, 254, 135)
    });
end;