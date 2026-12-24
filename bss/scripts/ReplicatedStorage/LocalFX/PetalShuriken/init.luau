-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 4, Name: run
    local u2 = script.PetalShuriken:Clone();
    u2.Parent = game.Workspace.Particles;

    if p1.SoundSpeed then
        u2.Gem.Sound.PlaybackSpeed = p1.SoundSpeed;
    end;

    u2.Gem.Sound.PlaybackSpeed = 0.9 + 0.2 * math.random();
    u2.Gem.Sound:Play();
    local PosStart = p1.PosStart;
    local PosEnd = p1.PosEnd;
    local Vector3_new_ret = Vector3.new(PosEnd.X, PosStart.Y, PosEnd.Z);
    local Magnitude = (PosStart - Vector3_new_ret).Magnitude;
    local v3 = Magnitude / (p1.Speed or 90);
    local u4 = 12 * Magnitude;

    local function setModelTrans(p5, p6) -- Line: 38
        -- upvalues: setModelTrans (copy)
        if p5:IsA("BasePart") then
            p5.Transparency = p6;
        end;

        for _, child in ipairs(p5:GetChildren()) do
            setModelTrans(child, p6);
        end;
    end;

    local function updatePS(p7) -- Line: 53
        -- upvalues: PosStart (copy), Vector3_new_ret (ref), u4 (copy), u2 (copy), setModelTrans (copy)
        local v8 = PosStart:Lerp(Vector3_new_ret, p7);
        u2:SetPrimaryPartCFrame((CFrame.new(v8):ToWorldSpace((CFrame.Angles(0, math.rad(u4 * p7), 0)))));
        setModelTrans(u2, p7 * p7 * 0.8);
    end;

    local u9 = 0;
    local u10 = 1 / v3;

    local function onRenderStepped(p11) -- Line: 77
        -- upvalues: u9 (ref), u10 (copy), updatePS (copy)
        u9 = u9 + p11;
        updatePS(u9 * u10);
    end;

    local v12 = game:GetService("RunService").RenderStepped:Connect(onRenderStepped);
    task.wait(v3);
    v12:Disconnect();
    u2.Gem.ParticleEmitter.Enabled = false;
    setModelTrans(u2, 1);
    task.wait(1);
    u2:Destroy();
end;