-- Decompiled with Potassium's decompiler.

game:GetService("TweenService");
game:GetService("Debris");
require(game.ReplicatedStorage.SoundTools);

return function(p1) -- Line: 7, Name: run
    local Start = p1.Start;
    local End = p1.End;
    local v2 = p1.Scale or 1;
    local Magnitude = (End - Start).Magnitude;
    local v3 = math.pow(Magnitude, 0.7) / 10 + 0.2;
    local u4 = script.Snowball:Clone();
    u4.Position = Start;
    u4.Parent = game.Workspace.Particles;
    local Size = u4.Size;
    local u5 = 1 + (v2 - 1) * 0.2;
    u4.Size = Vector3.new(Size.X * u5, Size.Y * u5, Size.Z * u5);
    local u6 = 0;
    local u7 = 1 / v3;
    local u8 = Magnitude * 0.5;
    local CFrame_Angles = CFrame.Angles;
    local v9 = math.random() * 360;
    local u10 = CFrame_Angles(math.rad(v9), 0, 0);
    local u11 = nil;
    local u12 = nil;

    local function onRenderStepped(p13) -- Line: 43
        -- upvalues: u6 (ref), u7 (copy), End (copy), u5 (ref), u11 (ref), u4 (copy), Start (copy), u12 (ref), u8 (copy), u10 (copy)
        u6 = u6 + p13;
        local v14 = u6 * u7;

        if v14 >= 0.95 then
            require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
                Dur = 1,
                Pos = End,
                Radius = 16 * u5,
                Color = Color3.fromRGB(156, 157, 157)
            });
            u11:Disconnect();
            u4:Destroy();

            return;
        end;

        local v15 = Start:Lerp(End, v14);
        local v16;

        if v14 < 0.5 then
            v16 = v14 * 2;
        else
            v16 = 1 - (v14 - 0.5) * 2;
        end;

        local math_pow_ret = math.pow(v16, 0.125);
        local v17;

        if u12 then
            v17 = math_pow_ret + u12;
        else
            u12 = math_pow_ret;
            u12 = -math_pow_ret;
            v17 = 0;
        end;

        local v18 = math.clamp(v17 * 2, 0, 1) * u8;
        local Vector3_new_ret = Vector3.new(v15.X, v15.Y + v18, v15.Z);
        u4.CFrame = (CFrame.new(Vector3_new_ret) * u10):ToWorldSpace(CFrame.Angles(0, math.rad(u6 * 360), (math.rad(u6 * 360 * 2))));
    end;

    u11 = game:GetService("RunService").RenderStepped:Connect(onRenderStepped);
end;