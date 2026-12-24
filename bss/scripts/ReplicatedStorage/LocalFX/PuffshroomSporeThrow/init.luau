-- Decompiled with Potassium's decompiler.

game:GetService("TweenService");
game:GetService("Debris");
require(game.ReplicatedStorage.SoundTools);

return function(p1) -- Line: 9, Name: run
    local Start = p1.Start;
    local End = p1.End;
    local v2 = p1.Scale or 1;
    local Magnitude = (End - Start).Magnitude;
    local v3 = math.pow(Magnitude, 0.7) / 6 + 0.2;
    local u4 = script.SporeCloud:Clone();
    u4.Position = Start;
    u4.Parent = game.Workspace.Particles;
    u4.Sound.PlaybackSpeed = 0.5 + math.random() * 0.25;
    u4.Sound:Play();
    local Size = u4.Size;
    local u5 = 1 + (v2 - 1) * 0.2;
    u4.Size = Vector3.new(Size.X * u5, Size.Y * u5, Size.Z * u5);
    local u6 = 0;
    local u7 = 1 / v3;
    local u8 = 5 + Magnitude * 0.25;
    local CFrame_Angles = CFrame.Angles;
    local v9 = math.random() * 360;
    local u10 = CFrame_Angles(math.rad(v9), 0, 0);
    local u11 = nil;
    local u12 = nil;
    local u13 = 1;

    local function onRenderStepped(p14) -- Line: 52
        -- upvalues: u6 (ref), u13 (ref), u7 (copy), End (copy), u5 (ref), u11 (ref), u4 (copy), Start (copy), u12 (ref), u8 (copy), u10 (copy)
        u6 = u6 + p14;
        u13 = u13 + p14;

        if u13 >= 0.03333333333333333 then
            u13 = 0;
            local v15 = u6 * u7;

            if v15 >= 0.99 then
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

            local v16 = Start:Lerp(End, v15);
            local v17;

            if v15 < 0.5 then
                v17 = v15 * 2;
            else
                v17 = 1 - (v15 - 0.5) * 2;
            end;

            local math_pow_ret = math.pow(v17, 0.125);
            local v18;

            if u12 then
                v18 = math_pow_ret + u12;
            else
                u12 = math_pow_ret;
                u12 = -math_pow_ret;
                v18 = 0;
            end;

            local v19 = math.clamp(v18 * 2, 0, 1) * u8;
            local Vector3_new_ret = Vector3.new(v16.X, v16.Y + v19, v16.Z);
            u4.CFrame = (CFrame.new(Vector3_new_ret) * u10):ToWorldSpace(CFrame.Angles(0, math.rad(u6 * 360 * 0.5), (math.rad(u6 * 360 * 1))));
        end;
    end;

    u11 = game:GetService("RunService").RenderStepped:Connect(onRenderStepped);
end;