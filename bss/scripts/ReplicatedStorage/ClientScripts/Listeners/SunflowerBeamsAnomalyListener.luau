-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local Events = require(game.ReplicatedStorage.Events);
local u1 = nil;
local u2 = nil;
pcall(function() -- Line: 92
    -- upvalues: u1 (ref)
    u1 = require(game.ReplicatedStorage.Gui.RadialTimer);
end);
pcall(function() -- Line: 93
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
    EnrageGlow = 1.6,
    ShootSeconds = 0.5,
    Grace = 1.5,
    BarHeight = 8,
    BarScale = 1,
    BarMaxDistance = 250,
    BarShrinkUntil = 0,
    EndFade = 0.5,
    BuzzSoundId = "rbxassetid://98023435179875",
    BuzzSoundIdGood = "rbxassetid://72516190379126",
    BuzzVolume = 0.6,
    BuzzVolumeGood = 0.2,
    BuzzVolumeLaser = 0.6,
    BuzzSpeedGood = 1,
    BuzzSpeedBad = 1,
    BuzzSpeedLaser = 1,
    SoundMasterVolume = 1,
    SoundNear = 40,
    SoundFar = 250,
    LightOnSoundId = "rbxassetid://136538969893991",
    LightOnSoundVolume = 1.5,
    LightOnSoundSpeed = 1,
    LightOnSoundStart = 0.29,
    WarningSoundId = "rbxassetid://103344390681066",
    WarningSoundVolume = 0.3,
    WarningSoundSpeed = 1,
    WarningOnRage = true,
    WarningOnChase = true,
    WarningChaseOwnOnly = true,
    ChargeSoundId = "rbxassetid://112893633784116",
    ChargeSoundVolume = 0.55,
    ChargeSoundSpeed = 1,
    ChargeSoundSeconds = 1.109,
    ShotSoundId = "rbxassetid://128559980539451",
    ShotSoundVolume = 0.26,
    ShotSoundSpeed = 1,
    SmallPulseSoundVolume = 0.4,
    ImpactSoundId = "rbxassetid://80006032976887",
    ImpactSoundVolume = 0.4,
    ImpactSoundSpeed = 1,
    ImpactSoundStart = 0.17,
    ImpactSoundSmallPulse = 0.4,
    BurnSoundId = "rbxassetid://114114496294440",
    BurnSoundVolume = 0.25,
    BurnSoundSpeed = 1,
    BurnSoundSpeedSpread = 0.06,
    BurnSoundEvery = 0.25,
    BuzzNear = 20,
    BuzzFar = 120,
    ChaseLineWidth = 0.7,
    ChaseLineStrength = 0.6,
    PulseBlinkSeconds = 2,
    PulseBlinkFrom = 2,
    PulseBlinkTo = 12,
    PulseCoolStrength = 0.35,
    LaserLineWidth = 0.6,
    LaserLineColor = Color3.fromRGB(255, 225, 215),
    LaserFlare = 3,
    LaserFlicker = 20,
    LaserLightRange = 14,
    LaserLightBrightness = 4,
    LaserSparks = 35,
    BigCircleStrength = 0.8,
    BigCircleShape = { { 0, 0.7 }, { 0.8, 0.7 }, { 0.9, 1 }, { 0.95, 1 }, { 1, 0 } },
    BigShotEnabled = true,
    BigShotCharge = 0.7,
    BigShotChargeSize = 7,
    BigShotTravel = 0.45,
    BigShotImpact = 1.1,
    BigShotCoreColor = Color3.fromRGB(255, 232, 220),
    BigShotMidColor = Color3.fromRGB(240, 30, 38),
    BigShotOuterColor = Color3.fromRGB(120, 6, 16),
    BigShotRingReach = 1.45,
    BigShotDomeHeight = 0.4,
    BigShotColumnHeight = 0,
    BigShotShake = true,
    BigShotShakeAngle = 1.5,
    BigShotShakeSeconds = 0.6,
    BigShotShakeReach = 90,
    RedPulseShot = true,
    RedPulseBlink = 1,
    RedPulseCharge = 0.4,
    RedPulseTravel = 0.3,
    RedPulseImpact = 0.7,
    RedPulseShotScale = 0.5,
    RedPulseColumnHeight = 17,
    RedPulseShakeAngle = 0.5,
    RedPulseShakeReach = 45,
    GoodFleeTrail = true,
    GoodFleeTrailSeconds = 0.4,
    GoodFleeTrailStrength = 0.35,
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

local function commas(p9) -- Line: 320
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

local function timeLeft() -- Line: 329
    -- upvalues: u5 (ref)
    local v11 = u5.EndTime - workspace:GetServerTimeNow();

    return math.max(0, v11);
end;

local function makeBar(p12, p13) -- Line: 343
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

local function drawBar() -- Line: 429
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

local function widthFrame(p28) -- Line: 514
    return CFrame.fromMatrix(Vector3.new(0, 0, 0), p28:Cross(Vector3.new(0, 1, 0)).Unit, p28);
end;

local function lightSequence(u29, u30, u31, u32) -- Line: 528
    local function one(p33) -- Line: 529
        -- upvalues: u32 (copy), u31 (copy)
        return (1 - math.clamp(p33, 0, 0.98)) ^ (u32 / math.max(1, u31));
    end;

    local success, result = pcall(function() -- Line: 532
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

local function lampSize(u37) -- Line: 547
    local u38 = 1.5;
    local u39 = 7;
    pcall(function() -- Line: 549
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

local function makeGlow(p41, p42, p43) -- Line: 563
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

local function holder(p44) -- Line: 587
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

local function soundOn(p45, p46, p47, p48, p49) -- Line: 610
    local v50 = p46:FindFirstChild(p47);

    if v50 then
        return v50;
    end;

    local Sound = Instance.new("Sound");
    Sound.Name = p47;
    Sound.SoundId = p48;
    Sound.Volume = 0;

    if not p49 then
        Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
        Sound.RollOffMinDistance = math.max(1, p45.SoundNear);
        Sound.RollOffMaxDistance = math.max(p45.SoundNear + 1, p45.SoundFar);
    end;

    Sound.Parent = p46;

    return Sound;
end;

local function playOnce(p51, p52, p53, p54, p55, p56, p57, p58) -- Line: 629
    -- upvalues: soundOn (copy)
    if type(p54) ~= "string" or (p54 == "" or not p52) then
        return nil;
    end;

    local v59 = math.max(0, p55) * math.max(0, p51.SoundMasterVolume);

    if v59 <= 0 or p56 <= 0 then
        return nil;
    end;

    local v60 = soundOn(p51, p52, p53, p54, p58);
    v60.Volume = math.min(v59, 10);
    v60.PlaybackSpeed = math.clamp(p56, 0.1, 4);

    if p57 and p57 > 0.02 then
        v60.PlaybackRegion = NumberRange.new(p57, p57 + 600);
        v60.PlaybackRegionsEnabled = true;
    elseif v60.PlaybackRegionsEnabled then
        v60.PlaybackRegionsEnabled = false;
    end;

    v60:Play();

    return v60;
end;

local function readySound(p61, p62, p63, p64, p65, p66) -- Line: 649
    -- upvalues: soundOn (copy)
    if type(p64) ~= "string" or (p64 == "" or not p62) then
        return;
    end;

    if math.max(0, p65) * math.max(0, p61.SoundMasterVolume) <= 0 then
        return;
    end;

    pcall(soundOn, p61, p62, p63, p64, p66);
end;

local u67 = false;

local function sfx(...) -- Line: 657
    -- upvalues: playOnce (copy), u67 (ref)
    local success, result = pcall(playOnce, ...);

    if success then
        return result;
    end;

    if not u67 then
        u67 = true;
        warn("[SunflowerBeamsAnomalyListener] a sound: " .. tostring(result));
    end;

    return nil;
end;

local function smokeProto() -- Line: 678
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

local function sizeSmoke(p68, p69) -- Line: 685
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

    local v70 = {};

    for i, v in ipairs(ParticleTools.Size.Keypoints) do
        v70[i] = NumberSequenceKeypoint.new(v.Time, v.Value * p69, v.Envelope * p69);
    end;

    p68.Size = NumberSequence.new(v70);
end;

local function smokeFor(p71) -- Line: 695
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

    local v72 = ParticleTools:Clone();
    v72.Name = "Smoke";
    v72.Enabled = false;
    sizeSmoke(v72, p71);

    return v72;
end;

local function puffSmoke(p73, p74, p75, p76) -- Line: 710
    -- upvalues: sizeSmoke (copy)
    local math_floor_ret = math.floor(p75);

    if math_floor_ret <= 0 or p76 <= 0 then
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

    local v77;

    if ParticleTools then
        v77 = ParticleTools:Clone();
        v77.Name = "Smoke";
        v77.Enabled = false;
        sizeSmoke(v77, p76);
    else
        v77 = nil;
    end;

    if not v77 then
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
    local math_max_ret = math.max(0.2, p74);
    local math_max_ret2 = math.max(0.2, p74);
    Part.Size = Vector3.new(math_max_ret, 0.2, math_max_ret2);
    Part.CFrame = CFrame.new(p73);
    v77.Shape = Enum.ParticleEmitterShape.Disc;
    v77.Parent = Part;
    Part.Parent = workspace:FindFirstChild("Particles") or workspace;
    v77:Emit(math_floor_ret);
    game:GetService("Debris"):AddItem(Part, 4);
end;

local function firePulseDisk(u78, u79, u80, u81, p82, p83, u84) -- Line: 737
    -- upvalues: Color3_fromRGB_ret3 (copy)
    local LocalFX = game.ReplicatedStorage:FindFirstChild("LocalFX");

    if LocalFX then
        LocalFX = LocalFX:FindFirstChild("BeamShot");
    end;

    if LocalFX then
        LocalFX = LocalFX:FindFirstChild("Spotlight");
    end;

    local u85;

    if LocalFX and LocalFX:IsA("Part") then
        u85 = LocalFX:Clone();
    else
        u85 = Instance.new("Part");
        u85.Material = Enum.Material.Neon;
    end;

    u85.Name = "SunflowerBeamsPulse";
    u85.Shape = Enum.PartType.Cylinder;
    u85.Color = Color3_fromRGB_ret3;
    u85.Anchored = true;
    u85.CanCollide = false;
    u85.CanTouch = false;
    u85.CanQuery = false;
    u85.CastShadow = false;
    local math_max_ret = math.max(0.05, p82);
    local math_max_ret2 = math.max(0.01, p83);
    local CFrame_Angles_ret = CFrame.Angles(0, 0, 1.5707963267948966);

    local function place(p86) -- Line: 761
        -- upvalues: u80 (copy), u81 (copy), u85 (ref), math_max_ret (ref), u78 (copy), u79 (copy), CFrame_Angles_ret (copy)
        local v87 = u80 + (u81 - u80) * p86;
        u85.Size = Vector3.new(math_max_ret, v87 * 2, v87 * 2);
        u85.CFrame = CFrame.new(u78:Lerp(u79, p86)) * CFrame_Angles_ret;
    end;

    local v88 = u80 + (u81 - u80) * 0;
    u85.Size = Vector3.new(math_max_ret, v88 * 2, v88 * 2);
    u85.CFrame = CFrame.new(u78:Lerp(u79, 0)) * CFrame_Angles_ret;
    u85.Parent = workspace:FindFirstChild("Particles") or workspace;
    local os_clock_ret = os.clock();
    local u89 = nil;
    u89 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 771
        -- upvalues: os_clock_ret (copy), math_max_ret2 (ref), u80 (copy), u81 (copy), u85 (ref), math_max_ret (ref), u78 (copy), u79 (copy), CFrame_Angles_ret (copy), u84 (copy), u89 (ref)
        local v90 = os.clock() - os_clock_ret;

        if v90 < math_max_ret2 then
            local v91 = v90 / math_max_ret2;
            local v92 = u80 + (u81 - u80) * v91;
            u85.Size = Vector3.new(math_max_ret, v92 * 2, v92 * 2);
            u85.CFrame = CFrame.new(u78:Lerp(u79, v91)) * CFrame_Angles_ret;

            return;
        end;

        if u84 <= 0 or v90 >= math_max_ret2 + u84 then
            u89:Disconnect();
            u85:Destroy();

            return;
        end;

        local v93 = u80 + (u81 - u80) * 1;
        u85.Size = Vector3.new(math_max_ret, v93 * 2, v93 * 2);
        u85.CFrame = CFrame.new(u78:Lerp(u79, 1)) * CFrame_Angles_ret;
        u85.Transparency = math.clamp((v90 - math_max_ret2) / u84, 0, 1);
    end);
end;

local function fleeTrail(u94, u95, u96, u97, u98, u99, p100) -- Line: 801
    local u101 = workspace:FindFirstChild("Particles") or workspace;
    local math_max_ret = math.max(0.05, p100.GoodFleeTrailSeconds);
    local math_clamp_ret = math.clamp(p100.GoodFleeTrailStrength, 0, 1);
    local CFrame_Angles_ret = CFrame.Angles(0, 0, 1.5707963267948966);
    local u102 = {};
    local u103 = nil;
    local u104 = nil;

    local function finish() -- Line: 811
        -- upvalues: u104 (ref), u102 (copy)
        if u104 then
            u104:Disconnect();
        end;

        for _, v in ipairs(u102) do
            v.Part:Destroy();
        end;

        table.clear(u102);
    end;

    local function step() -- Line: 817
        -- upvalues: u95 (copy), u94 (copy), u98 (copy), u96 (copy), u103 (ref), u97 (copy), u99 (copy), math_clamp_ret (copy), CFrame_Angles_ret (copy), u101 (copy), u102 (copy), math_max_ret (copy), finish (copy)
        local os_clock_ret = os.clock();
        local v105 = workspace:GetServerTimeNow() - u95;
        local v106 = u94.Pos and Vector3.new(u94.Pos.X, u98, u94.Pos.Z);

        if v106 and (v105 >= 0 and (v105 <= u96 and (not u103 or (v106 - u103).Magnitude >= u97 * 0.7))) then
            u103 = v106;
            local Part = Instance.new("Part");
            Part.Name = "SunflowerBeamsFleeTrail";
            Part.Shape = Enum.PartType.Cylinder;
            Part.Material = Enum.Material.Neon;
            Part.Color = u99;
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanTouch = false;
            Part.CanQuery = false;
            Part.CastShadow = false;
            Part.Transparency = 1 - math_clamp_ret;
            Part.Size = Vector3.new(0.15, u97 * 2, u97 * 2);
            Part.CFrame = CFrame.new(v106) * CFrame_Angles_ret;
            Part.Parent = u101;
            table.insert(u102, {
                Part = Part,
                Born = os_clock_ret
            });
        end;

        for i = #u102, 1, -1 do
            local v107 = u102[i];
            local v108 = (os_clock_ret - v107.Born) / math_max_ret;
            local v109;

            if v108 >= 1 then
                v107.Part:Destroy();
                table.remove(u102, i);
                v109 = i;
            else
                v107.Part.Transparency = 1 - math_clamp_ret * (1 - v108);
                v109 = i;
            end;
        end;

        if u96 < v105 and #u102 == 0 then
            finish();
        end;
    end;

    u104 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 854
        -- upvalues: step (copy), finish (copy)
        local success, result = pcall(step);

        if not success then
            warn("[SunflowerBeamsAnomalyListener] the good light\'s trail: " .. tostring(result));
            finish();
        end;
    end);
end;

local Color3_fromRGB_ret4 = Color3.fromRGB(46, 6, 10);

local function fireBigShot(u110, u111, u112, u113, u114, u115) -- Line: 885
    -- upvalues: Color3_fromRGB_ret4 (copy)
    local u116 = workspace:FindFirstChild("Particles") or workspace;
    local BigShotCoreColor = u114.BigShotCoreColor;
    local BigShotMidColor = u114.BigShotMidColor;
    local BigShotOuterColor = u114.BigShotOuterColor;
    local math_max_ret = math.max(0, u114.BigShotCharge);
    local math_max_ret2 = math.max(0.01, u114.BigShotTravel);
    local math_max_ret3 = math.max(0.1, u114.BigShotImpact);
    local CFrame_Angles_ret = CFrame.Angles(0, 0, 1.5707963267948966);
    local u117 = {};

    local function part(p118, p119, p120) -- Line: 896
        -- upvalues: u111 (copy), u116 (copy), u117 (copy)
        local Part = Instance.new("Part");
        Part.Name = "SunflowerBeamsBigShot" .. p118;
        Part.Shape = p119;
        Part.Material = Enum.Material.Neon;
        Part.Color = p120;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanTouch = false;
        Part.CanQuery = false;
        Part.CastShadow = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.CFrame = CFrame.new(u111);
        Part.Parent = u116;
        table.insert(u117, Part);

        return Part;
    end;

    local function lay(p121, p122, p123, p124, p125) -- Line: 916
        -- upvalues: CFrame_Angles_ret (copy)
        local math_max_ret4 = math.max(0.05, p124);
        local math_max_ret5 = math.max(0.1, p123 * 2);
        local math_max_ret6 = math.max(0.1, p123 * 2);
        p121.Size = Vector3.new(math_max_ret4, math_max_ret5, math_max_ret6);
        p121.CFrame = CFrame.new(p122) * CFrame_Angles_ret;
        p121.Transparency = math.clamp(p125, 0, 1);
    end;

    local function outQuint(p126) -- Line: 922
        return 1 - (1 - math.clamp(p126, 0, 1)) ^ 5;
    end;

    local function mix(p127, p128, p129) -- Line: 926
        return p127 + (p128 - p127) * math.clamp(p129, 0, 1);
    end;

    local u130 = nil;
    local u131 = nil;
    local u132 = nil;
    local Position = u110.Position;

    local function makeBalls() -- Line: 937
        -- upvalues: part (copy), BigShotCoreColor (copy), BigShotMidColor (copy)
        return {
            Core = part("Charge", Enum.PartType.Ball, BigShotCoreColor),
            Glow = part("ChargeGlow", Enum.PartType.Ball, BigShotMidColor)
        };
    end;

    local function makeDisks() -- Line: 948
        -- upvalues: part (copy), BigShotOuterColor (copy), BigShotMidColor (copy), BigShotCoreColor (copy)
        return {
            {
                Lead = 0.07,
                Width = 1,
                Thick = 0.5,
                See = 0.35,
                Part = part("Outer", Enum.PartType.Cylinder, BigShotOuterColor)
            },
            {
                Lead = 0.035,
                Width = 0.74,
                Thick = 0.7,
                See = 0.1,
                Part = part("Mid", Enum.PartType.Cylinder, BigShotMidColor)
            },
            {
                Lead = 0,
                Width = 0.46,
                Thick = 0.9,
                See = 0,
                Part = part("Core", Enum.PartType.Cylinder, BigShotCoreColor)
            },
            {
                Lead = -0.1,
                Width = 0.34,
                Thick = 0.4,
                See = 0.35,
                Part = part("Trail1", Enum.PartType.Cylinder, BigShotCoreColor)
            },
            {
                Lead = -0.2,
                Width = 0.24,
                Thick = 0.4,
                See = 0.55,
                Part = part("Trail2", Enum.PartType.Cylinder, BigShotMidColor)
            },
            {
                Lead = -0.3,
                Width = 0.15,
                Thick = 0.4,
                See = 0.75,
                Part = part("Trail3", Enum.PartType.Cylinder, BigShotMidColor)
            }
        };
    end;

    local function makeLanding() -- Line: 959
        -- upvalues: part (copy), BigShotCoreColor (copy), Color3_fromRGB_ret4 (ref), u114 (copy), BigShotMidColor (copy), u111 (copy)
        local v133 = {
            RingSaid = nil,
            Flash = part("Flash", Enum.PartType.Cylinder, BigShotCoreColor),
            Mark = part("Mark", Enum.PartType.Cylinder, Color3_fromRGB_ret4)
        };
        local v134;

        if u114.BigShotColumnHeight > 0 then
            v134 = part("Column", Enum.PartType.Cylinder, BigShotCoreColor);
        else
            v134 = nil;
        end;

        v133.Column = v134;
        local v135;

        if u114.BigShotColumnHeight > 0 then
            v135 = part("ColumnGlow", Enum.PartType.Cylinder, BigShotMidColor);
        else
            v135 = nil;
        end;

        v133.ColumnGlow = v135;
        v133.Dome = part("Dome", Enum.PartType.Block, BigShotMidColor);
        v133.Strips = {};
        local SpecialMesh = Instance.new("SpecialMesh");
        SpecialMesh.MeshType = Enum.MeshType.Sphere;
        SpecialMesh.Parent = v133.Dome;
        v133.Dome.Size = Vector3.new(1, 1, 1);
        v133.Dome.CFrame = CFrame.new(u111);
        v133.DomeMesh = SpecialMesh;
        local v136 = part("Ring", Enum.PartType.Block, BigShotMidColor);
        v136.Size = Vector3.new(1, 1, 1);
        v136.CFrame = CFrame.new(u111 + Vector3.new(0, 0.5, 0));

        for i = 1, 28 do
            local v137 = (i - 0.5) * 2 * 0.1121997376282069;
            local v138 = -math.sin(v137);
            local math_cos_ret = math.cos(v137);
            local Vector3_new_ret = Vector3.new(v138, 0, math_cos_ret);
            local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3_new_ret:Cross(Vector3.new(0, 1, 0)).Unit, Vector3_new_ret);
            local math_cos_ret2 = math.cos(v137);
            local math_sin_ret = math.sin(v137);
            local v139 = Vector3.new(math_cos_ret2, 0, math_sin_ret) * 0.9937122098932426;
            local Attachment = Instance.new("Attachment");
            Attachment.CFrame = CFrame_fromMatrix_ret;
            Attachment.Parent = v136;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.CFrame = CFrame_fromMatrix_ret + v139;
            Attachment2.Parent = v136;
            local Beam = Instance.new("Beam");
            Beam.Attachment0 = Attachment;
            Beam.Attachment1 = Attachment2;
            Beam.FaceCamera = false;
            Beam.Segments = 12;
            Beam.Width0 = 0;
            Beam.Width1 = 0.2239289522066157;
            Beam.Color = ColorSequence.new(BigShotCoreColor, BigShotMidColor);
            Beam.LightEmission = 0.7;
            Beam.LightInfluence = 0;
            Beam.Transparency = NumberSequence.new(1);
            Beam.Parent = v136;
            table.insert(v133.Strips, {
                Chord = 0.2239289522066157,
                Beam = Beam,
                To = Attachment2,
                Spot = v139
            });
            local _ = i;
        end;

        return v133;
    end;

    local u140 = nil;

    local function _() -- Line: 1012
        -- upvalues: u140 (ref), u117 (copy)
        if u140 then
            u140:Disconnect();
        end;

        for _, v in ipairs(u117) do
            v:Destroy();
        end;
    end;

    local function u161() -- Line: 1017
        -- upvalues: u113 (copy), u115 (copy), u140 (ref), u117 (copy), math_max_ret (copy), u130 (ref), makeBalls (copy), Position (ref), u110 (copy), u114 (copy), math_max_ret2 (copy), u131 (ref), makeDisks (copy), u112 (copy), u111 (copy), CFrame_Angles_ret (copy), math_max_ret3 (copy), u132 (ref), makeLanding (copy), BigShotCoreColor (copy), BigShotMidColor (copy)
        local v141 = workspace:GetServerTimeNow() - u113;

        if v141 < 0 then
            if not u115() then
                if u140 then
                    u140:Disconnect();
                end;

                for _, v in ipairs(u117) do
                    v:Destroy();
                end;

                return;
            end;

            if math_max_ret <= 0 then
                return;
            end;

            if not u130 then
                u130 = makeBalls();
            end;

            Position = u110.Position;
            local math_clamp_ret = math.clamp(1 + v141 / math_max_ret, 0, 1);
            local v142;

            if math_clamp_ret < 0.85 then
                v142 = 1 - (1 - math.clamp(math_clamp_ret / 0.85, 0, 1)) ^ 5;
            else
                v142 = 1 - (math_clamp_ret - 0.85) / 0.15 * 0.25;
            end;

            local math_max_ret4 = math.max(0.1, u114.BigShotChargeSize * v142);
            u130.Core.Size = Vector3.new(math_max_ret4, math_max_ret4, math_max_ret4);
            u130.Core.CFrame = CFrame.new(Position);
            u130.Core.Transparency = 0;
            u130.Glow.Size = Vector3.new(math_max_ret4, math_max_ret4, math_max_ret4) * 1.7;
            u130.Glow.CFrame = CFrame.new(Position);
            u130.Glow.Transparency = 0.6;

            return;
        end;

        if u130 then
            u130.Core:Destroy();
            u130.Glow:Destroy();
            u130 = nil;
        end;

        if v141 < math_max_ret2 then
            if not u131 then
                u131 = makeDisks();
            end;

            local v143 = v141 / math_max_ret2;
            local v144 = v143 * v143;

            for _, v in ipairs(u131) do
                local v145 = v144 + v.Lead;

                if v145 <= 0 then
                    v.Part.Transparency = 1;
                else
                    local math_min_ret = math.min(v145, 1);
                    local v146 = u112 * (u114.PulseDiskStart + (1 - u114.PulseDiskStart) * math_min_ret) * v.Width;
                    local Part = v.Part;
                    local v147 = Position:Lerp(u111, math_min_ret);
                    local See = v.See;
                    local math_max_ret4 = math.max(0.05, v.Thick);
                    local math_max_ret5 = math.max(0.1, v146 * 2);
                    local math_max_ret6 = math.max(0.1, v146 * 2);
                    Part.Size = Vector3.new(math_max_ret4, math_max_ret5, math_max_ret6);
                    Part.CFrame = CFrame.new(v147) * CFrame_Angles_ret;
                    Part.Transparency = math.clamp(See, 0, 1);
                end;
            end;

            return;
        end;

        if u131 then
            for _, v in ipairs(u131) do
                v.Part:Destroy();
            end;

            u131 = nil;
        end;

        local v148 = (v141 - math_max_ret2) / math_max_ret3;

        if v148 >= 1 then
            if u140 then
                u140:Disconnect();
            end;

            for _, v in ipairs(u117) do
                v:Destroy();
            end;

            return;
        end;

        if not u132 then
            u132 = makeLanding();

            if u114.BigShotShake and v148 < 0.5 then
                task.spawn(function() -- Line: 1083
                    -- upvalues: u111 (ref), u114 (ref)
                    pcall(function() -- Line: 1084
                        -- upvalues: u111 (ref), u114 (ref)
                        require(game.ReplicatedStorage.LocalFX).ClientRun("ScreenShake", {
                            Strength = 1,
                            Pos = u111,
                            Reach = math.max(1, u114.BigShotShakeReach),
                            MaxAngle = math.max(0, u114.BigShotShakeAngle),
                            Dur = math.max(0.05, u114.BigShotShakeSeconds)
                        });
                    end);
                end);
            end;
        end;

        local v149 = u132;
        v149.Flash.Color = BigShotCoreColor:Lerp(BigShotMidColor, (math.clamp(v148 / 0.3, 0, 1)));
        local Flash = v149.Flash;
        local v150 = u112;
        local v151 = 0.05 + 0.95 * math.clamp(v148 / 0.35, 0, 1);
        local math_max_ret4 = math.max(0.1, v150 * 2);
        local math_max_ret5 = math.max(0.1, v150 * 2);
        Flash.Size = Vector3.new(0.3, math_max_ret4, math_max_ret5);
        Flash.CFrame = CFrame.new(u111 + Vector3.new(0, 0.3, 0)) * CFrame_Angles_ret;
        Flash.Transparency = math.clamp(v151, 0, 1);
        local Mark = v149.Mark;
        local v152 = u112;
        local v153 = 0.3 + 0.7 * math.clamp(v148, 0, 1);
        local math_max_ret6 = math.max(0.1, v152 * 2);
        local math_max_ret7 = math.max(0.1, v152 * 2);
        Mark.Size = Vector3.new(0.15, math_max_ret6, math_max_ret7);
        Mark.CFrame = CFrame.new(u111 + Vector3.new(0, 0.1, 0)) * CFrame_Angles_ret;
        Mark.Transparency = math.clamp(v153, 0, 1);
        local v154 = 1 - (1 - math.clamp(v148 / 0.6, 0, 1)) ^ 5;
        local v155 = u112 * 2 * (0.5 + 0.55 * v154);
        local DomeMesh = v149.DomeMesh;
        local math_max_ret8 = math.max(0.1, u112 * 2 * u114.BigShotDomeHeight * (0.35 + 0.65 * v154));
        DomeMesh.Scale = Vector3.new(v155, math_max_ret8, v155);
        v149.Dome.Transparency = 0.45 + 0.55 * math.clamp(v148 / 0.7, 0, 1);

        if v149.Column then
            local v156 = u114.BigShotColumnHeight * (1 - (1 - math.clamp(v148 / 0.3, 0, 1)) ^ 5);
            local math_max_ret9 = math.max(0.2, v156);
            local math_max_ret10 = math.max(0.2, u112 * 0.07);
            v149.Column.Size = Vector3.new(math_max_ret9, math_max_ret10, math_max_ret10);
            v149.Column.CFrame = CFrame.new(u111 + Vector3.new(0, math_max_ret9 / 2, 0)) * CFrame_Angles_ret;
            v149.Column.Transparency = 0.1 + 0.9 * math.clamp(v148 / 0.4, 0, 1);
            v149.ColumnGlow.Size = Vector3.new(math_max_ret9, math_max_ret10 * 2.8, math_max_ret10 * 2.8);
            v149.ColumnGlow.CFrame = v149.Column.CFrame;
            v149.ColumnGlow.Transparency = 0.6 + 0.4 * math.clamp(v148 / 0.4, 0, 1);
        end;

        local math_max_ret9 = math.max(0.6, u114.BigShotRingReach);
        local v157 = 1 - (1 - math.clamp(v148 / 0.8, 0, 1)) ^ 5;
        local v158 = u112 * (0.55 + (math_max_ret9 - 0.55) * math.clamp(v157, 0, 1));

        for _, v in ipairs(v149.Strips) do
            v.To.Position = v.Spot * v158;
            v.Beam.Width1 = v.Chord * v158;
        end;

        local v159 = (0.05 + 0.95 * math.clamp(v148 / 0.8, 0, 1)) * 50 + 0.5;
        local v160 = math.floor(v159) / 50;

        if v160 ~= v149.RingSaid then
            v149.RingSaid = v160;
            local NumberSequence_new_ret = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.8, 1),
                NumberSequenceKeypoint.new(0.88, v160),
                NumberSequenceKeypoint.new(0.96, v160),
                NumberSequenceKeypoint.new(1, 1)
            });

            for _, v in ipairs(v149.Strips) do
                v.Beam.Transparency = NumberSequence_new_ret;
            end;
        end;
    end;

    u140 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 1143
        -- upvalues: u161 (copy), u140 (ref), u117 (copy)
        local success, result = pcall(u161);

        if not success then
            warn("[SunflowerBeamsAnomalyListener] the big sunflower\'s shot: " .. tostring(result));

            if u140 then
                u140:Disconnect();
            end;

            for _, v in ipairs(u117) do
                v:Destroy();
            end;
        end;
    end);
