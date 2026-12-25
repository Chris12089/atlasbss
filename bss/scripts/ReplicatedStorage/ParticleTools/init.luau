-- Decompiled with Potassium's decompiler.

local u1 = {};
local Debris = game:GetService("Debris");
local WeldBetween = require(game.ReplicatedStorage.WeldBetween);
local MoneyLib = require(game.ReplicatedStorage.Utils.MoneyLib);
local Part = Instance.new("Part");
Part.BrickColor = BrickColor.new("Bright red");
Part.FormFactor = "Custom";
Part.Material = "Neon";
Part.Transparency = 0.35;
Part.Anchored = true;
Part.CanCollide = false;
local HoneyBeam = game.ReplicatedStorage.Particles.HoneyBeam;
local HoneyBeamShiny = game.ReplicatedStorage.Particles.HoneyBeamShiny;
local TextRoot = game.Workspace:WaitForChild("TextRoot");
local u2 = TextRoot:WaitForChild("TextBubble"):Clone();
local TextLabel = u2.TextLabel;
local Particles = game.Workspace:WaitForChild("Particles");
local u3 = {};
local u4 = {};
u4.Crit = {
    Color = Color3.fromRGB(40, 255, 9),

    EntryFormat = function(p5) -- Line: 64, Name: EntryFormat
        return p5.TextColor3;
    end,

    Update = function(p6) -- Line: 71, Name: Update
        -- upvalues: u4 (copy)
        local v7 = tick();
        local v8 = math.sin(v7 * 25) * 15;
        local v9 = math.sin(v7 * 40) * 0.5;

        for i, v in pairs(p6) do
            i.TextColor3 = v:lerp(u4.Crit.Color, v9);
            i.Rotation = v8;
        end;
    end
};
u4.Shimmer = {
    Color = Color3.fromRGB(253, 242, 208),

    EntryFormat = function(p10) -- Line: 95, Name: EntryFormat
        return {
            Color = p10.TextColor3,
            Start = tick()
        };
    end,

    Update = function(p11) -- Line: 106, Name: Update
        -- upvalues: u4 (copy)
        for i, v in pairs(p11) do
            local v12 = (tick() - v.Start) * 9;
            local math_sin_ret = math.sin(v12);
            i.TextColor3 = v.Color:lerp(u4.Shimmer.Color, math_sin_ret);
        end;
    end
};
u4.SuperCrit = {
    Color = Color3.fromRGB(181, 61, 255),
    StrokeColor = Color3.fromRGB(150, 75, 255),

    EntryFormat = function(u13, u14, u15, u16, u17) -- Line: 128, Name: EntryFormat
        -- upvalues: u4 (copy), u1 (copy), u3 (copy)
        local u18 = {
            C = u13.TextColor3
        };
        local Position = u13.Position;
        local Size = u13.Size;
        u13.Text = u13.Text .. "!";
        u13.Position = UDim2.new(Position.X.Scale - 1.75, Position.X.Offset, Position.Y.Scale - 2.25, Position.Y.Offset);
        u13.Size = UDim2.new(Size.X.Scale * 2, Size.X.Offset * 2, Size.Y.Scale * 2, Size.Y.Offset * 2);
        local UDim2_new_ret = UDim2.new(Position.X.Scale, Position.X.Offset, Position.Y.Scale - 1, Position.Y.Offset);
        u13.TextColor3 = u4.SuperCrit.Color;
        u13.TextStrokeColor3 = u4.SuperCrit.StrokeColor;
        u13:TweenSizeAndPosition(Size, Position, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function() -- Line: 167
            -- upvalues: u14 (copy), u18 (copy), u13 (copy), u4 (ref), UDim2_new_ret (copy), u17 (copy), u1 (ref), u15 (copy), u16 (copy), u3 (ref)
            task.wait(u14 - 0.35);
            u18.Fade = tick();
            u13.TextColor3 = u4.SuperCrit.Color;
            u13:TweenSizeAndPosition(UDim2.new(0.25 * u13.Size.X.Scale, 0, 0.25 * u13.Size.Y.Scale, 0), UDim2_new_ret, "In", "Linear", 0.1, true, function() -- Line: 180
                -- upvalues: u17 (ref), u1 (ref), u15 (ref), u16 (ref), u3 (ref), u13 (ref)
                if u17 then
                    for _, v in ipairs(u17) do
                        u1.RemoveTextEffect(u15.TextLabel, v);
                    end;
                end;

                if u16 then
                    u16(u15);
                end;

                u3[u13] = nil;
                u15:Destroy();
            end);
        end);
        u3[u13] = true;

        return u18;
    end,

    HoneyColor = Color3.fromRGB(255, 186, 75),
    HoneyBorderColor = Color3.fromRGB(188, 114, 48),

    Update = function(p19) -- Line: 203, Name: Update
        -- upvalues: u4 (copy)
        local v20 = tick();
        local v21 = math.sin(v20 * 15) * 20;
        local math_sin_ret = math.sin(v20 * 6);
        local v22 = 1 - math_sin_ret * math_sin_ret;
        local math_sin_ret2 = math.sin(v20 * 10);
        local v23 = 1 - math.pow(math_sin_ret2, 1.25);
        local v24 = u4.SuperCrit.StrokeColor:Lerp(Color3.fromRGB(84, 42, 152), v23);

        for i, v in pairs(p19) do
            if not v.Fade then
                i.TextColor3 = v.C:lerp(u4.SuperCrit.Color, v22);
            end;

            i.TextStrokeColor3 = v24;
            i.Rotation = v21;
        end;
    end
};
local u25 = {};

