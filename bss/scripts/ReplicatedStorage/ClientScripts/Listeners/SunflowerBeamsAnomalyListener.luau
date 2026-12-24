-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local Events = require(game.ReplicatedStorage.Events);
local u1 = nil;
local u2 = nil;
pcall(function() -- Line: 82
    -- upvalues: u1 (ref)
    u1 = require(game.ReplicatedStorage.Gui.RadialTimer);
end);
pcall(function() -- Line: 83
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
    GoodColor = Color3.fromRGB(255, 238, 200),
    GoodBeamStrength = 0.67,
    GoodBeamGlow = 0.6,
    GoodCoreColor = Color3.fromRGB(255, 250, 235),
    GoodCoreStrength = 0.23,
    GoodCircleColor = Color3.fromRGB(255, 236, 190),
    GoodCircleStrength = 0.36,
    GoodCircleGlow = 0.4,
    GoodLampGlowColor = Color3.fromRGB(255, 240, 205),
    BadColor = Color3.fromRGB(255, 12, 30),
    BadBeamStrength = 0.72,
    BadBeamGlow = 0.35,
    BadCoreColor = Color3.fromRGB(255, 110, 100),
    BadCoreStrength = 0.26,
    BadCircleColor = Color3.fromRGB(255, 10, 26),
    BadCircleStrength = 0.44,
    BadCircleGlow = 0.4,
    BadLampGlowColor = Color3.fromRGB(255, 40, 34),
    CircleRadius = 13.5,
    CircleBase = 12,
    CircleResize = 5,
    ShotFade = 0.25,
    ShotWidth = 2.2,
    ShotWidthAtFlower = 1.2,
    ShotStrength = 0.3,
    ShotCoreWidth = 0.6,
    ShotCoreStrength = 0.75,
    ShotGlow = 0.7,
    CircleAbove = 0.2,
    CircleShape = { { 0, 0.85 }, { 0.8, 0.85 }, { 0.9, 1 }, { 0.95, 0.85 }, { 1, 0 } },
    BeamFade = { { 0, 1 }, { 0.125, 0.87 }, { 0.25, 0.78 }, { 0.5, 0.67 }, { 0.75, 0.6 }, { 1, 0.56 } },
    CoreFade = { { 0, 1 }, { 0.125, 0.6 }, { 0.25, 0.35 }, { 0.5, 0.12 }, { 0.75, 0.03 }, { 1, 0 } },
    CoreWidth = 0.22,
    BeamLayers = { 1, 0.986, 0.961, 0.921, 0.866, 0.792, 0.692, 0.553, 0.329 },
    BeamSides = 24,
    BeamInnerSides = 16,
    CoreSides = 12,
    BeamStart = 0.93,
    LampGlowSize = 1.3,
    LampGlowTransparency = 0.84,
    SwapFlare = 1.6,
    SwapFlareSeconds = 0.4,
    SwapSpotlightFlash = false,
    EnrageFlare = 1.6,
    EnrageFlicker = 9,
    ShootSeconds = 0.5,
    Grace = 1.5,
    BarHeight = 8,
    BarScale = 1,
    BarMaxDistance = 250,
    BarShrinkUntil = 0,
    EndFade = 0.5,
    BuzzSoundId = "rbxassetid://11746153629",
    BuzzVolume = 0.25,
    BuzzSpeedGood = 0.7,
    BuzzSpeedBad = 0.55,
    BuzzNear = 20,
    BuzzFar = 120,
    ChaseLineWidth = 0.7,
    ChaseLineStrength = 0.6,
    PulseBlinkSeconds = 2,
    PulseBlinkFrom = 2,
    PulseBlinkTo = 12,
    PulseCoolStrength = 0.35,
    PulseShotTravel = 0.12,
    PulseDiskThickness = 0.4,
    PulseDiskStart = 0.1,
    PulseDiskEnd = 1,
    PulseDiskLinger = 0.15,
    PulseSmokePuffs = 45,
    PulseSmokeSize = 1.6,
    SmokeRate1 = 1.5,
    SmokeRatePerLevel = 0.35,
    SmokeRateMax = 8,
    SmokeSize1 = 0.8,
    SmokeSizePerLevel = 0.06,
    SmokeSizeMax = 2,
    PulseSoundSpeed = 0.7,
    PulseSoundVolume = 0.5
};
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret3 = Color3.fromRGB(223, 25, 32);
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;

local function commas(p9) -- Line: 225
    -- upvalues: u2 (ref)
    local v10 = (tonumber(p9) or 0) + 0.5;
    local math_floor_ret = math.floor(v10);

    if u2 then
        local success, result = pcall(u2, math_floor_ret);

        if success and result then
            return result;
        end;
    end;

    return tostring(math_floor_ret);
end;

local function timeLeft() -- Line: 234
    -- upvalues: u5 (ref)
    local v11 = u5.EndTime - workspace:GetServerTimeNow();

    return math.max(0, v11);
end;

local function makeBar(p12, p13) -- Line: 248
    -- upvalues: u5 (ref), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u1 (ref), u3 (copy)
    local Look = u5.Look;
    local BarScale = Look.BarScale;
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "SunflowerBeamsGui";
    BillboardGui.Size = UDim2.new(9 * BarScale, 0, 3 * BarScale, 0);
    BillboardGui.StudsOffset = Vector3.new(0, Look.BarHeight, 0);
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.MaxDistance = Look.BarMaxDistance;
    BillboardGui.Adornee = p12;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "NameLabel";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Position = UDim2.new(0.3, 0, 0.05, 0);
    TextLabel.Size = UDim2.new(0.7, 0, 0.35, 0);
    TextLabel.Font = Enum.Font.Highway;
    TextLabel.Text = p13;
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    TextLabel.TextStrokeTransparency = 0.4;
    TextLabel.TextScaled = true;
    TextLabel.Parent = BillboardGui;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = math.floor(32 * BarScale);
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
    UITextSizeConstraint2.MaxTextSize = math.floor(24 * BarScale);
    UITextSizeConstraint2.Parent = TextLabel2;
    local v14;

    if u1 then
        v14 = u1.new(BillboardGui, UDim2.new(0.02, 0, 0.14, 0), UDim2.new(0.72, 0, 0.72, 0), u3);
    else
        v14 = nil;
    end;

    BillboardGui.Parent = u5.Container;

    return {
        Level = nil,
        Need = nil,
        Shown = nil,
        Gui = BillboardGui,
        NameLabel = TextLabel,
        Fill = Frame2,
        Stats = TextLabel2,
        Timer = v14
    };
end;

