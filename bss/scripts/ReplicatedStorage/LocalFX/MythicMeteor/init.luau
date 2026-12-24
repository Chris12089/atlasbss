-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
game:GetService("Debris");
require(game.ReplicatedStorage.SoundTools);
local Unit = (Vector3.new(0, 3, 1)).Unit;
local Color3_fromRGB_ret = Color3.fromRGB(95, 57, 239);

return function(p1) -- Line: 15, Name: run
    -- upvalues: Unit (copy), Color3_fromRGB_ret (copy), TweenService (copy)
    local Pos = p1.Pos;

    if not Pos then
        return;
    end;

    local v2 = p1.Dur or 0.8;
    local v3 = p1.Radius or 4;
    local v4 = p1.Delay or 2.5;
    local v5 = p1.Rank or 1;
    local v6 = Pos - Vector3.new(0, 1 * v3, 0);
    local _ = game:GetService("Players").LocalPlayer;

    if true then
        require(game.ReplicatedStorage.ParticleTools).MakeWarningDisk(Pos, v3, v4 + v2, Color3_fromRGB_ret);
    end;

    task.wait(v4);
    local u7 = script.Meteor:Clone();
    local _ = v3 + v3;
    u7.Mesh.Scale = Vector3.new(v3 * 0.75, v3 * 0.75, v3 * 0.75);
    local NumberSequence_new_ret = NumberSequence.new({ NumberSequenceKeypoint.new(0, v3), NumberSequenceKeypoint.new(0.7, v3 * 0.25), NumberSequenceKeypoint.new(1, 0) });
    u7.ParticleEmitter1.Size = NumberSequence_new_ret;
    u7.ParticleEmitter2.Size = NumberSequence_new_ret;
    u7.CFrame = CFrame.new(Pos + Unit * 200, v6);
    u7.Parent = game.Workspace.Particles;
    local v8 = 0.75 * (0.7142857142857143 + (math.random(4) - 1) * 0.14285714285714285);
    u7.SoundFall.PlaybackSpeed = v8;
    u7.SoundFall:Play();
    local v9 = TweenService:Create(u7, TweenInfo.new(v2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Transparency = 0,
        CFrame = CFrame.new(v6, v6 - Unit)
    });
    v9:Play();
    v9.Completed:Connect(function() -- Line: 104
        -- upvalues: u7 (copy)
        u7.ParticleEmitter1.Enabled = false;
        u7.ParticleEmitter2.Enabled = false;
        u7.Transparency = 1;
        u7.Mesh:Destroy();
        task.wait(6);
        u7:Destroy();
    end);
    task.wait(v2 * 0.75);

    if u7 and u7.Parent then
        u7.SoundBoom.PlaybackSpeed = (1 + 0.14285714285714285 * (v5 - 1)) * 0.9;
        u7.SoundBoom:Play();
    end;

    require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
        Dur = 1,
        Pos = Pos,
        Radius = v3 * 1.25,
        Color = Color3.fromRGB(159, 145, 255)
    });
end;