end;

local u162 = setmetatable({}, {
    __mode = "k"
});

local function smallShotLook(p163) -- Line: 1162
    -- upvalues: u162 (copy)
    local v164 = u162[p163];

    if not v164 then
        local math_clamp_ret = math.clamp(p163.RedPulseShotScale, 0.1, 1);
        local v165 = {
            BigShotCharge = p163.RedPulseCharge,
            BigShotChargeSize = p163.BigShotChargeSize * math_clamp_ret,
            BigShotTravel = p163.RedPulseTravel,
            BigShotImpact = p163.RedPulseImpact,
            BigShotColumnHeight = p163.RedPulseColumnHeight
        };
        v165.BigShotShake = p163.BigShotShake and p163.RedPulseShakeAngle > 0;
        v165.BigShotShakeAngle = p163.RedPulseShakeAngle;
        v165.BigShotShakeReach = p163.RedPulseShakeReach;
        v164 = setmetatable(v165, {
            __index = p163
        });
        u162[p163] = v164;
    end;

    return v164;
end;

local function makeBeam(p166, p167) -- Line: 1181
    -- upvalues: u5 (ref), makeGlow (copy), soundOn (copy), sizeSmoke (copy)
    local Look = u5.Look;
    local CircleRadius = Look.CircleRadius;
    local Centre = p167:FindFirstChild("Centre");
    local u168;

    if Centre and Centre:IsA("ObjectValue") then
        u168 = Centre.Value;
    else
        u168 = nil;
    end;

    local v169 = p167:GetAttribute("Pos") or Vector3.new(0, u5.GroundY, 0);
    local Part = Instance.new("Part");
    Part.Name = "Circle" .. p166;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(v169.X, u5.GroundY + Look.CircleAbove, v169.Z);
    local Part2 = Instance.new("Part");
    Part2.Name = "Lamp" .. p166;
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanTouch = false;
    Part2.CanQuery = false;
    Part2.CastShadow = false;
    Part2.Transparency = 1;
    Part2.Size = Vector3.new(0.2, 0.2, 0.2);
    local v170;

    if u168 then
        v170 = CFrame.new(u168.Position);
    else
        v170 = Part.CFrame;
    end;

    Part2.CFrame = v170;
    local u171 = 1.5;
    local u172 = 7;
    pcall(function() -- Line: 549
        -- upvalues: u168 (copy), u171 (ref), u172 (ref)
        local Size = u168.Size;
        local v173 = u168:FindFirstChildWhichIsA("SpecialMesh");

        if v173 then
            Size = Size * v173.Scale;
        end;

        u171 = math.min(Size.X, Size.Y, Size.Z) / 2;
        u172 = math.max(Size.X, Size.Y, Size.Z);
    end);
    local v174 = u171;
    local v175 = v174 * Look.BeamStart / math.max(0.01, CircleRadius);
    local math_clamp_ret = math.clamp(v175, 0.01, 0.9);
    local u176 = {
        Circle = {},
        Beam = {},
        Core = {}
    };

    local function ring(p177, p178, p179, p180, p181) -- Line: 1207
        -- upvalues: CircleRadius (copy), Part (copy), math_clamp_ret (copy), Part2 (copy), u176 (copy)
        local v182 = 3.141592653589793 / p178;
        local v183 = CircleRadius * math.cos(v182) * p179;
        local v184 = 2 * CircleRadius * math.sin(v182) * p179;

        for i = 1, p178 do
            local v185 = (i - 0.5) * 2 * v182;
            local v186 = -math.sin(v185);
            local math_cos_ret = math.cos(v185);
            local Vector3_new_ret = Vector3.new(v186, 0, math_cos_ret);
            local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3_new_ret:Cross(Vector3.new(0, 1, 0)).Unit, Vector3_new_ret);
            local math_cos_ret2 = math.cos(v185);
            local math_sin_ret = math.sin(v185);
            local v187 = Vector3.new(math_cos_ret2, 0, math_sin_ret) * v183;
            local Attachment = Instance.new("Attachment");
            Attachment.CFrame = CFrame_fromMatrix_ret + v187;
            Attachment.Parent = Part;
            local Attachment2 = Instance.new("Attachment");

            if p180 then
                Attachment2.CFrame = CFrame_fromMatrix_ret + v187 * math_clamp_ret;
                Attachment2.Parent = Part2;
            else
                Attachment2.CFrame = CFrame_fromMatrix_ret;
                Attachment2.Parent = Part;
            end;

            local Beam = Instance.new("Beam");
            Beam.Attachment0 = Attachment2;
            Beam.Attachment1 = Attachment;
            Beam.FaceCamera = false;
            Beam.Segments = p181;
            Beam.Width0 = not p180 and 0 or v184 * math_clamp_ret;
            Beam.Width1 = v184;
            Beam.LightInfluence = 0;
            Beam.Transparency = NumberSequence.new(1);
            Beam.Enabled = false;
            Beam.Parent = Part;
            table.insert(u176[p177], {
                Beam = Beam,
                To = Attachment,
                Spot = v187,
                Chord = v184
            });
            local _ = i;
        end;
    end;

    ring("Circle", Look.BeamSides, 1, false, 20);

    for i, v in ipairs(Look.BeamLayers) do
        local v188;

        if i == 1 then
            v188 = Look.BeamSides;
        else
            v188 = Look.BeamInnerSides;
        end;

        ring("Beam", v188, v, true, 8);
    end;

    ring("Core", Look.CoreSides, math.clamp(Look.CoreWidth, 0.01, 1), true, 8);
    local v189 = makeGlow(Part2, v174, u172);

    local function loopSound(p190, p191) -- Line: 1264
        -- upvalues: Look (copy), Part (copy)
        if type(p191) ~= "string" or p191 == "" then
            return nil;
        end;

        local Sound = Instance.new("Sound");
        Sound.Name = p190;
        Sound.SoundId = p191;
        Sound.Looped = true;
        Sound.Volume = 0;
        Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
        Sound.RollOffMinDistance = math.max(1, Look.BuzzNear);
        Sound.RollOffMaxDistance = math.max(Look.BuzzNear + 1, Look.BuzzFar);
        Sound.Parent = Part;

        return {
            Loud = 0,
            Said = nil,
            Speed = nil,
            On = false,
            Placed = false,
            Sound = Sound
        };
    end;

    local v192 = loopSound("Buzz", Look.BuzzSoundId);
    local v193;

    if Look.BuzzSoundIdGood == Look.BuzzSoundId then
        v193 = nil;
    else
        v193 = loopSound("BuzzGood", Look.BuzzSoundIdGood);
    end;

    local v194 = {};

    if v192 then
        table.insert(v194, v192);
    end;

    if v193 then
        table.insert(v194, v193);
    end;

    local LightOnSoundId = Look.LightOnSoundId;
    local LightOnSoundVolume = Look.LightOnSoundVolume;

    if type(LightOnSoundId) == "string" and (LightOnSoundId ~= "" and (Part2 and math.max(0, LightOnSoundVolume) * math.max(0, Look.SoundMasterVolume) > 0)) then
        pcall(soundOn, Look, Part2, "LightOn", LightOnSoundId, nil);
    end;

    local ChargeSoundId = Look.ChargeSoundId;
    local ChargeSoundVolume = Look.ChargeSoundVolume;

    if type(ChargeSoundId) == "string" and (ChargeSoundId ~= "" and (Part2 and math.max(0, ChargeSoundVolume) * math.max(0, Look.SoundMasterVolume) > 0)) then
        pcall(soundOn, Look, Part2, "Charge", ChargeSoundId, nil);
    end;

    local ShotSoundId = Look.ShotSoundId;
    local ShotSoundVolume = Look.ShotSoundVolume;

    if type(ShotSoundId) == "string" and (ShotSoundId ~= "" and (Part2 and math.max(0, ShotSoundVolume) * math.max(0, Look.SoundMasterVolume) > 0)) then
        pcall(soundOn, Look, Part2, "Shot", ShotSoundId, nil);
    end;

    local WarningSoundId = Look.WarningSoundId;
    local WarningSoundVolume = Look.WarningSoundVolume;

    if type(WarningSoundId) == "string" and (WarningSoundId ~= "" and (Part and math.max(0, WarningSoundVolume) * math.max(0, Look.SoundMasterVolume) > 0)) then
        pcall(soundOn, Look, Part, "Warning", WarningSoundId, nil);
    end;

    local ImpactSoundId = Look.ImpactSoundId;
    local ImpactSoundVolume = Look.ImpactSoundVolume;

    if type(ImpactSoundId) == "string" and (ImpactSoundId ~= "" and (Part and math.max(0, ImpactSoundVolume) * math.max(0, Look.SoundMasterVolume) > 0)) then
        pcall(soundOn, Look, Part, "Impact", ImpactSoundId, nil);
    end;

    local v195;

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
            v195 = ParticleTools:Clone();
            v195.Name = "Smoke";
            v195.Enabled = false;
            sizeSmoke(v195, SmokeSize1);
        else
            v195 = nil;
        end;

        if v195 then
            v195.Rate = 0;
            v195.Parent = Part;
        end;
    else
        v195 = nil;
    end;

    Part.Parent = u5.Container;
    Part2.Parent = u5.Container;
    local v196 = p167:GetAttribute("On") == true;
    local v197 = {
        Smoking = false,
        Line = nil,
        ServerVel = Vector3.new(0, 0, 0),
        Good = nil,
        BlinkUntil = nil,
        FlareClock = nil,
        Landed = false,
        GlowOn = false,
        GlowColor = nil,
        Index = p166,
        Node = p167,
        Ref = Centre,
        Centre = u168,
        CirclePart = Part,
        LampPart = Part2,
        Strips = u176,
        Small = math_clamp_ret,
        Glow = v189,
        BuzzBad = v192,
        BuzzGood = v193,
        Buzzes = v194,
        Smoke = v195,
        Pos = v169,
        ServerPos = v169,
        Stamp = os.clock()
    };
    local v198;

    if v196 then
        v198 = os.clock() - 10;
    else
        v198 = nil;
    end;

    v197.OnClock = v198;
    v197.Sheets = {
        Circle = 1,
        Core = 2,
        Beam = #Look.BeamLayers * 2
    };
    v197.Said = {
        Circle = {},
        Beam = {},
        Core = {}
    };

    return v197;
