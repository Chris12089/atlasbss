-- Decompiled with Potassium's decompiler.

local JellyBeanTypes = require(game.ReplicatedStorage.JellyBeanTypes);

return function(p1) -- Line: 23, Name: run
    -- upvalues: JellyBeanTypes (copy)
    local Start = p1.Start;
    local End = p1.End;
    local Magnitude = (End - Start).Magnitude;
    local v2 = math.pow(Magnitude, 0.7) / 20 + 0.2;
    local u3 = script["Jelly Bean"]:Clone();
    u3.Position = Start;
    u3.Parent = game.Workspace.Particles;
    local Type = JellyBeanTypes.GetType(p1.Type);
    u3.Color = Type.Color;
    u3.Sound.SoundId = Type.Sound;
    u3.Sound:Play();

    if Type.Glow then
        u3.Sparkles.Enabled = true;
    end;

    local u4 = 0;
    local u5 = 1 / v2;
    local u6 = Magnitude * 0.5;
    local CFrame_Angles = CFrame.Angles;
    local v7 = math.random() * 360;
    local u8 = CFrame_Angles(math.rad(v7), 0, 0);
    local u9 = nil;
    local u10 = nil;

    local function onRenderStepped(p11) -- Line: 65
        -- upvalues: u4 (ref), u5 (copy), u9 (ref), Type (copy), u3 (copy), Start (copy), End (copy), u10 (ref), u6 (copy), u8 (copy)
        u4 = u4 + p11;
        local v12 = u4 * u5;

        if v12 >= 0.95 then
            u9:Disconnect();

            if Type.Glow then
                u3.Transparency = 1;
                u3.Sparkles.Enabled = false;
                task.wait(1.2);
            end;

            u3:Destroy();

            return;
        end;

        local v13 = Start:Lerp(End, v12);
        local v14;

        if v12 < 0.5 then
            v14 = v12 * 2;
        else
            v14 = 1 - (v12 - 0.5) * 2;
        end;

        local math_pow_ret = math.pow(v14, 0.125);
        local v15;

        if u10 then
            v15 = math_pow_ret + u10;
        else
            u10 = math_pow_ret;
            u10 = -math_pow_ret;
            v15 = 0;
        end;

        local v16 = math.clamp(v15 * 2, 0, 1) * u6;
        local Vector3_new_ret = Vector3.new(v13.X, v13.Y + v16, v13.Z);
        u3.CFrame = (CFrame.new(Vector3_new_ret) * u8):ToWorldSpace(CFrame.Angles(0, math.rad(u4 * 360), (math.rad(u4 * 360 * 2))));
    end;

    u9 = game:GetService("RunService").RenderStepped:Connect(onRenderStepped);
end;