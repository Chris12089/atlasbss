-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
game:GetService("Debris");
local SoundTools = require(game.ReplicatedStorage.SoundTools);

return function(u1) -- Line: 14, Name: run
    -- upvalues: TweenService (copy), SoundTools (copy)
    local Pos = u1.Pos;

    if not Pos then
        return;
    end;

    local v2 = u1.Dur or 2.6;
    local _ = u1.Combo;
    local v3 = 0.6;
    local v4;

    if v2 < v3 then
        v3 = v2;
        v4 = 0;
    else
        v4 = v2 - v3;
    end;

    local v5 = u1.Radius or 10;
    local v6 = Pos + Vector3.new(0, 6 * v5, 0);
    local v7 = Pos - Vector3.new(0, 1 * v5, 0);
    local v8 = true;
    local LocalPlayer = game:GetService("Players").LocalPlayer;
    local v9;

    if u1.Target then
        v9 = LocalPlayer == u1.Target;
    else
        v9 = u1.Friendly and true or v8;
    end;

    local v10, u11;

    if u1.Combo then
        v10 = u1.Combo % 4 + 1;
        script.ComboSounds:FindFirstChild("cococombo" .. tostring(v10));
        local v12 = math.floor(u1.Combo / 4) / 12.5;
        u11 = math.clamp(v12, 0, 1) * 1 + 1;
    else
        v10 = nil;
        u11 = nil;
    end;

    local v13;

    if v9 then
        local v14 = nil;
        local v15;

        if u1.Friendly then
            v15 = v5 * 0.9;

            if u1.Combo then
                v14 = Color3.fromRGB(135, 255, 99);
            else
                v14 = Color3.fromRGB(50, 255, 50);
            end;
        else
            v15 = v5 * 1.1;
        end;

        local ParticleTools = require(game.ReplicatedStorage.ParticleTools);
        local v16 = v4 + v3 * 0.8;
        v13 = ParticleTools.MakeWarningDisk(Pos, v15, v16, v14);

        if u1.ComboOwner then
            require(game.ReplicatedStorage.MusicPlayer).AddSoundDampener(v13, 500, 1.25);
            local u17 = Pos + Vector3.new(0, 0.5, 0);
            local SoundTools2 = require(game.ReplicatedStorage.SoundTools);
            local v18 = u1.Combo == 0;

            if v18 then
                SoundTools2.Play(script.ComboSounds.cococombo_intro:Clone(), u17, nil, true);
            end;

            local v19;

            if v18 and u1.ComboOwner == LocalPlayer then
                v19 = Color3.fromRGB(2, 78, 255);
            else
                v19 = Color3.fromRGB(11, 61, 0);
            end;

            ParticleTools.MakeWarningDisk(u17, v5 * 0.45, v16, v19);
            local LocalFX = require(game.ReplicatedStorage.LocalFX);
            LocalFX.ClientRun("SpotlightBeam", {
                Height = 14,
                Dur = 0.24,
                Pos = Pos,
                Radius = v15,
                Color = Color3.fromRGB(23, 46, 255)
            });
            LocalFX.ClientRun("SpotlightBeam", {
                Height = 16,
                Delay = 0.12,
                Dur = 0.2,
                Pos = Pos,
                Radius = v15 * 0.8,
                Color = Color3.fromRGB(255, 58, 61)
            });

            if u1.Combo > 0 then
                task.spawn(function() -- Line: 145
                    -- upvalues: u1 (copy), u11 (ref), SoundTools2 (copy), u17 (copy)
                    task.wait();
                    local v20 = u1.Combo - 1;
                    local v21 = math.floor(v20 / 4) / 12.5;
                    local math_clamp_ret = math.clamp(v21, 0, 1);
                    task.wait(0.25 / u11);
                    local v22 = "cococombo_bass" .. tostring(v20 % 4 + 1);
                    local v23 = script.ComboSounds:FindFirstChild(v22):Clone();
                    v23.PlaybackSpeed = math_clamp_ret * 1 + 1;
                    SoundTools2.Play(v23, u17, nil, true);
                end);
            end;
        end;
    else
        v13 = nil;
    end;

    if u1.Combo and v13 then
        local v24 = script.ComboPart.GuiAttach:Clone();
        v24.Parent = v13;
        local TextLabel = v24.Gui.TextLabel;
        TextLabel.Text = "🥥x" .. tostring(u1.Points);
        local math_clamp_ret = math.clamp(u1.Points / 100, 0, 1);
        local math_pow_ret = math.pow(math_clamp_ret, 0.75);
        TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(0, 255, 30), math_pow_ret);
        local v25 = math_pow_ret * 5 + 7;
        v24.Gui.Size = UDim2.new(v25, 0, v25 * 0.5, 0);
        TextLabel:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.75);
    end;

    task.wait(v4);
    local u26;

    if u1.Combo then
        u26 = script.ComboCoconut:Clone();
        local v27 = 1 - UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value / 21;
        local v28 = math.pow(v27, 2) * 40 + 15;

        for _, child in ipairs(u26:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                child.Rate = v28;
            end;
        end;

        local v29 = script.ComboSounds:FindFirstChild("cococombo" .. tostring(v10));
        u26.SongSound.PlaybackSpeed = u11;
        u26.SongSound.SoundId = v29.SoundId;
        u26.SongSound:Play();
    else
        u26 = script.Coconut:Clone();
    end;

    local v30 = (v5 + v5) * 0.8;
    u26.Size = Vector3.new(v30, v30, v30);
    local CFrame_new = CFrame.new;
    local v31 = 1 - 2 * math.random();
    local v32 = 1 - 2 * math.random();
    local v33 = 1 - 2 * math.random();
    u26.CFrame = CFrame_new(v6, v6 + Vector3.new(v31, v32, v33));
    u26.Parent = game.Workspace.Particles;
    local v34 = TweenService:Create(u26, TweenInfo.new(v3, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Transparency = 0,
        CFrame = CFrame.new(v7)
    });
    v34:Play();
    v34.Completed:Connect(function() -- Line: 244
        -- upvalues: u1 (copy), u26 (ref)
        if u1.Combo then
            u26.Transparency = 1;

            for _, child in ipairs(u26:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Enabled = false;
                end;
            end;

            task.wait(2);
        end;

        u26:Destroy();
    end);
    task.wait(v3 * 0.8);
    local Sound = Instance.new("Sound");
    Sound.SoundId = "rbxassetid://3576239937";
    Sound.PlaybackSpeed = 0.7 + math.random() * 0.5;
    Sound.Volume = 0.7;
    SoundTools.Play(Sound, Pos);
    require(game.ReplicatedStorage.ParticleTools):MakeShockwave(Pos, v5 * 4, 16, 0.4, nil);
end;