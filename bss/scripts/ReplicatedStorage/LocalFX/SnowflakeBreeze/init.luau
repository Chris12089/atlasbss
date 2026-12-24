-- Decompiled with Potassium's decompiler.

game:GetService("TweenService");
game:GetService("Debris");
require(game.ReplicatedStorage.SoundTools);

return function(p1) -- Line: 9, Name: run
    local Player = p1.Player;

    if not (Player and (Player.Character and Player.Character.PrimaryPart)) then
        return;
    end;

    local function getPos() -- Line: 20
        -- upvalues: Player (copy)
        if not (Player and Player.Character) then
            return nil;
        end;

        if Player.Character.PrimaryPart then
            return Player.Character.PrimaryPart.Position + Vector3.new(0, 8, 0);
        end;

        return nil;
    end;

    local u2 = script.SnowEmitter:Clone();
    local v3 = 4 * (1 - UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value / 21);
    local SnowParticles = u2.SnowParticles;
    SnowParticles.Rate = SnowParticles.Rate * v3;
    local FogParticles = u2.FogParticles;
    FogParticles.Rate = FogParticles.Rate * v3;
    u2.Parent = workspace.Particles;
    local v4;

    if Player and Player.Character and Player.Character.PrimaryPart then
        v4 = Player.Character.PrimaryPart.Position + Vector3.new(0, 8, 0);
    else
        v4 = nil;
    end;

    u2.CFrame = CFrame.new(v4);
    local RunService = game:GetService("RunService");
    local u5 = nil;
    u5 = RunService.RenderStepped:Connect(function(p6) -- Line: 54
        -- upvalues: u2 (copy), u5 (ref), Player (copy)
        if not u2.Parent then
            u5:Disconnect();

            return;
        end;

        local v7;

        if Player and Player.Character and Player.Character.PrimaryPart then
            v7 = Player.Character.PrimaryPart.Position + Vector3.new(0, 8, 0);
        else
            v7 = nil;
        end;

        if v7 then
            u2.CFrame = CFrame.new(v7);

            return;
        end;

        u2:Destroy();
        u5:Disconnect();
    end);
    task.spawn(function() -- Line: 74
        -- upvalues: u2 (copy)
        task.wait(1.5);

        if u2.Parent then
            u2.FogParticles.Enabled = false;
            u2.SnowParticles.Enabled = false;
        end;

        task.wait(2);
        u2:Destroy();
    end);
    local v8 = script.SoundSnowbells:Clone();
    v8.Parent = Player.Character.PrimaryPart;
    v8:Play();
    game:GetService("Debris"):AddItem(v8, v8.TimeLength + 0.01);
end;