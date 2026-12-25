-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local Events = require(game.ReplicatedStorage.Events);
local u1 = nil;
local u2 = nil;
pcall(function() -- Line: 79
    -- upvalues: u1 (ref)
    u1 = require(game.ReplicatedStorage.Gui.RadialTimer);
end);
pcall(function() -- Line: 80
    -- upvalues: u2 (ref)
    u2 = require(game.ReplicatedStorage.NumberCommas);
end);
local Color3_fromRGB_ret = Color3.fromRGB(0, 0, 0);
local Color3_fromRGB_ret2 = Color3.fromRGB(31, 231, 68);
local u3 = {
    Transparency = 0.25,
    FillColor = Color3.fromRGB(240, 188, 105),
    BackgroundColor = Color3.fromRGB(85, 37, 28)
};
local u4 = {
    Hover = 4,
    SizeStart = 9,
    SizeEnd = 20,
    Transparency = 0.5,
    RoseFill = 0.6,
    SpinSeconds = 9,
    BobStuds = 0.5,
    BobSeconds = 4,
    Sparkles = 12,
    BarDistance = 220,
    PulseSeconds = 0.8,
    PulseHeight = 6,
    PulseOpacity = 0.7,
    PulseRadius = 80
};
local u5 = {
    Glow = 0.6,
    Travel = 0.35,
    GlowStrength = 0.6,
    GlowSwell = 0.1,
    GlowLight = 3,
    GlowLightRange = 50,
    ShotWidth = 2.2,
    ShotWidthAtRose = 1.2,
    ShotStrength = 0.5,
    ShotCoreWidth = 0.6,
    ShotCoreStrength = 0.75,
    ShotGlow = 0.7,
    ShotFade = 0.25
};
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 70, 110);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 80, 120);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 150, 180);
local LocalPlayer = Players.LocalPlayer;
local u6 = nil;

local function effectsFolder() -- Line: 167
    return workspace:FindFirstChild("Particles") or workspace;
end;

local function eventFolder() -- Line: 171
    local Happenings = workspace:FindFirstChild("Happenings");

    if Happenings then
        Happenings = Happenings:FindFirstChild("BrambleAnomaly");
    end;

    return Happenings;
end;

local function commas(p7) -- Line: 176
    -- upvalues: u2 (ref)
    if u2 then
        local success, result = pcall(u2, p7);

        if success and type(result) == "string" then
            return result;
        end;
    end;

    return tostring(p7);
end;

local function unseen(p8) -- Line: 184
    p8.Anchored = true;
    p8.CanCollide = false;
    p8.CanTouch = false;
    p8.CanQuery = false;
    p8.CastShadow = false;
end;

local function makeBubble() -- Line: 202
    -- upvalues: u6 (ref)
    local u9 = nil;
    pcall(function() -- Line: 204
        -- upvalues: u9 (ref)
        u9 = game.ReplicatedStorage.LocalFX.Bubble.Bubble:Clone();
    end);

    if not u9 then
        u9 = Instance.new("Part");
        u9.Shape = Enum.PartType.Ball;
        u9.Color = Color3.new(0, 1, 1);
        u9.Reflectance = 0.8;
    end;

    u9.Name = "RosebudBubble";
    local v10 = u9;
    v10.Anchored = true;
    v10.CanCollide = false;
    v10.CanTouch = false;
    v10.CanQuery = false;
    v10.CastShadow = false;

    if u6.BubbleColor then
        u9.Color = u6.BubbleColor;
    end;

    if u6.BubbleReflectance then
        u9.Reflectance = u6.BubbleReflectance;
    end;

    u9.Transparency = u6.Set.Transparency;
    u9.Size = Vector3.new(0.5, 0.5, 0.5);
    u9.CFrame = CFrame.new(u6.Centre + Vector3.new(0, u6.Set.Hover + u6.Set.SizeStart * 0.5, 0));

    return u9;
end;

local function uprightFor(p11) -- Line: 228
    local Unit = p11.Unit;
    local v12 = math.abs(Unit.Y) > 0.99 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
    local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), Unit, v12);

    return CFrame.Angles(1.5707963267948966, 0, 0) * CFrame_lookAt_ret:Inverse();
end;

local function tryMakeRose(p13) -- Line: 238
    -- upvalues: u6 (ref), uprightFor (copy)
    local Happenings = workspace:FindFirstChild("Happenings");

    if Happenings then
        Happenings = Happenings:FindFirstChild("BrambleAnomaly");
    end;

    if Happenings then
        Happenings = Happenings:FindFirstChild("RoseFX");
    end;

    local v14;

    if Happenings then
        v14 = Happenings:FindFirstChild("Rose");
    else
        v14 = Happenings;
    end;

    local v15;

    if v14 and v14:IsA("BasePart") then
        v15 = v14:Clone();

        for _, child in ipairs(v15:GetChildren()) do
            child:Destroy();
        end;

        local Attribute = v14:GetAttribute("ShownTransparency");
        v15.Transparency = type(Attribute) ~= "number" and 0 or Attribute;
        local Attribute2 = v14:GetAttribute("HeadAxis");
        local v16;

        if typeof(Attribute2) == "Vector3" then
            v16 = uprightFor(Attribute2);
        else
            v16 = CFrame.new();
        end;

        u6.RoseUp = v16;
    else
        if p13 - u6.Born < 3 then
            return;
        end;

        v15 = Instance.new("Part");
        v15.Shape = Enum.PartType.Ball;
        v15.Material = Enum.Material.SmoothPlastic;
        v15.Color = Color3.fromRGB(200, 30, 50);
        v15.Size = Vector3.new(1, 1, 1);
        u6.RoseUp = CFrame.new();
    end;

    v15.Name = "Rosebud";
    v15.Anchored = true;
    v15.CanCollide = false;
    v15.CanTouch = false;
    v15.CanQuery = false;
    v15.CastShadow = false;
    u6.RoseSize = v15.Size;
    u6.RoseLength = math.max(0.01, v15.Size.X, v15.Size.Y, v15.Size.Z);

    if Happenings then
        Happenings = Happenings:FindFirstChild("Sparkles");
    end;

    if Happenings and Happenings:IsA("ParticleEmitter") then
        local v17 = Happenings:Clone();
        v17.Rate = u6.Set.Sparkles;
        v17.Enabled = true;
        v17.Parent = v15;
    end;

    v15.Parent = workspace:FindFirstChild("Particles") or workspace;
    u6.Rose = v15;
end;

local function makeLabel() -- Line: 291
    -- upvalues: u6 (ref), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u1 (ref), u3 (copy)
    local Part = Instance.new("Part");
    Part.Name = "RosebudLabel";
    Part.Size = Vector3.new(1, 1, 1);
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.CFrame = CFrame.new(u6.Centre + Vector3.new(0, u6.Set.Hover + u6.Set.SizeStart + 2.5, 0));
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "RosebudGui";
    BillboardGui.Size = UDim2.new(9, 0, 3, 0);
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.LightInfluence = 0;
    BillboardGui.MaxDistance = 400;
    BillboardGui.Adornee = Part;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "NameLabel";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Position = UDim2.new(0.3, 0, 0.05, 0);
    TextLabel.Size = UDim2.new(0.7, 0, 0.35, 0);
    TextLabel.Font = Enum.Font.Highway;
    TextLabel.Text = u6.Name .. " (Lvl 1)";
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    TextLabel.TextStrokeTransparency = 0.4;
    TextLabel.TextScaled = true;
    TextLabel.Parent = BillboardGui;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = 32;
    UITextSizeConstraint.Parent = TextLabel;
    local Frame = Instance.new("Frame");
    Frame.Name = "BarBackground";
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.BackgroundTransparency = 0.5;
    Frame.Position = UDim2.new(0.3, 0, 0.45, 0);
    Frame.Size = UDim2.new(0.7, 0, 0.5, 0);
    Frame.BorderSizePixel = 0;
    Frame.Parent = BillboardGui;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.5, 0);
    UICorner.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Fill";
    Frame2.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame2.Size = UDim2.new(0, 0, 1, 0);
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 1;
    Frame2.Parent = Frame;
    UICorner:Clone().Parent = Frame2;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "StatsLabel";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.Size = UDim2.new(1, 0, 1, 0);
    TextLabel2.Font = Enum.Font.Highway;
    TextLabel2.Text = "...";
    TextLabel2.TextColor3 = Color3.new(1, 1, 1);
    TextLabel2.TextStrokeTransparency = 0.5;
    TextLabel2.TextScaled = true;
    TextLabel2.ZIndex = 2;
    TextLabel2.Parent = Frame;
    local UITextSizeConstraint2 = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint2.MaxTextSize = 24;
    UITextSizeConstraint2.Parent = TextLabel2;
    local v18;

    if u1 then
        v18 = u1.new(BillboardGui, UDim2.new(0.02, 0, 0.14, 0), UDim2.new(0.72, 0, 0.72, 0), u3);
    else
        v18 = nil;
    end;

    BillboardGui.Parent = Part;
    Part.Parent = workspace:FindFirstChild("Particles") or workspace;

    return {
        Level = nil,
        Shown = nil,
        Anchor = Part,
        Gui = BillboardGui,
        Timer = v18,
        NameLabel = TextLabel,
        Fill = Frame2,
        Stats = TextLabel2
    };
end;

local function drawMeter() -- Line: 387
    -- upvalues: u6 (ref), u2 (ref)
    local Label = u6.Label;
    local Happenings = workspace:FindFirstChild("Happenings");

    if Happenings then
        Happenings = Happenings:FindFirstChild("BrambleAnomaly");
    end;

    if not (Label and Happenings) then
        return false;
    end;

    local Attribute = Happenings:GetAttribute("RosebudLevel");
    local Attribute2 = Happenings:GetAttribute("Score");
    local Attribute3 = Happenings:GetAttribute("ScoreNeed");
    local Attribute4 = Happenings:GetAttribute("StreakMult");
    local v19 = type(Attribute) ~= "number" and 1 or Attribute;
    local v20 = type(Attribute2) ~= "number" and 0 or Attribute2;
    local v21 = (type(Attribute3) ~= "number" or Attribute3 <= 0) and 1 or Attribute3;
    local v22 = type(Attribute4) ~= "number" and 1 or Attribute4;
    local v23;

    if Label.Level == nil then
        v23 = false;
    else
        v23 = Label.Level < v19;
    end;

    if v19 ~= Label.Level then
        Label.Level = v19;
        Label.NameLabel.Text = u6.Name .. " (Lvl " .. tostring(v19) .. ")";
    end;

    local math_clamp_ret = math.clamp(v20, 0, v21);
    local math_floor_ret = math.floor(math_clamp_ret);
    local v24;

    if u2 then
        local v25;
        v25, v24 = pcall(u2, math_floor_ret);

        if not v25 or type(v24) ~= "string" then
            v24 = tostring(math_floor_ret);
        end;
    else
        v24 = tostring(math_floor_ret);
    end;

    local v26;

    if u2 then
        local v27;
        v27, v26 = pcall(u2, v21);

        if not v27 or type(v26) ~= "string" then
            v26 = tostring(v21);
        end;
    else
        v26 = tostring(v21);
    end;

    local v28 = v24 .. " / " .. v26;

    if v22 > 1.005 then
        v28 = v28 .. "   x" .. string.format("%.1f", v22):gsub("%.0$", "");
    end;

    if v28 ~= Label.Shown then
        Label.Shown = v28;
        Label.Stats.Text = v28;
        Label.Fill.Size = UDim2.new(math.clamp(math_clamp_ret / v21, 0, 1), 0, 1, 0);
    end;

    return v23;