local function drawBar() -- Line: 334
    -- upvalues: u5 (ref), u2 (ref)
    local Bar = u5.Bar;

    if not Bar then
        return;
    end;

    local Folder = u5.Folder;
    local v15 = Folder:GetAttribute("Level") or (Bar.Level or 1);
    local v16 = Folder:GetAttribute("Need") or (Bar.Need or 1);
    local v17 = Folder:GetAttribute("Meter") or (Bar.Shown or 0);

    if v15 ~= Bar.Level then
        Bar.Level = v15;
        Bar.NameLabel.Text = u5.Name .. " (Lvl " .. tostring(v15) .. ")";
    end;

    local math_clamp_ret = math.clamp(v17, 0, v16);

    if math_clamp_ret ~= Bar.Shown or v16 ~= Bar.Need then
        Bar.Shown = math_clamp_ret;
        Bar.Need = v16;
        local Stats = Bar.Stats;
        local v18 = (tonumber(math_clamp_ret) or 0) + 0.5;
        local math_floor_ret = math.floor(v18);
        local v19;

        if u2 then
            local v20;
            v20, v19 = pcall(u2, math_floor_ret);

            if not (v20 and v19) then
                v19 = tostring(math_floor_ret);
            end;
        else
            v19 = tostring(math_floor_ret);
        end;

        local v21 = (tonumber(v16) or 0) + 0.5;
        local math_floor_ret2 = math.floor(v21);
        local v22;

        if u2 then
            local v23;
            v23, v22 = pcall(u2, math_floor_ret2);

            if not (v23 and v22) then
                v22 = tostring(math_floor_ret2);
            end;
        else
            v22 = tostring(math_floor_ret2);
        end;

        Stats.Text = "🌺 " .. v19 .. " / " .. v22;
        local Fill = Bar.Fill;
        local UDim2_new = UDim2.new;
        local v24 = math_clamp_ret / math.max(1, v16);
        Fill.Size = UDim2_new(math.clamp(v24, 0, 1), 0, 1, 0);
    end;

    if Bar.Timer then
        local v25 = u5.EndTime - workspace:GetServerTimeNow();
        local math_max_ret = math.max(0, v25);
        local Timer = Bar.Timer;
        local v26 = math_max_ret / math.max(1, u5.Duration);
        Timer:Update(math.clamp(v26, 0, 1), math_max_ret);
    end;

    local Look = u5.Look;
    local Adornee = Bar.Gui.Adornee;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if Look.BarShrinkUntil > 0 and (Adornee and workspace_CurrentCamera) then
        local math_max_ret = math.max(1, (workspace_CurrentCamera.CFrame.Position - Adornee.Position).Magnitude / Look.BarShrinkUntil);

        if math.abs(math_max_ret - (Bar.Grow or 1)) > 0.01 then
            Bar.Grow = math_max_ret;
            local v27 = Look.BarScale * math_max_ret;
            Bar.Gui.Size = UDim2.new(9 * v27, 0, 3 * v27, 0);
            Bar.Gui.StudsOffset = Vector3.new(0, Look.BarHeight + 3 * Look.BarScale * (math_max_ret - 1) / 2, 0);
        end;
    end;
end;

local function widthFrame(p28) -- Line: 419
    return CFrame.fromMatrix(Vector3.new(0, 0, 0), p28:Cross(Vector3.new(0, 1, 0)).Unit, p28);
end;

local function lightSequence(u29, u30, u31, u32) -- Line: 433
    local function one(p33) -- Line: 434
        -- upvalues: u32 (copy), u31 (copy)
        return (1 - math.clamp(p33, 0, 0.98)) ^ (u32 / math.max(1, u31));
    end;

    local success, result = pcall(function() -- Line: 437
        -- upvalues: u29 (copy), u30 (copy), u32 (copy), u31 (copy)
        local v34 = {};

        for _, v in ipairs(u29) do
            local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
            local v35 = v[1];
            local v36 = (1 - math.clamp(v[2] * u30, 0, 0.98)) ^ (u32 / math.max(1, u31));
            table.insert(v34, NumberSequenceKeypoint_new(v35, v36));
        end;

        return NumberSequence.new(v34);
    end);

    return success and result and result or NumberSequence.new((1 - math.clamp(u30, 0, 0.98)) ^ (u32 / math.max(1, u31)));
end;

local function lampSize(u37) -- Line: 452
    local u38 = 1.5;
    local u39 = 7;
    pcall(function() -- Line: 454
        -- upvalues: u37 (copy), u38 (ref), u39 (ref)
        local Size = u37.Size;
        local v40 = u37:FindFirstChildWhichIsA("SpecialMesh");

        if v40 then
            Size = Size * v40.Scale;
        end;

        u38 = math.min(Size.X, Size.Y, Size.Z) / 2;
        u39 = math.max(Size.X, Size.Y, Size.Z);
    end);

    return u38, u39;
end;

local function makeGlow(p41, p42, p43) -- Line: 468
    -- upvalues: u5 (ref)
    local Look = u5.Look;
    local math_clamp_ret = math.clamp(Look.LampGlowTransparency, 0, 1);
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = "LampGlow";
    ParticleEmitter.Texture = "rbxassetid://867619398";
    ParticleEmitter.Rate = 4;
    ParticleEmitter.Lifetime = NumberRange.new(1);
    ParticleEmitter.Speed = NumberRange.new(0);
    ParticleEmitter.Size = NumberSequence.new((math.max(0.1, p43 * Look.LampGlowSize)));
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, math_clamp_ret), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.LockedToPart = true;
    ParticleEmitter.ZOffset = p42 + 1;
    ParticleEmitter.Enabled = false;
    ParticleEmitter.Parent = p41;

    return ParticleEmitter;
end;

local function holder(p44) -- Line: 492
    local Part = Instance.new("Part");
    Part.Name = p44;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);

    return Part;
end;

local function smokeProto() -- Line: 516
    local ParticleTools = game.ReplicatedStorage:FindFirstChild("ParticleTools");

    if ParticleTools then
        ParticleTools = ParticleTools:FindFirstChild("Smoke Puff");
    end;

    if ParticleTools then
        ParticleTools = ParticleTools:FindFirstChild("Smoke");
    end;

    if ParticleTools and ParticleTools:IsA("ParticleEmitter") then
        return ParticleTools;
    end;

    return nil;
end;

local function sizeSmoke(p45, p46) -- Line: 523
    local ParticleTools = game.ReplicatedStorage:FindFirstChild("ParticleTools");

    if ParticleTools then
        ParticleTools = ParticleTools:FindFirstChild("Smoke Puff");
    end;

    if ParticleTools then
        ParticleTools = ParticleTools:FindFirstChild("Smoke");
    end;

    if not (ParticleTools and ParticleTools:IsA("ParticleEmitter")) then
        ParticleTools = nil;
    end;

    if not ParticleTools then
        return;
    end;

    local v47 = {};

    for i, v in ipairs(ParticleTools.Size.Keypoints) do
        v47[i] = NumberSequenceKeypoint.new(v.Time, v.Value * p46, v.Envelope * p46);
    end;

    p45.Size = NumberSequence.new(v47);
end;

local function smokeFor(p48) -- Line: 533
    -- upvalues: sizeSmoke (copy)
    local ParticleTools = game.ReplicatedStorage:FindFirstChild("ParticleTools");

    if ParticleTools then
        ParticleTools = ParticleTools:FindFirstChild("Smoke Puff");
    end;

    if ParticleTools then
        ParticleTools = ParticleTools:FindFirstChild("Smoke");
    end;

    if not (ParticleTools and ParticleTools:IsA("ParticleEmitter")) then
        ParticleTools = nil;
    end;

    if not ParticleTools then
        return nil;
    end;

    local v49 = ParticleTools:Clone();
    v49.Name = "Smoke";
    v49.Enabled = false;
    sizeSmoke(v49, p48);

    return v49;
end;

local function puffSmoke(p50, p51, p52, p53) -- Line: 548
    -- upvalues: sizeSmoke (copy)
    local math_floor_ret = math.floor(p52);

    if math_floor_ret <= 0 or p53 <= 0 then
        return;
    end;

    local ParticleTools = game.ReplicatedStorage:FindFirstChild("ParticleTools");

    if ParticleTools then
        ParticleTools = ParticleTools:FindFirstChild("Smoke Puff");
    end;

    if ParticleTools then
        ParticleTools = ParticleTools:FindFirstChild("Smoke");
    end;

    if not (ParticleTools and ParticleTools:IsA("ParticleEmitter")) then
        ParticleTools = nil;
    end;

    local v54;

    if ParticleTools then
        v54 = ParticleTools:Clone();
        v54.Name = "Smoke";
        v54.Enabled = false;
        sizeSmoke(v54, p53);
    else
        v54 = nil;
    end;

    if not v54 then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "SunflowerBeamsSmoke";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    local math_max_ret = math.max(0.2, p51);
    local math_max_ret2 = math.max(0.2, p51);
    Part.Size = Vector3.new(math_max_ret, 0.2, math_max_ret2);
    Part.CFrame = CFrame.new(p50);
    v54.Shape = Enum.ParticleEmitterShape.Disc;
    v54.Parent = Part;
    Part.Parent = workspace:FindFirstChild("Particles") or workspace;
    v54:Emit(math_floor_ret);
    game:GetService("Debris"):AddItem(Part, 4);
