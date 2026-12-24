-- Decompiled with Potassium's decompiler.

local CFrame_Angles_ret = CFrame.Angles(0, -1.5707963267948966, 0);
local u1 = script["Wave Small"];
local u2 = script["Wave Large"];
local _ = script["Wave Huge"];

return function(p3) -- Line: 16, Name: run
    -- upvalues: u1 (copy), u2 (copy), CFrame_Angles_ret (copy)
    local v4 = p3.Power or 0;
    local u5;

    if p3.Huge then
        u5 = script["Wave Huge"]:Clone();
    else
        u5 = script["Wave Small"]:Clone();

        for i = 1, 3 do
            local v6 = "Wave" .. i;
            local v7 = u5[v6];
            v7.Size = u1:FindFirstChild(v6).Size:Lerp(u2:FindFirstChild(v6).Size, v4);
            v7.Position = u1:FindFirstChild(v6).Position:Lerp(u2:FindFirstChild(v6).Position, v4);
            local _ = i;
        end;
    end;

    local StartPos = p3.StartPos;
    local GoalPos = p3.GoalPos;
    local _ = p3.Y;
    local Vector3_new_ret = Vector3.new(StartPos.X, p3.Y, StartPos.Y);
    local Vector3_new_ret2 = Vector3.new(GoalPos.X, p3.Y, GoalPos.Y);
    local _ = (Vector3_new_ret - Vector3_new_ret2).Magnitude;
    local Dur = p3.Dur;
    local u8 = Dur - 0.75;

    local function setModelTrans(p9, p10) -- Line: 73
        -- upvalues: setModelTrans (copy)
        if p9:IsA("BasePart") then
            p9.Transparency = p10;
        end;

        for _, child in ipairs(p9:GetChildren()) do
            setModelTrans(child, p10);
        end;
    end;

    u5:SetPrimaryPartCFrame(CFrame.new(Vector3_new_ret, Vector3_new_ret2) * CFrame_Angles_ret);
    local u11 = u5:Clone();
    u5.Parent = workspace.Particles;
    local Wave1 = u5:FindFirstChild("Wave1");
    local v12 = Wave1 and Wave1:FindFirstChild("Sound");

    if v12 then
        v12:Play();
    end;

    local PrimaryPart = u5.PrimaryPart;
    local v13 = {};
    local v14 = {};
    local v15 = {};

    for i = 1, 3 do
        local v16 = u5:FindFirstChild("Wave" .. i);
        v13[v16] = v16.Size;
        v14[i] = v16;
        v15[v16] = v16.Position.Y - PrimaryPart.Position.Y;
        local _ = i;
    end;

    local u17 = false;

    local function updateWave(p18, p19) -- Line: 118
        -- upvalues: Dur (copy), u17 (ref), u5 (ref), u8 (copy), u11 (copy), Vector3_new_ret (ref), Vector3_new_ret2 (ref), CFrame_Angles_ret (ref)
        if Dur < p19 then
            if not u17 then
                u17 = true;
                u5.Wave1.WaterParticle.Enabled = false;
                u5.Wave3.WaterParticle.Enabled = false;
                u5.Wave1.Transparency = 1;
                u5.Wave2.Transparency = 1;
                u5.Wave3.Transparency = 1;
            end;

            return;
        end;

        if u8 < p19 then
            local v20 = (p19 - u8) * 1.3333333333333333;
            local v21 = 0.25 + 0.75 * (v20 * v20);
            u5.Wave1.Transparency = v21;
            u5.Wave2.Transparency = v21;
            u5.Wave3.Transparency = v21;
        end;

        local math_abs_ret = math.abs((p18 - 0.5) * 2);
        local v22 = 1 - math_abs_ret * math_abs_ret;
        local v23 = u11:Clone();

        for i = 1, 3 do
            local v24 = v23:FindFirstChild("Wave" .. i);
            local Size = v24.Size;
            local v25 = (math.cos((p19 - i * 0.2) * 14) + 1) * 0.5;
            local v26 = Size.Y * v22;
            local v27 = v26 * 0.5 + v26 * 0.5 * v25;
            v24.Position = Vector3.new(v24.Position.X, v24.Position.Y - Size.Y * 0.5 + v27 * 0.5, v24.Position.Z);
            v24.Size = Vector3.new(Size.X, v27, Size.Z);
            local _ = i;
        end;

        local v28 = Vector3_new_ret:Lerp(Vector3_new_ret2, p18);
        local v29 = v23.PrimaryPart.Size.Y * 0.5;
        local Vector3_new_ret3 = Vector3.new(v28.X, v28.Y + v29, v28.Z);
        local Vector3_new_ret4 = Vector3.new(Vector3_new_ret2.X, Vector3_new_ret2.Y + v29, Vector3_new_ret2.Z);
        v23:SetPrimaryPartCFrame(CFrame.new(Vector3_new_ret3, Vector3_new_ret4) * CFrame_Angles_ret);

        for i = 1, 3 do
            local v30 = v23:FindFirstChild("Wave" .. i);
            local v31 = u5:FindFirstChild("Wave" .. i);
            local v32;

            if v31 and v30 then
                v31.Size = v30.Size;
                v31.CFrame = v30.CFrame;
                v32 = i;
            else
                v32 = i;
            end;
        end;

        v23:Destroy();
    end;

    local u33 = 0;
    local u34 = 1 / Dur;
    local u35 = nil;

    local function onRenderStepped(p36) -- Line: 271
        -- upvalues: u33 (ref), u34 (copy), updateWave (copy), Dur (copy), u35 (ref), u5 (ref)
        u33 = u33 + p36;
        updateWave(u33 * u34, u33);

        if u33 >= Dur + 1 then
            u35:Disconnect();
            u5:Destroy();
        end;
    end;

    u35 = game:GetService("RunService").RenderStepped:Connect(onRenderStepped);
end;