end;

local function levelUpPulse(p29, p30) -- Line: 440
    -- upvalues: RunService (copy), TweenService (copy)
    local Set = p29.Set;
    local PulseSeconds = Set.PulseSeconds;

    if PulseSeconds <= 0 or Set.PulseRadius <= 0 then
        return;
    end;

    local math_max_ret = math.max(0.2, Set.PulseHeight);
    local math_clamp_ret = math.clamp(Set.PulseOpacity, 0, 1);
    local math_max_ret2 = math.max(1, p30);
    local math_max_ret3 = math.max(math_max_ret2, Set.PulseRadius * 2);
    local u31;

    if p29.Bubble then
        u31 = p29.Bubble.Color;
    else
        u31 = Color3.fromRGB(255, 105, 180);
    end;

    local u32 = CFrame.new(p29.Centre + Vector3.new(0, math_max_ret * 0.5, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);

    local function cylinder(p33) -- Line: 454
        -- upvalues: u31 (copy), math_clamp_ret (copy), math_max_ret (copy), math_max_ret2 (copy), u32 (copy)
        local Part = Instance.new("Part");
        Part.Name = "RosebudLevelUpPulse";
        Part.Shape = Enum.PartType.Cylinder;
        Part.Material = p33;
        Part.Color = u31;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanTouch = false;
        Part.CanQuery = false;
        Part.CastShadow = false;
        Part.Transparency = 1 - math_clamp_ret;
        Part.Size = Vector3.new(math_max_ret, math_max_ret2, math_max_ret2);
        Part.CFrame = u32;
        Part.Parent = workspace:FindFirstChild("Particles") or workspace;

        return Part;
    end;

    local u34 = cylinder(Enum.Material.Neon);
    local u35 = cylinder(Enum.Material.ForceField);
    local os_clock_ret = os.clock();
    local u36 = nil;
    u36 = RunService.RenderStepped:Connect(function() -- Line: 475
        -- upvalues: os_clock_ret (copy), PulseSeconds (copy), u36 (ref), u34 (copy), u35 (copy), TweenService (ref), math_max_ret2 (copy), math_max_ret3 (copy), math_max_ret (copy), math_clamp_ret (copy)
        local v37 = os.clock() - os_clock_ret;

        if PulseSeconds <= v37 then
            u36:Disconnect();
            u34:Destroy();
            u35:Destroy();

            return;
        end;

        local Value = TweenService:GetValue(v37 / PulseSeconds, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
        local v38 = math_max_ret2 + (math_max_ret3 - math_max_ret2) * Value;
        u34.Size = Vector3.new(math_max_ret, v38, v38);
        u34.Transparency = 1 - math_clamp_ret + math_clamp_ret * Value;
        local math_clamp_ret2 = math.clamp(v37 / (PulseSeconds * 0.6), 0, 1);
        local Value2 = TweenService:GetValue(math_clamp_ret2, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out);
        local math_max_ret4 = math.max(0.5, math_max_ret2 + (math_max_ret3 - math_max_ret2) * Value2);
        u35.Size = Vector3.new(math_max_ret, math_max_ret4, math_max_ret4);
        local math_pow_ret = math.pow(math_clamp_ret2, 0.1);
        u35.Transparency = math.min(1, math_pow_ret);
    end);
end;

local function drawGlow(p39, p40, p41) -- Line: 502
    -- upvalues: u6 (ref), TweenService (copy)
    local Glow = u6.Glow;

    if not Glow.Part then
        local Part = Instance.new("Part");
        Part.Name = "RosebudGlow";
        Part.Shape = Enum.PartType.Ball;
        Part.Material = Enum.Material.Neon;
        Part.Color = Glow.Color;
        Part.Transparency = 1;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanTouch = false;
        Part.CanQuery = false;
        Part.CastShadow = false;

        if Glow.Light > 0 then
            local PointLight = Instance.new("PointLight");
            PointLight.Color = Glow.Color;
            PointLight.Range = math.clamp(Glow.LightRange, 0, 60);
            PointLight.Brightness = 0;
            PointLight.Shadows = false;
            PointLight.Parent = Part;
            Glow.LightObj = PointLight;
        end;

        Part.Parent = workspace:FindFirstChild("Particles") or workspace;
        Glow.Part = Part;
    end;

    local v42 = (p39 - Glow.Clock) / math.max(0.01, Glow.Seconds);
    local Value = TweenService:GetValue(math.clamp(v42, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local math_max_ret = math.max(0.5, p40 * (1 + Glow.Swell));
    Glow.Part.Size = Vector3.new(math_max_ret, math_max_ret, math_max_ret);
    Glow.Part.CFrame = CFrame.new(p41);
    Glow.Part.Transparency = 1 - math.clamp(Glow.Strength, 0, 0.98) * Value;

    if Glow.LightObj then
        Glow.LightObj.Brightness = Glow.Light * Value;
    end;
end;

local function drawRose(p43) -- Line: 537
    -- upvalues: u6 (ref), TweenService (copy), drawGlow (copy), tryMakeRose (copy), drawMeter (copy), levelUpPulse (copy)
    local Set = u6.Set;
    local v44 = u6.EndTime - workspace:GetServerTimeNow();
    local math_max_ret = math.max(0, v44);
    local math_clamp_ret = math.clamp(1 - math_max_ret / u6.Duration, 0, 1);
    local v45 = Set.SizeStart + (Set.SizeEnd - Set.SizeStart) * math_clamp_ret;
    local Value = TweenService:GetValue(math.clamp((p43 - u6.Born) / 1, 0, 1), Enum.EasingStyle.Elastic, Enum.EasingDirection.Out);
    local v46 = 1;

    if u6.LevelUpAt then
        local v47 = (p43 - u6.LevelUpAt) / 0.6;

        if v47 >= 1 then
            u6.LevelUpAt = nil;
        else
            v46 = 1 + 0.15 * (1 - TweenService:GetValue(math.clamp(v47, 0, 1), Enum.EasingStyle.Elastic, Enum.EasingDirection.Out));
        end;
    end;

    local math_max_ret2 = math.max(0.5, v45 * Value * v46);
    local v48 = Set.BobSeconds <= 0 and 0 or math.sin(p43 / Set.BobSeconds * 3.141592653589793 * 2) * Set.BobStuds;
    local v49 = u6.Centre + Vector3.new(0, Set.Hover + v45 * 0.5 + v48, 0);
    u6.Bubble.Size = Vector3.new(math_max_ret2, math_max_ret2, math_max_ret2);
    u6.Bubble.CFrame = CFrame.new(v49);

    if u6.Glow then
        drawGlow(p43, math_max_ret2, v49);
    end;

    if not u6.Rose then
        tryMakeRose(p43);
    end;

    if u6.Rose then
        u6.Rose.Size = u6.RoseSize * (Set.RoseFill * math_max_ret2 / u6.RoseLength);
        local v50 = Set.SpinSeconds <= 0 and 0 or p43 / Set.SpinSeconds * 3.141592653589793 * 2;
        u6.Rose.CFrame = CFrame.new(v49) * CFrame.Angles(0, v50, 0) * u6.RoseUp;
    end;

    if u6.Label then
        u6.Label.Anchor.CFrame = CFrame.new(v49 + Vector3.new(0, v45 * 0.5 + 2.5, 0));

        if u6.Label.Timer then
            u6.Label.Timer:Update(math.clamp(math_max_ret / u6.Duration, 0, 1), math_max_ret);
        end;

        if drawMeter() then
            u6.LevelUpAt = p43;
            pcall(levelUpPulse, u6, math_max_ret2);

            if u6.Rose then
                for _, child in ipairs(u6.Rose:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        child:Emit(25);
                    end;
                end;
            end;
        end;
    end;
end;

local function popBubble(u51) -- Line: 600
    local Position = u51.Bubble.Position;
    local u52 = u51.Bubble.Size.X * 0.5;
    pcall(function() -- Line: 603
        -- upvalues: Position (copy)
        local v53 = game.ReplicatedStorage.LocalFX.Bubble.PopSound:Clone();
        v53.PlaybackSpeed = 1;
        v53.TimePosition = 0.8;
        require(game.ReplicatedStorage.SoundTools).Play(v53, Position);
    end);
    pcall(function() -- Line: 609
        -- upvalues: Position (copy), u52 (copy), u51 (copy)
        require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
            Dur = 0.5,
            Pos = Position,
            Radius = u52 * 1.5,
            Color = u51.Bubble.Color
        });
    end);
end;

local function makeBar(p54, p55, p56) -- Line: 633
    -- upvalues: u6 (ref), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u1 (ref), u3 (copy)
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "BrambleGui";
    BillboardGui.Size = UDim2.new(9, 0, 3, 0);
    BillboardGui.StudsOffset = Vector3.new(0, 2.5, 0);
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.MaxDistance = u6.Set.BarDistance;
    BillboardGui.Adornee = p54;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "NameLabel";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Position = UDim2.new(0.3, 0, 0.05, 0);
    TextLabel.Size = UDim2.new(0.7, 0, 0.35, 0);
    TextLabel.Font = Enum.Font.Highway;
    TextLabel.Text = p55;
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    TextLabel.TextStrokeTransparency = 0.4;
    TextLabel.TextScaled = true;
    TextLabel.Parent = BillboardGui;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = 32;
    UITextSizeConstraint.Parent = TextLabel;
    local Frame = Instance.new("Frame");
    Frame.Name = "BarBackground";
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.BackgroundTransparency = 0.5;
    Frame.Position = UDim2.new(0.3, 0, 0.45, 0);
    Frame.Size = UDim2.new(0.7, 0, 0.5, 0);
    Frame.BorderSizePixel = 0;
    Frame.Parent = BillboardGui;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.5, 0);
    UICorner.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Fill";
    Frame2.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame2.Size = UDim2.new(0, 0, 1, 0);
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 1;
    Frame2.Parent = Frame;
    UICorner:Clone().Parent = Frame2;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "StatsLabel";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.Size = UDim2.new(1, 0, 1, 0);
    TextLabel2.Font = Enum.Font.Highway;
    TextLabel2.Text = "🌺 ...";
    TextLabel2.TextColor3 = Color3.new(1, 1, 1);
    TextLabel2.TextStrokeTransparency = 0.5;
    TextLabel2.TextScaled = true;
    TextLabel2.ZIndex = 2;
    TextLabel2.Parent = Frame;
    local UITextSizeConstraint2 = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint2.MaxTextSize = 24;
    UITextSizeConstraint2.Parent = TextLabel2;
    local v57;

    if u1 then
        v57 = u1.new(BillboardGui, UDim2.new(0.02, 0, 0.14, 0), UDim2.new(0.72, 0, 0.72, 0), u3);
    else
        v57 = nil;
    end;

    BillboardGui.Parent = p54;

    return {
        Shown = nil,
        Gui = BillboardGui,
        Fill = Frame2,
        Stats = TextLabel2,
        Timer = v57,
        Need = p56
    };
end;

local function drawBar(p58, p59) -- Line: 712
    -- upvalues: u2 (ref)
    local math_clamp_ret = math.clamp(p59, 0, p58.Need);

    if math_clamp_ret == p58.Shown then
        return;
    end;

    p58.Shown = math_clamp_ret;
    local Stats = p58.Stats;
    local v60;

    if u2 then
        local v61;
        v61, v60 = pcall(u2, math_clamp_ret);

        if not v61 or type(v60) ~= "string" then
            v60 = tostring(math_clamp_ret);
        end;
    else
        v60 = tostring(math_clamp_ret);
    end;

    local Need = p58.Need;
    local v62;

    if u2 then
        local v63;
        v63, v62 = pcall(u2, Need);

        if not v63 or type(v62) ~= "string" then
            v62 = tostring(Need);
        end;
    else
        v62 = tostring(Need);
    end;

    Stats.Text = "🌺" .. " " .. v60 .. " / " .. v62;
    p58.Fill.Size = UDim2.new(math.clamp(math_clamp_ret / p58.Need, 0, 1), 0, 1, 0);
end;

local function syncBrambles() -- Line: 723
    -- upvalues: u6 (ref), makeBar (copy), drawBar (copy)
    local Happenings = workspace:FindFirstChild("Happenings");

    if Happenings then
        Happenings = Happenings:FindFirstChild("BrambleAnomaly");
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();
    local v64;

    if Happenings then
        v64 = Happenings:GetAttribute("PulseAt");
    else
        v64 = Happenings;
    end;

    local v65;

    if Happenings then
        v65 = Happenings:GetAttribute("PulseSpan");
    else
        v65 = Happenings;
    end;

    local v66;

    if type(v64) == "number" and type(v65) == "number" then
        v66 = v65 > 0;
    else
        v66 = false;
    end;

    if Happenings then
        for _, child in ipairs(Happenings:GetChildren()) do
            if child:IsA("Model") then
                local Attribute = child:GetAttribute("State");
                local v67 = u6.Bars[child];

                if not v67 and Attribute == "Up" then
                    local Top = child:FindFirstChild("Top");
                    local Attribute2 = child:GetAttribute("Need");

                    if Top and (type(Attribute2) == "number" and Attribute2 > 0) then
                        local Attribute3 = child:GetAttribute("Level");
                        local BrambleName = u6.BrambleName;
                        local v68 = type(Attribute3) ~= "number" and "" or " (Lvl " .. Attribute3 .. ")";
                        local success, result = pcall(makeBar, Top, BrambleName .. v68, Attribute2);

                        if success then
                            u6.Bars[child] = result;
                            v67 = result;
                        elseif not u6.BarWarned then
                            u6.BarWarned = true;
                            warn("[BrambleAnomaly] bar: " .. tostring(result));
                        end;
                    end;
                end;

                if v67 then
                    if Attribute == "Up" then
                        local Attribute2 = child:GetAttribute("Need");

                        if type(Attribute2) == "number" and (Attribute2 > 0 and Attribute2 ~= v67.Need) then
                            v67.Need = Attribute2;
                            v67.Shown = nil;
                        end;

                        local Attribute3 = child:GetAttribute("Meter");
                        drawBar(v67, type(Attribute3) ~= "number" and 0 or Attribute3);

                        if not v67.Tenacious and child:GetAttribute("Tenacious") == true then
                            v67.Tenacious = true;
                            local NameLabel = v67.Gui:FindFirstChild("NameLabel");

                            if NameLabel then
                                local Attribute4 = child:GetAttribute("Level");
                                local Attribute5 = child:GetAttribute("TenaciousName");

                                if type(Attribute5) ~= "string" then
                                    Attribute5 = "Tenacious " .. u6.BrambleName;
                                end;

                                NameLabel.Text = Attribute5 .. (type(Attribute4) ~= "number" and "" or " (Lvl " .. Attribute4 .. ")");
                                NameLabel.TextColor3 = Color3.fromRGB(160, 240, 170);
                            end;
                        end;

                        if not v67.Writhing and child:GetAttribute("Writhing") == true then
                            v67.Writhing = true;
                            local NameLabel = v67.Gui:FindFirstChild("NameLabel");

                            if NameLabel then
                                local Attribute4 = child:GetAttribute("Level");
                                local Attribute5 = child:GetAttribute("WrithingName");

                                if type(Attribute5) ~= "string" then
                                    Attribute5 = "Writhing " .. u6.BrambleName;
                                end;

                                NameLabel.Text = Attribute5 .. (type(Attribute4) ~= "number" and "" or " (Lvl " .. Attribute4 .. ")");
                                NameLabel.TextColor3 = Color3.fromRGB(255, 150, 150);
                            end;
                        end;

                        if v67.Timer and v66 then
                            local math_max_ret = math.max(0, v64 - ServerTimeNow);
                            v67.Timer:Update(math.clamp(math_max_ret / v65, 0, 1), math_max_ret);
                        end;
                    elseif Attribute == "Defeated" then
                        drawBar(v67, v67.Need);
                    else
                        u6.Bars[child] = nil;
                        v67.Gui:Destroy();
                    end;
                end;
            end;
        end;
    end;

    for i, v in pairs(u6.Bars) do
        if not i.Parent then
            u6.Bars[i] = nil;
            v.Gui:Destroy();
        end;
    end;
end;

local u69 = {};
local u70 = nil;
local u71 = nil;
local u72 = nil;
local u73 = false;
local u74 = 0;

local function trackPart(p75, p76) -- Line: 834
    if p75.Seen[p76] or not p76:IsA("BasePart") then
        return;
    end;

    local Attribute = p76:GetAttribute("T");

    if type(Attribute) ~= "number" then
        return;
    end;

    p75.Seen[p76] = true;
    local Attribute2 = p76:GetAttribute("B");
    local Parts = p75.Parts;
    local v77 = {
        K = nil,
        Part = p76,
        Size = p76.Size,
        CFrame = p76.CFrame,
        T = Attribute
    };

    if typeof(Attribute2) ~= "Vector3" then
        Attribute2 = nil;
    end;

    v77.Base = Attribute2;
    local v78 = p76:IsA("Part") and p76.Shape == Enum.PartType.Ball;
    v77.Ball = v78;
    v77.Color = p76.Color;
    v77.Material = p76.Material;
    v77.Phase = (p76.Position.X + p76.Position.Z) * 0.35;
    table.insert(Parts, v77);
    p75.Dirty = true;
end;

local function showPart(p79, p80, p81) -- Line: 859
    local math_clamp_ret = math.clamp((p80 * (1 + p81) - p79.T) / p81, 0, 1);

    if math_clamp_ret == p79.K then
        return;
    end;

    p79.K = math_clamp_ret;
    local Part = p79.Part;

    if math_clamp_ret <= 0 then
        Part.LocalTransparencyModifier = 1;

        return;
    end;

    Part.LocalTransparencyModifier = 0;
    local v82 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);

    if p79.Base then
        Part.Size = p79.Size * math.max(0.05, v82);
        Part.CFrame = p79.CFrame.Rotation + p79.Base:Lerp(p79.CFrame.Position, v82);

        return;
    end;

    if p79.Ball then
        Part.Size = p79.Size * math.max(0.05, v82);

        return;
    end;

    local X = p79.Size.X;
    local math_max_ret = math.max(0.05, p79.Size.Y * v82);
    local math_max_ret2 = math.max(0.05, p79.Size.Z * v82);
    Part.Size = Vector3.new(X, math_max_ret, math_max_ret2);
end;

local function vineProgress(p83, p84) -- Line: 884
    local v85 = 1;
    local Attribute = p83:GetAttribute("CreepAt");
    local Attribute2 = p83:GetAttribute("CreepSeconds");
    local v86;

    if type(Attribute) == "number" then
        v86 = type(Attribute2) == "number";
    else
        v86 = false;
    end;

    if v86 then
        local v87 = (p84 - Attribute) / math.max(0.05, Attribute2);
        v85 = math.clamp(v87, 0, 1);
    end;

    if p83:GetAttribute("State") ~= "Up" then
        local Attribute3 = p83:GetAttribute("SinkAt");
        local Attribute4 = p83:GetAttribute("SinkSeconds");

        if type(Attribute3) == "number" and type(Attribute4) == "number" then
            local v88;

            if v86 then
                local v89 = (Attribute3 - Attribute) / math.max(0.05, Attribute2);
                v88 = math.clamp(v89, 0, 1);
            else
                v88 = 1;
            end;

            local v90 = (p84 - Attribute3) / math.max(0.05, Attribute4);
            local math_clamp_ret = math.clamp(v90, 0, 1);

            return (1 - (1 - v88) * (1 - v88)) * (1 - math_clamp_ret * math_clamp_ret);
        end;
    end;

    return 1 - (1 - v85) * (1 - v85);
end;

local Color3_fromRGB_ret6 = Color3.fromRGB(255, 35, 35);

local function drawWrithing(p91, p92, p93, p94) -- Line: 915
    -- upvalues: Color3_fromRGB_ret6 (copy)
    local Attribute = p91:GetAttribute("WrithingColor");

    if typeof(Attribute) ~= "Color3" then
        Attribute = Color3_fromRGB_ret6;
    end;

    local Attribute2 = p91:GetAttribute("WrithingLook");
    local v95, v96, v97;

    if typeof(Attribute2) == "Vector3" then
        v95 = Attribute2.X;
        v96 = Attribute2.Y;
        v97 = math.max(0.1, Attribute2.Z);
    else
        v97 = 1.4;
        v96 = 0.2;
        v95 = 0.3;
    end;

    local v98 = v95 + v96 * (math.sin(p94 * 6.283185307179586 / v97) * 0.5 + 0.5);
    local Attribute3 = p91:GetAttribute("GlowAt");
    local Attribute4 = p91:GetAttribute("GlowSeconds");

    if type(Attribute3) == "number" and type(Attribute4) == "number" then
        local Attribute5 = p91:GetAttribute("GlowTint");
        local v99 = type(Attribute5) ~= "number" and 1 or Attribute5;
        local v100 = p94 - Attribute3;

        if v100 >= 0 and v100 <= Attribute4 then
            local v101 = v100 / math.max(0.05, Attribute4);
            v98 = v98 + (v99 - v98) * v101 * v101;
        elseif Attribute4 < v100 and v100 < Attribute4 + 0.3 then
            v98 = v99 + (v98 - v99) * ((v100 - Attribute4) / 0.3);
        end;
    end;

    local math_clamp_ret = math.clamp(v98, 0, 1);
    local v102 = math_clamp_ret >= 0.75;
    local Attribute5 = p91:GetAttribute("WrithingSway");
    local v103 = (type(Attribute5) ~= "number" or (p93 < 1 or p91:GetAttribute("State") ~= "Up")) and 0 or Attribute5;
    local Attribute6 = p91:GetAttribute("WrithingWrithe");
    local v104, v105, v106;

    if typeof(Attribute6) == "Vector3" then
        v104 = Attribute6.X;
        v105 = math.rad(Attribute6.Y);
        v106 = Attribute6.Z;
    else
        v104 = 0;
        v106 = 2.2;
        v105 = 0;
    end;

    for _, v in ipairs(p92.Parts) do
        local Part = v.Part;
        Part.Color = v.Color:Lerp(Attribute, math_clamp_ret);
        local v107;

        if v102 then
            v107 = Enum.Material.Neon;
        else
            v107 = v.Material;
        end;

        if Part.Material ~= v107 then
            Part.Material = v107;
        end;

        if v103 > 0 then
            local v108 = p94 * v106 + v.Phase;
            local math_sin_ret = math.sin(v108);
            local v109 = v104 * math.sin(v108 * 1.3 + 1);
            local math_cos_ret = math.cos(v108 * 0.8);
            local v110 = Vector3.new(math_sin_ret, v109, math_cos_ret) * v103;

            if v.Base or v105 == 0 then
                Part.CFrame = v.CFrame + v110;
            else
                Part.CFrame = CFrame.new(v.CFrame.Position + v110) * CFrame.Angles(0, v105 * math.sin(v108 * 0.9 + 2), 0) * v.CFrame.Rotation;
            end;

            v.Swayed = true;
        elseif v.Swayed then
            v.Swayed = false;
            Part.CFrame = v.CFrame;
            v.K = nil;
            p92.Dirty = true;
        end;
    end;
end;

local Color3_fromRGB_ret7 = Color3.fromRGB(90, 230, 110);
local Color3_fromRGB_ret8 = Color3.fromRGB(235, 255, 235);
local Color3_fromRGB_ret9 = Color3.fromRGB(120, 255, 140);

local function tenaciousGlitter(p111, p112, p113) -- Line: 998
    -- upvalues: Color3_fromRGB_ret9 (copy)
    local Glitter = p112.Glitter;

    if not (Glitter or (not p113 or p112.GlitterTried)) then
        p112.GlitterTried = true;
        local Attribute = p111:GetAttribute("TenaciousGlitter");
        local Top = p111:FindFirstChild("Top");
        local LocalFlowerTools = game.ReplicatedStorage:FindFirstChild("LocalFlowerTools");

        if LocalFlowerTools then
            LocalFlowerTools = LocalFlowerTools:FindFirstChild("BoostSparkles");
        end;

        if type(Attribute) == "number" and (Attribute > 0 and (Top and (LocalFlowerTools and LocalFlowerTools:IsA("ParticleEmitter")))) then
            local Part = Instance.new("Part");
            Part.Name = "TenaciousGlitter";
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.Transparency = 1;
            Part.Size = Vector3.new(8, 1, 8);
            Part.CFrame = CFrame.new(Top.Position - Vector3.new(0, 4, 0));
            Glitter = LocalFlowerTools:Clone();
            Glitter.Rate = Attribute;
            Glitter.Color = ColorSequence.new(Color3.fromRGB(215, 255, 215), Color3_fromRGB_ret9);
            Glitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.45, 0.15), NumberSequenceKeypoint.new(1, 0.7, 0.25) });
            Glitter.Lifetime = NumberRange.new(1.2, 2.2);
            Glitter.Speed = NumberRange.new(1.5, 3);
            Glitter.Enabled = true;
            Glitter.Parent = Part;
            Part.Parent = p111;
            p112.Glitter = Glitter;
        end;
    end;

    if Glitter and Glitter.Enabled ~= p113 then
        Glitter.Enabled = p113;
    end;