end;

local function firePulseDisk(u55, u56, u57, u58, p59, p60, u61) -- Line: 575
    -- upvalues: Color3_fromRGB_ret3 (copy)
    local LocalFX = game.ReplicatedStorage:FindFirstChild("LocalFX");

    if LocalFX then
        LocalFX = LocalFX:FindFirstChild("BeamShot");
    end;

    if LocalFX then
        LocalFX = LocalFX:FindFirstChild("Spotlight");
    end;

    local u62;

    if LocalFX and LocalFX:IsA("Part") then
        u62 = LocalFX:Clone();
    else
        u62 = Instance.new("Part");
        u62.Material = Enum.Material.Neon;
    end;

    u62.Name = "SunflowerBeamsPulse";
    u62.Shape = Enum.PartType.Cylinder;
    u62.Color = Color3_fromRGB_ret3;
    u62.Anchored = true;
    u62.CanCollide = false;
    u62.CanTouch = false;
    u62.CanQuery = false;
    u62.CastShadow = false;
    local math_max_ret = math.max(0.05, p59);
    local math_max_ret2 = math.max(0.01, p60);
    local CFrame_Angles_ret = CFrame.Angles(0, 0, 1.5707963267948966);

    local function place(p63) -- Line: 599
        -- upvalues: u57 (copy), u58 (copy), u62 (ref), math_max_ret (ref), u55 (copy), u56 (copy), CFrame_Angles_ret (copy)
        local v64 = u57 + (u58 - u57) * p63;
        u62.Size = Vector3.new(math_max_ret, v64 * 2, v64 * 2);
        u62.CFrame = CFrame.new(u55:Lerp(u56, p63)) * CFrame_Angles_ret;
    end;

    local v65 = u57 + (u58 - u57) * 0;
    u62.Size = Vector3.new(math_max_ret, v65 * 2, v65 * 2);
    u62.CFrame = CFrame.new(u55:Lerp(u56, 0)) * CFrame_Angles_ret;
    u62.Parent = workspace:FindFirstChild("Particles") or workspace;
    local os_clock_ret = os.clock();
    local u66 = nil;
    u66 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 609
        -- upvalues: os_clock_ret (copy), math_max_ret2 (ref), u57 (copy), u58 (copy), u62 (ref), math_max_ret (ref), u55 (copy), u56 (copy), CFrame_Angles_ret (copy), u61 (copy), u66 (ref)
        local v67 = os.clock() - os_clock_ret;

        if v67 < math_max_ret2 then
            local v68 = v67 / math_max_ret2;
            local v69 = u57 + (u58 - u57) * v68;
            u62.Size = Vector3.new(math_max_ret, v69 * 2, v69 * 2);
            u62.CFrame = CFrame.new(u55:Lerp(u56, v68)) * CFrame_Angles_ret;

            return;
        end;

        if u61 <= 0 or v67 >= math_max_ret2 + u61 then
            u66:Disconnect();
            u62:Destroy();

            return;
        end;

        local v70 = u57 + (u58 - u57) * 1;
        u62.Size = Vector3.new(math_max_ret, v70 * 2, v70 * 2);
        u62.CFrame = CFrame.new(u55:Lerp(u56, 1)) * CFrame_Angles_ret;
        u62.Transparency = math.clamp((v67 - math_max_ret2) / u61, 0, 1);
    end);
end;

local function makeBeam(p71, p72) -- Line: 626
    -- upvalues: u5 (ref), makeGlow (copy), sizeSmoke (copy)
    local Look = u5.Look;
    local CircleRadius = Look.CircleRadius;
    local Centre = p72:FindFirstChild("Centre");
    local u73;

    if Centre and Centre:IsA("ObjectValue") then
        u73 = Centre.Value;
    else
        u73 = nil;
    end;

    local v74 = p72:GetAttribute("Pos") or Vector3.new(0, u5.GroundY, 0);
    local Part = Instance.new("Part");
    Part.Name = "Circle" .. p71;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(v74.X, u5.GroundY + Look.CircleAbove, v74.Z);
    local Part2 = Instance.new("Part");
    Part2.Name = "Lamp" .. p71;
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanTouch = false;
    Part2.CanQuery = false;
    Part2.CastShadow = false;
    Part2.Transparency = 1;
    Part2.Size = Vector3.new(0.2, 0.2, 0.2);
    local v75;

    if u73 then
        v75 = CFrame.new(u73.Position);
    else
        v75 = Part.CFrame;
    end;

    Part2.CFrame = v75;
    local u76 = 1.5;
    local u77 = 7;
    pcall(function() -- Line: 454
        -- upvalues: u73 (copy), u76 (ref), u77 (ref)
        local Size = u73.Size;
        local v78 = u73:FindFirstChildWhichIsA("SpecialMesh");

        if v78 then
            Size = Size * v78.Scale;
        end;

        u76 = math.min(Size.X, Size.Y, Size.Z) / 2;
        u77 = math.max(Size.X, Size.Y, Size.Z);
    end);
    local v79 = u76;
    local v80 = v79 * Look.BeamStart / math.max(0.01, CircleRadius);
    local math_clamp_ret = math.clamp(v80, 0.01, 0.9);
    local u81 = {
        Circle = {},
        Beam = {},
        Core = {}
    };

    local function ring(p82, p83, p84, p85, p86) -- Line: 652
        -- upvalues: CircleRadius (copy), Part (copy), math_clamp_ret (copy), Part2 (copy), u81 (copy)
        local v87 = 3.141592653589793 / p83;
        local v88 = CircleRadius * math.cos(v87) * p84;
        local v89 = 2 * CircleRadius * math.sin(v87) * p84;

        for i = 1, p83 do
            local v90 = (i - 0.5) * 2 * v87;
            local v91 = -math.sin(v90);
            local math_cos_ret = math.cos(v90);
            local Vector3_new_ret = Vector3.new(v91, 0, math_cos_ret);
            local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3_new_ret:Cross(Vector3.new(0, 1, 0)).Unit, Vector3_new_ret);
            local math_cos_ret2 = math.cos(v90);
            local math_sin_ret = math.sin(v90);
            local v92 = Vector3.new(math_cos_ret2, 0, math_sin_ret) * v88;
            local Attachment = Instance.new("Attachment");
            Attachment.CFrame = CFrame_fromMatrix_ret + v92;
            Attachment.Parent = Part;
            local Attachment2 = Instance.new("Attachment");

            if p85 then
                Attachment2.CFrame = CFrame_fromMatrix_ret + v92 * math_clamp_ret;
                Attachment2.Parent = Part2;
            else
                Attachment2.CFrame = CFrame_fromMatrix_ret;
                Attachment2.Parent = Part;
            end;

            local Beam = Instance.new("Beam");
            Beam.Attachment0 = Attachment2;
            Beam.Attachment1 = Attachment;
            Beam.FaceCamera = false;
            Beam.Segments = p86;
            Beam.Width0 = not p85 and 0 or v89 * math_clamp_ret;
            Beam.Width1 = v89;
            Beam.LightInfluence = 0;
            Beam.Transparency = NumberSequence.new(1);
            Beam.Enabled = false;
            Beam.Parent = Part;
            table.insert(u81[p82], {
                Beam = Beam,
                To = Attachment,
                Spot = v92,
                Chord = v89
            });
            local _ = i;
        end;
    end;

    ring("Circle", Look.BeamSides, 1, false, 20);

    for i, v in ipairs(Look.BeamLayers) do
        local v93;

        if i == 1 then
            v93 = Look.BeamSides;
        else
            v93 = Look.BeamInnerSides;
        end;

        ring("Beam", v93, v, true, 8);
    end;

    ring("Core", Look.CoreSides, math.clamp(Look.CoreWidth, 0.01, 1), true, 8);
    local v94 = makeGlow(Part2, v79, u77);
    local v95;

    if Look.BuzzVolume > 0 and Look.BuzzSoundId ~= "" then
        v95 = Instance.new("Sound");
        v95.Name = "Buzz";
        v95.SoundId = Look.BuzzSoundId;
        v95.Looped = true;
        v95.Volume = 0;
        v95.RollOffMode = Enum.RollOffMode.InverseTapered;
        v95.RollOffMinDistance = math.max(1, Look.BuzzNear);
        v95.RollOffMaxDistance = math.max(Look.BuzzNear + 1, Look.BuzzFar);
        v95.Parent = Part;
    else
        v95 = nil;
    end;

    local v96;

    if Look.SmokeRate1 > 0 or Look.SmokeRatePerLevel > 0 then
        local SmokeSize1 = Look.SmokeSize1;
        local ParticleTools = game.ReplicatedStorage:FindFirstChild("ParticleTools");

        if ParticleTools then
            ParticleTools = ParticleTools:FindFirstChild("Smoke Puff");
        end;

        if ParticleTools then
            ParticleTools = ParticleTools:FindFirstChild("Smoke");
        end;

        if not (ParticleTools and ParticleTools:IsA("ParticleEmitter")) then
            ParticleTools = nil;
        end;

        if ParticleTools then
            v96 = ParticleTools:Clone();
            v96.Name = "Smoke";
            v96.Enabled = false;
            sizeSmoke(v96, SmokeSize1);
        else
            v96 = nil;
        end;

        if v96 then
            v96.Rate = 0;
            v96.Parent = Part;
        end;
    else
        v96 = nil;
    end;

    Part.Parent = u5.Container;
    Part2.Parent = u5.Container;
    local v97 = p72:GetAttribute("On") == true;
    local v98 = {
        Smoking = false,
        BuzzOn = false,
        Line = nil,
        ServerVel = Vector3.new(0, 0, 0),
        Good = nil,
        BlinkUntil = nil,
        FlareClock = nil,
        Landed = false,
        GlowOn = false,
        GlowColor = nil,
        Index = p71,
        Node = p72,
        Ref = Centre,
        Centre = u73,
        CirclePart = Part,
        LampPart = Part2,
        Strips = u81,
        Small = math_clamp_ret,
        Glow = v94,
        Buzz = v95,
        Smoke = v96,
        Pos = v74,
        ServerPos = v74,
        Stamp = os.clock()
    };
    local v99;

    if v97 then
        v99 = os.clock() - 10;
    else
        v99 = nil;
    end;

    v98.OnClock = v99;
    v98.Sheets = {
        Circle = 1,
        Core = 2,
        Beam = #Look.BeamLayers * 2
    };
    v98.Said = {
        Circle = {},
        Beam = {},
        Core = {}
    };

    return v98;
