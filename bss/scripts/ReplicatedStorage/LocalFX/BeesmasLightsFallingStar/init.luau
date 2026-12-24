-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
game:GetService("Debris");
require(game.ReplicatedStorage.SoundTools);
local Unit = (Vector3.new(1, 2, 1)).Unit;
local Color3_fromRGB_ret = Color3.fromRGB(50, 255, 50);
local u1 = {
    Color3.fromRGB(27, 147, 255),
    Color3.fromRGB(28, 170, 40),
    Color3.fromRGB(248, 0, 9),
    Color3.fromRGB(165, 155, 62)
};

return function(p2) -- Line: 23, Name: run
    -- upvalues: Unit (copy), Color3_fromRGB_ret (copy), u1 (copy), TweenService (copy)
    local Pos = p2.Pos;

    if not Pos then
        return;
    end;

    local v3 = p2.Dur or 0.4;
    local v4 = p2.Radius or 4;
    local v5 = p2.Delay or 1.6;
    local v6 = Pos - Vector3.new(0, 1 * v4, 0);
    local v7 = p2.ColorID or math.random(1, 4);
    local v8 = true;
    local LocalPlayer = game:GetService("Players").LocalPlayer;
    local v9;

    if p2.Target then
        v9 = LocalPlayer == p2.Target;
    else
        v9 = p2.Friendly and true or v8;
    end;

    if v9 then
        require(game.ReplicatedStorage.ParticleTools).MakeWarningDisk(Pos, v4, v5 + v3, Color3_fromRGB_ret);
    end;

    task.wait(v5);
    local u10 = script.Star:Clone();
    local _ = v4 + v4;
    u10.CFrame = CFrame.new(Pos + Unit * 40, v6);
    u10.CFrame = u10.CFrame * CFrame.Angles(0, 0, 3.141592653589793);
    u10.Parent = game.Workspace.Particles;
    u10.Color = u1[v7];
    u10.Sound.PlaybackSpeed = 0.8571428571428572 + (math.random(3) - 1) * 0.14285714285714285;
    u10.Sound:Play();
    local v11 = TweenService:Create(u10, TweenInfo.new(v3, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Transparency = 0,
        CFrame = CFrame.new(v6, v6 - Unit)
    });
    v11:Play();
    v11.Completed:Connect(function() -- Line: 90
        -- upvalues: u10 (copy)
        u10.Sparkles.Enabled = false;
        u10.Transparency = 1;
        task.wait(1.5);
        u10:Destroy();
    end);
    task.wait(v3 * 0.8);
    require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
        Radius = 4,
        Dur = 1,
        Pos = Pos,
        Color = Color3.fromRGB(252, 254, 135)
    });
end;