end;

local function drawTenacious(p114, p115, p116, p117) -- Line: 1031
    -- upvalues: Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret8 (copy), tenaciousGlitter (copy)
    local Attribute = p114:GetAttribute("TenaciousColor");

    if typeof(Attribute) ~= "Color3" then
        Attribute = Color3_fromRGB_ret7;
    end;

    local Attribute2 = p114:GetAttribute("TenaciousWhite");

    if typeof(Attribute2) ~= "Color3" then
        Attribute2 = Color3_fromRGB_ret8;
    end;

    local Attribute3 = p114:GetAttribute("TenaciousLook");
    local v118, v119, v120;

    if typeof(Attribute3) == "Vector3" then
        v118 = Attribute3.X;
        v119 = Attribute3.Y;
        v120 = math.max(0.1, Attribute3.Z);
    else
        v120 = 2;
        v119 = 0.35;
        v118 = 0.45;
    end;

    local Attribute4 = p114:GetAttribute("TenaciousFlash");
    local v121, v122, v123;

    if typeof(Attribute4) == "Vector3" then
        v121 = Attribute4.X;
        v122 = math.max(0.05, Attribute4.Y);
        v123 = Attribute4.Z;
    else
        v122 = 0.6;
        v121 = 0.85;
        v123 = 1;
    end;

    local v124;

    if p116 >= 1 then
        v124 = p114:GetAttribute("State") == "Up";
    else
        v124 = false;
    end;

    local Attribute5 = p114:GetAttribute("TenaciousHealAt");
    local v125, v126, v127;

    if type(Attribute5) == "number" then
        local math_max_ret = math.max(0, p117 - Attribute5);
        v125 = v118 + v119 * (1 - math.clamp(math_max_ret / v120, 0, 1));
        v126 = v121 * math.clamp(1 - math_max_ret / v122, 0, 1);

        if v124 then
            v127 = math_max_ret < v123;
        else
            v127 = v124;
        end;
    else
        v125 = v118 + v119 * (math.sin(p117 * 6.283185307179586 / v120) * 0.5 + 0.5);
        v126 = 0;
        v127 = false;
    end;

    local math_clamp_ret = math.clamp(v125, 0, 1);

    for _, v in ipairs(p115.Parts) do
        local Part = v.Part;
        local v128 = v.Color:Lerp(Attribute, math_clamp_ret);

        if v126 > 0 then
            v128 = v128:Lerp(Attribute2, v126);
        end;

        Part.Color = v128;
        local v129;

        if v127 then
            v129 = Enum.Material.Neon;
        else
            v129 = v.Material;
        end;

        if Part.Material ~= v129 then
            Part.Material = v129;
        end;
    end;

    tenaciousGlitter(p114, p115, v124);
