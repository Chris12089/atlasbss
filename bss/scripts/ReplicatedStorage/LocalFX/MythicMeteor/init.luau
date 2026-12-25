-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
game:GetService("Debris");
require(game.ReplicatedStorage.SoundTools);
local Unit = (Vector3.new(0, 3, 1)).Unit;
local Color3_fromRGB_ret = Color3.fromRGB(95, 57, 239);
local u1 = nil;

local function getShakeConfig() -- Line: 19
    -- upvalues: u1 (ref)
    if u1 == nil then
        local success, result = pcall(function() -- Line: 21
            return require(script.ShakeConfig);
        end);
        u1 = success and result and result or false;
    end;

    return u1;
end;

return function(p2) -- Line: 29, Name: run
    -- upvalues: Unit (copy), Color3_fromRGB_ret (copy), TweenService (copy), u1 (ref)
    local Pos = p2.Pos;

    if not Pos then
        return;
    end;

    local v3 = p2.Dur or 0.8;
    local v4 = p2.Radius or 4;
    local v5 = p2.Delay or 2.5;
    local v6 = p2.Rank or 1;
    local v7 = Pos - Vector3.new(0, 1 * v4, 0);
    local _ = game:GetService("Players").LocalPlayer;

    if true then
        require(game.ReplicatedStorage.ParticleTools).MakeWarningDisk(Pos, v4, v5 + v3, Color3_fromRGB_ret);
    end;

    task.wait(v5);
    local u8 = script.Meteor:Clone();
    local _ = v4 + v4;
    u8.Mesh.Scale = Vector3.new(v4 * 0.75, v4 * 0.75, v4 * 0.75);
    local NumberSequence_new_ret = NumberSequence.new({ NumberSequenceKeypoint.new(0, v4), NumberSequenceKeypoint.new(0.7, v4 * 0.25), NumberSequenceKeypoint.new(1, 0) });
    u8.ParticleEmitter1.Size = NumberSequence_new_ret;
    u8.ParticleEmitter2.Size = NumberSequence_new_ret;
    u8.CFrame = CFrame.new(Pos + Unit * 200, v7);
    u8.Parent = game.Workspace.Particles;
    local v9 = 0.75 * (0.7142857142857143 + (math.random(4) - 1) * 0.14285714285714285);
    u8.SoundFall.PlaybackSpeed = v9;
    u8.SoundFall:Play();
    local v10 = TweenService:Create(u8, TweenInfo.new(v3, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Transparency = 0,
        CFrame = CFrame.new(v7, v7 - Unit)
    });
    v10:Play();
    v10.Completed:Connect(function() -- Line: 118
        -- upvalues: u8 (copy)
        u8.ParticleEmitter1.Enabled = false;
        u8.ParticleEmitter2.Enabled = false;
        u8.Transparency = 1;
        u8.Mesh:Destroy();
        task.wait(6);
        u8:Destroy();
    end);
    task.wait(v3 * 0.75);

    if u8 and u8.Parent then
        u8.SoundBoom.PlaybackSpeed = (1 + 0.14285714285714285 * (v6 - 1)) * 0.9;
        u8.SoundBoom:Play();
    end;

    local LocalFX = require(game.ReplicatedStorage.LocalFX);
    LocalFX.ClientRun("OrbExplode", {
        Dur = 1,
        Pos = Pos,
        Radius = v4 * 1.25,
        Color = Color3.fromRGB(159, 145, 255)
    });

    if u1 == nil then
        local success, result = pcall(function() -- Line: 21
            return require(script.ShakeConfig);
        end);
        u1 = success and result and result or false;
    end;

    local v11 = u1;

    if v11 and v11.ENABLED then
        LocalFX.ClientRun("ScreenShake", v11.Shake(Pos, v4, p2.Shake));
    end;
end;