end;

local function paint(p100, p101, p102, p103, p104, p105, p106) -- Line: 771
    -- upvalues: lightSequence (copy)
    local v107 = p100.Said[p101];
    local v108 = p100.Strips[p101];
    local v109 = math.max(0, p104) * 1000 + 0.5;
    local v110 = math.floor(v109) / 1000;
    local v111 = math.max(1, p106 or 1) * 100 + 0.5;
    local v112 = math.floor(v111) / 100;
    local v113 = v110 > 0;

    if v113 then
        if v110 ~= v107.Level or v112 ~= v107.Thick then
            v107.Level = v110;
            v107.Thick = v112;
            local v114 = lightSequence(p102, v110, p100.Sheets[p101], v112);

            for _, v in ipairs(v108) do
                v.Beam.Transparency = v114;
            end;
        end;

        if p103 ~= v107.Color then
            v107.Color = p103;
            local ColorSequence_new_ret = ColorSequence.new(p103);

            for _, v in ipairs(v108) do
                v.Beam.Color = ColorSequence_new_ret;
            end;
        end;

        if p105 ~= v107.Glow then
            v107.Glow = p105;

            for _, v in ipairs(v108) do
                v.Beam.LightEmission = p105;
            end;
        end;
    end;

    if v113 ~= v107.On then
        v107.On = v113;

        for _, v in ipairs(v108) do
            v.Beam.Enabled = v113;
        end;
    end;
end;

local u115 = { "Beam", "Core" };

local function readPath(p116) -- Line: 809
    local string_split_ret = string.split(p116, ";");
    local v117 = tonumber(string_split_ret[1]);

    if not v117 then
        return nil;
    end;

    local v118 = {};

    for i = 2, #string_split_ret do
        local string_split_ret2 = string.split(string_split_ret[i], ",");
        local v119 = tonumber(string_split_ret2[1]);
        local v120 = tonumber(string_split_ret2[2]);
        local v121 = tonumber(string_split_ret2[3]);

        if not (v119 and (v120 and v121)) then
            return nil;
        end;

        table.insert(v118, { v119, v120, v121 });
        local _ = i;
    end;

    return #v118 >= 2 and {
        Start = v117,
        Points = v118,
        Last = v118[#v118][3]
    } or nil;
end;