end;

local u130 = {};
local Color3_fromRGB_ret10 = Color3.fromRGB(255, 35, 35);

local function onThornPulse(p131) -- Line: 1085
    -- upvalues: u130 (copy), Color3_fromRGB_ret10 (copy)
    if type(p131.Bramble) ~= "number" or type(p131.Start) ~= "number" then
        return;
    end;

    local function num(p132, p133) -- Line: 1087
        if type(p132) == "number" then
            return p132;
        end;

        return p133;
    end;

    local v134 = "Bramble" .. p131.Bramble;
    local v135 = {
        Sounded = false,
        Start = p131.Start
    };
    local Warn = p131.Warn;
    local v136 = type(Warn) ~= "number" and 0.5 or Warn;
    v135.Warn = math.max(0, v136);
    local Out = p131.Out;
    local v137 = type(Out) ~= "number" and 0.1 or Out;
    v135.Out = math.max(0.01, v137);
    local Hold = p131.Hold;
    local v138 = type(Hold) ~= "number" and 0.2 or Hold;
    v135.Hold = math.max(0, v138);
    local Back = p131.Back;
    local v139 = type(Back) ~= "number" and 0.1 or Back;
    v135.Back = math.max(0.01, v139);
    local v140;

    if typeof(p131.Color) == "Color3" then
        v140 = p131.Color;
    else
        v140 = Color3_fromRGB_ret10;
    end;

    v135.Color = v140;
    local Travel = p131.Travel;
    local v141 = type(Travel) ~= "number" and 0.2 or Travel;
    v135.Travel = math.max(0, v141);
    local BodyTint = p131.BodyTint;
    local v142 = type(BodyTint) ~= "number" and 0.6 or BodyTint;
    v135.BodyTint = math.clamp(v142, 0, 1);
    local WarnStretch = p131.WarnStretch;
    local v143 = type(WarnStretch) ~= "number" and 2.2 or WarnStretch;
    v135.WarnStretch = math.max(1, v143);
    local WarnWiden = p131.WarnWiden;
    local v144 = type(WarnWiden) ~= "number" and 1.8 or WarnWiden;
    v135.WarnWiden = math.max(1, v144);
    local Stretch = p131.Stretch;
    local v145 = type(Stretch) ~= "number" and 3 or Stretch;
    v135.Stretch = math.max(1, v145);
    local MinLength = p131.MinLength;
    local v146 = type(MinLength) ~= "number" and 7 or MinLength;
    v135.MinLength = math.max(0, v146);
    local Widen = p131.Widen;
    local v147 = type(Widen) ~= "number" and 1.3 or Widen;
    v135.Widen = math.max(0.1, v147);
    u130[v134] = v135;
end;

local function drawThornPulse(p148, p149, p150, p151, p152, p153) -- Line: 1108
    -- upvalues: showPart (copy), Debris (copy)
    local v154 = p152 - p153.Start;

    if v154 < 0 then
        return false;
    end;

    local v155 = p153.Warn + p153.Out + p153.Hold + p153.Back;
    local v156 = p153.Travel + 0.25;
    local v157;

    if p150 >= 1 then
        v157 = p148:GetAttribute("State") == "Up";
    else
        v157 = false;
    end;

    if not v157 or v155 + v156 <= v154 then
        for _, v in ipairs(p149.Parts) do
            if v.Pulsed then
                v.Pulsed = false;
                v.Part.Color = v.Color;

                if v.Base then
                    v.Part.Material = v.Material;
                    v.K = nil;
                    showPart(v, p150, p151);
                end;
            end;
        end;

        return true;
    end;

    local math_clamp_ret = math.clamp(v154 / 0.12, 0, 1);
    local v158 = 1;
    local v159 = 0;
    local v160 = nil;

    if v154 < p153.Warn then
        v158 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    elseif v154 < p153.Warn + p153.Out then
        v159 = (v154 - p153.Warn) / p153.Out;
    elseif v154 < p153.Warn + p153.Out + p153.Hold then
        v159 = 1;
    elseif v154 < v155 then
        v160 = (v154 - p153.Warn - p153.Out - p153.Hold) / p153.Back;
    else
        math_clamp_ret = math.clamp(1 - (v154 - v155 - p153.Travel) / 0.25, 0, 1);
        v158 = 0;
    end;

    for _, v in ipairs(p149.Parts) do
        local Part = v.Part;
        v.Pulsed = true;

        if v.Base then
            Part.Color = v.Color:Lerp(p153.Color, math_clamp_ret);
            local v161;

            if math_clamp_ret >= 0.5 then
                v161 = Enum.Material.Neon;
            else
                v161 = v.Material;
            end;

            if Part.Material ~= v161 then
                Part.Material = v161;
            end;

            local Y = v.Size.Y;
            local math_max_ret = math.max(Y * p153.Stretch, p153.MinLength);
            local math_min_ret = math.min(math_max_ret, Y * p153.WarnStretch);
            local v162, v163;

            if v160 then
                v162 = math_max_ret + (Y - math_max_ret) * v160;
                v163 = p153.Widen + (1 - p153.Widen) * v160;
            else
                v162 = Y + (math_min_ret - Y) * v158 + (math_max_ret - math_min_ret) * v159;
                v163 = 1 + (p153.WarnWiden - 1) * v158 + (p153.Widen - p153.WarnWiden) * v159;
            end;

            Part.Size = Vector3.new(v.Size.X * v163, v162, v.Size.Z * v163);
            Part.CFrame = v.CFrame + v.CFrame.UpVector * ((v162 - Y) * 0.5);
        else
            Part.Color = v.Color:Lerp(p153.Color, math_clamp_ret * p153.BodyTint);
        end;
    end;

    if not p153.Sounded and p153.Warn <= v154 then
        p153.Sounded = true;
        local Parent = p148.Parent;

        if Parent then
            Parent = Parent:FindFirstChild("ThornPulseSound");
        end;

        local Top = p148:FindFirstChild("Top");

        if Parent and (Parent:IsA("Sound") and Top) then
            local v164 = Parent:Clone();
            v164.Parent = Top;
            v164:Play();
            Debris:AddItem(v164, 3);
        end;
    end;

    return false;