end;

local function paint(p199, p200, p201, p202, p203, p204, p205) -- Line: 1346
    -- upvalues: lightSequence (copy)
    local v206 = p199.Said[p200];
    local v207 = p199.Strips[p200];
    local v208 = math.max(0, p203) * 1000 + 0.5;
    local v209 = math.floor(v208) / 1000;
    local v210 = math.max(1, p205 or 1) * 100 + 0.5;
    local v211 = math.floor(v210) / 100;
    local v212 = v209 > 0;

    if v212 then
        if v209 ~= v206.Level or v211 ~= v206.Thick then
            v206.Level = v209;
            v206.Thick = v211;
            local v213 = lightSequence(p201, v209, p199.Sheets[p200], v211);

            for _, v in ipairs(v207) do
                v.Beam.Transparency = v213;
            end;
        end;

        if p202 ~= v206.Color then
            v206.Color = p202;
            local ColorSequence_new_ret = ColorSequence.new(p202);

            for _, v in ipairs(v207) do
                v.Beam.Color = ColorSequence_new_ret;
            end;
        end;

        if p204 ~= v206.Glow then
            v206.Glow = p204;

            for _, v in ipairs(v207) do
                v.Beam.LightEmission = p204;
            end;
        end;
    end;

    if v212 ~= v206.On then
        v206.On = v212;

        for _, v in ipairs(v207) do
            v.Beam.Enabled = v212;
        end;
    end;