for i, _ in pairs(u4) do
    u25[i] = {};
end;

function u1.ApplyTextEffect(p26, p27, p28, p29, p30, p31) -- Line: 266
    -- upvalues: u25 (copy), u4 (copy)
    u25[p27][p26] = u4[p27].EntryFormat(p26, p28, p29, p30, p31);
end;

function u1.RemoveTextEffect(p32, p33) -- Line: 274
    -- upvalues: u25 (copy)
    u25[p33][p32] = nil;
end;

function u1.UpdateTextEffects() -- Line: 281
    -- upvalues: u4 (copy), u25 (copy)
    for i, v in pairs(u4) do
        v.Update(u25[i]);
    end;
end;

function u1.Update() -- Line: 305
    -- upvalues: u1 (copy)
    u1.UpdateTextEffects();
end;

function u1.MakeBeam(p34, p35, p36, p37, p38, p39, p40) -- Line: 317
    -- upvalues: Part (copy), Particles (copy), Debris (copy)
    local v41 = Part:Clone();
    v41.Parent = Particles;

    if p37 then
        v41.Color = p37;
    end;

    local v42 = p40 or 0.3;
    local magnitude = (p35 - p36).magnitude;
    v41.Size = Vector3.new(v42, v42, magnitude);
    v41.CFrame = CFrame.new(p35, p36) * CFrame.new(0, 0, -magnitude / 2);

    if p39 then
        v41.Material = p39;
    end;

    Debris:AddItem(v41, p38 or 0.1);

    return v41;
end;

local u43 = -1;
local u44 = 0;

function u1.MakeSmokePuff(p45, p46, p47) -- Line: 352
    -- upvalues: WeldBetween (copy), Particles (copy), u43 (ref), u44 (ref)
    local v48 = script["Smoke Puff"]:Clone();
    v48.Position = p46;
    local v49;

    if p47 then
        v49 = p47.Silent;

        if p47.Scale then
            local v50 = {};

            for i, v in ipairs(v48.Smoke.Size.Keypoints) do
                v50[i] = NumberSequenceKeypoint.new(v.Time, v.Value * p47.Scale, v.Envelope * p47.Scale);
            end;

            v48.Smoke.Size = NumberSequence.new(v50);
        end;

        if p47.Lifetime then
            v48.Lifetime.Value = p47.Lifetime;
        end;

        if p47.Rate then
            v48.Smoke.Rate = p47.Rate;
        end;

        if p47.Part then
            v48.Anchored = false;
            WeldBetween(v48, p47.Part);
        end;

        if p47.LockedToPart then
            v48.Smoke.LockedToPart = p47.LockedToPart;
        end;
    else
        v49 = false;
    end;

    v48.Parent = Particles;

    if not v49 then
        local v51 = tick() * 10;
        local math_floor_ret = math.floor(v51);

        if u43 < math_floor_ret then
            u43 = math_floor_ret;
            u44 = 1;
        else
            u44 = u44 + 1;
        end;

        v48.Sound.Volume = 2 / u44;
        v48.Sound.PlaybackSpeed = 0.5 + math.random() * 0.1;
        v48.Sound:Play();
    end;

    return v48;