end;

local u165 = false;

local function onRecover(p166) -- Line: 1212
    -- upvalues: u165 (ref)
    local Happenings = workspace:FindFirstChild("Happenings");

    if Happenings then
        Happenings = Happenings:FindFirstChild("BrambleAnomaly");
    end;

    if not Happenings or type(p166.List) ~= "table" then
        return;
    end;

    for _, v in ipairs(p166.List) do
        if type(v) == "table" and type(v[2]) == "number" then
            local u167 = Happenings:FindFirstChild("Bramble" .. tostring(v[1]));

            if u167 then
                if u167:GetAttribute("State") == "Up" then
                    u167 = u167:FindFirstChild("Top");
                else
                    u167 = false;
                end;
            end;

            if u167 then
                local success, result = pcall(function() -- Line: 1220
                    -- upvalues: u167 (copy), v (copy)
                    require(game.ReplicatedStorage.ParticleTools):MakeHealText(u167, v[2]);
                end);

                if not (success or u165) then
                    u165 = true;
                    warn("[BrambleAnomaly] heal text: " .. tostring(result));
                end;
            end;
        end;
    end;
end;

local function stopVines() -- Line: 1232
    -- upvalues: u130 (copy), u70 (ref), u72 (ref), u71 (ref), u69 (copy)
    table.clear(u130);

    if u70 then
        u70:Disconnect();
        u70 = nil;
    end;

    if u72 then
        u72:Disconnect();
        u72 = nil;
    end;

    u71 = nil;

    for _, v in pairs(u69) do
        if v.Conn then
            v.Conn:Disconnect();
        end;
    end;

    table.clear(u69);
end;

local function vineStep() -- Line: 1243
    -- upvalues: u73 (ref), u74 (ref), stopVines (copy), u71 (ref), u72 (ref), u69 (copy), trackPart (copy), vineProgress (copy), showPart (copy), drawWrithing (copy), drawTenacious (copy), u130 (copy), drawThornPulse (copy)
    local Happenings = workspace:FindFirstChild("Happenings");

    if Happenings then
        Happenings = Happenings:FindFirstChild("BrambleAnomaly");
    end;

    if not Happenings then
        if u73 or os.clock() - u74 > 15 then
            stopVines();
        end;

        return;
    end;

    u73 = true;

    if Happenings ~= u71 then
        if u72 then
            u72:Disconnect();
        end;

        u71 = Happenings;
        u72 = Happenings.DescendantAdded:Connect(function(p168) -- Line: 1258
            if p168:IsA("BasePart") and p168:GetAttribute("T") ~= nil then
                p168.LocalTransparencyModifier = 1;
            end;
        end);
    end;

    local Attribute = Happenings:GetAttribute("CreepSoftness");
    local v169 = type(Attribute) ~= "number" and 0.3 or Attribute;
    local math_clamp_ret = math.clamp(v169, 0.05, 1);
    local ServerTimeNow = workspace:GetServerTimeNow();

    for _, child in ipairs(Happenings:GetChildren()) do
        if child:IsA("Model") then
            local u170 = u69[child];
            local v171;

            if u170 then
                v171 = child;
            else
                u170 = {
                    P = nil,
                    Dirty = true,
                    Parts = {},
                    Seen = {}
                };
                u69[child] = u170;
                u170.Conn = child.ChildAdded:Connect(function(p172) -- Line: 1275
                    -- upvalues: trackPart (ref), u170 (ref)
                    trackPart(u170, p172);
                end);
                v171 = child;

                for _, child2 in ipairs(child:GetChildren()) do
                    trackPart(u170, child2);
                end;
            end;

            local v173 = vineProgress(v171, ServerTimeNow);

            if u170.Dirty or v173 ~= u170.P then
                u170.Dirty = false;
                u170.P = v173;

                for _, v in ipairs(u170.Parts) do
                    showPart(v, v173, math_clamp_ret);
                end;
            end;

            if v171:GetAttribute("Writhing") == true then
                drawWrithing(v171, u170, v173, ServerTimeNow);
            elseif v171:GetAttribute("Tenacious") == true then
                drawTenacious(v171, u170, v173, ServerTimeNow);
            end;

            local v174 = u130[v171.Name];

            if v174 and drawThornPulse(v171, u170, v173, math_clamp_ret, ServerTimeNow, v174) then
                u130[v171.Name] = nil;
            end;
        end;
    end;

    for i, v in pairs(u69) do
        if not i.Parent then
            if v.Conn then
                v.Conn:Disconnect();
            end;

            u69[i] = nil;
        end;
    end;

    for i, v in pairs(u130) do
        if v.Start + v.Warn + v.Out + v.Hold + v.Back + v.Travel + 2 < ServerTimeNow then
            u130[i] = nil;
        end;
    end;
end;

local function startVines() -- Line: 1320
    -- upvalues: u73 (ref), u74 (ref), u70 (ref), RunService (copy), vineStep (copy)
    u73 = false;
    u74 = os.clock();

    if u70 then
        return;
    end;

    local u175 = false;
    u70 = RunService.RenderStepped:Connect(function() -- Line: 1326
        -- upvalues: vineStep (ref), u175 (ref)
        local success, result = pcall(vineStep);

        if not (success or u175) then
            u175 = true;
            warn("[BrambleAnomaly] vines: " .. tostring(result));
        end;
    end);
end;

local u176 = {};
local u177 = nil;
local u178 = nil;
local u179 = nil;

local function clearShots() -- Line: 1366
    -- upvalues: u176 (ref), u177 (ref), u178 (ref), u179 (ref)
    u176 = {};

    if u177 then
        u177:Disconnect();
        u177 = nil;
    end;

    if u178 then
        u178:Destroy();
        u178 = nil;
    end;

    u179 = nil;
end;

local function makeStreak(u180) -- Line: 1379
    -- upvalues: u178 (ref)
    local Look = u180.Look;

    if not (u178 and u178.Parent) then
        u178 = Instance.new("Part");
        u178.Name = "RosebudBeams";
        u178.Transparency = 1;
        u178.Size = Vector3.new(1, 1, 1);
        local v181 = u178;
        v181.Anchored = true;
        v181.CanCollide = false;
        v181.CanTouch = false;
        v181.CanQuery = false;
        v181.CastShadow = false;
        u178.CFrame = CFrame.new();
        u178.Parent = workspace:FindFirstChild("Particles") or workspace;
    end;

    u180.A0 = Instance.new("Attachment");
    u180.A0.Parent = u178;
    u180.A1 = Instance.new("Attachment");
    u180.A1.Parent = u178;

    local function strip(p182, p183, p184) -- Line: 1398
        -- upvalues: u180 (copy), Look (copy), u178 (ref)
        local Beam = Instance.new("Beam");
        Beam.Attachment0 = u180.A0;
        Beam.Attachment1 = u180.A1;
        Beam.FaceCamera = true;
        Beam.Segments = 1;
        Beam.Width0 = p182;
        Beam.Width1 = p183;
        Beam.Color = ColorSequence.new(p184);
        Beam.LightEmission = math.clamp(Look.ShotGlow, 0, 1);
        Beam.LightInfluence = 0;
        Beam.Transparency = NumberSequence.new(1);
        Beam.Parent = u178;

        return Beam;
    end;

    u180.Soft = strip(Look.ShotWidthAtRose, Look.ShotWidth, Look.ShotColor);
    u180.Core = strip(Look.ShotCoreWidth / 3, Look.ShotCoreWidth, Look.ShotCoreColor);
    u180.SoftStrength = math.clamp(Look.ShotStrength, 0, 0.98);
    u180.CoreStrength = math.clamp(Look.ShotCoreStrength, 0, 0.98);
    u180.Fade = math.max(0.01, Look.ShotFade);
end;

local function endStreak(p185) -- Line: 1422
    for _, v in ipairs({ "Soft", "Core", "A0", "A1" }) do
        if p185[v] then
            p185[v]:Destroy();
            p185[v] = nil;
        end;
    end;
end;

local function shotStep() -- Line: 1432
    -- upvalues: u6 (ref), u179 (ref), u176 (ref), endStreak (copy), makeStreak (copy), u177 (ref), u178 (ref)
    local os_clock_ret = os.clock();
    local v186 = u6 and u6.Bubble;

    if v186 and v186.Parent then
        u179 = v186.Position;
    end;

    for i = #u176, 1, -1 do
        local v187 = u176[i];
        local v188 = os_clock_ret - v187.Clock;
        local v189;

        if v188 >= 0 then
            local v190 = u179 or v187.From;

            if v190 and v187.Travel + (v187.Fade or 0) > v188 then
                if not v187.A0 then
                    makeStreak(v187);
                end;

                local math_clamp_ret = math.clamp(v188 / v187.Travel, 0, 1);
                local math_clamp_ret2 = math.clamp((v188 - v187.Travel) / v187.Fade, 0, 1);
                local v191 = 1 - math_clamp_ret2;
                v187.A0.WorldPosition = v190:Lerp(v187.To, math_clamp_ret2);
                v187.A1.WorldPosition = v190:Lerp(v187.To, math_clamp_ret);
                v187.Soft.Transparency = NumberSequence.new(1 - v187.SoftStrength * 0.35 * v191, 1 - v187.SoftStrength * v191);
                v187.Core.Transparency = NumberSequence.new(1 - v187.CoreStrength * 0.35 * v191, 1 - v187.CoreStrength * v191);
                v189 = i;
            else
                endStreak(v187);
                table.remove(u176, i);
                v189 = i;
            end;
        else
            v189 = i;
        end;
    end;

    if #u176 == 0 then
        u176 = {};

        if u177 then
            u177:Disconnect();
            u177 = nil;
        end;

        if u178 then
            u178:Destroy();
            u178 = nil;
        end;

        u179 = nil;
    end;
end;

