-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
game:GetService("Debris");
require(game.ReplicatedStorage.SoundTools);

return function(p1) -- Line: 10, Name: run
    -- upvalues: TweenService (copy)
    local Pos1 = p1.Pos1;
    local Pos2 = p1.Pos2;
    local _ = p1.Dur or 2.5;
    local u2 = script["Star Shower Guide"]:Clone();
    u2.Transparency = 1;
    u2.Position = Pos1;
    u2.Size = Vector3.new(1.54, 1.54, 0.4766);
    u2.Parent = game.Workspace.Particles;
    local u3 = TweenService:Create(u2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = Vector3.new(6.16, 6.16, 1.9064),
        Transparency = 0.1,
        Position = Pos1 + Vector3.new(0, 10, 0)
    });
    u3.Completed:Connect(function() -- Line: 38
        -- upvalues: TweenService (ref), u2 (copy), Pos2 (copy), u3 (copy)
        task.wait(0.1);
        local v4 = TweenService:Create(u2, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Size = Vector3.new(23.099998, 23.099998, 7.1489997),
            Transparency = 0.25,
            Position = Pos2 + Vector3.new(0, 1, 0)
        });
        v4.Completed:Connect(function() -- Line: 51
            -- upvalues: u2 (ref), TweenService (ref)
            task.wait(0.2);
            u2.PointLight:Destroy();
            u2.Sparkles.Enabled = false;
            u2.Transparency = 0.5;
            TweenService:Create(u2, TweenInfo.new(4, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                Orientation = Vector3.new(-90, 1440, 0),
                Transparency = 1,
                Size = Vector3.new(0, 0, 0)
            }):Play();
            task.wait(5);
            u2:Destroy();
        end);
        v4:Play();
        u3:Destroy();
    end);
    u3:Play();
end;