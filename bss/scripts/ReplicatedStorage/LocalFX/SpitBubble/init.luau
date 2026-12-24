-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local RunService = game:GetService("RunService");

local function land(p1, p2) -- Line: 51
    -- upvalues: Debris (copy)
    require(script.Parent).ClientRun("OrbExplode", {
        Radius = 12,
        Dur = 0.5,
        Pos = p2,
        Color = p1.Color
    });
    p1.Transparency = 1;
    p1.CFrame = CFrame.new(p2);
    local ParticleEmitter = p1:FindFirstChild("ParticleEmitter");

    if ParticleEmitter then
        ParticleEmitter.Enabled = false;
        ParticleEmitter.SpreadAngle = Vector2.new(60, 60);
        ParticleEmitter:Emit(8);
    end;

    Debris:AddItem(p1, 1);
end;

return function(p3) -- Line: 84, Name: run
    -- upvalues: land (copy), TweenService (copy), RunService (copy)
    local Start = p3.Start;
    local End = p3.End;
    local Dur = p3.Dur;

    if not (Start and (End and Dur)) then
        return;
    end;

    local u4 = script.Bubble:Clone();
    u4.Size = Vector3.new(0.5, 0.5, 0.5);
    u4.CFrame = CFrame.new(Start);
    u4.Parent = game.Workspace.Particles;

    if Dur <= 0 then
        land(u4, End);

        return;
    end;

    local u5 = TweenService:Create(u4, TweenInfo.new(math.min(1, Dur), Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
        Size = Vector3.new(2.5, 2.5, 2.5)
    });
    u5:Play();
    local u6 = 0;
    local u7 = 1 / Dur;
    local u8 = nil;
    u8 = RunService.RenderStepped:Connect(function(p9) -- Line: 118, Name: onRenderStepped
        -- upvalues: u6 (ref), u7 (copy), u4 (copy), u8 (ref), u5 (copy), land (ref), End (copy), Start (copy)
        u6 = u6 + p9;
        local v10 = u6 * u7;

        if v10 < 1 and u4.Parent then
            u4.CFrame = CFrame.new(Start:Lerp(End, v10));

            return;
        end;

        u8:Disconnect();
        u5:Cancel();

        if u4.Parent then
            land(u4, End);
        end;
    end);
end;