local function onEndShow(p192) -- Line: 1475
    -- upvalues: u5 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), u6 (ref), u176 (ref), u177 (ref), RunService (copy), shotStep (copy), endStreak (copy), u178 (ref), u179 (ref)
    local v193 = (tonumber(p192.Start) or workspace:GetServerTimeNow()) + (os.clock() - workspace:GetServerTimeNow());
    local v194 = {};

    for i, v in pairs(u5) do
        local v195;

        if type(p192[i]) == "number" then
            v195 = p192[i];
        else
            v195 = v;
        end;

        v194[i] = v195;
    end;

    local v196;

    if typeof(p192.GlowColor) == "Color3" then
        v196 = p192.GlowColor;
    else
        v196 = Color3_fromRGB_ret3;
    end;

    v194.GlowColor = v196;
    local v197;

    if typeof(p192.ShotColor) == "Color3" then
        v197 = p192.ShotColor;
    else
        v197 = Color3_fromRGB_ret4;
    end;

    v194.ShotColor = v197;
    local v198;

    if typeof(p192.ShotCoreColor) == "Color3" then
        v198 = p192.ShotCoreColor;
    else
        v198 = Color3_fromRGB_ret5;
    end;

    v194.ShotCoreColor = v198;

    if u6 then
        u6.Glow = {
            Clock = v193,
            Seconds = math.max(0, v194.Glow),
            Color = v194.GlowColor,
            Strength = v194.GlowStrength,
            Swell = v194.GlowSwell,
            Light = math.max(0, v194.GlowLight),
            LightRange = v194.GlowLightRange
        };
    end;

    if type(p192.Shots) ~= "table" then
        return;
    end;

    local math_clamp_ret = math.clamp(v194.Travel, 0.01, 5);
    local v199;

    if typeof(p192.From) == "Vector3" then
        v199 = p192.From;
    else
        v199 = nil;
    end;

    for _, v in ipairs(p192.Shots) do
        if #u176 >= 400 then
            break;
        end;

        if type(v) == "table" then
            local v200 = tonumber(v[1]);
            local v201 = tonumber(v[2]);
            local v202 = tonumber(v[3]);

            if v200 and (v201 and v202) then
                local v203 = {
                    From = v199,
                    To = Vector3.new(v200, v201, v202)
                };
                local v204 = tonumber(v[4]) or 0;
                v203.Clock = v193 + math.max(0, v204);
                v203.Travel = math_clamp_ret;
                v203.Look = v194;
                table.insert(u176, v203);
            end;
        end;
    end;

    if #u176 > 0 and not u177 then
        u177 = RunService.Heartbeat:Connect(function() -- Line: 1522
            -- upvalues: shotStep (ref), u176 (ref), endStreak (ref), u177 (ref), u178 (ref), u179 (ref)
            local success, result = pcall(shotStep);

            if not success then
                warn("[BrambleAnomaly] beams: " .. tostring(result));

                for _, v in ipairs(u176) do
                    pcall(endStreak, v);
                end;

                u176 = {};

                if u177 then
                    u177:Disconnect();
                    u177 = nil;
                end;

                if u178 then
                    u178:Destroy();
                    u178 = nil;
                end;

                u179 = nil;
            end;
        end);
    end;
end;

local u205 = {};
local u206 = {};
local u207 = nil;

local function drawMass(p208, p209, p210, p211) -- Line: 1580
    local v212 = p208.Tint + p208.TintPulse * (math.sin(p210 * 6.283185307179586 / p208.PulseSeconds) * 0.5 + 0.5);
    local math_clamp_ret = math.clamp(v212, 0, 1);
    local v213 = math_clamp_ret >= 0.75;
    local v214 = 6.283185307179586 / p208.SwaySeconds;

    for _, v in ipairs(p208.Parts) do
        local v215 = p210 * v214 + v.Phase;
        local math_sin_ret = math.sin(v215);
        local v216 = p209 + v.Rel + p208.Across * (math_sin_ret * p208.Sway);
        local math_cos_ret = math.cos(v215);
        local v217 = math.abs(math_cos_ret) * p208.Sway * 0.35;
        local v218 = v216 + Vector3.new(0, v217, 0);
        local Part = v.Part;
        Part.CFrame = CFrame.new(v218) * CFrame.Angles(0, math_sin_ret * 0.2, 0) * v.Rot;
        Part.Color = v.Color:Lerp(p208.Color, math_clamp_ret);
        local v219;

        if v213 then
            v219 = Enum.Material.Neon;
        else
            v219 = v.Material;
        end;

        if Part.Material ~= v219 then
            Part.Material = v219;
        end;

        Part.Transparency = 1 - v.Solid * p211;
    end;
end;

local function clearMasses() -- Line: 1597
    -- upvalues: u205 (copy), u206 (copy), u207 (ref)
    for _, v in pairs(u205) do
        pcall(function() -- Line: 1599
            -- upvalues: v (copy)
            v.Holder:Destroy();
        end);
    end;

    table.clear(u205);

    for _, v in ipairs(u206) do
        pcall(function() -- Line: 1603
            -- upvalues: v (copy)
            v.Holder:Destroy();
        end);
    end;

    table.clear(u206);

    if u207 then
        u207:Disconnect();
        u207 = nil;
    end;
end;