end;

local u214 = { "Beam", "Core" };

local function readPath(p215) -- Line: 1384
    local string_split_ret = string.split(p215, ";");
    local v216 = tonumber(string_split_ret[1]);

    if not v216 then
        return nil;
    end;

    local v217 = {};

    for i = 2, #string_split_ret do
        local string_split_ret2 = string.split(string_split_ret[i], ",");
        local v218 = tonumber(string_split_ret2[1]);
        local v219 = tonumber(string_split_ret2[2]);
        local v220 = tonumber(string_split_ret2[3]);

        if not (v218 and (v219 and v220)) then
            return nil;
        end;

        table.insert(v217, { v218, v219, v220 });
        local _ = i;
    end;

    return #v217 >= 2 and {
        Start = v216,
        Points = v217,
        Last = v217[#v217][3]
    } or nil;
end;

local function pathSpot(p221, p222, p223) -- Line: 1400
    local Points = p221.Points;

    for i = 2, #Points do
        local v224 = Points[i - 1];
        local v225 = Points[i];

        if p222 <= v225[3] then
            local v226 = v225[3] - v224[3];
            local v227 = v226 <= 0 and 1 or math.clamp((p222 - v224[3]) / v226, 0, 1);

            return Vector3.new(v224[1] + (v225[1] - v224[1]) * v227, p223, v224[2] + (v225[2] - v224[2]) * v227);
        end;

        local _ = i;
    end;

    local v228 = Points[#Points];

    return Vector3.new(v228[1], p223, v228[2]);
end;

local function makeLine(p229, p230) -- Line: 1418
    -- upvalues: u5 (ref)
    local Look = u5.Look;
    local Part = Instance.new("Part");
    Part.Name = "Lock" .. p229;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(p230);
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

local function makeLaser(p231) -- Line: 1455
    -- upvalues: u5 (ref)
    local Look = u5.Look;
    local Part = Instance.new("Part");
    Part.Name = "DeathBeam" .. p231.Index;
    Part.Shape = Enum.PartType.Cylinder;
    Part.Material = Enum.Material.Neon;
    Part.Color = Look.LaserLineColor;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(1, 0.2, 0.2);
    Part.CFrame = p231.CirclePart.CFrame;
    Part.Parent = u5.Container;
    local PointLight = Instance.new("PointLight");
    PointLight.Name = "DeathBeamLight";
    PointLight.Color = u5.Kinds.Bad.BeamColor;
    PointLight.Range = math.clamp(Look.LaserLightRange, 0, 60);
    PointLight.Brightness = math.max(0, Look.LaserLightBrightness);
    PointLight.Shadows = false;
    PointLight.Enabled = false;
    PointLight.Parent = p231.CirclePart;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = "DeathBeamSparks";
    ParticleEmitter.Texture = "rbxassetid://867619398";
    ParticleEmitter.Color = ColorSequence.new(Look.LaserLineColor, u5.Kinds.Bad.BeamColor);
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.7), NumberSequenceKeypoint.new(1, 0) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 0.2), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Lifetime = NumberRange.new(0.25, 0.6);
    ParticleEmitter.Speed = NumberRange.new(9, 20);
    ParticleEmitter.SpreadAngle = Vector2.new(55, 55);
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top;
    ParticleEmitter.Acceleration = Vector3.new(0, -40, 0);
    ParticleEmitter.Drag = 1;
    ParticleEmitter.Rate = math.clamp(Look.LaserSparks, 0, 200);
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Enabled = false;
    ParticleEmitter.Parent = p231.CirclePart;

    return {
        On = false,
        Line = Part,
        Light = PointLight,
        Sparks = ParticleEmitter
    };
