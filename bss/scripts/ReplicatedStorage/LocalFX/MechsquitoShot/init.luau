-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
game:GetService("Debris");
require(game.ReplicatedStorage.SoundTools);
local Unit = (Vector3.new(1, 2, 1)).Unit;
Color3.fromRGB(50, 255, 50);

return function(p1) -- Line: 15, Name: run
    -- upvalues: TweenService (copy), Unit (copy)
    local MechsquitoID = p1.MechsquitoID;
    local Pos = p1.Pos;
    local math_max_ret = math.max(0, p1.HitTime - workspace.ServerTime.Value);
    local Entity = require(game.ReplicatedStorage.LocalFlyingEntity).GetEntity(MechsquitoID);

    if not Entity then
        return;
    end;

    if not Entity.Pos then
        return;
    end;

    local Pos2 = Entity.Pos;
    local u2 = script.Star:Clone();
    u2.CFrame = CFrame.new(Pos2, Pos);
    u2.Parent = game.Workspace.Particles;
    u2.Sound.PlaybackSpeed = 1.1 + math.random() * 0.25;
    u2.Sound:Play();
    local v3 = TweenService:Create(u2, TweenInfo.new(math_max_ret, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Transparency = 0,
        CFrame = CFrame.new(Pos, Pos - Unit)
    });
    v3:Play();
    v3.Completed:Connect(function() -- Line: 53
        -- upvalues: u2 (copy)
        u2.Sparks.Enabled = false;
        u2.Sparks2.Enabled = false;
        u2.Transparency = 1;
        task.wait(1.5);
        u2:Destroy();
    end);
    task.wait(math_max_ret);
    require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
        Radius = 10,
        Dur = 0.5,
        Pos = Pos,
        Color = Color3.fromRGB(255, 0, 0)
    });
end;