local function massStep() -- Line: 1609
    -- upvalues: u205 (copy), drawMass (copy), u206 (copy), u207 (ref)
    local ServerTimeNow = workspace:GetServerTimeNow();

    for i, v in pairs(u205) do
        local v220 = ServerTimeNow - v.Start;
        local v221 = math.max(0, v220) * v.Speed;

        if v.Dist <= v221 then
            v.Holder:Destroy();
            u205[i] = nil;
        else
            local v222 = math.clamp(v220 / v.Appear, 0, 1) * math.clamp((v.Dist - v221) / (v.Speed * v.Fade), 0, 1);
            drawMass(v, v.From + v.Dir * v221, math.max(0, v220), v222);

            if v.Emitter then
                v.Emitter.CFrame = CFrame.new(v.From + v.Dir * v221);
                local math_clamp_ret = math.clamp((v.Dist - v221) / (v.Speed * v.Fade), 0, 1);

                if v.Sound then
                    v.Sound.Volume = v.SoundVolume * math_clamp_ret;
                end;

                if v.Sound2 then
                    v.Sound2.Volume = v.Sound2Volume * math_clamp_ret;
                end;
            end;
        end;
    end;

    local os_clock_ret = os.clock();

    for i = #u206, 1, -1 do
        local v223 = u206[i];
        local v224 = os_clock_ret - v223.Born;
        local v225;

        if v223.Seconds + v223.Fade <= v224 then
            v223.Holder:Destroy();
            table.remove(u206, i);
            v225 = i;
        else
            local Character = v223.Player.Character;

            if Character then
                Character = Character:FindFirstChild("HumanoidRootPart");
            end;

            if Character then
                v223.At = Vector3.new(Character.Position.X, v223.At.Y, Character.Position.Z);
            end;

            local v226 = math.clamp(v224 / 0.1, 0, 1) * math.clamp((v223.Seconds + v223.Fade - v224) / v223.Fade, 0, 1);
            drawMass(v223, v223.At, v224, v226);
            v225 = i;
        end;
    end;

    if next(u205) == nil and (#u206 == 0 and u207) then
        u207:Disconnect();
        u207 = nil;
    end;
end;

local function startMasses() -- Line: 1658
    -- upvalues: u207 (ref), RunService (copy), massStep (copy)
    if u207 then
        return;
    end;

    local u227 = false;
    u207 = RunService.RenderStepped:Connect(function() -- Line: 1661
        -- upvalues: massStep (ref), u227 (ref)
        local success, result = pcall(massStep);

        if not (success or u227) then
            u227 = true;
            warn("[BrambleAnomaly] wave: " .. tostring(result));
        end;
    end);
end;

local function copyPiece(p228, p229, p230) -- Line: 1671
    local v231 = p228:Clone();
    v231.Anchored = true;
    v231.CanCollide = false;
    v231.CanTouch = false;
    v231.CanQuery = false;
    v231.CastShadow = false;
    v231.Size = p229;
    v231.LocalTransparencyModifier = 0;
    v231.Transparency = 1;
    v231.Parent = p230;

    return v231;
end;

local function number(p232, p233, p234) -- Line: 1685
    if type(p232) ~= "number" then
        p232 = p233;
    end;

    if p234 then
        return math.max(p234, p232);
    end;

    return p232;
end;

local u235 = {
    StepId = "rbxassetid://109524864572900",
    StepVolume = 0.8,
    StepSpeed = 1,
    StepSpread = 0.06,
    StepEvery = 0.15,
    StepForEveryone = false,
    BreakId = "rbxassetid://131962433464026",
    BreakVolume = 1,
    BreakSpeed = 1,
    BreakSpread = 0.06,
    BreakStart = 0.04,
    BreakEvery = 0.05,
    GrowId = "rbxassetid://126886649024036",
    GrowVolume = 0.65,
    GrowSpeed = 1,
    GrowStart = 0.35,
    GrowEvery = 0.05,
    Full = 20,
    Reach = 150,
    AtOnce = 4,
    WaveId2 = "rbxassetid://136776016312042"
};
local u236 = nil;

local function stopSounds() -- Line: 1736
    -- upvalues: u236 (ref), Debris (copy)
    if u236 then
        local u237 = u236;
        u236 = nil;
        pcall(function() -- Line: 1740
            -- upvalues: Debris (ref), u237 (copy)
            Debris:AddItem(u237.Holder, 3);
        end);
    end;
end;

local function unseenPart(p238, p239) -- Line: 1745
    local Part = Instance.new("Part");
    Part.Name = p238;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.CFrame = CFrame.new(p239);

    return Part;
end;

local function readySounds(p240) -- Line: 1761
    -- upvalues: u236 (ref), Debris (copy), u235 (copy), u6 (ref)
    if u236 then
        local u241 = u236;
        u236 = nil;
        pcall(function() -- Line: 1740
            -- upvalues: Debris (ref), u241 (copy)
            Debris:AddItem(u241.Holder, 3);
        end);
    end;

    local u242 = {};

    for i, v in pairs(u235) do
        local v243;

        if type(p240) == "table" then
            v243 = p240[i];
        else
            v243 = nil;
        end;

        if typeof(v243) ~= typeof(v) then
            v243 = v;
        end;

        u242[i] = v243;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "BrambleSounds";
    local v244 = {
        Holder = Folder,
        Set = u242,
        Voices = {},
        Next = {},
        Last = {},
        LastVoice = {}
    };
    local u245 = u6 and u6.Centre or Vector3.new(0, 0, 0);

    local function sound(p246, p247, p248) -- Line: 1773
        local Sound = Instance.new("Sound");
        Sound.Name = p246;
        Sound.SoundId = p247;
        Sound.Volume = 0;
        Sound.Parent = p248;

        return Sound;
    end;

    local function wanted(p249) -- Line: 1781
        -- upvalues: u242 (copy)
        local v250;

        if u242[p249 .. "Id"] == "" or u242[p249 .. "Volume"] <= 0 then
            v250 = false;
        else
            v250 = u242[p249 .. "Speed"] > 0;
        end;

        return v250;
    end;

    local function voices(p251) -- Line: 1785
        -- upvalues: u242 (copy), u245 (copy), Folder (copy)
        local math_floor_ret = math.floor(u242.AtOnce);
        local v252 = {};

        for i = 1, math.clamp(math_floor_ret, 1, 8) do
            local Part = Instance.new("Part");
            Part.Name = p251 .. i;
            Part.Size = Vector3.new(0.2, 0.2, 0.2);
            Part.Transparency = 1;
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanTouch = false;
            Part.CanQuery = false;
            Part.CastShadow = false;
            Part.CFrame = CFrame.new(u245);
            local v253 = u242[p251 .. "Id"];
            local Sound = Instance.new("Sound");
            Sound.Name = "Bramble" .. p251 .. "Sound";
            Sound.SoundId = v253;
            Sound.Volume = 0;
            Sound.Parent = Part;
            Sound.RollOffMode = Enum.RollOffMode.Linear;
            Sound.RollOffMinDistance = math.max(0, u242.Full);
            Sound.RollOffMaxDistance = math.max(u242.Full + 1, u242.Reach);
            Part.Parent = Folder;
            table.insert(v252, {
                Part = Part,
                Sound = Sound
            });
            local _ = i;
        end;

        return v252;
    end;

    local v254;

    if u242.StepId == "" or u242.StepVolume <= 0 then
        v254 = false;
    else
        v254 = u242.StepSpeed > 0;
    end;

    if v254 then
        local StepId = u242.StepId;
        local Sound = Instance.new("Sound");
        Sound.Name = "BrambleStepSound";
        Sound.SoundId = StepId;
        Sound.Volume = 0;
        Sound.Parent = Folder;
        v244.Step = Sound;

        if u242.StepForEveryone then
            v244.Voices.Step = voices("Step");
        end;
    end;

    local v255;

    if u242.BreakId == "" or u242.BreakVolume <= 0 then
        v255 = false;
    else
        v255 = u242.BreakSpeed > 0;
    end;

    if v255 then
        v244.Voices.Break = voices("Break");
    end;

    local v256;

    if u242.GrowId == "" or u242.GrowVolume <= 0 then
        v256 = false;
    else
        v256 = u242.GrowSpeed > 0;
    end;

    if v256 then
        v244.Voices.Grow = voices("Grow");
    end;

    if u242.WaveId2 ~= "" then
        local WaveId2 = u242.WaveId2;
        local Sound = Instance.new("Sound");
        Sound.Name = "BrambleWaveSound2Kept";
        Sound.SoundId = WaveId2;
        Sound.Volume = 0;
        Sound.Parent = Folder;
    end;

    Folder.Parent = workspace:FindFirstChild("Particles") or workspace;
    u236 = v244;
end;

local function playSound(p257, p258) -- Line: 1817
    -- upvalues: u236 (ref)
    local v259 = u236;

    if not v259 then
        return;
    end;

    local Set = v259.Set;
    local v260;

    if p258 then
        v260 = p257 .. "Placed";
    else
        v260 = p257;
    end;

    local os_clock_ret = os.clock();

    if os_clock_ret - (v259.Last[v260] or -1000) < math.max(0, Set[p257 .. "Every"] or 0) then
        local v261;

        if p258 then
            v261 = v259.LastVoice[v260];
        else
            v261 = p258;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;

        if v261 and workspace_CurrentCamera then
            local Position = workspace_CurrentCamera.CFrame.Position;

            if (p258 - Position).Magnitude < (v261.Part.Position - Position).Magnitude then
                v261.Part.CFrame = CFrame.new(p258);
            end;
        end;

        return;
    end;

    local v262;

    if p258 then
        local v263 = v259.Voices[p257];

        if not v263 then
            return;
        end;

        local v264 = (v259.Next[p257] or 0) % #v263 + 1;
        v259.Next[p257] = v264;
        v263[v264].Part.CFrame = CFrame.new(p258);
        v262 = v263[v264].Sound;
        v259.LastVoice[v260] = v263[v264];
    else
        v262 = v259[p257];
    end;

    if not v262 then
        return;
    end;

    v259.Last[v260] = os_clock_ret;
    local math_clamp_ret = math.clamp(Set[p257 .. "Spread"] or 0, 0, 0.5);
    v262.Volume = math.clamp(Set[p257 .. "Volume"], 0, 10);
    local v265 = Set[p257 .. "Speed"] * (1 + (math.random() * 2 - 1) * math_clamp_ret);
    v262.PlaybackSpeed = math.clamp(v265, 0.1, 4);
    local v266 = Set[p257 .. "Start"];

    if v266 and v266 > 0.02 then
        v262.PlaybackRegion = NumberRange.new(v266, v266 + 600);
        v262.PlaybackRegionsEnabled = true;
    end;

    v262:Play();
end;

local function onSound(p267) -- Line: 1861
    -- upvalues: LocalPlayer (copy), playSound (copy)
    local Kind = p267.Kind;

    if Kind == "Step" then
        if p267.UserId == nil or p267.UserId == LocalPlayer.UserId then
            playSound("Step", nil);

            return;
        end;

        if typeof(p267.Pos) == "Vector3" then
            playSound("Step", p267.Pos);
        end;
    elseif (Kind == "Break" or Kind == "Grow") and typeof(p267.Pos) == "Vector3" then
        playSound(Kind, p267.Pos);
    end;
end;

local function onWave(u268) -- Line: 1881
    -- upvalues: u69 (copy), u205 (copy), Color3_fromRGB_ret6 (copy), u207 (ref), RunService (copy), massStep (copy)
    if typeof(u268.From) ~= "Vector3" or (typeof(u268.Dir) ~= "Vector3" or type(u268.ID) ~= "number") then
        return;
    end;

    if type(u268.Dist) ~= "number" or (type(u268.Speed) ~= "number" or type(u268.Start) ~= "number") then
        return;
    end;

    local Vector3_new_ret = Vector3.new(u268.Dir.X, 0, u268.Dir.Z);

    if Vector3_new_ret.Magnitude < 0.01 then
        return;
    end;

    local Unit = Vector3_new_ret.Unit;
    local v269 = nil;
    local v270 = nil;

    for i, v in pairs(u69) do
        if i.Parent and (#v.Parts > 0 and i:GetAttribute("BrambleID") == u268.Bramble) then
            v270 = u268.From;
            v269 = v;
            break;
        end;
    end;

    if not v269 then
        for i, v in pairs(u69) do
            if i.Parent and #v.Parts > 0 then
                v269 = v;
                local v271 = v269;
                local v272 = v269;
                v269 = v271;
                v272 = v271;
                local v273 = Vector3.new(0, 0, 0);

                for _, v2 in ipairs(v.Parts) do
                    v273 = v273 + v2.CFrame.Position;
                end;

                local v274 = v273 / #v271.Parts;
                v270 = Vector3.new(v274.X, u268.From.Y, v274.Z);
                break;
            end;
        end;
    end;

    if not v269 then
        return;
    end;

    if u205[u268.ID] then
        pcall(function() -- Line: 1913
            -- upvalues: u205 (ref), u268 (copy)
            u205[u268.ID].Holder:Destroy();
        end);
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "BrambleWave";
    local Vector3_new_ret2 = Vector3.new(-Unit.Z, 0, Unit.X);
    local v275 = {
        Holder = Folder,
        Start = u268.Start,
        From = u268.From,
        Dir = Unit,
        Across = Vector3_new_ret2,
        Dist = math.max(1, u268.Dist),
        Speed = math.max(1, u268.Speed)
    };
    local v276;

    if typeof(u268.Color) == "Color3" then
        v276 = u268.Color;
    else
        v276 = Color3_fromRGB_ret6;
    end;

    v275.Color = v276;
    local Tint = u268.Tint;
    v275.Tint = type(Tint) ~= "number" and 0.45 or Tint;
    local TintPulse = u268.TintPulse;
    v275.TintPulse = type(TintPulse) ~= "number" and 0.45 or TintPulse;
    local PulseSeconds = u268.PulseSeconds;
    local v277 = type(PulseSeconds) ~= "number" and 0.35 or PulseSeconds;
    v275.PulseSeconds = math.max(0.05, v277);
    local Sway = u268.Sway;
    local v278 = type(Sway) ~= "number" and 0.7 or Sway;
    v275.Sway = math.max(0, v278);
    local SwaySeconds = u268.SwaySeconds;
    local v279 = type(SwaySeconds) ~= "number" and 0.45 or SwaySeconds;
    v275.SwaySeconds = math.max(0.05, v279);
    local Appear = u268.Appear;
    local v280 = type(Appear) ~= "number" and 0.2 or Appear;
    v275.Appear = math.max(0.01, v280);
    local Fade = u268.Fade;
    local v281 = type(Fade) ~= "number" and 0.3 or Fade;
    v275.Fade = math.max(0.01, v281);
    v275.Parts = {};

    for _, v in ipairs(v269.Parts) do
        if v.Part.Parent then
            local v282 = v.CFrame.Position - v270;
            local Size = v.Size;
            local v283 = v.Part:Clone();
            v283.Anchored = true;
            v283.CanCollide = false;
            v283.CanTouch = false;
            v283.CanQuery = false;
            v283.CastShadow = false;
            v283.Size = Size;
            v283.LocalTransparencyModifier = 0;
            v283.Transparency = 1;
            v283.Parent = Folder;
            v283.Color = v.Color;
            v283.Material = v.Material;
            local Parts = v275.Parts;
            local v284 = {
                Part = v283,
                Rel = v282,
                Rot = v.CFrame.Rotation,
                Color = v.Color,
                Material = v.Material,
                Solid = 1 - v.Part.Transparency,
                Phase = v282:Dot(Unit) * 0.45 + v282:Dot(Vector3_new_ret2) * 0.3
            };
            table.insert(Parts, v284);
        end;
    end;

    if type(u268.Sound) == "string" and u268.Sound ~= "" then
        local Part = Instance.new("Part");
        Part.Name = "Emitter";
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.Transparency = 1;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanTouch = false;
        Part.CanQuery = false;
        Part.CastShadow = false;
        Part.CFrame = CFrame.new(v275.From);
        Part.Parent = Folder;
        local Sound = Instance.new("Sound");
        Sound.Name = "BrambleWaveSound";
        Sound.SoundId = u268.Sound;
        local SoundVolume = u268.SoundVolume;
        local v285 = type(SoundVolume) ~= "number" and 0.4 or SoundVolume;
        local math_max_ret = math.max(0, v285);
        Sound.Volume = math.clamp(math_max_ret, 0, 10);
        Sound.RollOffMode = Enum.RollOffMode.Linear;
        local SoundFull = u268.SoundFull;
        local v286 = type(SoundFull) ~= "number" and 20 or SoundFull;
        Sound.RollOffMinDistance = math.max(0, v286);
        local SoundReach = u268.SoundReach;
        local v287 = type(SoundReach) ~= "number" and 150 or SoundReach;
        Sound.RollOffMaxDistance = math.max(1, v287);
        Sound.Parent = Part;
        v275.Emitter = Part;
        v275.Sound = Sound;
        v275.SoundVolume = Sound.Volume;
    end;

    if type(u268.Sound2) == "string" and u268.Sound2 ~= "" then
        local Sound2Volume = u268.Sound2Volume;
        local v288 = type(Sound2Volume) ~= "number" and 0.37 or Sound2Volume;

        if math.max(0, v288) > 0 then
            if not v275.Emitter then
                local From = v275.From;
                local Part = Instance.new("Part");
                Part.Name = "Emitter";
                Part.Size = Vector3.new(0.2, 0.2, 0.2);
                Part.Transparency = 1;
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanTouch = false;
                Part.CanQuery = false;
                Part.CastShadow = false;
                Part.CFrame = CFrame.new(From);
                v275.Emitter = Part;
                v275.Emitter.Parent = Folder;
            end;

            local Sound = Instance.new("Sound");
            Sound.Name = "BrambleWaveSound2";
            Sound.SoundId = u268.Sound2;
            local Sound2Volume2 = u268.Sound2Volume;
            local v289 = type(Sound2Volume2) ~= "number" and 0.37 or Sound2Volume2;
            local math_max_ret = math.max(0, v289);
            Sound.Volume = math.clamp(math_max_ret, 0, 10);
            Sound.RollOffMode = Enum.RollOffMode.Linear;
            local SoundFull = u268.SoundFull;
            local v290 = type(SoundFull) ~= "number" and 20 or SoundFull;
            Sound.RollOffMinDistance = math.max(0, v290);
            local SoundReach = u268.SoundReach;
            local v291 = type(SoundReach) ~= "number" and 150 or SoundReach;
            Sound.RollOffMaxDistance = math.max(1, v291);
            Sound.Parent = v275.Emitter;
            v275.Sound2 = Sound;
            v275.Sound2Volume = Sound.Volume;
        end;
    end;

    Folder.Parent = workspace:FindFirstChild("Particles") or workspace;
    u205[u268.ID] = v275;

    if not u207 then
        local u292 = false;
        u207 = RunService.RenderStepped:Connect(function() -- Line: 1661
            -- upvalues: massStep (ref), u292 (ref)
            local success, result = pcall(massStep);

            if not (success or u292) then
                u292 = true;
                warn("[BrambleAnomaly] wave: " .. tostring(result));
            end;
        end);
    end;

    if v275.Sound then
        v275.Sound:Play();
    end;

    if v275.Sound2 then
        v275.Sound2:Play();
    end;
end;

local u293 = 0;
local u294 = false;

local function stunStep() -- Line: 2033
    -- upvalues: u293 (ref), u294 (ref), RunService (copy), Players (copy)
    if u293 <= os.clock() then
        u294 = false;
        RunService:UnbindFromRenderStep("BrambleWaveStun");

        return;
    end;

    local LocalPlayer2 = Players.LocalPlayer;

    if LocalPlayer2 then
        LocalPlayer2 = LocalPlayer2.Character;
    end;

    if LocalPlayer2 then
        LocalPlayer2 = LocalPlayer2:FindFirstChildOfClass("Humanoid");
    end;

    if LocalPlayer2 then
        LocalPlayer2:Move(Vector3.new(0, 0, 0), false);
        LocalPlayer2.Jump = false;
    end;
end;

local function stun(p295) -- Line: 2048
    -- upvalues: u293 (ref), u294 (ref), RunService (copy), stunStep (copy)
    local v296 = os.clock() + p295;
    u293 = math.max(u293, v296);

    if u294 then
        return;
    end;

    u294 = true;
    RunService:BindToRenderStep("BrambleWaveStun", Enum.RenderPriority.Input.Value + 1, function() -- Line: 2053
        -- upvalues: stunStep (ref), u294 (ref), RunService (ref)
        if not pcall(stunStep) then
            u294 = false;
            pcall(function() -- Line: 2057
                -- upvalues: RunService (ref)
                RunService:UnbindFromRenderStep("BrambleWaveStun");
            end);
        end;
    end);
end;

local function onWaveHit(p297) -- Line: 2063
    -- upvalues: Players (copy), stun (copy), u205 (copy), u206 (copy), u207 (ref), RunService (copy), massStep (copy)
    local Seconds = p297.Seconds;
    local v298 = type(Seconds) ~= "number" and 1 or Seconds;
    local math_clamp_ret = math.clamp(v298, 0, 10);
    local v299;

    if type(p297.UserId) == "number" then
        v299 = Players:GetPlayerByUserId(p297.UserId);
    else
        v299 = false;
    end;

    if not v299 or math_clamp_ret <= 0 then
        return;
    end;

    if v299 == Players.LocalPlayer then
        stun(math_clamp_ret);
    end;

    local v300 = u205[p297.Wave];

    if not v300 or typeof(p297.At) ~= "Vector3" then
        return;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "BrambleClump";
    local v301 = {
        Holder = Folder,
        Player = v299,
        At = p297.At,
        Born = os.clock(),
        Seconds = math_clamp_ret,
        Fade = v300.Fade,
        Across = v300.Across,
        Color = v300.Color,
        Tint = v300.Tint,
        TintPulse = v300.TintPulse,
        PulseSeconds = v300.PulseSeconds,
        Sway = v300.Sway * 0.45,
        SwaySeconds = v300.SwaySeconds,
        Parts = {}
    };

    for _, v in ipairs(v300.Parts) do
        local v302 = v.Part.Size * 0.65;
        local v303 = v.Part:Clone();
        v303.Anchored = true;
        v303.CanCollide = false;
        v303.CanTouch = false;
        v303.CanQuery = false;
        v303.CastShadow = false;
        v303.Size = v302;
        v303.LocalTransparencyModifier = 0;
        v303.Transparency = 1;
        v303.Parent = Folder;
        local Parts = v301.Parts;
        local v304 = {
            Part = v303,
            Rel = Vector3.new(v.Rel.X * 0.45, v.Rel.Y * 0.65, v.Rel.Z * 0.45),
            Rot = v.Rot,
            Color = v.Color,
            Material = v.Material,
            Solid = v.Solid,
            Phase = v.Phase
        };
        table.insert(Parts, v304);
    end;

    Folder.Parent = workspace:FindFirstChild("Particles") or workspace;
    table.insert(u206, v301);

    if u207 then
        return;
    end;

    local u305 = false;
    u207 = RunService.RenderStepped:Connect(function() -- Line: 1661
        -- upvalues: massStep (ref), u305 (ref)
        local success, result = pcall(massStep);

        if not (success or u305) then
            u305 = true;
            warn("[BrambleAnomaly] wave: " .. tostring(result));
        end;
    end);
end;

local function stop(p306) -- Line: 2114
    -- upvalues: clearMasses (copy), u236 (ref), Debris (copy), u6 (ref), popBubble (copy), TweenService (copy)
    clearMasses();

    if u236 then
        local u307 = u236;
        u236 = nil;
        pcall(function() -- Line: 1740
            -- upvalues: Debris (ref), u307 (copy)
            Debris:AddItem(u307.Holder, 3);
        end);
    end;

    if not u6 then
        return;
    end;

    local u308 = u6;
    u6 = nil;

    if u308.Conn then
        u308.Conn:Disconnect();
    end;

    for _, v in pairs(u308.Bars) do
        pcall(function() -- Line: 2128
            -- upvalues: v (copy)
            v.Gui:Destroy();
        end);
    end;

    if u308.Label then
        u308.Label.Anchor:Destroy();
    end;

    if u308.Bubble then
        if p306 then
            pcall(popBubble, u308);
        end;

        u308.Bubble:Destroy();
    end;

    if u308.Glow and u308.Glow.Part then
        u308.Glow.Part:Destroy();
    end;

    if u308.Rose then
        if p306 then
            pcall(function() -- Line: 2150
                -- upvalues: u308 (copy), TweenService (ref)
                for _, child in ipairs(u308.Rose:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        child.Enabled = false;
                    end;
                end;

                TweenService:Create(u308.Rose, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Size = u308.Rose.Size * 0.05
                }):Play();
            end);
            Debris:AddItem(u308.Rose, 0.3);

            return;
        end;

        u308.Rose:Destroy();
    end;
end;

local function step() -- Line: 2164
    -- upvalues: drawRose (copy), syncBrambles (copy), u6 (ref), stop (copy)
    drawRose((os.clock()));
    syncBrambles();
    local Happenings = workspace:FindFirstChild("Happenings");

    if Happenings then
        Happenings = Happenings:FindFirstChild("BrambleAnomaly");
    end;

    if Happenings then
        u6.FolderSeen = true;

        return;
    end;

    if u6.FolderSeen then
        stop(false);
    end;
end;

local function start(p309) -- Line: 2180
    -- upvalues: u6 (ref), stop (copy), u4 (copy), u73 (ref), u74 (ref), u70 (ref), RunService (copy), vineStep (copy), makeBubble (copy), readySounds (copy), makeLabel (copy), step (copy)
    if u6 then
        stop(false);
    end;

    if typeof(p309.Centre) ~= "Vector3" or type(p309.TimeLeft) ~= "number" then
        return;
    end;

    local v310 = {};

    for i, v in pairs(u4) do
        local v311;

        if type(p309[i]) == "number" then
            v311 = p309[i];
        else
            v311 = v;
        end;

        v310[i] = v311;
    end;

    local v312 = {
        Bubble = nil,
        Rose = nil,
        RoseSize = Vector3.new(1, 1, 1),
        RoseLength = 1,
        Label = nil,
        FolderSeen = false,
        Set = v310,
        Centre = p309.Centre
    };
    local v313;

    if type(p309.EndTime) == "number" then
        v313 = p309.EndTime;
    else
        v313 = workspace:GetServerTimeNow() + p309.TimeLeft;
    end;

    v312.EndTime = v313;
    local v314;

    if type(p309.Duration) == "number" then
        v314 = p309.Duration;
    else
        v314 = p309.TimeLeft;
    end;

    v312.Duration = math.max(1, v314);
    v312.Name = type(p309.Name) ~= "string" and "Rosebud" or p309.Name;
    local v315;

    if typeof(p309.BubbleColor) == "Color3" then
        v315 = p309.BubbleColor;
    else
        v315 = nil;
    end;

    v312.BubbleColor = v315;
    local v316;

    if type(p309.BubbleReflectance) == "number" then
        v316 = p309.BubbleReflectance;
    else
        v316 = nil;
    end;

    v312.BubbleReflectance = v316;
    v312.BrambleName = type(p309.BrambleName) ~= "string" and "Bramble" or p309.BrambleName;
    v312.Born = os.clock();
    v312.Bars = {};
    v312.RoseUp = CFrame.new();
    u6 = v312;
    u73 = false;
    u74 = os.clock();

    if not u70 then
        local u317 = false;
        u70 = RunService.RenderStepped:Connect(function() -- Line: 1326
            -- upvalues: vineStep (ref), u317 (ref)
            local success, result = pcall(vineStep);

            if not (success or u317) then
                u317 = true;
                warn("[BrambleAnomaly] vines: " .. tostring(result));
            end;
        end);
    end;

    u6.Bubble = makeBubble();
    u6.Bubble.Parent = workspace:FindFirstChild("Particles") or workspace;
    local success, result = pcall(readySounds, p309.Sounds);

    if not success then
        warn("[BrambleAnomaly] sounds: " .. tostring(result));
    end;

    local success2, result2 = pcall(makeLabel);

    if success2 then
        u6.Label = result2;
    else
        warn("[BrambleAnomaly] label: " .. tostring(result2));
    end;

    local u318 = u6;
    u6.Conn = RunService.Heartbeat:Connect(function() -- Line: 2233
        -- upvalues: u6 (ref), u318 (copy), step (ref)
        if u6 ~= u318 then
            return;
        end;

        local success3, result3 = pcall(step);

        if not (success3 or u318.Warned) then
            u318.Warned = true;
            warn("[BrambleAnomaly] " .. tostring(result3));
        end;
    end);
end;

local function onMessage(p319) -- Line: 2244
    -- upvalues: start (copy), clearMasses (copy), onEndShow (copy), onWave (copy), onWaveHit (copy), onThornPulse (copy), onRecover (copy), onSound (copy), stop (copy)
    if type(p319) ~= "table" then
        return;
    end;

    if p319.Action == "Start" then
        start(p319);

        return;
    end;

    if p319.Action == "EndShow" then
        clearMasses();
        onEndShow(p319);

        return;
    end;

    if p319.Action == "Wave" then
        onWave(p319);

        return;
    end;

    if p319.Action == "WaveHit" then
        onWaveHit(p319);

        return;
    end;

    if p319.Action == "ThornPulse" then
        onThornPulse(p319);

        return;
    end;

    if p319.Action == "Recover" then
        onRecover(p319);

        return;
    end;

    if p319.Action == "Sound" then
        onSound(p319);

        return;
    end;

    if p319.Action == "End" then
        stop(true);
    end;
end;

pcall(function() -- Line: 2277
    -- upvalues: Events (copy), onMessage (copy)
    Events.ClientListen("BrambleAnomalyEvent", function(p320) -- Line: 2281
        -- upvalues: onMessage (ref)
        local success, result = pcall(onMessage, p320);

        if not success then
            warn("[BrambleAnomaly] " .. tostring(result));
        end;
    end);
end);

return {};