end;

function u1.MakeExplosion(p52, p53, p54) -- Line: 445
    -- upvalues: Particles (copy)
    local Explosion = Instance.new("Explosion");
    Explosion.BlastRadius = p54 or 12;
    Explosion.ExplosionType = Enum.ExplosionType.NoCraters;
    Explosion.BlastPressure = 0;
    Explosion.Position = p53;
    Explosion.Parent = Particles;
end;

function u1.MakeHoneyStream(p55, p56, p57, p58) -- Line: 461
    -- upvalues: HoneyBeamShiny (copy), HoneyBeam (copy)
    local v59;

    if p58 then
        v59 = HoneyBeamShiny:Clone();
        v59.Name = "HoneyBeam";
    else
        v59 = HoneyBeam:Clone();
    end;

    v59.Parent = p56;
    v59.Attachment0 = p56;
    v59.Attachment1 = p57;

    return v59;
end;

function u1.MakeShockwave(p60, p61, p62, p63, p64, p65, p66, p67) -- Line: 479
    -- upvalues: Particles (copy)
    local v68 = p64 or 4;
    local v69 = (p65 or script.Shockwave):Clone();
    local v70 = p66 or Vector3.new(0.01, p63, 0.01);
    local v71 = p67 or Vector3.new(p62, p63 * 0.3, p62);
    v69.Size = v70;
    v69.Position = p61;
    v69.Parent = Particles;
    local TweenInfo_new_ret = TweenInfo.new(v68, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    game:GetService("TweenService"):Create(v69, TweenInfo_new_ret, {
        Transparency = 1,
        Size = v71
    }):Play();
    game:GetService("Debris"):AddItem(v69, v68);

    return v69;
end;

function u1.MakeGust(p72, p73, p74, p75) -- Line: 515
    -- upvalues: Particles (copy)
    local v76 = script.Gust:Clone();
    v76.CFrame = CFrame.new(p73, p74);
    v76.Parent = Particles;
    require(game.ServerStorage.SoundTools).Play(script.GustSound:Clone(), p73, 4);
    game:GetService("TweenService"):Create(v76, TweenInfo.new(p75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = p74
    }):Play();
    game:GetService("Debris"):AddItem(v76, p75 + 2);
end;

function u1.MakeOilGlob(p77, p78, p79, p80) -- Line: 543
    -- upvalues: Particles (copy), Debris (copy)
    local v81 = script.OilGlob:Clone();
    v81.CFrame = CFrame.new(p78, p79);
    v81.Parent = Particles;
    game:GetService("TweenService"):Create(v81, TweenInfo.new(p80, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = p79
    }):Play();
    Debris:AddItem(v81, p80 + 1);
end;

function u1.MakeGlichTrail(p82, p83, p84, p85, p86) -- Line: 568
    -- upvalues: Debris (copy)
    if not (p86 or require(game.ReplicatedStorage.GlitchFX).IsEnabled()) then
        return;
    end;

    local v87 = script.GlitchTrail:Clone();
    v87.CFrame = CFrame.new(p83, p84);
    v87.Parent = workspace.GlitchParticlesFolder;
    game:GetService("TweenService"):Create(v87, TweenInfo.new(p85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = p84
    }):Play();
    Debris:AddItem(v87, p85 + 1);
end;

function u1.MakeHoneyGlob(p88, p89, p90, p91, p92, p93) -- Line: 597
    -- upvalues: Particles (copy), Debris (copy)
    local v94 = script.HoneyGlob:Clone();
    v94.CFrame = CFrame.new(p89, p90);
    v94.Parent = Particles;

    if p92 then
        v94.TrailAttach1.ColoredTrail.Color = p92;
    end;

    if p93 then
        v94.TrailAttach1.ColoredTrail.Lifetime = p93;
    end;

    game:GetService("TweenService"):Create(v94, TweenInfo.new(p91, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = p90
    }):Play();
    Debris:AddItem(v94, p91 + 1);
end;

local ColorSequence_new_ret = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(251, 255, 34)),
    ColorSequenceKeypoint.new(0.33333, Color3.fromRGB(57, 146, 255)),
    ColorSequenceKeypoint.new(0.66666, Color3.fromRGB(232, 52, 55)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(251, 255, 34))
});
local ColorSequence_new_ret2 = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(251, 255, 34)), ColorSequenceKeypoint.new(1, Color3.fromRGB(251, 255, 34)) });
local u95 = { "rbxassetid://15741133443", "rbxassetid://15741133233", "rbxassetid://15741133637", "rbxassetid://15741133341", "rbxassetid://15741133796", "rbxassetid://15741133558" };

