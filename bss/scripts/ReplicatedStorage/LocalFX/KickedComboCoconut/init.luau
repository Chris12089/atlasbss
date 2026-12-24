-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
game:GetService("Debris");
require(game.ReplicatedStorage.SoundTools);

return function(p1) -- Line: 13, Name: run
    -- upvalues: TweenService (copy)
    local v2 = p1.Rad or 10;
    local Pos1 = p1.Pos1;
    local u3 = script.ComboCoconut:Clone();
    local v4 = (v2 + v2) * 0.8;
    u3.Size = Vector3.new(v4, v4, v4);
    local CFrame_new = CFrame.new;
    local v5 = 1 - 2 * math.random();
    local v6 = 1 - 2 * math.random();
    local v7 = 1 - 2 * math.random();
    u3.CFrame = CFrame_new(Pos1, Pos1 + Vector3.new(v5, v6, v7));
    u3.Parent = game.Workspace.Particles;
    local v8 = u3.CFrame + Vector3.new(0, 125 + p1.Points, 0);
    local v9 = TweenService:Create(u3, TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Transparency = 0,
        CFrame = v8
    });
    v9:Play();
    v9.Completed:Connect(function() -- Line: 36
        -- upvalues: u3 (copy)
        u3.Transparency = 1;

        for _, child in ipairs(u3:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                child.Enabled = false;
            end;
        end;

        task.wait(2);
        u3:Destroy();
    end);
end;