end;

local function drawBeam(p232, p233, p234, p235) -- Line: 1512
    -- upvalues: u5 (ref), readPath (copy), pathSpot (copy), fleeTrail (copy), Color3_new_ret (copy), paint (copy), sizeSmoke (copy), sfx (copy), u214 (copy), smallShotLook (copy), fireBigShot (copy), firePulseDisk (copy), puffSmoke (copy), makeLaser (copy), Players (copy), makeLine (copy)
    local Look = u5.Look;
    local Node = p232.Node;
    local v236 = Node:GetAttribute("Rage") or 0;
    local Attribute = Node:GetAttribute("Pos");

    if Attribute and Attribute ~= p232.ServerPos then
        p232.ServerPos = Attribute;
        p232.Stamp = p234;
    end;

    local Attribute2 = Node:GetAttribute("Vel");

    if Attribute2 then
        p232.ServerVel = Attribute2;
    end;

    local Attribute3 = Node:GetAttribute("At");
    local v237;

    if type(Attribute3) == "number" then
        v237 = workspace:GetServerTimeNow() - Attribute3;
    else
        v237 = p234 - p232.Stamp;
    end;

    local v238 = p232.ServerPos + p232.ServerVel * math.clamp(v237, 0, 0.3);
    local v239;

    if v237 < 0.3 then
        v239 = p232.Pos + p232.ServerVel * p233;
    else
        v239 = p232.Pos;
    end;

    local Attribute4 = Node:GetAttribute("RagePath");

    if Attribute4 ~= p232.PathWords then
        p232.PathWords = Attribute4;
        local v240;

        if type(Attribute4) == "string" and Attribute4 ~= "" then
            v240 = readPath(Attribute4);
        else
            v240 = nil;
        end;

        p232.Path = v240;
    end;

    local v241 = false;

    if p232.Path then
        local v242 = workspace:GetServerTimeNow() - p232.Path.Start;

        if v242 >= 0 and (v242 <= p232.Path.Last or v236 == 2) then
            local v243 = pathSpot(p232.Path, v242, p232.ServerPos.Y);

            if not p232.OnPath then
                p232.PathOff = p232.Pos - v243;
            end;

            p232.PathOff = p232.PathOff * math.exp(-30 * p233);
            p232.Pos = v243 + p232.PathOff;
            v241 = true;
        end;
    end;

    p232.OnPath = v241;

    if not v241 then
        p232.Pos = v239:Lerp(v238, 1 - math.exp(-10 * p233));
    end;

    local v244 = p232.Index == u5.Good;
    local Attribute5 = Node:GetAttribute("FleeAt");

    if type(Attribute5) == "number" and Attribute5 ~= p232.FleeSeen then
        p232.FleeSeen = Attribute5;

        if v244 and Attribute5 - workspace:GetServerTimeNow() > -0.5 then
            p232.FlareClock = p234;

            if Look.GoodFleeTrail then
                local Attribute6 = Node:GetAttribute("FleeFor");
                local v245 = type(Attribute6) ~= "number" and 0.5 or Attribute6;
                local Attribute7 = Node:GetAttribute("Radius");

                if type(Attribute7) ~= "number" then
                    Attribute7 = Look.CircleRadius;
                end;

                local success, result = pcall(fleeTrail, p232, Attribute5, v245, Attribute7, u5.GroundY + Look.CircleAbove, u5.Kinds.Good.CircleColor, Look);

                if not success then
                    warn("[SunflowerBeamsAnomalyListener] the good light\'s trail: " .. tostring(result));
                end;
            end;
        end;
    end;

    local Attribute6 = Node:GetAttribute("Radius");
    local v246 = (type(Attribute6) ~= "number" or Look.CircleBase <= 0) and 1 or math.clamp(Attribute6 / Look.CircleBase, 0.1, 4);

    if p232.Size then
        if p232.Size ~= v246 then
            local Size = p232.Size;
            local v247 = v246 - p232.Size;
            local v248 = -math.max(0.1, Look.CircleResize) * p233;
            p232.Size = Size + v247 * (1 - math.exp(v248));

            if math.abs(v246 - p232.Size) < 0.002 then
                p232.Size = v246;
            end;
        end;
    else
        p232.Size = v246;
    end;

    local Size = p232.Size;

    if Size ~= p232.SizeSaid then
        p232.SizeSaid = Size;

        for _, v in ipairs(p232.Strips.Circle) do
            v.To.Position = v.Spot * Size;
            v.Beam.Width1 = v.Chord * Size;
        end;

        p232.Landed = false;
    end;

    if v244 ~= p232.Good then
        if p232.Good == true and not v244 then
            p232.BlinkUntil = p234 + Look.Grace;
        elseif p232.Good == false and v244 then
            p232.FlareClock = p234;

            if Look.SwapSpotlightFlash then
                local Vector3_new_ret = Vector3.new(p232.Pos.X, u5.GroundY, p232.Pos.Z);
                local BeamColor = u5.Kinds.Good.BeamColor;
                task.spawn(function() -- Line: 1628
                    -- upvalues: Vector3_new_ret (copy), Look (copy), Size (copy), BeamColor (copy)
                    pcall(function() -- Line: 1629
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

        p232.Good = v244;
    end;

    local v249;

    if v244 then
        v249 = u5.Kinds.Good;
    else
        v249 = u5.Kinds.Bad;
    end;

    local CircleColor = v249.CircleColor;

    if not v244 and (p232.BlinkUntil and (p234 < p232.BlinkUntil and (p232.BlinkUntil - p234) % 0.25 < 0.1)) then
        CircleColor = Color3_new_ret;
    end;

    local v250 = 1;

    if p232.FlareClock then
        local v251 = (p234 - p232.FlareClock) / math.max(0.01, Look.SwapFlareSeconds);

        if v244 and v251 < 1 then
            v250 = 1 + (Look.SwapFlare - 1) * (1 - v251) * (1 - v251);
        else
            p232.FlareClock = nil;
        end;
    end;

    if v236 > 0 and (v236 < 4 and not v244) then
        local v252 = math.sin(p234 * 3.141592653589793 * 2 * Look.EnrageFlicker) * 0.5 + 0.5;
        v250 = math.max(v250, 1 + (Look.EnrageFlare - 1) * (v252 * 0.65 + 0.35));
    end;

    local v253 = (v236 ~= 2 or v244) and 1 or math.max(1, Look.EnrageGlow);
    p232.GlowTimes = (p232.GlowTimes or 1) + (v253 - (p232.GlowTimes or 1)) * math.min(1, p233 * 12);

    if math.abs(p232.GlowTimes - v253) < 0.01 then
        p232.GlowTimes = v253;
    end;

    local GlowTimes = p232.GlowTimes;
    local v254;

    if v236 == 8 then
        v254 = not v244;
    else
        v254 = false;
    end;

    if v254 then
        local v255 = math.sin(p234 * 3.141592653589793 * 2 * Look.LaserFlicker) * 0.5 + 0.5;
        local v256 = (math.max(1, Look.LaserFlare) - 1) * (v255 * 0.4 + 0.6) + 1;
        v250 = math.max(v250, v256);
    end;

    local Attribute7 = Node:GetAttribute("PulseAt");

    if type(Attribute7) ~= "number" or (Attribute7 <= 0 or v244) then
        Attribute7 = nil;
    end;

    local v257 = false;

    if Attribute7 then
        local v258 = Attribute7 - workspace:GetServerTimeNow();
        local v259;

        if Node:GetAttribute("PulseSmall") == true then
            v259 = Look.RedPulseBlink;
        else
            v259 = Look.PulseBlinkSeconds;
        end;

        local math_max_ret = math.max(0.01, v259);

        if v258 > 0 and v258 <= math_max_ret then
            local v260 = math_max_ret - v258;
            v257 = (Look.PulseBlinkFrom * v260 + (Look.PulseBlinkTo - Look.PulseBlinkFrom) * v260 * v260 / (math_max_ret * 2)) % 1 < 0.5;
        end;
    end;

    if p232.PulseFlashFrom then
        if v244 or p232.PulseFlashFrom + 0.2 <= p234 then
            p232.PulseFlashFrom = nil;
        elseif p232.PulseFlashFrom <= p234 then
            v250 = math.max(v250, Look.EnrageFlare);
        end;
    end;

    local v261 = Node:GetAttribute("Dark") == true;

    if v261 ~= p232.Dark then
        if p232.Dark and (not v261 and p232.OnClock) then
            p232.OnClock = p234;
            p232.LightOnDue = p234;
        end;

        p232.Dark = v261;
    end;

    p232.DarkFade = not v261 and 1 or math.max(0, (p232.DarkFade or 1) - p233 / 0.25);
    local DarkFade = p232.DarkFade;

    if v236 == 6 and not v244 then
        DarkFade = DarkFade * math.clamp(Look.PulseCoolStrength, 0, 1);
    end;

    local v262 = v257 and 0 or DarkFade;

    if not p232.OnClock and Node:GetAttribute("On") == true then
        p232.OnClock = p234;
        p232.LightOnDue = p234;
    end;

    local v263;

    if p232.OnClock then
        local v264 = (p234 - p232.OnClock) / math.max(0.01, Look.ShootSeconds);
        v263 = math.clamp(v264, 0, 1);
    else
        v263 = 0;
    end;

    local Vector3_new_ret = Vector3.new(p232.Pos.X, u5.GroundY + Look.CircleAbove, p232.Pos.Z);
    p232.CirclePart.CFrame = CFrame.new(Vector3_new_ret);
    local v265 = (not p232.OnClock or v263 < 1) and 0 or math.clamp((p234 - p232.OnClock - Look.ShootSeconds) / 0.2, 0, 1) * p235;
    local v266;

    if Node:GetAttribute("Big") == true then
        v266 = not v244;
    else
        v266 = false;
    end;

    local v267;

    if v266 then
        v267 = Look.BigCircleShape;
    else
        v267 = Look.CircleShape;
    end;

    local v268;

    if v266 then
        v268 = Look.BigCircleStrength;
    else
        v268 = v249.CircleStrength;
    end;

    paint(p232, "Circle", v267, CircleColor, v268 * v265 * v262 * GlowTimes, v249.CircleGlow, v250);
    local v269;

    if v244 then
        v269 = p232.BuzzGood or p232.BuzzBad;
    else
        v269 = p232.BuzzBad;
    end;

    local v270;

    if v244 then
        v270 = Look.BuzzVolumeGood;
    elseif v254 then
        v270 = Look.BuzzVolumeLaser;
    else
        v270 = Look.BuzzVolume;
    end;

    local v271 = math.max(0, v270) * math.max(0, Look.SoundMasterVolume) * v265 * DarkFade;
    local v272;

    if v244 then
        v272 = Look.BuzzSpeedGood;
    elseif v254 then
        v272 = Look.BuzzSpeedLaser;
    else
        v272 = Look.BuzzSpeedBad;
    end;

    for _, v in ipairs(p232.Buzzes) do
        local v273 = v ~= v269 and 0 or v271;
        local v274 = v.Loud + (v273 - v.Loud) * math.min(1, p233 / 0.15);

        if math.abs(v273 - v274) < 0.004 then
            v274 = v273;
        end;

        v.Loud = v274;
        local v275 = math.floor(v274 * 250 + 0.5) / 250;

        if v275 > 0 then
            if v == v269 and v272 ~= v.Speed then
                v.Speed = v272;
                v.Sound.PlaybackSpeed = math.clamp(v272, 0.1, 4);
            end;

            if v275 ~= v.Said then
                v.Said = v275;
                v.Sound.Volume = math.min(v275, 10);
            end;

            if not v.On then
                v.On = true;
                v.Sound:Play();
            end;

            if not (v.Placed or (not v.Sound.IsLoaded or v.Sound.TimeLength <= 0)) then
                v.Placed = true;
                local v276 = (p232.Index - 1) * 0.37 % 1;

                if v276 > 0 then
                    v.Sound.TimePosition = v.Sound.TimeLength * v276;
                end;
            end;
        elseif v.On then
            v.On = false;
            v.Said = nil;
            v.Placed = false;
            v.Sound:Stop();
        end;
    end;

    local Smoke = p232.Smoke;

    if Smoke then
        local v277 = not v244;

        if v277 then
            if v265 >= 1 then
                v277 = DarkFade >= 1;
            else
                v277 = false;
            end;
        end;

        if v277 then
            local v278 = u5.Folder:GetAttribute("Level") or 1;

            if v278 ~= p232.SmokeLevel then
                p232.SmokeLevel = v278;
                local v279 = Look.SmokeRate1 + Look.SmokeRatePerLevel * (v278 - 1);
                local math_max_ret = math.max(0, Look.SmokeRateMax);
                Smoke.Rate = math.clamp(v279, 0, math_max_ret);
                local v280 = Look.SmokeSize1 + Look.SmokeSizePerLevel * (v278 - 1);
                local math_max_ret2 = math.max(0.05, Look.SmokeSizeMax);
                sizeSmoke(Smoke, (math.clamp(v280, 0.05, math_max_ret2)));
            end;
        end;

        if v277 ~= p232.Smoking then
            p232.Smoking = v277;
            Smoke.Enabled = v277;
        end;
    end;

    if not p232.Centre and p232.Ref then
        p232.Centre = p232.Ref.Value;
    end;

    local Centre = p232.Centre;
    local v281;

    if Centre == nil or (Centre.Parent == nil or v263 <= 0) then
        v281 = false;
    else
        v281 = p235 > 0;
    end;

    if v281 then
        local Position = Centre.Position;
        p232.LampPart.CFrame = CFrame.new(Position);

        if p232.LightOnDue then
            if p234 - p232.LightOnDue < 1 then
                sfx(Look, p232.LampPart, "LightOn", Look.LightOnSoundId, Look.LightOnSoundVolume, Look.LightOnSoundSpeed, Look.LightOnSoundStart);
            end;

            p232.LightOnDue = nil;
        end;

        if v263 < 1 then
            p232.Landed = false;
            local v282 = (Position - Vector3_new_ret) * (1 - v263);
            local v283 = p232.Small + (Size - p232.Small) * v263;

            for _, v in ipairs(u214) do
                for _, v2 in ipairs(p232.Strips[v]) do
                    v2.To.Position = v282 + v2.Spot * v283;
                    v2.Beam.Width1 = v2.Chord * v283;
                end;
            end;
        elseif not p232.Landed then
            p232.Landed = true;

            for _, v in ipairs(u214) do
                for _, v2 in ipairs(p232.Strips[v]) do
                    v2.To.Position = v2.Spot * Size;
                    v2.Beam.Width1 = v2.Chord * Size;
                end;
            end;
        end;

        paint(p232, "Beam", Look.BeamFade, v249.BeamColor, v249.BeamStrength * p235 * v262 * GlowTimes, v249.BeamGlow, v250);
        paint(p232, "Core", Look.CoreFade, v249.CoreColor, v249.CoreStrength * p235 * v262 * GlowTimes, 1, v250);
    else
        local _ = Look.BeamFade;
        local _ = v249.BeamColor;
        local _ = v249.BeamGlow;
        local Beam = p232.Said.Beam;
        local Beam2 = p232.Strips.Beam;
        local v284 = math.max(1, nil or 1) * 100 + 0.5;
        local _ = math.floor(v284) / 100;

        if Beam.On ~= false then
            Beam.On = false;

            for _, v in ipairs(Beam2) do
                v.Beam.Enabled = false;
            end;
        end;

        local _ = Look.CoreFade;
        local _ = v249.CoreColor;
        local Core = p232.Said.Core;
        local Core2 = p232.Strips.Core;
        local v285 = math.max(1, nil or 1) * 100 + 0.5;
        local _ = math.floor(v285) / 100;

        if Core.On ~= false then
            Core.On = false;

            for _, v in ipairs(Core2) do
                v.Beam.Enabled = false;
            end;
        end;
    end;

    local v286;

    if v266 then
        v286 = Look.BigShotEnabled;
    else
        v286 = v266;
    end;

    local v287 = not v266 and Look.RedPulseShot and Node:GetAttribute("PulseSmall") == true;
    local v288;

    if v287 then
        v288 = smallShotLook(Look);
    else
        v288 = Look;
    end;

    if Attribute7 and (v281 and Attribute7 ~= p232.ChargeFor) then
        local math_clamp_ret = math.clamp(Look.ChargeSoundSpeed, 0.1, 4);
        local v289 = math.max(0.05, Look.ChargeSoundSeconds) / math_clamp_ret;
        local v290 = Attribute7 - workspace:GetServerTimeNow();

        if v290 <= v289 then
            p232.ChargeFor = Attribute7;

            if v290 > 0.2 then
                p232.ChargeSound = sfx(Look, p232.LampPart, "Charge", Look.ChargeSoundId, Look.ChargeSoundVolume * (not v287 and 1 or Look.SmallPulseSoundVolume), Look.ChargeSoundSpeed, (v289 - v290) * math_clamp_ret);
            end;
        end;
    end;

    if p232.ChargeSound and Attribute7 ~= p232.ChargeFor then
        local ChargeSound = p232.ChargeSound;
        p232.ChargeSound = nil;
        ChargeSound:Stop();
    end;

    if (v286 or v287) and (Attribute7 and (v281 and Attribute7 ~= p232.BigShotFor)) then
        local v291 = Attribute7 - workspace:GetServerTimeNow();

        if v291 <= math.max(0, v288.BigShotCharge) and v291 > -1 then
            p232.BigShotFor = Attribute7;
            local Attribute8 = Node:GetAttribute("Radius");

            if type(Attribute8) ~= "number" then
                Attribute8 = Look.CircleRadius * Size;
            end;

            local Vector3_new_ret2 = Vector3.new(p232.Pos.X, u5.GroundY + Look.CircleAbove + Look.PulseDiskThickness, p232.Pos.Z);
            local v292 = Attribute8 * math.max(0, Look.PulseDiskEnd);
            local success, result = pcall(fireBigShot, Centre, Vector3_new_ret2, v292, Attribute7, v288, function() -- Line: 1933
                -- upvalues: Node (copy), Attribute7 (ref)
                local v293;

                if Node.Parent == nil then
                    v293 = false;
                else
                    v293 = Node:GetAttribute("PulseAt") == Attribute7;
                end;

                return v293;
            end);

            if not success then
                warn("[SunflowerBeamsAnomalyListener] the big sunflower\'s shot: " .. tostring(result));
            end;
        end;
    end;

    if Attribute7 and (v281 and Attribute7 ~= p232.PulseFired) then
        local v294 = workspace:GetServerTimeNow() - Attribute7;

        if v294 >= 0 then
            p232.PulseFired = Attribute7;

            if v294 < 1 then
                local Position = Centre.Position;
                local Vector3_new_ret2 = Vector3.new(p232.Pos.X, u5.GroundY + Look.CircleAbove + Look.PulseDiskThickness, p232.Pos.Z);
                local Attribute8 = Node:GetAttribute("Radius");

                if type(Attribute8) ~= "number" then
                    Attribute8 = Look.CircleRadius * Size;
                end;

                local u295 = Attribute8 * math.max(0, Look.PulseDiskEnd);
                local v296;

                if v286 or v287 then
                    v296 = v288.BigShotTravel;
                else
                    v296 = Look.PulseShotTravel;
                end;

                local math_max_ret = math.max(0.01, v296);

                if u295 > 0.5 then
                    p232.PulseFlashFrom = p234 + math_max_ret;
                    local PulseSoundSpeed = Look.PulseSoundSpeed;
                    local PulseSoundVolume = Look.PulseSoundVolume;
                    local PulseSmokePuffs = Look.PulseSmokePuffs;
                    local PulseSmokeSize = Look.PulseSmokeSize;
                    local v297, v298;

                    if v286 or v287 then
                        v297 = nil;
                        v298 = true;
                    else
                        local v299 = u295 * math.clamp(Look.PulseDiskStart, 0, 1);
                        local PulseDiskThickness = Look.PulseDiskThickness;
                        local math_max_ret2 = math.max(0, Look.PulseDiskLinger);
                        v298, v297 = pcall(firePulseDisk, Position, Vector3_new_ret2, v299, u295, PulseDiskThickness, math_max_ret, math_max_ret2);
                    end;

                    if not v298 then
                        warn("[SunflowerBeamsAnomalyListener] the pulse\'s disk: " .. tostring(v297));
                    end;

                    if Look.ShotSoundId == "" or Look.ShotSoundVolume <= 0 then
                        local u300 = PulseSoundVolume * math.max(0, Look.SoundMasterVolume);
                        task.spawn(function() -- Line: 1970
                            -- upvalues: PulseSoundSpeed (copy), u300 (ref), Position (copy), Vector3_new_ret2 (copy)
                            pcall(function() -- Line: 1971
                                -- upvalues: PulseSoundSpeed (ref), u300 (ref), Position (ref), Vector3_new_ret2 (ref)
                                if PulseSoundSpeed > 0 and u300 > 0 then
                                    require(game.ReplicatedStorage.LocalFX).ClientRun("Precise Shot", {
                                        Start = Position,
                                        Goal = Vector3_new_ret2,
                                        AC = { false, false, false },
                                        SoundSpeed = PulseSoundSpeed,
                                        Volume = u300
                                    });
                                end;
                            end);
                        end);
                    else
                        sfx(Look, p232.LampPart, "Shot", Look.ShotSoundId, Look.ShotSoundVolume * (not v287 and 1 or Look.SmallPulseSoundVolume), Look.ShotSoundSpeed);
                    end;

                    task.delay(math_max_ret, function() -- Line: 1986
                        -- upvalues: puffSmoke (ref), Vector3_new_ret2 (copy), u295 (copy), PulseSmokePuffs (copy), PulseSmokeSize (copy)
                        pcall(puffSmoke, Vector3_new_ret2, u295 * 2, PulseSmokePuffs, PulseSmokeSize);
                    end);
                    local u301 = Look.ImpactSoundVolume * (v266 and 1 or Look.ImpactSoundSmallPulse);

                    if Look.ImpactSoundId ~= "" and u301 > 0 then
                        local CirclePart = p232.CirclePart;
                        task.delay(math_max_ret, function() -- Line: 1997
                            -- upvalues: CirclePart (copy), sfx (ref), Look (copy), u301 (copy)
                            if CirclePart and CirclePart:IsDescendantOf(workspace) then
                                sfx(Look, CirclePart, "Impact", Look.ImpactSoundId, u301, Look.ImpactSoundSpeed, Look.ImpactSoundStart);
                            end;
                        end);
                    end;
                end;
            end;
        end;
    end;

    local LaserFx = p232.LaserFx;

    if v254 and (v281 and v263 >= 1) then
        if not LaserFx then
            LaserFx = makeLaser(p232);
            p232.LaserFx = LaserFx;
        end;

        local Position = Centre.Position;
        local Magnitude = (Vector3_new_ret - Position).Magnitude;

        if Magnitude > 0.1 then
            local v302 = math.sin(p234 * 3.141592653589793 * 2 * Look.LaserFlicker) * 0.5 + 0.5;
            local v303 = math.max(0.05, Look.LaserLineWidth) * (v302 * 0.3 + 0.7) * p235;
            LaserFx.Line.Size = Vector3.new(Magnitude, v303, v303);
            LaserFx.Line.CFrame = CFrame.lookAt(Position:Lerp(Vector3_new_ret, 0.5), Vector3_new_ret) * CFrame.Angles(0, 1.5707963267948966, 0);
        end;

        if not LaserFx.On then
            LaserFx.On = true;
            LaserFx.Line.Transparency = 0;
            LaserFx.Light.Enabled = true;
            LaserFx.Sparks.Enabled = true;
        end;
    elseif LaserFx and LaserFx.On then
        LaserFx.On = false;
        LaserFx.Line.Transparency = 1;
        LaserFx.Light.Enabled = false;
        LaserFx.Sparks.Enabled = false;
    end;

    local v304 = Node:GetAttribute("Chase") or 0;

    if v236 ~= p232.RageHeard or v304 ~= p232.ChaseHeard then
        local RageHeard = p232.RageHeard;
        local ChaseHeard = p232.ChaseHeard;
        p232.RageHeard = v236;
        p232.ChaseHeard = v304;

        if RageHeard ~= nil and not (v244 or (not v281 or p234 - (p232.WarnClock or 0) < 0.4)) then
            local v305 = false;

            if v304 == 0 or v304 == ChaseHeard then
                if v236 == 1 and RageHeard ~= 1 then
                    v305 = Look.WarningOnRage;
                end;
            else
                local LocalPlayer = Players.LocalPlayer;
                v305 = Look.WarningOnChase;

                if v305 then
                    v305 = not Look.WarningChaseOwnOnly;

                    if not v305 then
                        if LocalPlayer == nil then
                            v305 = false;
                        else
                            v305 = v304 == LocalPlayer.UserId;
                        end;
                    end;
                end;
            end;

            if v305 then
                p232.WarnClock = p234;
                sfx(Look, p232.CirclePart, "Warning", Look.WarningSoundId, Look.WarningSoundVolume, Look.WarningSoundSpeed);
            end;
        end;
    end;

    local v306;

    if v304 == 0 or (v244 or not (v281 and (Look.ChaseLineStrength > 0 and Look.ChaseLineWidth > 0))) then
        v306 = nil;
    else
        v306 = Players:GetPlayerByUserId(v304);

        if v306 then
            v306 = v306.Character;
        end;

        if v306 then
            v306 = v306.PrimaryPart;
        end;
    end;

    if v306 then
        local Line = p232.Line;

        if not Line then
            Line = makeLine(p232.Index, Centre.Position);
            p232.Line = Line;
        end;

        Line.From.WorldPosition = Centre.Position;
        Line.To.WorldPosition = v306.Position;
        local v307 = (1 - math.clamp(Look.ChaseLineStrength * p235, 0, 0.98)) * 100 + 0.5;
        local v308 = math.floor(v307) / 100;

        if v308 ~= Line.See then
            Line.See = v308;
            Line.Beam.Transparency = NumberSequence.new(v308);
        end;

        if not Line.On then
            Line.On = true;
            Line.Beam.Enabled = true;
        end;
    elseif p232.Line and p232.Line.On then
        p232.Line.On = false;
        p232.Line.Beam.Enabled = false;
    end;

    if v281 then
        if p235 >= 1 then
            v281 = DarkFade > 0.5;
        else
            v281 = false;
        end;
    end;

    if v281 and v249.LampGlowColor ~= p232.GlowColor then
        p232.GlowColor = v249.LampGlowColor;
        p232.Glow.Color = ColorSequence.new(v249.LampGlowColor);
    end;

    if v281 ~= p232.GlowOn then
        p232.GlowOn = v281;
        p232.Glow.Enabled = v281;
    end;
end;

local u309 = {};
local u310 = nil;
local u311 = nil;

local function clearShots() -- Line: 2137
    -- upvalues: u309 (ref), u310 (ref), u311 (ref)
    u309 = {};

    if u310 then
        u310:Disconnect();
        u310 = nil;
    end;

    if u311 then
        u311:Destroy();
        u311 = nil;
    end;
end;

local function shotFrom(p312) -- Line: 2152
    -- upvalues: u5 (ref)
    local v313 = u5 and u5.Beams[p312.Beam];

    if v313 then
        v313 = v313.Centre;
    end;

    if v313 and v313.Parent then
        return v313.Position;
    end;

    return p312.From;
end;

local function makeStreak(u314) -- Line: 2161
    -- upvalues: u5 (ref), u7 (ref), u4 (copy), u8 (ref), u311 (ref)
    local u315 = u5 and u5.Look or (u7 or u4);
    local v316 = u5 and u5.Kinds or u8;

    if not (u311 and u311.Parent) then
        local Part = Instance.new("Part");
        Part.Name = "SunflowerBeamsShots";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanTouch = false;
        Part.CanQuery = false;
        Part.CastShadow = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        u311 = Part;
        u311.CFrame = CFrame.new();
        u311.Parent = workspace:FindFirstChild("Particles") or workspace;
    end;

    u314.A0 = Instance.new("Attachment");
    u314.A0.Parent = u311;
    u314.A1 = Instance.new("Attachment");
    u314.A1.Parent = u311;

    local function strip(p317, p318, p319) -- Line: 2177
        -- upvalues: u314 (copy), u315 (copy), u311 (ref)
        local Beam = Instance.new("Beam");
        Beam.Attachment0 = u314.A0;
        Beam.Attachment1 = u314.A1;
        Beam.FaceCamera = true;
        Beam.Segments = 1;
        Beam.Width0 = p317;
        Beam.Width1 = p318;
        Beam.Color = ColorSequence.new(p319);
        Beam.LightEmission = math.clamp(u315.ShotGlow, 0, 1);
        Beam.LightInfluence = 0;
        Beam.Transparency = NumberSequence.new(1);
        Beam.Parent = u311;

        return Beam;
    end;

    u314.Soft = strip(u315.ShotWidthAtFlower, u315.ShotWidth, v316 and v316.Good.BeamColor or u4.GoodColor);
    u314.Core = strip(u315.ShotCoreWidth / 3, u315.ShotCoreWidth, v316 and v316.Good.CoreColor or u4.GoodCoreColor);
    u314.SoftStrength = math.clamp(u315.ShotStrength, 0, 0.98);
    u314.CoreStrength = math.clamp(u315.ShotCoreStrength, 0, 0.98);
    u314.Fade = math.max(0.01, u315.ShotFade);
end;

local function endStreak(p320) -- Line: 2201
    for _, v in ipairs({ "Soft", "Core", "A0", "A1" }) do
        if p320[v] then
            p320[v]:Destroy();
            p320[v] = nil;
        end;
    end;
end;

local function shotStep() -- Line: 2211
    -- upvalues: u309 (ref), u5 (ref), endStreak (copy), makeStreak (copy), u310 (ref), u311 (ref)
    local os_clock_ret = os.clock();

    for i = #u309, 1, -1 do
        local v321 = u309[i];
        local v322 = os_clock_ret - v321.Clock;
        local v323;

        if v322 >= 0 then
            local v324 = u5 and u5.Beams[v321.Beam];

            if v324 then
                v324 = v324.Centre;
            end;

            local v325;

            if v324 and v324.Parent then
                v325 = v324.Position;
            else
                v325 = v321.From;
            end;

            if v325 and v321.Travel + (v321.Fade or 0) > v322 then
                if not v321.A0 then
                    makeStreak(v321);
                end;

                local math_clamp_ret = math.clamp(v322 / v321.Travel, 0, 1);
                local math_clamp_ret2 = math.clamp((v322 - v321.Travel) / v321.Fade, 0, 1);
                local v326 = 1 - math_clamp_ret2;
                v321.A0.WorldPosition = v325:Lerp(v321.To, math_clamp_ret2);
                v321.A1.WorldPosition = v325:Lerp(v321.To, math_clamp_ret);
                v321.Soft.Transparency = NumberSequence.new(1 - v321.SoftStrength * 0.35 * v326, 1 - v321.SoftStrength * v326);
                v321.Core.Transparency = NumberSequence.new(1 - v321.CoreStrength * 0.35 * v326, 1 - v321.CoreStrength * v326);
                v323 = i;
            else
                endStreak(v321);
                table.remove(u309, i);
                v323 = i;
            end;
        else
            v323 = i;
        end;
    end;

    if #u309 == 0 then
        u309 = {};

        if u310 then
            u310:Disconnect();
            u310 = nil;
        end;

        if u311 then
            u311:Destroy();
            u311 = nil;
        end;
    end;
end;

local function onShots(p327) -- Line: 2246
    -- upvalues: u309 (ref), u310 (ref), RunService (copy), shotStep (copy), endStreak (copy), u311 (ref)
    if type(p327.Shots) ~= "table" then
        return;
    end;

    local v328 = (tonumber(p327.Start) or workspace:GetServerTimeNow()) + (os.clock() - workspace:GetServerTimeNow());
    local v329 = tonumber(p327.Travel) or 0.35;
    local math_clamp_ret = math.clamp(v329, 0.01, 5);
    local v330 = tonumber(p327.Beam);
    local v331;

    if typeof(p327.From) == "Vector3" then
        v331 = p327.From;
    else
        v331 = nil;
    end;

    for _, v in ipairs(p327.Shots) do
        if #u309 >= 400 then
            break;
        end;

        if type(v) == "table" then
            local v332 = tonumber(v[1]);
            local v333 = tonumber(v[2]);
            local v334 = tonumber(v[3]);

            if v332 and (v333 and v334) then
                local v335 = {
                    Beam = v330,
                    From = v331,
                    To = Vector3.new(v332, v333, v334)
                };
                local v336 = tonumber(v[4]) or 0;
                v335.Clock = v328 + math.max(0, v336);
                v335.Travel = math_clamp_ret;
                table.insert(u309, v335);
            end;
        end;
    end;

    if #u309 > 0 and not u310 then
        u310 = RunService.Heartbeat:Connect(function() -- Line: 2273
            -- upvalues: shotStep (ref), u309 (ref), endStreak (ref), u310 (ref), u311 (ref)
            local success, result = pcall(shotStep);

            if not success then
                warn("[SunflowerBeamsAnomaly] " .. tostring(result));

                for _, v in ipairs(u309) do
                    pcall(endStreak, v);
                end;

                u309 = {};

                if u310 then
                    u310:Disconnect();
                    u310 = nil;
                end;

                if u311 then
                    u311:Destroy();
                    u311 = nil;
                end;
            end;
        end);
    end;
end;

local function clear() -- Line: 2291
    -- upvalues: u6 (ref), u5 (ref)
    u6 = nil;
    local u337 = u5;
    u5 = nil;

    if u337 then
        if u337.Conn then
            u337.Conn:Disconnect();
        end;

        if u337.Bar and u337.Bar.Timer then
            pcall(function() -- Line: 2298
                -- upvalues: u337 (copy)
                u337.Bar.Timer:Destroy();
            end);
        end;

        if u337.Container then
            u337.Container:Destroy();
        end;
    end;
end;

local function stop() -- Line: 2305
    -- upvalues: u6 (ref), u5 (ref)
    u6 = nil;

    if u5 and not u5.Ending then
        u5.Ending = true;
        u5.EndClock = os.clock();
    end;
end;

local function u342(p338) -- Line: 2313
    -- upvalues: u5 (ref), u6 (ref), clear (copy), drawBar (copy), drawBeam (copy)
    local v339 = u5;

    if not v339 then
        return;
    end;

    local os_clock_ret = os.clock();

    if not (v339.Ending or v339.Folder.Parent) then
        u6 = nil;

        if u5 and not u5.Ending then
            u5.Ending = true;
            u5.EndClock = os.clock();
        end;
    end;

    local v340 = 1;

    if v339.Ending then
        local v341 = (os_clock_ret - v339.EndClock) / math.max(0.01, v339.Look.EndFade);
        v340 = 1 - math.clamp(v341, 0, 1);

        if v340 <= 0 then
            clear();

            return;
        end;

        if v339.Bar then
            v339.Bar.Gui.Enabled = false;
        end;
    else
        local Attribute = v339.Folder:GetAttribute("Good");

        if Attribute then
            v339.Good = Attribute;
        end;

        drawBar();
    end;

    for _, v in ipairs(v339.Beams) do
        drawBeam(v, p338, os_clock_ret, v340);
    end;
end;

local function start(p343) -- Line: 2345
    -- upvalues: clear (copy), u6 (ref), u4 (copy), u7 (ref), u8 (ref), u5 (ref), makeBeam (copy), soundOn (copy), makeBar (copy), RunService (copy), u342 (copy)
    clear();
    local v344 = {};
    u6 = v344;
    local Happenings = workspace:WaitForChild("Happenings", 10);

    if Happenings then
        Happenings = Happenings:WaitForChild("SunflowerBeamsAnomaly", 10);
    end;

    if u6 ~= v344 or not Happenings then
        return;
    end;

    local v345 = tonumber(p343.Beams) or 3;
    local math_floor_ret = math.floor(v345);
    local v346 = {};

    for i = 1, math.clamp(math_floor_ret, 1, 8) do
        local v347 = Happenings:WaitForChild("Beam" .. i, 5);
        local v348;

        if v347 then
            v347:WaitForChild("Centre", 2);
            table.insert(v346, v347);
            v348 = i;
        else
            v348 = i;
        end;
    end;

    if u6 ~= v344 or not Happenings.Parent then
        return;
    end;

    u6 = nil;
    local v349 = {};

    for i, v in pairs(u4) do
        local v350;

        if type(p343.Look) == "table" then
            v350 = p343.Look[i];
        else
            v350 = nil;
        end;

        if typeof(v350) ~= typeof(v) then
            v350 = v;
        end;

        v349[i] = v350;
    end;

    for _, v in ipairs({ "BeamSides", "BeamInnerSides", "CoreSides" }) do
        local v351 = v349[v];

        if v351 ~= v351 then
            v351 = u4[v];
        end;

        local math_floor_ret2 = math.floor(v351);
        v349[v] = math.clamp(math_floor_ret2, 6, 48);
    end;

    local v352 = {};

    for _, v in ipairs(v349.BeamLayers) do
        if type(v) == "number" and (v > 0 and (v <= 1 and #v352 < 12)) then
            table.insert(v352, v);
        end;
    end;

    v349.BeamLayers = #v352 == 0 and { 1 } or v352;
    local v353 = {};

    for _, v in ipairs({ "Good", "Bad" }) do
        v353[v] = {
            BeamColor = v349[v .. "Color"],
            BeamStrength = v349[v .. "BeamStrength"],
            BeamGlow = v349[v .. "BeamGlow"],
            CoreColor = v349[v .. "CoreColor"],
            CoreStrength = v349[v .. "CoreStrength"],
            CircleColor = v349[v .. "CircleColor"],
            CircleStrength = v349[v .. "CircleStrength"],
            CircleGlow = v349[v .. "CircleGlow"],
            LampGlowColor = v349[v .. "LampGlowColor"]
        };
    end;

    u7 = v349;
    u8 = v353;
    local Folder = Instance.new("Folder");
    Folder.Name = "SunflowerBeamsAnomalyLocal";
    Folder.Parent = workspace:FindFirstChild("Particles") or workspace;
    local v354 = tonumber(p343.Duration) or 180;
    u5 = {
        Bar = nil,
        Ending = false,
        Errors = 0,
        Folder = Happenings,
        Container = Folder,
        Look = v349,
        Kinds = v353,
        Name = type(p343.Name) ~= "string" and "Sunflower Beams" or p343.Name,
        Duration = v354,
        EndTime = tonumber(p343.EndTime) or workspace:GetServerTimeNow() + (tonumber(p343.TimeLeft) or v354),
        GroundY = tonumber(p343.GroundY) or 0,
        Good = Happenings:GetAttribute("Good") or 1,
        Beams = {}
    };

    for i, v in ipairs(v346) do
        u5.Beams[i] = makeBeam(i, v);
    end;

    local BurnSoundId = v349.BurnSoundId;
    local BurnSoundVolume = v349.BurnSoundVolume;

    if type(BurnSoundId) == "string" and (BurnSoundId ~= "" and (Folder and math.max(0, BurnSoundVolume) * math.max(0, v349.SoundMasterVolume) > 0)) then
        pcall(soundOn, v349, Folder, "Burn", BurnSoundId, true);
    end;

    local BurnSoundId2 = v349.BurnSoundId;
    local BurnSoundVolume2 = v349.BurnSoundVolume;

    if type(BurnSoundId2) == "string" and (BurnSoundId2 ~= "" and (Folder and math.max(0, BurnSoundVolume2) * math.max(0, v349.SoundMasterVolume) > 0)) then
        pcall(soundOn, v349, Folder, "Burn2", BurnSoundId2, true);
    end;

    local v355 = u5.Beams[1];

    if v355 and v355.Centre then
        local Centre = v355.Centre;
        local Name = u5.Name;
        local v356 = Happenings:GetAttribute("Level") or 1;
        u5.Bar = makeBar(Centre, Name .. " (Lvl " .. tostring(v356) .. ")");
    end;

    local u357 = u5;
    u357.Conn = RunService.Heartbeat:Connect(function(p358) -- Line: 2447
        -- upvalues: u342 (ref), u357 (copy), u5 (ref), clear (ref)
        local success, result = pcall(u342, p358);

        if not success then
            warn("[SunflowerBeamsAnomaly] " .. tostring(result));
            local v359 = u357;
            v359.Errors = v359.Errors + 1;

            if u357.Errors >= 5 and u5 == u357 then
                clear();
            end;
        end;
    end);
end;

local u360 = 0;
local u361 = false;

local function onBurn() -- Line: 2466
    -- upvalues: u5 (ref), u360 (ref), u361 (ref), sfx (copy)
    local v362 = u5;

    if not v362 or v362.Ending then
        return;
    end;

    local Look = v362.Look;
    local os_clock_ret = os.clock();

    if os_clock_ret - u360 < math.max(0.05, Look.BurnSoundEvery) then
        return;
    end;

    u360 = os_clock_ret;
    local math_clamp_ret = math.clamp(Look.BurnSoundSpeedSpread, 0, 0.5);
    u361 = not u361;
    sfx(Look, v362.Container, u361 and "Burn" or "Burn2", Look.BurnSoundId, Look.BurnSoundVolume, Look.BurnSoundSpeed * (1 + (math.random() * 2 - 1) * math_clamp_ret), nil, true);
end;

local function onMessage(p363) -- Line: 2478
    -- upvalues: start (copy), u5 (ref), onShots (copy), onBurn (copy), u6 (ref)
    if type(p363) ~= "table" then
        return;
    end;

    if p363.Action == "Start" then
        start(p363);

        return;
    end;

    if p363.Action == "Level" then
        if u5 and (not u5.Ending and type(p363.Good) == "number") then
            u5.Good = p363.Good;
        end;
    else
        if p363.Action == "Shots" then
            onShots(p363);

            return;
        end;

        if p363.Action == "Burn" then
            onBurn();

            return;
        end;

        if p363.Action == "End" then
            u6 = nil;

            if u5 and not u5.Ending then
                u5.Ending = true;
                u5.EndClock = os.clock();
            end;
        end;
    end;
end;

pcall(function() -- Line: 2507
    -- upvalues: Events (copy), onMessage (copy)
    Events.ClientListen("SunflowerBeamsAnomalyEvent", function(p364) -- Line: 2511
        -- upvalues: onMessage (ref)
        local success, result = pcall(onMessage, p364);

        if not success then
            warn("[SunflowerBeamsAnomaly] " .. tostring(result));
        end;
    end);
end);

return {};