local function checkReduceStrobing() -- Line: 656
    return require(game.ReplicatedStorage.ClientStatTools).GetSetting("HideGlitchFX", false);
end;

function u1.MakeStickerGlob(p96, p97, p98, u99, p100, p101, p102) -- Line: 663
    -- upvalues: Particles (copy), ColorSequence_new_ret2 (copy), ColorSequence_new_ret (copy), u95 (copy), Debris (copy)
    local Setting = require(game.ReplicatedStorage.ClientStatTools).GetSetting("HideGlitchFX", false);
    local u103;

    if Setting then
        u103 = script.StickerGlobReducedStrobing:Clone();
    else
        u103 = script.StickerGlob:Clone();
    end;

    u103.CFrame = CFrame.new(p97, p98);
    u103.Parent = Particles;

    if not p100 then
        if Setting then
            p100 = ColorSequence_new_ret2;
        else
            p100 = ColorSequence_new_ret;
        end;
    end;

    u103.TrailAttach1.ColoredTrail.Color = p100;

    if p101 then
        u103.TrailAttach1.ColoredTrail.Lifetime = p101;
    end;

    u103.Sound.SoundId = u95[p102 or math.random(#u95)];
    u103.Sound:Play();
    game:GetService("TweenService"):Create(u103, TweenInfo.new(u99, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Position = p98
    }):Play();
    task.spawn(function() -- Line: 709
        -- upvalues: u99 (copy), u103 (ref)
        task.wait(u99);

        for _, child in ipairs(u103:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                child.Rate = 0;
            end;
        end;
    end);
    Debris:AddItem(u103, u99 + 8);
end;

function u1.MakeText(p104, p105, p106, p107, p108, p109, u110, u111, p112) -- Line: 725
    -- upvalues: u2 (copy), TextRoot (copy), TextLabel (copy), u1 (copy), u3 (copy)
    local u113 = u2:Clone();
    local v114 = p112 or TextRoot;
    u113.Parent = v114;
    u113.StudsOffsetWorldSpace = p105 - v114.Position;
    u113.TextLabel.Text = p106;

    if p108 then
        u113.TextLabel.Size = UDim2.new(p108 * TextLabel.Size.X.Scale, 0, p108 * TextLabel.Size.Y.Scale, 0);
    end;

    if p107 then
        u113.TextLabel.TextColor3 = p107;
    end;

    local v115 = p109 or 1;

    if u110 then
        for _, v in ipairs(u110) do
            u1.ApplyTextEffect(u113.TextLabel, v, v115, u113, u111, u110);
        end;
    end;

    if not u3[u113.TextLabel] then
        local UDim2_new_ret = UDim2.new(0.25 * u113.TextLabel.Size.X.Scale, 0, 0.25 * u113.TextLabel.Size.Y.Scale, 0);
        u113.TextLabel:TweenSize(UDim2_new_ret, "In", "Back", v115, true, function() -- Line: 766
            -- upvalues: u110 (copy), u1 (ref), u113 (copy), u111 (copy)
            if u110 then
                for _, v in ipairs(u110) do
                    u1.RemoveTextEffect(u113.TextLabel, v);
                end;
            end;

            if u111 then
                u111(u113);
            end;

            u113:Destroy();
        end);
    end;

    return u113;
end;

function u1.MakeItemText(p116, p117) -- Line: 792
    -- upvalues: u1 (copy)
    if p117.Category == "Pollen" then
        return u1:MakePollenText(p117);
    end;

    if p117.Category == "Honey" then
        return u1:MakeHoneyText(p117);
    end;

    return nil;
end;

local _ = 1 / math.sqrt(199, 0.25);
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
local script_PollenText = require(script.PollenText);

function u1.MakePollenText(p118, p119) -- Line: 822
    -- upvalues: u1 (copy), script_PollenText (copy)
    local v120 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v121;

    if v120.Settings then
        v121 = v120.Settings.PollenTextLarge;
    else
        v121 = nil;
    end;

    if v121 then
        return u1:MakePollenTextOld(p119);
    end;

    local Pos = p119.Pos;

    if Pos then
        if p119.StrideIndex then
            Pos = Vector3.new(Pos.X, Pos.Y + 2 * (p119.StrideIndex - 1), Pos.Z);
        end;

        p119.Pos = Pos;
    end;

    return script_PollenText.MakeAbbreviatedText(p119);
end;

function u1.MakePollenTextOld(p122, p123) -- Line: 852
    -- upvalues: NumberCommas (copy), u1 (copy)
    local Pos = p123.Pos;

    if Pos then
        if p123.OldStride then
            Pos = Vector3.new(Pos.X, Pos.Y + p123.OldStride, Pos.Z);
        end;

        local v124;

        if p123.RawAmount then
            v124 = p123.RawAmount;
        else
            v124 = p123.Amount;
        end;

        local v125 = nil;

        if p123.Color ~= nil then
            if p123.Color == "Red" then
                v125 = Color3.fromRGB(253, 95, 52);
            elseif p123.Color == "Blue" then
                v125 = Color3.fromRGB(77, 156, 255);
            end;
        end;

        local math_pow_ret = math.pow(v124 < 1 and 1 or v124, 0.16666666666666666);

        if math_pow_ret > 3.162277660168379 then
            math_pow_ret = math.pow(math_pow_ret - 3.162277660168379, 0.8) + 3.162277660168379;
        end;

        local v126;

        if v124 < 1000 then
            v126 = "+" .. v124;
        else
            v126 = "+" .. NumberCommas(v124);
        end;

        local v127, v128;

        if p123.Crit then
            if p123.SuperCrit then
                v127 = 1.5;
                v128 = { "SuperCrit" };
            else
                v127 = 1.25;
                v128 = { "Crit" };
            end;
        else
            v127 = 1;
            v128 = nil;
        end;

        local v129 = u1:MakeText(Pos, v126, v125, 0.4 + math_pow_ret, v127, v128);

        if p123.Crit then
            v129.TextLabel.Font = "SourceSansBold";
        end;

        return v129;
    end;
end;

local u130 = {};
local u131 = {};
local Part2 = Instance.new("Part");
Part2.Size = Vector3.new(0.5, 0.5, 0.5);
local v132 = Part2:GetMass() * game.Workspace.Gravity;
Vector3.new(0, v132, 0);

local function getTextStack(u133, p134, p135) -- Line: 1019
    -- upvalues: u130 (copy), Particles (copy), TextRoot (copy), u1 (copy), MoneyLib (copy), NumberCommas (copy)
    local u136 = p135 or u130;
    local v137 = u136[u133];

    if v137 then
        return v137;
    end;

    local u138 = p134 == nil and {} or p134;
    local v139 = u138.OnTop or false;
    local LockToPart = u138.LockToPart;
    local u140 = u138.PadY or 5;
    local u141 = u138.StrideY or 0.8;
    local u142 = u138.MaxOffset or 8;
    local u143 = u138.Duration or 1;
    local u144 = u138.Color or Color3.fromRGB(0, 0, 0);
    local u145 = {
        Active = true,
        OnTop = v139
    };
    u136[u133] = u145;
    local u146 = nil;

    if LockToPart then
        local Part3 = Instance.new("Part");
        Part3.Transparency = 1;
        Part3.CanCollide = false;
        Part3.Size = Vector3.new(0.5, 0.5, 0.5);
        Part3.CFrame = CFrame.new(u133.Position);
        Part3.Parent = Particles;
        u146 = Instance.new("Attachment");
        u146.Position = Vector3.new();
        u146.Parent = u133;
        local Attachment = Instance.new("Attachment");
        Attachment.Position = Vector3.new();
        Attachment.Parent = Part3;
        local AlignPosition = Instance.new("AlignPosition");
        AlignPosition.Attachment0 = Attachment;
        AlignPosition.Attachment1 = u146;
        AlignPosition.ReactionForceEnabled = false;
        AlignPosition.Responsiveness = 200;
        AlignPosition.MaxForce = 8000;
        AlignPosition.MaxVelocity = 20000;
        AlignPosition.Parent = Part3;
        local BodyVelocity = Instance.new("BodyVelocity");
        BodyVelocity.Velocity = Vector3.new(0, 0, 0);
        BodyVelocity.MaxForce = Vector3.new(1000, 1000, 1000);
        BodyVelocity.P = 100;
        BodyVelocity.Parent = Part3;
        u145.RootPart = Part3;
    else
        u145.RootPart = TextRoot;
    end;

    local u147 = 0;
    local u148 = 0;

    local function textEndCallback(p149) -- Line: 1153
        -- upvalues: u147 (ref), u136 (ref), u133 (copy), u145 (ref), TextRoot (ref), u146 (ref)
        u147 = u147 - 1;

        if u147 <= 0 then
            u136[u133] = nil;
            u145.Active = false;

            if u145.RootPart ~= TextRoot then
                u145.RootPart:Destroy();
                u145.RootPart = nil;

                if u146 then
                    u146:Destroy();
                    u146 = nil;
                end;
            end;
        end;
    end;

    function u145.Push(p150, p151, p152, p153, p154) -- Line: 1242
        -- upvalues: u133 (copy), u143 (ref), u144 (ref), u140 (ref), u141 (ref), u148 (ref), u147 (ref), u142 (ref), u1 (ref), textEndCallback (copy), u145 (ref)
        if u133 and u133.Parent then
            local v155 = u133.Position + Vector3.new(0, u140 + u141 * u148, 0);
            u147 = u147 + 1;
            u148 = u148 + 1;

            if u142 < u148 then
                u148 = 0;
            end;

            local v156 = u1:MakeText(v155, p150, p151 or u144, p152, p153 or u143, p154, textEndCallback, u145.RootPart);

            if u145.OnTop then
                v156.AlwaysOnTop = true;
            end;

            return v156;
        end;
    end;

    local u157 = u138.MinSize or 0.5;
    local u158 = u138.MinValue or 5;
    local u159 = u138.MineValue or 1000;
    local u160 = (u138.MaxSize or 1.5) - u157;
    local u161 = 1 / (u159 - u158);
    local u162 = u138.ValuePrefix or "";
    local u163 = u138.ValueSuffix or "";
    local Abbreviate = u138.Abbreviate;

    function u145.PushValue(p164, p165) -- Line: 1305
        -- upvalues: u145 (ref), u138 (ref), u158 (ref), u157 (ref), u159 (ref), u161 (copy), u160 (copy), u162 (ref), Abbreviate (copy), MoneyLib (ref), NumberCommas (ref), u163 (ref)
        if type(p164) == "string" then
            return u145.Push(p164, u138.NilColor, u138.NilSize);
        end;

        if p164 == nil then
            return u145.Push(u138.NilText, u138.NilColor, u138.NilSize);
        end;

        local v166;

        if p164 <= u158 then
            v166 = u157;
        else
            local v167 = (math.min(u159, p164) - u158) * u161;
            v166 = u157 + v167 * v167 * u160;
        end;

        local v168 = v166 + v166 * math.log10(p164) * 0.125;
        local v169, v170, v171;

        if p165 then
            v169 = p165.Prefix;
            v170 = p165.Color;
            v171 = p165.Effects;
        else
            v169 = nil;
            v170 = nil;
            v171 = nil;
        end;

        if Abbreviate then
            p164 = MoneyLib.NumToString(p164);
        elseif p164 >= 1000 then
            p164 = NumberCommas(p164);
        end;

        return u145.Push((v169 or u162) .. p164 .. u163, v170, v168, nil, v171);
    end;

    return u145;
end;

local u172 = {
    ValuePrefix = "+",
    Duration = 1,
    PadY = 5,
    StrideY = 0.8,
    MaxOffset = 8,
    MinSize = 0.75,
    MaxSize = 1.5,
    Abbreviate = true,
    MinValue = 5,
    MaxValue = 1000000,
    Color = Color3.fromRGB(238, 195, 12)
};
local u173 = {
    ValuePrefix = "+",
    Duration = 1,
    PadY = 5,
    StrideY = 0.8,
    MaxOffset = 8,
    MinSize = 1.5,
    MaxSize = 2.5,
    Abbreviate = false,
    MinValue = 5,
    MaxValue = 1000000,
    Color = Color3.fromRGB(238, 195, 12)
};
local u174 = u172;

local function getHoneyTextStackParams() -- Line: 1453
    -- upvalues: u174 (ref), u173 (copy), u172 (copy)
    local v175 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v176;

    if v175.Settings then
        v176 = v175.Settings.PollenTextLarge;
    else
        v176 = nil;
    end;

    if v176 then
        u174 = u173;

        return u173;
    end;

    u174 = u172;

    return u172;
end;

Color3.fromRGB(252, 216, 114);

function u1.MakeHoneyText(p177, p178) -- Line: 1474
    -- upvalues: Particles (copy), Debris (copy), getTextStack (copy), u174 (ref), u173 (copy), u172 (copy), u131 (copy)
    local _ = p178.Pos;
    local Amount = p178.Amount;
    local Part3 = p178.Part;

    if p178.Pos then
        Part3 = Instance.new("Part");
        Part3.Transparency = 1;
        Part3.Anchored = true;
        Part3.CanCollide = false;
        Part3.Position = p178.Pos;
        Part3.Parent = Particles;
        Debris:AddItem(Part3, 3);
    end;

    if not Part3 then
        local Character = game:GetService("Players").LocalPlayer.Character;

        if not Character then
            return;
        end;

        Part3 = Character.PrimaryPart;
    end;

    local v179 = p178.Conversion and {
        Prefix = "⇄",
        Effects = { "Shimmer" }
    } or nil;
    local v180 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v181;

    if v180.Settings then
        v181 = v180.Settings.PollenTextLarge;
    else
        v181 = nil;
    end;

    local v182;

    if v181 then
        u174 = u173;
        v182 = u173;
    else
        u174 = u172;
        v182 = u172;
    end;

    getTextStack(Part3, v182, u131).PushValue(Amount, v179);
end;

local u183 = {
    Duration = 1,
    PadY = 10,
    StrideY = 2.25,
    MaxOffset = 8,
    MinSize = 1.75,
    MaxSize = 12,
    MinValue = 1,
    MaxValue = 30,
    ValuePrefix = "-",
    OnTop = true,
    NilText = "MISS",
    NilSize = 2,
    Color = Color3.fromRGB(255, 40, 40),
    NilColor = Color3.fromRGB(200, 200, 200)
};

function u1.MakeDamageText(p184, p185, p186, p187, p188, p189, p190) -- Line: 1571
    -- upvalues: u183 (copy), getTextStack (copy)
    if p188 then
        u183.LockToPart = true;
    end;

    if p185:IsA("Model") then
        p185 = p185:FindFirstChild("Head");

        if not p185 then
            return;
        end;
    end;

    local v191 = getTextStack(p185, u183);
    u183.LockToPart = false;
    v191.PushValue(p190 and "DODGE" or p186, p189 and {
        Effects = { "SuperCrit" }
    } or (p187 and {
        Effects = { "Crit" }
    } or nil));
end;

local u192 = {
    Duration = 2.25,
    PadY = 3,
    StrideY = 1,
    MaxOffset = 8,
    MinSize = 1,
    MaxSize = 5,
    MinValue = 1,
    MaxValue = 10,
    ValuePrefix = "+",
    ValueSuffix = "💖",
    NilText = "MISS",
    Nilsize = 3,
    Color = Color3.fromRGB(249, 134, 255),
    NilColor = Color3.fromRGB(200, 200, 200)
};

function u1.MakeBondText(p193, p194, p195, p196) -- Line: 1643
    -- upvalues: getTextStack (copy), u192 (copy)
    getTextStack(p194, u192).PushValue(p195, p196 and {
        Effects = { "Crit" }
    } or nil);
end;

local u197 = {
    Duration = 1,
    PadY = 5,
    StrideY = 1,
    MaxOffset = 8,
    MinSize = 1,
    MaxSize = 1.75,
    Abbreviate = true,
    MinValue = 1,
    MaxValue = 30,
    ValuePrefix = "+",
    OnTop = true,
    NilText = "",
    NilSize = 2,
    Color = Color3.fromRGB(60, 230, 90),
    NilColor = Color3.fromRGB(200, 200, 200)
};

function u1.MakeHealText(p198, p199, p200) -- Line: 1691
    -- upvalues: getTextStack (copy), u197 (copy)
    if not (p199 and p199:IsA("BasePart")) then
        return;
    end;

    getTextStack(p199, u197).PushValue(p200);
end;

function u1.MakeWarningDisk(p201, p202, p203, p204) -- Line: 1705
    -- upvalues: Particles (copy), Debris (copy)
    local v205 = p202 or 10;
    local v206 = p203 or 2;
    local v207 = script.WarningDisk:Clone();
    v207.CFrame = CFrame.new(p201);
    local v208 = v205 + v205;
    v207.Size = Vector3.new(v208, 0.4, v208);
    v207.Transparency = 1;
    v207.Parent = Particles;

    if p204 then
        v207.Color = p204;
    end;

    local TweenInfo_new_ret = TweenInfo.new(v206, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
    game:GetService("TweenService"):Create(v207, TweenInfo_new_ret, {
        Transparency = 0
    }):Play();
    Debris:AddItem(v207, v206);

    return v207;
end;

function u1.MakeCrosshairDisk(p209, p210, p211, p212) -- Line: 1736
    -- upvalues: Particles (copy)
    local v213 = p210 or 10;
    local u214 = p211 or 2;
    local u215 = script.Crosshair:Clone();
    u215.CFrame = CFrame.new(p209);
    local u216 = v213 + v213;
    local Vector3_new_ret = Vector3.new(u216, 0.4, u216);
    u215.Size = Vector3.new(0, 0.4, 0);
    u215.Parent = Particles;

    if p212 then
        u215.Color = p212;
    end;

    local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local TweenInfo_new_ret2 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local u217 = {
        Activated = false,
        Part = u215
    };
    local TweenService = game:GetService("TweenService");
    local v218 = TweenService:Create(u215, TweenInfo_new_ret, {
        Size = Vector3_new_ret
    });
    v218.Parent = u215;
    v218:Play();
    local v219 = TweenService:Create(u215, TweenInfo.new(u214, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Rotation = Vector3.new(0, 90 * u214, 0)
    });
    v219:Play();
    v219.Parent = u215;
    u217.RotationTween = v219;
    v218.Completed:Connect(function() -- Line: 1783
        -- upvalues: u214 (ref), u215 (copy), u217 (copy), u216 (copy), TweenService (copy), TweenInfo_new_ret2 (copy)
        task.wait(u214 - 0.25);
        local LocalFX = require(game.ReplicatedStorage.LocalFX);

        if not u215.Parent then
            return;
        end;

        local Position = u215.Position;
        local v220, v221;

        if u217.Activated then
            u215.Material = Enum.Material.Neon;
            u215.Color = Color3.fromRGB(126, 126, 126);
            local v222 = u215.Position + Vector3.new(0, 3.8, 0);
            local Vector3_new_ret2 = Vector3.new(u216, 8, u216);
            v220 = TweenService:Create(u215, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1,
                Size = Vector3_new_ret2,
                Position = v222
            });
            v221 = Color3.fromRGB(0, 255, 17);
        else
            v220 = TweenService:Create(u215, TweenInfo_new_ret2, {
                Size = Vector3.new(0, 0.4, 0),
                Transparency = 0.5
            });
            v221 = Color3.fromRGB(255, 29, 32);
        end;

        LocalFX.ClientRun("SpotlightBeam", {
            Radius = 4,
            Height = 5,
            Dur = 0.25,
            Pos = Position,
            Color = v221
        });
        v220.Parent = u215;
        v220:Play();
        v220.Completed:Connect(function() -- Line: 1828
            -- upvalues: u215 (ref)
            u215:Destroy();
        end);
    end);

    return u217;
end;

return u1;