local function pathSpot(p122, p123, p124) -- Line: 825
    local Points = p122.Points;

    for i = 2, #Points do
        local v125 = Points[i - 1];
        local v126 = Points[i];

        if p123 <= v126[3] then
            local v127 = v126[3] - v125[3];
            local v128 = v127 <= 0 and 1 or math.clamp((p123 - v125[3]) / v127, 0, 1);

            return Vector3.new(v125[1] + (v126[1] - v125[1]) * v128, p124, v125[2] + (v126[2] - v125[2]) * v128);
        end;

        local _ = i;
    end;

    local v129 = Points[#Points];

    return Vector3.new(v129[1], p124, v129[2]);
end;

local function makeLine(p130, p131) -- Line: 843
    -- upvalues: u5 (ref)
    local Look = u5.Look;
    local Part = Instance.new("Part");
    Part.Name = "Lock" .. p130;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(p131);
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = Part;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Parent = Part;
    local Beam = Instance.new("Beam");
    Beam.Attachment0 = Attachment;
    Beam.Attachment1 = Attachment2;
    Beam.FaceCamera = true;
    Beam.Segments = 1;
    Beam.Width0 = Look.ChaseLineWidth / 2;
    Beam.Width1 = Look.ChaseLineWidth;
    Beam.Color = ColorSequence.new(u5.Kinds.Bad.BeamColor);
    Beam.LightEmission = 0.5;
    Beam.LightInfluence = 0;
    Beam.Transparency = NumberSequence.new(1);
    Beam.Enabled = false;
    Beam.Parent = Part;
    Part.Parent = u5.Container;

    return {
        On = false,
        See = nil,
        Part = Part,
        From = Attachment,
        To = Attachment2,
        Beam = Beam
    };
end;

local function drawBeam(p132, p133, p134, p135) -- Line: 874
    -- upvalues: u5 (ref), readPath (copy), pathSpot (copy), Color3_new_ret (copy), paint (copy), sizeSmoke (copy), u115 (copy), firePulseDisk (copy), puffSmoke (copy), Players (copy), makeLine (copy)
    local Look = u5.Look;
    local Node = p132.Node;
    local v136 = Node:GetAttribute("Rage") or 0;
    local Attribute = Node:GetAttribute("Pos");

    if Attribute and Attribute ~= p132.ServerPos then
        p132.ServerPos = Attribute;
        p132.Stamp = p134;
    end;

    local Attribute2 = Node:GetAttribute("Vel");

    if Attribute2 then
        p132.ServerVel = Attribute2;
    end;

    local Attribute3 = Node:GetAttribute("At");
    local v137;

    if type(Attribute3) == "number" then
        v137 = workspace:GetServerTimeNow() - Attribute3;
    else
        v137 = p134 - p132.Stamp;
    end;

    local v138 = p132.ServerPos + p132.ServerVel * math.clamp(v137, 0, 0.3);
    local v139;

    if v137 < 0.3 then
        v139 = p132.Pos + p132.ServerVel * p133;
    else
        v139 = p132.Pos;
    end;

    local Attribute4 = Node:GetAttribute("RagePath");

    if Attribute4 ~= p132.PathWords then
        p132.PathWords = Attribute4;
        local v140;

        if type(Attribute4) == "string" and Attribute4 ~= "" then
            v140 = readPath(Attribute4);
        else
            v140 = nil;
        end;

        p132.Path = v140;
    end;

    local v141 = false;

    if p132.Path then
        local v142 = workspace:GetServerTimeNow() - p132.Path.Start;

        if v142 >= 0 and (v142 <= p132.Path.Last or v136 == 2) then
            local v143 = pathSpot(p132.Path, v142, p132.ServerPos.Y);

            if not p132.OnPath then
                p132.PathOff = p132.Pos - v143;
            end;

            p132.PathOff = p132.PathOff * math.exp(-30 * p133);
            p132.Pos = v143 + p132.PathOff;
            v141 = true;
        end;
    end;

    p132.OnPath = v141;

    if not v141 then
        p132.Pos = v139:Lerp(v138, 1 - math.exp(-10 * p133));
    end;

    local v144 = p132.Index == u5.Good;
    local Attribute5 = Node:GetAttribute("Radius");
    local v145 = (type(Attribute5) ~= "number" or Look.CircleBase <= 0) and 1 or math.clamp(Attribute5 / Look.CircleBase, 0.1, 4);

    if p132.Size then
        if p132.Size ~= v145 then
            local Size = p132.Size;
            local v146 = v145 - p132.Size;
            local v147 = -math.max(0.1, Look.CircleResize) * p133;
            p132.Size = Size + v146 * (1 - math.exp(v147));

            if math.abs(v145 - p132.Size) < 0.002 then
                p132.Size = v145;
            end;
        end;
    else
        p132.Size = v145;
    end;

    local Size = p132.Size;

    if Size ~= p132.SizeSaid then
        p132.SizeSaid = Size;

        for _, v in ipairs(p132.Strips.Circle) do
            v.To.Position = v.Spot * Size;
            v.Beam.Width1 = v.Chord * Size;
        end;

        p132.Landed = false;
    end;

    if v144 ~= p132.Good then
        if p132.Good == true and not v144 then
            p132.BlinkUntil = p134 + Look.Grace;
        elseif p132.Good == false and v144 then
            p132.FlareClock = p134;

            if Look.SwapSpotlightFlash then
                local Vector3_new_ret = Vector3.new(p132.Pos.X, u5.GroundY, p132.Pos.Z);
                local BeamColor = u5.Kinds.Good.BeamColor;
                task.spawn(function() -- Line: 970
                    -- upvalues: Vector3_new_ret (copy), Look (copy), Size (copy), BeamColor (copy)
                    pcall(function() -- Line: 971
                        -- upvalues: Vector3_new_ret (ref), Look (ref), Size (ref), BeamColor (ref)
                        require(game.ReplicatedStorage.LocalFX).ClientRun("SpotlightBeam", {
                            Height = 14,
                            Dur = 0.4,
                            Pos = Vector3_new_ret,
                            Radius = Look.CircleRadius * Size,
                            Color = BeamColor
                        });
                    end);
                end);
            end;
        end;

        p132.Good = v144;
    end;

    local v148;

    if v144 then
        v148 = u5.Kinds.Good;
    else
        v148 = u5.Kinds.Bad;
    end;

    local CircleColor = v148.CircleColor;

    if not v144 and (p132.BlinkUntil and (p134 < p132.BlinkUntil and (p132.BlinkUntil - p134) % 0.25 < 0.1)) then
        CircleColor = Color3_new_ret;
    end;

    local v149 = 1;

    if p132.FlareClock then
        local v150 = (p134 - p132.FlareClock) / math.max(0.01, Look.SwapFlareSeconds);

        if v144 and v150 < 1 then
            v149 = 1 + (Look.SwapFlare - 1) * (1 - v150) * (1 - v150);
        else
            p132.FlareClock = nil;
        end;
    end;

    if v136 > 0 and (v136 < 4 and not v144) then
        local v151 = math.sin(p134 * 3.141592653589793 * 2 * Look.EnrageFlicker) * 0.5 + 0.5;
        v149 = math.max(v149, 1 + (Look.EnrageFlare - 1) * (v151 * 0.65 + 0.35));
    end;

    local Attribute6 = Node:GetAttribute("PulseAt");

    if type(Attribute6) ~= "number" or (Attribute6 <= 0 or v144) then
        Attribute6 = nil;
    end;

    local v152 = false;

    if Attribute6 then
        local v153 = Attribute6 - workspace:GetServerTimeNow();
        local math_max_ret = math.max(0.01, Look.PulseBlinkSeconds);

        if v153 > 0 and v153 <= math_max_ret then
            local v154 = math_max_ret - v153;
            v152 = (Look.PulseBlinkFrom * v154 + (Look.PulseBlinkTo - Look.PulseBlinkFrom) * v154 * v154 / (math_max_ret * 2)) % 1 < 0.5;
        end;
    end;

    if p132.PulseFlashFrom then
        if v144 or p132.PulseFlashFrom + 0.2 <= p134 then
            p132.PulseFlashFrom = nil;
        elseif p132.PulseFlashFrom <= p134 then
            v149 = math.max(v149, Look.EnrageFlare);
        end;
    end;

    local v155 = Node:GetAttribute("Dark") == true;

    if v155 ~= p132.Dark then
        if p132.Dark and (not v155 and p132.OnClock) then
            p132.OnClock = p134;
        end;

        p132.Dark = v155;
    end;

    p132.DarkFade = not v155 and 1 or math.max(0, (p132.DarkFade or 1) - p133 / 0.25);
    local DarkFade = p132.DarkFade;

    if v136 == 6 and not v144 then
        DarkFade = DarkFade * math.clamp(Look.PulseCoolStrength, 0, 1);
    end;

    local v156 = v152 and 0 or DarkFade;

    if not p132.OnClock and Node:GetAttribute("On") == true then
        p132.OnClock = p134;
    end;

    local v157;

    if p132.OnClock then
        local v158 = (p134 - p132.OnClock) / math.max(0.01, Look.ShootSeconds);
        v157 = math.clamp(v158, 0, 1);
    else
        v157 = 0;
    end;

    local Vector3_new_ret = Vector3.new(p132.Pos.X, u5.GroundY + Look.CircleAbove, p132.Pos.Z);
    p132.CirclePart.CFrame = CFrame.new(Vector3_new_ret);
    local v159 = (not p132.OnClock or v157 < 1) and 0 or math.clamp((p134 - p132.OnClock - Look.ShootSeconds) / 0.2, 0, 1) * p135;
    paint(p132, "Circle", Look.CircleShape, CircleColor, v148.CircleStrength * v159 * v156, v148.CircleGlow, v149);
    local Buzz = p132.Buzz;

    if Buzz then
        local v160 = math.max(0, Look.BuzzVolume) * v159 * DarkFade * 100 + 0.5;
        local v161 = math.floor(v160) / 100;

        if v161 > 0 then
            local v162;

            if v144 then
                v162 = Look.BuzzSpeedGood;
            else
                v162 = Look.BuzzSpeedBad;
            end;

            if v162 ~= p132.BuzzSpeed then
                p132.BuzzSpeed = v162;
                Buzz.PlaybackSpeed = math.clamp(v162, 0.1, 4);
            end;

            if v161 ~= p132.BuzzLoud then
                p132.BuzzLoud = v161;
                Buzz.Volume = v161;
            end;

            if not p132.BuzzOn then
                p132.BuzzOn = true;
                Buzz:Play();
            end;
        elseif p132.BuzzOn then
            p132.BuzzOn = false;
            p132.BuzzLoud = nil;
            Buzz:Stop();
        end;
    end;

    local Smoke = p132.Smoke;

    if Smoke then
        local v163 = not v144;

        if v163 then
            if v159 >= 1 then
                v163 = DarkFade >= 1;
            else
                v163 = false;
            end;
        end;

        if v163 then
            local v164 = u5.Folder:GetAttribute("Level") or 1;

            if v164 ~= p132.SmokeLevel then
                p132.SmokeLevel = v164;
                local v165 = Look.SmokeRate1 + Look.SmokeRatePerLevel * (v164 - 1);
                local math_max_ret = math.max(0, Look.SmokeRateMax);
                Smoke.Rate = math.clamp(v165, 0, math_max_ret);
                local v166 = Look.SmokeSize1 + Look.SmokeSizePerLevel * (v164 - 1);
                local math_max_ret2 = math.max(0.05, Look.SmokeSizeMax);
                sizeSmoke(Smoke, (math.clamp(v166, 0.05, math_max_ret2)));
            end;
        end;

        if v163 ~= p132.Smoking then
            p132.Smoking = v163;
            Smoke.Enabled = v163;
        end;
    end;

    if not p132.Centre and p132.Ref then
        p132.Centre = p132.Ref.Value;
    end;

    local Centre = p132.Centre;
    local v167;

    if Centre == nil or (Centre.Parent == nil or v157 <= 0) then
        v167 = false;
    else
        v167 = p135 > 0;
    end;

    if v167 then
        local Position = Centre.Position;
        p132.LampPart.CFrame = CFrame.new(Position);

        if v157 < 1 then
            p132.Landed = false;
            local v168 = (Position - Vector3_new_ret) * (1 - v157);
            local v169 = p132.Small + (Size - p132.Small) * v157;

            for _, v in ipairs(u115) do
                for _, v2 in ipairs(p132.Strips[v]) do
                    v2.To.Position = v168 + v2.Spot * v169;
                    v2.Beam.Width1 = v2.Chord * v169;
                end;
            end;
        elseif not p132.Landed then
            p132.Landed = true;

            for _, v in ipairs(u115) do
                for _, v2 in ipairs(p132.Strips[v]) do
                    v2.To.Position = v2.Spot * Size;
                    v2.Beam.Width1 = v2.Chord * Size;
                end;
            end;
        end;

        paint(p132, "Beam", Look.BeamFade, v148.BeamColor, v148.BeamStrength * p135 * v156, v148.BeamGlow, v149);
        paint(p132, "Core", Look.CoreFade, v148.CoreColor, v148.CoreStrength * p135 * v156, 1, v149);
    else
        local _ = Look.BeamFade;
        local _ = v148.BeamColor;
        local _ = v148.BeamGlow;
        local Beam = p132.Said.Beam;
        local Beam2 = p132.Strips.Beam;
        local v170 = math.max(1, nil or 1) * 100 + 0.5;
        local _ = math.floor(v170) / 100;

        if Beam.On ~= false then
            Beam.On = false;

            for _, v in ipairs(Beam2) do
                v.Beam.Enabled = false;
            end;
        end;

        local _ = Look.CoreFade;
        local _ = v148.CoreColor;
        local Core = p132.Said.Core;
        local Core2 = p132.Strips.Core;
        local v171 = math.max(1, nil or 1) * 100 + 0.5;
        local _ = math.floor(v171) / 100;

        if Core.On ~= false then
            Core.On = false;

            for _, v in ipairs(Core2) do
                v.Beam.Enabled = false;
            end;
        end;
    end;

    if Attribute6 and (v167 and Attribute6 ~= p132.PulseFired) then
        local v172 = workspace:GetServerTimeNow() - Attribute6;

        if v172 >= 0 then
            p132.PulseFired = Attribute6;

            if v172 < 1 then
                local Position = Centre.Position;
                local Vector3_new_ret2 = Vector3.new(p132.Pos.X, u5.GroundY + Look.CircleAbove + Look.PulseDiskThickness, p132.Pos.Z);
                local Attribute7 = Node:GetAttribute("Radius");

                if type(Attribute7) ~= "number" then
                    Attribute7 = Look.CircleRadius * Size;
                end;

                local u173 = Attribute7 * math.max(0, Look.PulseDiskEnd);
                local math_max_ret = math.max(0.01, Look.PulseShotTravel);

                if u173 > 0.5 then
                    p132.PulseFlashFrom = p134 + math_max_ret;
                    local PulseSoundSpeed = Look.PulseSoundSpeed;
                    local PulseSoundVolume = Look.PulseSoundVolume;
                    local PulseSmokePuffs = Look.PulseSmokePuffs;
                    local PulseSmokeSize = Look.PulseSmokeSize;
                    local v174 = u173 * math.clamp(Look.PulseDiskStart, 0, 1);
                    local PulseDiskThickness = Look.PulseDiskThickness;
                    local math_max_ret2 = math.max(0, Look.PulseDiskLinger);
                    local success, result = pcall(firePulseDisk, Position, Vector3_new_ret2, v174, u173, PulseDiskThickness, math_max_ret, math_max_ret2);

                    if not success then
                        warn("[SunflowerBeamsAnomalyListener] the pulse\'s disk: " .. tostring(result));
                    end;

                    task.spawn(function() -- Line: 1209
                        -- upvalues: PulseSoundSpeed (copy), PulseSoundVolume (copy), Position (copy), Vector3_new_ret2 (copy)
                        pcall(function() -- Line: 1210
                            -- upvalues: PulseSoundSpeed (ref), PulseSoundVolume (ref), Position (ref), Vector3_new_ret2 (ref)
                            if PulseSoundSpeed > 0 and PulseSoundVolume > 0 then
                                require(game.ReplicatedStorage.LocalFX).ClientRun("Precise Shot", {
                                    Start = Position,
                                    Goal = Vector3_new_ret2,
                                    AC = { false, false, false },
                                    SoundSpeed = PulseSoundSpeed,
                                    Volume = PulseSoundVolume
                                });
                            end;
                        end);
                    end);
                    task.delay(math_max_ret, function() -- Line: 1224
                        -- upvalues: puffSmoke (ref), Vector3_new_ret2 (copy), u173 (copy), PulseSmokePuffs (copy), PulseSmokeSize (copy)
                        pcall(puffSmoke, Vector3_new_ret2, u173 * 2, PulseSmokePuffs, PulseSmokeSize);
                    end);
                end;
            end;
        end;
    end;

    local v175 = Node:GetAttribute("Chase") or 0;
    local v176;

    if v175 == 0 or (v144 or not (v167 and (Look.ChaseLineStrength > 0 and Look.ChaseLineWidth > 0))) then
        v176 = nil;
    else
        v176 = Players:GetPlayerByUserId(v175);

        if v176 then
            v176 = v176.Character;
        end;

        if v176 then
            v176 = v176.PrimaryPart;
        end;
    end;

    if v176 then
        local Line = p132.Line;

        if not Line then
            Line = makeLine(p132.Index, Centre.Position);
            p132.Line = Line;
        end;

        Line.From.WorldPosition = Centre.Position;
        Line.To.WorldPosition = v176.Position;
        local v177 = (1 - math.clamp(Look.ChaseLineStrength * p135, 0, 0.98)) * 100 + 0.5;
        local v178 = math.floor(v177) / 100;

        if v178 ~= Line.See then
            Line.See = v178;
            Line.Beam.Transparency = NumberSequence.new(v178);
        end;

        if not Line.On then
            Line.On = true;
            Line.Beam.Enabled = true;
        end;
    elseif p132.Line and p132.Line.On then
        p132.Line.On = false;
        p132.Line.Beam.Enabled = false;
    end;

    if v167 then
        if p135 >= 1 then
            v167 = DarkFade > 0.5;
        else
            v167 = false;
        end;
    end;

    if v167 and v148.LampGlowColor ~= p132.GlowColor then
        p132.GlowColor = v148.LampGlowColor;
        p132.Glow.Color = ColorSequence.new(v148.LampGlowColor);
    end;

    if v167 ~= p132.GlowOn then
        p132.GlowOn = v167;
        p132.Glow.Enabled = v167;
    end;
end;

local u179 = {};
local u180 = nil;
local u181 = nil;

local function clearShots() -- Line: 1308
    -- upvalues: u179 (ref), u180 (ref), u181 (ref)
    u179 = {};

    if u180 then
        u180:Disconnect();
        u180 = nil;
    end;

    if u181 then
        u181:Destroy();
        u181 = nil;
    end;
end;

local function shotFrom(p182) -- Line: 1323
    -- upvalues: u5 (ref)
    local v183 = u5 and u5.Beams[p182.Beam];

    if v183 then
        v183 = v183.Centre;
    end;

    if v183 and v183.Parent then
        return v183.Position;
    end;

    return p182.From;
end;

local function makeStreak(u184) -- Line: 1332
    -- upvalues: u5 (ref), u7 (ref), u4 (copy), u8 (ref), u181 (ref)
    local u185 = u5 and u5.Look or (u7 or u4);
    local v186 = u5 and u5.Kinds or u8;

    if not (u181 and u181.Parent) then
        local Part = Instance.new("Part");
        Part.Name = "SunflowerBeamsShots";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanTouch = false;
        Part.CanQuery = false;
        Part.CastShadow = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        u181 = Part;
        u181.CFrame = CFrame.new();
        u181.Parent = workspace:FindFirstChild("Particles") or workspace;
    end;

    u184.A0 = Instance.new("Attachment");
    u184.A0.Parent = u181;
    u184.A1 = Instance.new("Attachment");
    u184.A1.Parent = u181;

    local function strip(p187, p188, p189) -- Line: 1348
        -- upvalues: u184 (copy), u185 (copy), u181 (ref)
        local Beam = Instance.new("Beam");
        Beam.Attachment0 = u184.A0;
        Beam.Attachment1 = u184.A1;
        Beam.FaceCamera = true;
        Beam.Segments = 1;
        Beam.Width0 = p187;
        Beam.Width1 = p188;
        Beam.Color = ColorSequence.new(p189);
        Beam.LightEmission = math.clamp(u185.ShotGlow, 0, 1);
        Beam.LightInfluence = 0;
        Beam.Transparency = NumberSequence.new(1);
        Beam.Parent = u181;

        return Beam;
    end;

    u184.Soft = strip(u185.ShotWidthAtFlower, u185.ShotWidth, v186 and v186.Good.BeamColor or u4.GoodColor);
    u184.Core = strip(u185.ShotCoreWidth / 3, u185.ShotCoreWidth, v186 and v186.Good.CoreColor or u4.GoodCoreColor);
    u184.SoftStrength = math.clamp(u185.ShotStrength, 0, 0.98);
    u184.CoreStrength = math.clamp(u185.ShotCoreStrength, 0, 0.98);
    u184.Fade = math.max(0.01, u185.ShotFade);
end;

local function endStreak(p190) -- Line: 1372
    for _, v in ipairs({ "Soft", "Core", "A0", "A1" }) do
        if p190[v] then
            p190[v]:Destroy();
            p190[v] = nil;
        end;
    end;
end;

local function shotStep() -- Line: 1382
    -- upvalues: u179 (ref), u5 (ref), endStreak (copy), makeStreak (copy), u180 (ref), u181 (ref)
    local os_clock_ret = os.clock();

    for i = #u179, 1, -1 do
        local v191 = u179[i];
        local v192 = os_clock_ret - v191.Clock;
        local v193;

        if v192 >= 0 then
            local v194 = u5 and u5.Beams[v191.Beam];

            if v194 then
                v194 = v194.Centre;
            end;

            local v195;

            if v194 and v194.Parent then
                v195 = v194.Position;
            else
                v195 = v191.From;
            end;

            if v195 and v191.Travel + (v191.Fade or 0) > v192 then
                if not v191.A0 then
                    makeStreak(v191);
                end;

                local math_clamp_ret = math.clamp(v192 / v191.Travel, 0, 1);
                local math_clamp_ret2 = math.clamp((v192 - v191.Travel) / v191.Fade, 0, 1);
                local v196 = 1 - math_clamp_ret2;
                v191.A0.WorldPosition = v195:Lerp(v191.To, math_clamp_ret2);
                v191.A1.WorldPosition = v195:Lerp(v191.To, math_clamp_ret);
                v191.Soft.Transparency = NumberSequence.new(1 - v191.SoftStrength * 0.35 * v196, 1 - v191.SoftStrength * v196);
                v191.Core.Transparency = NumberSequence.new(1 - v191.CoreStrength * 0.35 * v196, 1 - v191.CoreStrength * v196);
                v193 = i;
            else
                endStreak(v191);
                table.remove(u179, i);
                v193 = i;
            end;
        else
            v193 = i;
        end;
    end;

    if #u179 == 0 then
        u179 = {};

        if u180 then
            u180:Disconnect();
            u180 = nil;
        end;

        if u181 then
            u181:Destroy();
            u181 = nil;
        end;
    end;
end;

local function onShots(p197) -- Line: 1417
    -- upvalues: u179 (ref), u180 (ref), RunService (copy), shotStep (copy), endStreak (copy), u181 (ref)
    if type(p197.Shots) ~= "table" then
        return;
    end;

    local v198 = (tonumber(p197.Start) or workspace:GetServerTimeNow()) + (os.clock() - workspace:GetServerTimeNow());
    local v199 = tonumber(p197.Travel) or 0.35;
    local math_clamp_ret = math.clamp(v199, 0.01, 5);
    local v200 = tonumber(p197.Beam);
    local v201;

    if typeof(p197.From) == "Vector3" then
        v201 = p197.From;
    else
        v201 = nil;
    end;

    for _, v in ipairs(p197.Shots) do
        if #u179 >= 400 then
            break;
        end;

        if type(v) == "table" then
            local v202 = tonumber(v[1]);
            local v203 = tonumber(v[2]);
            local v204 = tonumber(v[3]);

            if v202 and (v203 and v204) then
                local v205 = {
                    Beam = v200,
                    From = v201,
                    To = Vector3.new(v202, v203, v204)
                };
                local v206 = tonumber(v[4]) or 0;
                v205.Clock = v198 + math.max(0, v206);
                v205.Travel = math_clamp_ret;
                table.insert(u179, v205);
            end;
        end;
    end;

    if #u179 > 0 and not u180 then
        u180 = RunService.Heartbeat:Connect(function() -- Line: 1444
            -- upvalues: shotStep (ref), u179 (ref), endStreak (ref), u180 (ref), u181 (ref)
            local success, result = pcall(shotStep);

            if not success then
                warn("[SunflowerBeamsAnomaly] " .. tostring(result));

                for _, v in ipairs(u179) do
                    pcall(endStreak, v);
                end;

                u179 = {};

                if u180 then
                    u180:Disconnect();
                    u180 = nil;
                end;

                if u181 then
                    u181:Destroy();
                    u181 = nil;
                end;
            end;
        end);
    end;
end;

local function clear() -- Line: 1462
    -- upvalues: u6 (ref), u5 (ref)
    u6 = nil;
    local u207 = u5;
    u5 = nil;

    if u207 then
        if u207.Conn then
            u207.Conn:Disconnect();
        end;

        if u207.Bar and u207.Bar.Timer then
            pcall(function() -- Line: 1469
                -- upvalues: u207 (copy)
                u207.Bar.Timer:Destroy();
            end);
        end;

        if u207.Container then
            u207.Container:Destroy();
        end;
    end;
end;

local function stop() -- Line: 1476
    -- upvalues: u6 (ref), u5 (ref)
    u6 = nil;

    if u5 and not u5.Ending then
        u5.Ending = true;
        u5.EndClock = os.clock();
    end;
end;

local function step(p208) -- Line: 1484
    -- upvalues: u5 (ref), u6 (ref), clear (copy), drawBar (copy), drawBeam (copy)
    local v209 = u5;

    if not v209 then
        return;
    end;

    local os_clock_ret = os.clock();

    if not (v209.Ending or v209.Folder.Parent) then
        u6 = nil;

        if u5 and not u5.Ending then
            u5.Ending = true;
            u5.EndClock = os.clock();
        end;
    end;

    local v210 = 1;

    if v209.Ending then
        local v211 = (os_clock_ret - v209.EndClock) / math.max(0.01, v209.Look.EndFade);
        v210 = 1 - math.clamp(v211, 0, 1);

        if v210 <= 0 then
            clear();

            return;
        end;

        if v209.Bar then
            v209.Bar.Gui.Enabled = false;
        end;
    else
        local Attribute = v209.Folder:GetAttribute("Good");

        if Attribute then
            v209.Good = Attribute;
        end;

        drawBar();
    end;

    for _, v in ipairs(v209.Beams) do
        drawBeam(v, p208, os_clock_ret, v210);
    end;
end;

local function start(p212) -- Line: 1516
    -- upvalues: clear (copy), u6 (ref), u4 (copy), u7 (ref), u8 (ref), u5 (ref), makeBeam (copy), makeBar (copy), RunService (copy), step (copy)
    clear();
    local v213 = {};
    u6 = v213;
    local Happenings = workspace:WaitForChild("Happenings", 10);

    if Happenings then
        Happenings = Happenings:WaitForChild("SunflowerBeamsAnomaly", 10);
    end;

    if u6 ~= v213 or not Happenings then
        return;
    end;

    local v214 = tonumber(p212.Beams) or 3;
    local math_floor_ret = math.floor(v214);
    local v215 = {};

    for i = 1, math.clamp(math_floor_ret, 1, 8) do
        local v216 = Happenings:WaitForChild("Beam" .. i, 5);
        local v217;

        if v216 then
            v216:WaitForChild("Centre", 2);
            table.insert(v215, v216);
            v217 = i;
        else
            v217 = i;
        end;
    end;

    if u6 ~= v213 or not Happenings.Parent then
        return;
    end;

    u6 = nil;
    local v218 = {};

    for i, v in pairs(u4) do
        local v219;

        if type(p212.Look) == "table" then
            v219 = p212.Look[i];
        else
            v219 = nil;
        end;

        if typeof(v219) ~= typeof(v) then
            v219 = v;
        end;

        v218[i] = v219;
    end;

    for _, v in ipairs({ "BeamSides", "BeamInnerSides", "CoreSides" }) do
        local v220 = v218[v];

        if v220 ~= v220 then
            v220 = u4[v];
        end;

        local math_floor_ret2 = math.floor(v220);
        v218[v] = math.clamp(math_floor_ret2, 6, 48);
    end;

    local v221 = {};

    for _, v in ipairs(v218.BeamLayers) do
        if type(v) == "number" and (v > 0 and (v <= 1 and #v221 < 12)) then
            table.insert(v221, v);
        end;
    end;

    v218.BeamLayers = #v221 == 0 and { 1 } or v221;
    local v222 = {};

    for _, v in ipairs({ "Good", "Bad" }) do
        v222[v] = {
            BeamColor = v218[v .. "Color"],
            BeamStrength = v218[v .. "BeamStrength"],
            BeamGlow = v218[v .. "BeamGlow"],
            CoreColor = v218[v .. "CoreColor"],
            CoreStrength = v218[v .. "CoreStrength"],
            CircleColor = v218[v .. "CircleColor"],
            CircleStrength = v218[v .. "CircleStrength"],
            CircleGlow = v218[v .. "CircleGlow"],
            LampGlowColor = v218[v .. "LampGlowColor"]
        };
    end;

    u7 = v218;
    u8 = v222;
    local Folder = Instance.new("Folder");
    Folder.Name = "SunflowerBeamsAnomalyLocal";
    Folder.Parent = workspace:FindFirstChild("Particles") or workspace;
    local v223 = tonumber(p212.Duration) or 180;
    u5 = {
        Bar = nil,
        Ending = false,
        Errors = 0,
        Folder = Happenings,
        Container = Folder,
        Look = v218,
        Kinds = v222,
        Name = type(p212.Name) ~= "string" and "Sunflower Beams" or p212.Name,
        Duration = v223,
        EndTime = tonumber(p212.EndTime) or workspace:GetServerTimeNow() + (tonumber(p212.TimeLeft) or v223),
        GroundY = tonumber(p212.GroundY) or 0,
        Good = Happenings:GetAttribute("Good") or 1,
        Beams = {}
    };

    for i, v in ipairs(v215) do
        u5.Beams[i] = makeBeam(i, v);
    end;

    local v224 = u5.Beams[1];

    if v224 and v224.Centre then
        local Centre = v224.Centre;
        local Name = u5.Name;
        local v225 = Happenings:GetAttribute("Level") or 1;
        u5.Bar = makeBar(Centre, Name .. " (Lvl " .. tostring(v225) .. ")");
    end;

    local u226 = u5;
    u226.Conn = RunService.Heartbeat:Connect(function(p227) -- Line: 1613
        -- upvalues: step (ref), u226 (copy), u5 (ref), clear (ref)
        local success, result = pcall(step, p227);

        if not success then
            warn("[SunflowerBeamsAnomaly] " .. tostring(result));
            local v228 = u226;
            v228.Errors = v228.Errors + 1;

            if u226.Errors >= 5 and u5 == u226 then
                clear();
            end;
        end;
    end);
end;

local function onMessage(p229) -- Line: 1627
    -- upvalues: start (copy), u5 (ref), onShots (copy), u6 (ref)
    if type(p229) ~= "table" then
        return;
    end;

    if p229.Action == "Start" then
        start(p229);

        return;
    end;

    if p229.Action == "Level" then
        if u5 and (not u5.Ending and type(p229.Good) == "number") then
            u5.Good = p229.Good;
        end;
    else
        if p229.Action == "Shots" then
            onShots(p229);

            return;
        end;

        if p229.Action == "End" then
            u6 = nil;

            if u5 and not u5.Ending then
                u5.Ending = true;
                u5.EndClock = os.clock();
            end;
        end;
    end;
end;

pcall(function() -- Line: 1653
    -- upvalues: Events (copy), onMessage (copy)
    Events.ClientListen("SunflowerBeamsAnomalyEvent", function(p230) -- Line: 1657
        -- upvalues: onMessage (ref)
        local success, result = pcall(onMessage, p230);

        if not success then
            warn("[SunflowerBeamsAnomaly] " .. tostring(result));
        end;
    end);
end);

return {};