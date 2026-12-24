-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local UserInputService = game:GetService("UserInputService");
local Events = require(game.ReplicatedStorage.Events);
local u1 = nil;
local u2 = nil;
pcall(function() -- Line: 66
    -- upvalues: u1 (ref)
    u1 = require(game.ReplicatedStorage.Gui.RadialTimer);
end);
pcall(function() -- Line: 67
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
    Height = 40,
    Bounce = 0.25,
    BounceMinSpeed = 30,
    Squash = 1.2,
    SquashSeconds = 0.09,
    JumpWindow = 0.2,
    Sound = "rbxassetid://2264592854"
};
local LocalPlayer = Players.LocalPlayer;
local u5 = nil;

local function effectsFolder() -- Line: 159
    return workspace:FindFirstChild("Particles") or workspace;
end;

local function shootFolder() -- Line: 163
    local Happenings = workspace:FindFirstChild("Happenings");

    if Happenings then
        Happenings = Happenings:FindFirstChild("BambooMinigame");
    end;

    return Happenings;
end;

local function send(...) -- Line: 168
    -- upvalues: Events (copy)
    local table_pack_ret = table.pack(...);
    pcall(function() -- Line: 170
        -- upvalues: Events (ref), table_pack_ret (copy)
        Events.ClientCall("BambooMinigameEvent", table.unpack(table_pack_ret, 1, table_pack_ret.n));
    end);
end;

local function timeLeft() -- Line: 177
    -- upvalues: u5 (ref)
    local v6 = u5.EndTime - workspace:GetServerTimeNow();

    return math.max(0, v6);
end;

local function commas(p7) -- Line: 181
    -- upvalues: u2 (ref)
    if u2 then
        local success, result = pcall(u2, p7);

        if success and type(result) == "string" then
            return result;
        end;
    end;

    return tostring(p7);
end;

local function makeTokenTimer(p8) -- Line: 196
    -- upvalues: u1 (ref), u3 (copy), TweenService (copy)
    if not u1 then
        return nil;
    end;

    local Part = Instance.new("Part");
    Part.Name = "BambooMinigameTimer";
    Part.Size = Vector3.new(1, 1, 1);
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CFrame = CFrame.new(p8 + Vector3.new(0, 7, 0));
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "Timer";
    BillboardGui.Adornee = Part;
    BillboardGui.LightInfluence = 0;
    BillboardGui.MaxDistance = 400;
    BillboardGui.Size = UDim2.new(0, 0, 0, 0);
    local v9 = u1.new(BillboardGui, UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 1, 0), u3);
    BillboardGui.Parent = Part;
    Part.Parent = workspace:FindFirstChild("Particles") or workspace;
    TweenService:Create(BillboardGui, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(4, 0, 4, 0)
    }):Play();

    return {
        Anchor = Part,
        Gui = BillboardGui,
        Timer = v9,
        Pos = p8
    };
end;

local function removeTokenTimer(p10) -- Line: 230
    -- upvalues: TweenService (copy), Debris (copy)
    TweenService:Create(p10.Gui, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 0, 0)
    }):Play();
    Debris:AddItem(p10.Anchor, 0.4);
end;

local function drawTimers() -- Line: 236
    -- upvalues: u5 (ref)
    local v11 = u5.EndTime - workspace:GetServerTimeNow();
    local math_max_ret = math.max(0, v11);
    local math_clamp_ret = math.clamp(math_max_ret / u5.Duration, 0, 1);
    local TokenTimer = u5.TokenTimer;

    if TokenTimer then
        TokenTimer.Timer:Update(math_clamp_ret, math_max_ret);
    end;

    for _, v in pairs(u5.Bars) do
        if v.Timer then
            v.Timer:Update(math_clamp_ret, math_max_ret);
        end;
    end;
end;

local function makeBar(p12, p13, p14) -- Line: 255
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u1 (ref), u3 (copy)
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "BambooShootGui";
    BillboardGui.Size = UDim2.new(9, 0, 3, 0);
    BillboardGui.StudsOffset = Vector3.new(0, 4.5, 0);
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.MaxDistance = 100;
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
    local v15;

    if u1 then
        v15 = u1.new(BillboardGui, UDim2.new(0.02, 0, 0.14, 0), UDim2.new(0.72, 0, 0.72, 0), u3);
    else
        v15 = nil;
    end;

    BillboardGui.Parent = p12;

    return {
        Shown = nil,
        LockedAt = nil,
        Gui = BillboardGui,
        Fill = Frame2,
        Stats = TextLabel2,
        Timer = v15,
        Need = p14
    };
end;

local function drawBar(p16, p17) -- Line: 335
    -- upvalues: u2 (ref)
    local math_clamp_ret = math.clamp(p17, 0, p16.Need);

    if math_clamp_ret == p16.Shown then
        return;
    end;

    p16.Shown = math_clamp_ret;
    local Stats = p16.Stats;
    local v18;

    if u2 then
        local v19;
        v19, v18 = pcall(u2, math_clamp_ret);

        if not v19 or type(v18) ~= "string" then
            v18 = tostring(math_clamp_ret);
        end;
    else
        v18 = tostring(math_clamp_ret);
    end;

    local Need = p16.Need;
    local v20;

    if u2 then
        local v21;
        v21, v20 = pcall(u2, Need);

        if not v21 or type(v20) ~= "string" then
            v20 = tostring(Need);
        end;
    else
        v20 = tostring(Need);
    end;

    Stats.Text = "🌺 " .. v18 .. " / " .. v20;
    p16.Fill.Size = UDim2.new(math.clamp(math_clamp_ret / p16.Need, 0, 1), 0, 1, 0);
end;

local function syncShoots(p22) -- Line: 350
    -- upvalues: u5 (ref), makeBar (copy), drawBar (copy)
    local Happenings = workspace:FindFirstChild("Happenings");

    if Happenings then
        Happenings = Happenings:FindFirstChild("BambooMinigame");
    end;

    if Happenings then
        for _, child in ipairs(Happenings:GetChildren()) do
            local Platform = child:FindFirstChild("Platform");

            if Platform then
                local v23 = child:GetAttribute("Solid") == true;

                if Platform.CanCollide ~= v23 then
                    Platform.CanCollide = v23;
                end;

                local v24 = child:GetAttribute("Locked") == true;
                local v25 = u5.Bars[child];
                local v26;

                if v25 or v24 then
                    v26 = v25;
                else
                    local Top = child:FindFirstChild("Top");
                    local Attribute = child:GetAttribute("Need");

                    if Top and (type(Attribute) == "number" and Attribute > 0) then
                        local v27;
                        v27, v26 = pcall(makeBar, Top, u5.Info.ShootName, Attribute);

                        if v27 then
                            u5.Bars[child] = v26;
                        elseif u5.BarWarned then
                            v26 = v25;
                        else
                            u5.BarWarned = true;
                            warn("[BambooMinigame] bar: " .. tostring(v26));
                            v26 = v25;
                        end;
                    else
                        v26 = v25;
                    end;
                end;

                if v26 then
                    local Attribute = child:GetAttribute("Meter");
                    local v28;

                    if v24 then
                        v28 = v26.Need;
                    else
                        v28 = type(Attribute) ~= "number" and 0 or Attribute;
                    end;

                    drawBar(v26, v28);

                    if v24 then
                        v26.LockedAt = v26.LockedAt or p22;

                        if p22 - v26.LockedAt >= 1.5 then
                            u5.Bars[child] = nil;
                            v26.Gui:Destroy();
                        end;
                    end;
                end;
            end;
        end;
    end;

    for i, v in pairs(u5.Bars) do
        if not i.Parent then
            u5.Bars[i] = nil;
            v.Gui:Destroy();
        end;
    end;
end;

local function clearShoots(p29) -- Line: 408
    -- upvalues: u5 (ref)
    for _, v in pairs(u5.Bars) do
        v.Gui:Destroy();
    end;

    u5.Bars = {};

    if p29 then
        local Happenings = workspace:FindFirstChild("Happenings");

        if Happenings then
            Happenings = Happenings:FindFirstChild("BambooMinigame");
        end;

        if Happenings then
            for _, child in ipairs(Happenings:GetChildren()) do
                local Platform = child:FindFirstChild("Platform");

                if Platform and Platform.CanCollide then
                    Platform.CanCollide = false;
                end;
            end;
        end;
    end;
end;

local function makeToken(p30, p31) -- Line: 439
    -- upvalues: TweenService (copy)
    local u32 = nil;
    pcall(function() -- Line: 442
        -- upvalues: u32 (ref)
        u32 = game.ReplicatedStorage.DupedTokensAnimator.C;
    end);

    if not u32 then
        return nil;
    end;

    local v33 = u32:Clone();
    v33.Name = "BambooMinigameToken";
    v33.Anchored = true;
    v33.CanCollide = false;
    v33.CanTouch = false;
    v33.CanQuery = false;
    local Attachment = v33:FindFirstChild("Attachment");

    if Attachment then
        for _, v in ipairs({ "BillboardGuiFront", "BillboardGuiBack" }) do
            local v34 = Attachment:FindFirstChild(v);

            if v34 then
                v34:Destroy();
            end;
        end;
    end;

    if typeof(p30.TokenColor) == "Color3" then
        v33.Color = p30.TokenColor;
    end;

    if type(p30.TokenIcon) == "string" then
        v33.FrontDecal.Texture = p30.TokenIcon;
        v33.BackDecal.Texture = p30.TokenIcon;
    end;

    if typeof(p30.TokenIconColor) == "Color3" then
        v33.FrontDecal.Color3 = p30.TokenIconColor;
        v33.BackDecal.Color3 = p30.TokenIconColor;
    end;

    local CFrame_new_ret = CFrame.new(p30.TokenPos);
    local CFrame_fromEulerAnglesXYZ = CFrame.fromEulerAnglesXYZ;
    local v35 = math.random() * 360;
    v33.CFrame = CFrame_new_ret * CFrame_fromEulerAnglesXYZ(0, math.rad(v35), 0);
    local Size = v33.Size;

    if p31 then
        v33.Size = Vector3.new(0, 0, 0);
    end;

    v33.Parent = workspace:FindFirstChild("Particles") or workspace;

    if p31 then
        TweenService:Create(v33, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = Size
        }):Play();
    end;

    local v36 = TweenService:Create(v33, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false), {
        CFrame = v33.CFrame * CFrame.fromEulerAnglesXYZ(0, 3.141592653589793, 0)
    });
    v36:Play();

    return {
        Body = v33,
        Spin = v36,
        LockedTransparency = p30.TokenLockedTransparency
    };
end;

local function fadeToken(p37, p38, p39) -- Line: 492
    -- upvalues: TweenService (copy)
    local Body = p37.Body;

    if p39 <= 0 then
        Body.Transparency = p38;
        Body.FrontDecal.Transparency = p38;
        Body.BackDecal.Transparency = p38;

        return;
    end;

    local TweenInfo_new_ret = TweenInfo.new(p39, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    TweenService:Create(Body, TweenInfo_new_ret, {
        Transparency = p38
    }):Play();
    TweenService:Create(Body.FrontDecal, TweenInfo_new_ret, {
        Transparency = p38
    }):Play();
    TweenService:Create(Body.BackDecal, TweenInfo_new_ret, {
        Transparency = p38
    }):Play();
end;

local function removeToken(p40, p41) -- Line: 507
    -- upvalues: TweenService (copy), Debris (copy)
    p40.Spin:Cancel();
    p40.Spin:Destroy();
    local Body = p40.Body;

    if not p41 then
        Body:Destroy();

        return;
    end;

    local Body2 = p40.Body;
    Body2.Transparency = 0;
    Body2.FrontDecal.Transparency = 0;
    Body2.BackDecal.Transparency = 0;
    TweenService:Create(Body, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Size = Vector3.new(0, 0, 0)
    }):Play();
    Debris:AddItem(Body, 0.75);
end;

local function makeLock(p42) -- Line: 524
    local Part = Instance.new("Part");
    Part.Name = "BambooMinigameLock";
    Part.Size = Vector3.new(1, 1, 1);
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CFrame = CFrame.new(p42);
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "Lock";
    BillboardGui.Adornee = Part;
    BillboardGui.StudsOffset = Vector3.new(0, 0, 4.5);
    BillboardGui.LightInfluence = 0;
    BillboardGui.MaxDistance = 400;
    BillboardGui.Size = UDim2.new(0, 0, 0, 0);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "LockImage";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Size = UDim2.new(1, 0, 1, 0);
    ImageLabel.Image = "rbxassetid://3581259086";
    ImageLabel.Parent = BillboardGui;
    BillboardGui.Parent = Part;
    Part.Parent = workspace:FindFirstChild("Particles") or workspace;

    return Part, BillboardGui;
end;

local function drawToken() -- Line: 561
    -- upvalues: u5 (ref), removeToken (copy), fadeToken (copy), TweenService (copy), removeTokenTimer (copy)
    if not u5.TokenRaised then
        return;
    end;

    local Status = u5.Status;

    if Status == u5.TokenDrawn then
        return;
    end;

    local TokenDrawn = u5.TokenDrawn;
    u5.TokenDrawn = Status;
    local Token = u5.Token;

    if Token then
        local v43 = type(Token.LockedTransparency) ~= "number" and 0.6 or Token.LockedTransparency;

        if Status == "Claimed" then
            u5.Token = nil;
            removeToken(Token, true);
        elseif Status == "Unlocked" then
            fadeToken(Token, 0, TokenDrawn and 0.3 or 0);
        else
            fadeToken(Token, v43, TokenDrawn and 0.3 or 0);
        end;
    end;

    local LockGui = u5.LockGui;

    if LockGui then
        if Status == "Locked" then
            TweenService:Create(LockGui, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Size = UDim2.new(3.4, 0, 4.66, 0)
            }):Play();
        else
            TweenService:Create(LockGui, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Size = UDim2.new(0, 0, 0, 0)
            }):Play();
        end;
    end;

    local TokenTimer = u5.TokenTimer;

    if TokenTimer and Status == "Claimed" then
        u5.TokenTimer = nil;
        removeTokenTimer(TokenTimer);
    end;
end;

local function raiseToken(p44) -- Line: 605
    -- upvalues: u5 (ref), makeToken (copy), makeLock (copy), makeTokenTimer (copy), drawToken (copy), drawTimers (copy)
    if not u5 or u5.TokenRaised then
        return;
    end;

    u5.TokenRaised = true;
    local Info = u5.Info;

    if u5.Status ~= "Claimed" then
        local success, result = pcall(makeToken, Info, p44);

        if success then
            u5.Token = result;
        else
            warn("[BambooMinigame] token: " .. tostring(result));
        end;

        local v45, v46 = makeLock(Info.TokenPos);
        u5.LockAnchor = v45;
        u5.LockGui = v46;
        local success2, result2 = pcall(makeTokenTimer, Info.TokenPos);

        if success2 then
            u5.TokenTimer = result2;
        else
            warn("[BambooMinigame] timer: " .. tostring(result2));
        end;
    end;

    drawToken();
    drawTimers();
end;

local function shimmerColor(p47, p48, p49) -- Line: 654
    local v50 = p49 * 0.25 * p48.Speed;
    local v51, v52, v53 = p47:ToHSV();
    local v54 = (v51 + p48.Hue * math.sin(v50 * 6.1415)) % 1;
    local v55 = v52 * (1 - p48.Pale * 0.5 * (math.cos(v50 * 11.5213) + 1));
    local v56 = v53 * (1 - p48.Dark * 0.5 * (math.sin(v50 * 25 + 11.1) + 1));

    return Color3.fromHSV(v54, math.clamp(v55, 0, 1), (math.clamp(v56, 0, 1)));
end;

local function calmColors() -- Line: 664
    local success, result = pcall(function() -- Line: 665
        return require(game.ReplicatedStorage.ClientStatTools).GetSetting("HideGlitchFX", false);
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

local function readShimmer(p57) -- Line: 672
    if type(p57) ~= "table" then
        return nil;
    end;

    local function number(p58, p59) -- Line: 674
        if type(p58) == "number" and p58 == p58 then
            return p58;
        end;

        return p59;
    end;

    local v60 = {};
    local v61;

    if typeof(p57.Color) == "Color3" then
        v61 = p57.Color;
    else
        v61 = nil;
    end;

    v60.Color = v61;
    local v62;

    if typeof(p57.TopColor) == "Color3" then
        v62 = p57.TopColor;
    else
        v62 = nil;
    end;

    v60.TopColor = v62;
    local Hue = p57.Hue;
    v60.Hue = (type(Hue) ~= "number" or Hue ~= Hue) and 0 or Hue;
    local Dark = p57.Dark;
    local v63 = (type(Dark) ~= "number" or Dark ~= Dark) and 0 or Dark;
    v60.Dark = math.clamp(v63, 0, 1);
    local Pale = p57.Pale;
    local v64 = (type(Pale) ~= "number" or Pale ~= Pale) and 0 or Pale;
    v60.Pale = math.clamp(v64, 0, 1);
    local Speed = p57.Speed;
    local v65 = (type(Speed) ~= "number" or Speed ~= Speed) and 1 or Speed;
    local success, result = pcall(function() -- Line: 665
        return require(game.ReplicatedStorage.ClientStatTools).GetSetting("HideGlitchFX", false);
    end);

    if success then
        success = result == true;
    end;

    v60.Speed = v65 * (success and 0.2 or 1);
    local ColumnDelay = p57.ColumnDelay;
    v60.ColumnDelay = (type(ColumnDelay) ~= "number" or ColumnDelay ~= ColumnDelay) and 0 or ColumnDelay;
    local ShootDelay = p57.ShootDelay;
    local v66 = (type(ShootDelay) ~= "number" or ShootDelay ~= ShootDelay) and 0 or ShootDelay;
    v60.ShootDelay = math.max(0, v66);

    if v60.Color or v60.TopColor then
        return v60;
    end;

    return nil;
end;

local function shimmerStep(p67) -- Line: 691
    -- upvalues: u5 (ref), shimmerColor (copy)
    local Shimmer = u5.Shimmer;

    if not Shimmer then
        return;
    end;

    if p67 - u5.ShimmerLast < 0.05 then
        return;
    end;

    u5.ShimmerLast = p67;
    local Happenings = workspace:FindFirstChild("Happenings");

    if Happenings then
        Happenings = Happenings:FindFirstChild("BambooMinigame");
    end;

    if not Happenings then
        return;
    end;

    for _, child in ipairs(Happenings:GetChildren()) do
        local Stalk = child:FindFirstChild("Stalk");

        if Stalk then
            local v68 = u5.ShimmerOffsets[child];

            if not v68 then
                local Attribute = child:GetAttribute("Column");
                v68 = (type(Attribute) ~= "number" and 0 or Attribute) * Shimmer.ColumnDelay + math.random() * Shimmer.ShootDelay;
                u5.ShimmerOffsets[child] = v68;
            end;

            local v69 = p67 - v68;

            if Shimmer.Color then
                Stalk.Color = shimmerColor(Shimmer.Color, Shimmer, v69);
            end;

            local Cap = child:FindFirstChild("Cap");

            if Cap and Shimmer.TopColor then
                Cap.Color = shimmerColor(Shimmer.TopColor, Shimmer, v69);
            end;
        end;
    end;
end;

local function shootUnder(p70, p71) -- Line: 725
    local Happenings = workspace:FindFirstChild("Happenings");

    if Happenings then
        Happenings = Happenings:FindFirstChild("BambooMinigame");
    end;

    if not Happenings then
        return nil;
    end;

    local Position = p70.Position;

    for _, child in ipairs(Happenings:GetChildren()) do
        if child:GetAttribute("Solid") then
            local Platform = child:FindFirstChild("Platform");

            if Platform then
                local v72 = Platform.Position.Y + Platform.Size.X * 0.5;
                local v73 = Position.X - Platform.Position.X;
                local v74 = Position.Z - Platform.Position.Z;
                local v75 = Platform.Size.Y * 0.5 + 1.5;

                if v73 * v73 + v74 * v74 <= v75 * v75 and (Position.Y > v72 + 0.5 and Position.Y < v72 + p71) then
                    return child, Platform;
                end;
            end;
        end;
    end;

    return nil;
end;

local function standingOn() -- Line: 746
    -- upvalues: LocalPlayer (copy), shootUnder (copy)
    local Character = LocalPlayer.Character;
    local v76;

    if Character then
        v76 = Character:FindFirstChildOfClass("Humanoid");
    else
        v76 = Character;
    end;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    if not (v76 and (Character and v76.Health > 0)) then
        return "Ground";
    end;

    if v76.FloorMaterial == Enum.Material.Air then
        return nil;
    end;

    local State = v76:GetState();

    if State == Enum.HumanoidStateType.Jumping or State == Enum.HumanoidStateType.Freefall then
        return nil;
    end;

    local v77 = shootUnder(Character, 7);

    return not v77 and "Ground" or v77:GetAttribute("ShootID");
end;

local function tellLanded(p78, p79) -- Line: 770
    -- upvalues: u5 (ref), send (copy)
    local v80;

    if u5.Status == "Claimed" then
        v80 = false;
    else
        v80 = not u5.OnShoots and p79 - u5.LastSentClock >= 0.5;
    end;

    if u5.LastSent ~= p78 or v80 then
        u5.LastSent = p78;
        u5.LastSentClock = p79;
        send("Land", p78);
    end;
end;

local function step() -- Line: 779
    -- upvalues: standingOn (copy), u5 (ref), send (copy), drawToken (copy), syncShoots (copy), drawTimers (copy), shimmerStep (copy)
    local os_clock_ret = os.clock();
    local v81 = standingOn();

    if v81 == "Ground" then
        if u5.LastSent ~= "Ground" then
            u5.LastSent = "Ground";
            send("Ground");
        end;
    elseif v81 ~= nil then
        local v82;

        if u5.Status == "Claimed" then
            v82 = false;
        else
            v82 = not u5.OnShoots and os_clock_ret - u5.LastSentClock >= 0.5;
        end;

        if u5.LastSent ~= v81 or v82 then
            u5.LastSent = v81;
            u5.LastSentClock = os_clock_ret;
            send("Land", v81);
        end;
    end;

    if os_clock_ret - u5.LastDraw >= 0.2 then
        u5.LastDraw = os_clock_ret;
        drawToken();
    end;

    syncShoots(os_clock_ret);
    drawTimers();
    shimmerStep(os_clock_ret);
end;

local u83 = nil;
local u84 = setmetatable({}, {
    __mode = "k"
});
local u85 = (-1 / 0);
local u86 = {};
local u87 = nil;
local u88 = 0;
local u89 = false;
local u90 = nil;
local u91 = nil;

local function noteFall(p92, p93) -- Line: 848
    -- upvalues: u86 (copy)
    table.insert(u86, { p92, p93 });

    while #u86 > 0 and p92 - u86[1][1] > 0.15 do
        table.remove(u86, 1);
    end;
end;

local function takeFallSpeed(p94) -- Line: 855
    -- upvalues: u86 (copy)
    local v95 = 0;

    for _, v in ipairs(u86) do
        if p94 - v[1] <= 0.15 and v95 < v[2] then
            v95 = v[2];
        end;
    end;

    table.clear(u86);

    return v95;
end;

local u96 = nil;
local u97 = {};
local u98 = nil;
local u99 = false;

local function touchJumpForget() -- Line: 882
    -- upvalues: u97 (copy), u96 (ref), u98 (ref), u99 (ref)
    for _, v in ipairs(u97) do
        v:Disconnect();
    end;

    table.clear(u97);
    u96 = nil;
    u98 = nil;
    u99 = false;
end;

local function touchJumpButton() -- Line: 891
    -- upvalues: u96 (ref), u97 (copy), u98 (ref), u99 (ref), UserInputService (copy), LocalPlayer (copy), u85 (ref)
    if u96 and u96.Parent then
        return u96;
    end;

    for _, v in ipairs(u97) do
        v:Disconnect();
    end;

    table.clear(u97);
    u96 = nil;
    u98 = nil;
    u99 = false;

    if not UserInputService.TouchEnabled then
        return nil;
    end;

    local u100 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if u100 then
        u100 = u100:FindFirstChild("TouchGui");
    end;

    if u100 then
        u100 = u100:FindFirstChild("TouchControlFrame");
    end;

    if u100 then
        u100 = u100:FindFirstChild("JumpButton");
    end;

    if not (u100 and u100:IsA("GuiObject")) then
        return nil;
    end;

    u96 = u100;
    table.insert(u97, u100.InputBegan:Connect(function(p101) -- Line: 907
        -- upvalues: u98 (ref), u85 (ref)
        if p101.UserInputType == Enum.UserInputType.Touch and p101.UserInputState == Enum.UserInputState.Begin then
            u98 = p101;
            u85 = os.clock();
        end;
    end));
    local PropertyChangedSignal = u100:GetPropertyChangedSignal("Visible");
    table.insert(u97, PropertyChangedSignal:Connect(function() -- Line: 915
        -- upvalues: u99 (ref), u100 (copy)
        if u99 and not u100.Visible then
            u99 = false;
            u100.Visible = true;
        end;
    end));

    return u100;
end;

local function touchJumpHeld() -- Line: 927
    -- upvalues: touchJumpButton (copy), u98 (ref)
    if not touchJumpButton() then
        return false;
    end;

    local v102 = u98;

    if not v102 then
        return false;
    end;

    if v102.UserInputState ~= Enum.UserInputState.End and v102.UserInputState ~= Enum.UserInputState.Cancel then
        return true;
    end;

    u98 = nil;

    return false;
end;

local function jumpBackOn() -- Line: 944
    -- upvalues: u87 (ref), u99 (ref)
    local v103 = u87;

    if not v103 then
        return;
    end;

    u87 = nil;
    u99 = false;

    if v103.Parent then
        v103:SetStateEnabled(Enum.HumanoidStateType.Jumping, true);
    end;
end;

local function jumpOff(p104) -- Line: 954
    -- upvalues: u87 (ref), u99 (ref), touchJumpButton (copy)
    if u87 == p104 then
        return;
    end;

    local v105 = u87;

    if v105 then
        u87 = nil;
        u99 = false;

        if v105.Parent then
            v105:SetStateEnabled(Enum.HumanoidStateType.Jumping, true);
        end;
    end;

    if p104:GetStateEnabled(Enum.HumanoidStateType.Jumping) then
        local v106 = touchJumpButton();
        local v107;

        if v106 == nil then
            v107 = false;
        else
            v107 = v106.Visible;
        end;

        u99 = v107;
        p104:SetStateEnabled(Enum.HumanoidStateType.Jumping, false);
        u87 = p104;
    end;
end;

local function restOf(p108) -- Line: 966
    -- upvalues: u84 (copy)
    local v109 = u84[p108];

    if v109 then
        return v109;
    end;

    local Platform = p108:FindFirstChild("Platform");
    local Stalk = p108:FindFirstChild("Stalk");
    local Top = p108:FindFirstChild("Top");

    if not (Platform and (Stalk and Top)) then
        return nil;
    end;

    local Cap = p108:FindFirstChild("Cap");
    local Size = Stalk.Size;
    local math_max_ret = math.max(Size.X, Size.Y, Size.Z);
    local v110 = {
        Model = p108,
        Platform = Platform,
        Stalk = Stalk,
        Top = Top,
        PlatformRest = Platform.CFrame,
        StalkRest = Stalk.CFrame,
        TopRest = Top.CFrame,
        StalkSize = Size,
        Cap = Cap
    };
    local v111;

    if Cap then
        v111 = Cap.CFrame;
    else
        v111 = nil;
    end;

    v110.CapRest = v111;
    local v112;

    if Cap then
        v112 = Cap.Size;
    else
        v112 = nil;
    end;

    v110.CapSize = v112;
    v110.Across = Vector3.new(Size.X == math_max_ret and 0 or 1, Size.Y == math_max_ret and 0 or 1, Size.Z == math_max_ret and 0 or 1);
    u84[p108] = v110;

    return v110;
end;

local function placeSpring(p113, p114, p115, p116) -- Line: 995
    if not p113.Model.Parent then
        return;
    end;

    p113.Platform.CFrame = p113.PlatformRest - Vector3.new(0, p114, 0);
    p113.Stalk.CFrame = p113.StalkRest - Vector3.new(0, p115, 0);
    p113.Top.CFrame = p113.TopRest - Vector3.new(0, p115, 0);
    local v117 = p115 / math.max(0.1, p116);
    local v118 = math.clamp(v117, -1, 1) * 0.08;
    p113.Stalk.Size = p113.StalkSize * (Vector3.new(1, 1, 1) + p113.Across * v118);

    if p113.Cap and p113.Cap.Parent then
        p113.Cap.CFrame = p113.CapRest - Vector3.new(0, p115, 0);
        p113.Cap.Size = p113.CapSize * Vector3.new(1, v118 + 1, v118 + 1);
    end;
end;

local function endSpring() -- Line: 1008
    -- upvalues: u83 (ref)
    local v119 = u83;

    if not v119 then
        return;
    end;

    u83 = nil;
    local Rec = v119.Rec;

    if not Rec.Model.Parent then
        return;
    end;

    Rec.Platform.CFrame = Rec.PlatformRest - Vector3.new(0, 0, 0);
    Rec.Stalk.CFrame = Rec.StalkRest - Vector3.new(0, 0, 0);
    Rec.Top.CFrame = Rec.TopRest - Vector3.new(0, 0, 0);
    Rec.Stalk.Size = Rec.StalkSize * (Vector3.new(1, 1, 1) + Rec.Across * 0);

    if Rec.Cap and Rec.Cap.Parent then
        Rec.Cap.CFrame = Rec.CapRest - Vector3.new(0, 0, 0);
        Rec.Cap.Size = Rec.CapSize * Vector3.new(1, 1, 1);
    end;
end;

local function overShoot(p120, p121) -- Line: 1015
    local Position = p121.Position;
    local Position2 = p120.PlatformRest.Position;
    local v122 = Position.X - Position2.X;
    local v123 = Position.Z - Position2.Z;
    local v124 = p120.Platform.Size.Y * 0.5 + 1.5;

    return v122 * v122 + v123 * v123 <= v124 * v124;
end;

local function springSound(p125, p126, p127) -- Line: 1022
    -- upvalues: u5 (ref), Debris (copy)
    local Sound = u5.Spring.Sound;

    if type(Sound) ~= "string" or Sound == "" then
        return;
    end;

    local Sound2 = Instance.new("Sound");
    Sound2.Name = "BambooSpring";
    Sound2.SoundId = Sound;
    Sound2.Volume = p126;
    Sound2.PlaybackSpeed = p127;
    Sound2.RollOffMaxDistance = 120;
    Sound2.Parent = p125.Top;
    Sound2:Play();
    Debris:AddItem(Sound2, 3);
end;

local function beginSpring(p128, p129, p130) -- Line: 1038
    -- upvalues: u5 (ref), shootUnder (copy), u83 (ref), restOf (copy), send (copy)
    local Spring = u5.Spring;
    local v131 = shootUnder(p128, 7);

    if not v131 then
        return;
    end;

    local v132 = u83 and u83;

    if v132 then
        u83 = nil;
        local Rec = v132.Rec;

        if Rec.Model.Parent then
            Rec.Platform.CFrame = Rec.PlatformRest - Vector3.new(0, 0, 0);
            Rec.Stalk.CFrame = Rec.StalkRest - Vector3.new(0, 0, 0);
            Rec.Top.CFrame = Rec.TopRest - Vector3.new(0, 0, 0);
            Rec.Stalk.Size = Rec.StalkSize * (Vector3.new(1, 1, 1) + Rec.Across * 0);

            if Rec.Cap and Rec.Cap.Parent then
                Rec.Cap.CFrame = Rec.CapRest - Vector3.new(0, 0, 0);
                Rec.Cap.Size = Rec.CapSize * Vector3.new(1, 1, 1);
            end;
        end;
    end;

    local v133 = restOf(v131);

    if not v133 then
        return;
    end;

    local v134;

    if p130 then
        v134 = Spring.Squash * 0.6;
    else
        local math_min_ret = math.min(0.15, Spring.Squash);
        v134 = math.clamp(p129 * 0.012, math_min_ret, Spring.Squash);
    end;

    local os_clock_ret = os.clock();
    u83 = {
        Pushed = nil,
        Speed = 0,
        Rec = v133,
        Start = os_clock_ret,
        Depth = v134,
        In = p129,
        Jump = p130
    };

    if p130 then
        local AssemblyLinearVelocity = p128.AssemblyLinearVelocity;
        p128.AssemblyLinearVelocity = Vector3.new(AssemblyLinearVelocity.X, -(v134 * 1.5707963267948966 / Spring.SquashSeconds), AssemblyLinearVelocity.Z);
    end;

    local Attribute = v131:GetAttribute("ShootID");

    if Attribute then
        local v135;

        if u5.Status == "Claimed" then
            v135 = false;
        else
            v135 = not u5.OnShoots and os_clock_ret - u5.LastSentClock >= 0.5;
        end;

        if u5.LastSent ~= Attribute or v135 then
            u5.LastSent = Attribute;
            u5.LastSentClock = os_clock_ret;
            send("Land", Attribute);
        end;
    end;
end;

local function onHumanoidState(p136, p137, p138) -- Line: 1081
    -- upvalues: u5 (ref), u88 (ref), LocalPlayer (copy), u83 (ref), beginSpring (copy)
    if not (u5 and u5.Spring) then
        return;
    end;

    if p138 ~= Enum.HumanoidStateType.Jumping then
        return;
    end;

    if os.clock() < u88 then
        return;
    end;

    local Character = LocalPlayer.Character;
    local v139;

    if Character then
        v139 = Character:FindFirstChild("HumanoidRootPart");
    else
        v139 = Character;
    end;

    if not (v139 and (p136.Parent == Character and p136.Health > 0)) then
        return;
    end;

    if u83 and not u83.Pushed then
        u83.Jump = true;

        return;
    end;

    beginSpring(v139, 0, true);
end;

local function jumpHeld() -- Line: 1103
    -- upvalues: UserInputService (copy), touchJumpButton (copy), u98 (ref)
    if UserInputService:GetFocusedTextBox() then
        return false;
    end;

    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
        return true;
    end;

    local v140;

    if touchJumpButton() then
        local v141 = u98;

        if v141 then
            if v141.UserInputState == Enum.UserInputState.End or v141.UserInputState == Enum.UserInputState.Cancel then
                u98 = nil;
                v140 = false;
            else
                v140 = true;
            end;
        else
            v140 = false;
        end;
    else
        v140 = false;
    end;

    if v140 then
        return true;
    end;

    local success, result = pcall(function() -- Line: 1107
        -- upvalues: UserInputService (ref)
        return UserInputService:IsGamepadButtonDown(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonA);
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

local function springStep() -- Line: 1113
    -- upvalues: u5 (ref), LocalPlayer (copy), u90 (ref), u91 (ref), onHumanoidState (copy), u83 (ref), u87 (ref), u99 (ref), noteFall (copy), u85 (ref), jumpHeld (copy), shootUnder (copy), u88 (ref), jumpOff (copy), u89 (ref), beginSpring (copy), takeFallSpeed (copy), placeSpring (copy), springSound (copy)
    if not u5.Spring then
        return;
    end;

    local Spring = u5.Spring;
    local Character = LocalPlayer.Character;
    local u142;

    if Character then
        u142 = Character:FindFirstChildOfClass("Humanoid");
    else
        u142 = Character;
    end;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    if u142 ~= u90 then
        if u91 then
            u91:Disconnect();
        end;

        u91 = nil;
        u90 = u142;

        if u142 then
            u91 = u142.StateChanged:Connect(function(p143, p144) -- Line: 1127
                -- upvalues: onHumanoidState (ref), u142 (copy)
                local success, result = pcall(onHumanoidState, u142, p143, p144);

                if not success then
                    warn("[BambooMinigame] spring: " .. tostring(result));
                end;
            end);
        end;
    end;

    local os_clock_ret = os.clock();
    local v145 = u83;

    if not (u142 and (Character and u142.Health > 0)) then
        local v146 = v145 and u83;

        if v146 then
            u83 = nil;
            local Rec = v146.Rec;

            if Rec.Model.Parent then
                Rec.Platform.CFrame = Rec.PlatformRest - Vector3.new(0, 0, 0);
                Rec.Stalk.CFrame = Rec.StalkRest - Vector3.new(0, 0, 0);
                Rec.Top.CFrame = Rec.TopRest - Vector3.new(0, 0, 0);
                Rec.Stalk.Size = Rec.StalkSize * (Vector3.new(1, 1, 1) + Rec.Across * 0);

                if Rec.Cap and Rec.Cap.Parent then
                    Rec.Cap.CFrame = Rec.CapRest - Vector3.new(0, 0, 0);
                    Rec.Cap.Size = Rec.CapSize * Vector3.new(1, 1, 1);
                end;
            end;
        end;

        local v147 = u87;

        if not v147 then
            return;
        end;

        u87 = nil;
        u99 = false;

        if v147.Parent then
            v147:SetStateEnabled(Enum.HumanoidStateType.Jumping, true);
        end;

        return;
    end;

    local State = u142:GetState();
    local v148 = State == Enum.HumanoidStateType.Freefall and true or State == Enum.HumanoidStateType.Jumping;
    local Y = Character.AssemblyLinearVelocity.Y;
    local v149;

    if v145 == nil then
        v149 = false;
    else
        v149 = not v145.Pushed;
    end;

    if v148 and not v149 then
        noteFall(os_clock_ret, (math.max(0, -Y)));
    end;

    local v150 = u142.Jump or (os_clock_ret - u85 <= 0.06 and true or jumpHeld());
    local v151 = shootUnder(Character, not v148 and 7 or math.max(6, -Y * 0.15) + 3);

    if os_clock_ret < u88 then
        local v152 = u87;

        if v152 then
            u87 = nil;
            u99 = false;

            if v152.Parent then
                v152:SetStateEnabled(Enum.HumanoidStateType.Jumping, true);
            end;
        end;
    elseif v149 or v151 and (not v148 or Y < 0) then
        jumpOff(u142);
    else
        local v153 = u87;

        if v153 then
            u87 = nil;
            u99 = false;

            if v153.Parent then
                v153:SetStateEnabled(Enum.HumanoidStateType.Jumping, true);
            end;
        end;
    end;

    if v149 then
        if v150 or os_clock_ret - u85 <= Spring.JumpWindow then
            v145.Jump = true;
        end;
    elseif not v148 then
        if u89 then
            beginSpring(Character, takeFallSpeed(os_clock_ret), false);

            if u83 and (u83 ~= v145 and (v150 or os_clock_ret - u85 <= Spring.JumpWindow)) then
                u83.Jump = true;
            end;
        elseif v150 and (v151 and u88 <= os_clock_ret) then
            beginSpring(Character, 0, true);
        end;

        v145 = u83;
    end;

    u89 = v148;

    if not v145 then
        return;
    end;

    local Rec = v145.Rec;

    if not (Rec.Model.Parent and Rec.Model:GetAttribute("Solid")) then
        u83 = nil;

        return;
    end;

    if not v145.Pushed then
        if os_clock_ret - u85 <= Spring.JumpWindow then
            v145.Jump = true;
        end;

        local v154 = os_clock_ret - v145.Start;
        local v155 = Spring.SquashSeconds + (v145.Jump and 0 or 0.12);

        if v154 < Spring.SquashSeconds then
            local v156 = v154 / Spring.SquashSeconds * 1.5707963267948966;
            local v157 = v145.Depth * math.sin(v156);
            placeSpring(Rec, v157, v157, Spring.Squash);
            local Position = Character.Position;
            local Position2 = Rec.PlatformRest.Position;
            local v158 = Position.X - Position2.X;
            local v159 = Position.Z - Position2.Z;
            local v160 = Rec.Platform.Size.Y * 0.5 + 1.5;

            if v158 * v158 + v159 * v159 <= v160 * v160 then
                local AssemblyLinearVelocity = Character.AssemblyLinearVelocity;
                local X = AssemblyLinearVelocity.X;
                local v161 = -(v145.Depth * 1.5707963267948966 / Spring.SquashSeconds) * math.cos(v156);
                Character.AssemblyLinearVelocity = Vector3.new(X, v161, AssemblyLinearVelocity.Z);
            end;
        elseif v154 < v155 then
            placeSpring(Rec, v145.Depth, v145.Depth, Spring.Squash);
        else
            local workspace_Gravity = workspace.Gravity;
            local v162 = Character.Position.Y - (Rec.PlatformRest.Position.Y + Rec.Platform.Size.X * 0.5 + (u142.RigType == Enum.HumanoidRigType.R6 and 3 or u142.HipHeight + Character.Size.Y * 0.5));
            local v163 = 0;
            local Position = Character.Position;
            local Position2 = Rec.PlatformRest.Position;
            local v164 = Position.X - Position2.X;
            local v165 = Position.Z - Position2.Z;
            local v166 = Rec.Platform.Size.Y * 0.5 + 1.5;
            local v167 = v164 * v164 + v165 * v165 <= v166 * v166;

            if not (v167 or (not v145.Jump or v162 <= -2)) then
                local AssemblyLinearVelocity = Character.AssemblyLinearVelocity;
                local Position3 = Character.Position;
                local Position4 = Rec.PlatformRest.Position;
                v167 = Vector3.new(Position3.X - Position4.X, 0, Position3.Z - Position4.Z).Magnitude <= Rec.Platform.Size.Y * 0.5 + 1.5 + Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude * Spring.SquashSeconds + 2;
            end;

            if v167 then
                if v145.Jump then
                    local v168 = 2 * workspace_Gravity * math.max(1, Spring.Height - v162);
                    v163 = math.sqrt(v168);
                elseif Spring.Bounce > 0 and v145.In >= Spring.BounceMinSpeed then
                    local v169 = v145.In * Spring.Bounce;
                    local v170 = math.sqrt(2 * workspace_Gravity * Spring.Height) * 0.5;
                    local math_min_ret = math.min(v169, v170);
                    local v171 = math_min_ret * math_min_ret / (2 * workspace_Gravity) - v162;

                    if v171 >= 0.15 then
                        v163 = math.sqrt(2 * workspace_Gravity * v171);
                    end;
                end;
            end;

            v145.Pushed = os_clock_ret;
            v145.Speed = v163;

            if v163 > 0 then
                u88 = os_clock_ret + 0.25;
                local v172 = u87;

                if v172 then
                    u87 = nil;
                    u99 = false;

                    if v172.Parent then
                        v172:SetStateEnabled(Enum.HumanoidStateType.Jumping, true);
                    end;
                end;

                if not v148 then
                    local v173;

                    if v145.Jump then
                        v173 = Enum.HumanoidStateType.Jumping;
                    else
                        v173 = Enum.HumanoidStateType.Freefall;
                    end;

                    u142:ChangeState(v173);
                end;

                local AssemblyLinearVelocity = Character.AssemblyLinearVelocity;
                Character.AssemblyLinearVelocity = Vector3.new(AssemblyLinearVelocity.X, v163, AssemblyLinearVelocity.Z);

                if v145.Jump then
                    springSound(Rec, 0.5, 0.9);
                else
                    springSound(Rec, 0.2, 1.3);
                end;
            end;
        end;
    end;

    if v145.Pushed then
        local v174 = os_clock_ret - v145.Pushed;

        if v145.Speed > 0 and (v174 > 0 and v174 <= 0.06) then
            local AssemblyLinearVelocity = Character.AssemblyLinearVelocity;
            Character.AssemblyLinearVelocity = Vector3.new(AssemblyLinearVelocity.X, v145.Speed - workspace.Gravity * v174, AssemblyLinearVelocity.Z);
        end;

        if v174 >= 0.6 then
            local v175 = u83;

            if not v175 then
                return;
            end;

            u83 = nil;
            local Rec2 = v175.Rec;

            if not Rec2.Model.Parent then
                return;
            end;

            Rec2.Platform.CFrame = Rec2.PlatformRest - Vector3.new(0, 0, 0);
            Rec2.Stalk.CFrame = Rec2.StalkRest - Vector3.new(0, 0, 0);
            Rec2.Top.CFrame = Rec2.TopRest - Vector3.new(0, 0, 0);
            Rec2.Stalk.Size = Rec2.StalkSize * (Vector3.new(1, 1, 1) + Rec2.Across * 0);

            if Rec2.Cap and Rec2.Cap.Parent then
                Rec2.Cap.CFrame = Rec2.CapRest - Vector3.new(0, 0, 0);
                Rec2.Cap.Size = Rec2.CapSize * Vector3.new(1, 1, 1);
            end;

            return;
        end;

        local v176 = v145.Depth * math.exp(-7 * v174) * math.cos(30 * v174);
        local v177;

        if v145.Speed > 0 then
            v177 = math.max(0, v145.Depth - v145.Speed * 0.8 * v174);
        else
            local math_clamp_ret = math.clamp(v174 / 0.12, 0, 1);
            v177 = v145.Depth * (1 - math_clamp_ret) * (1 - math_clamp_ret);
        end;

        placeSpring(Rec, v177, v176, Spring.Squash);
    end;
end;

local function stop(p178) -- Line: 1316
    -- upvalues: u5 (ref), u83 (ref), u87 (ref), u99 (ref), u97 (copy), u96 (ref), u98 (ref), removeTokenTimer (copy), clearShoots (copy)
    if not u5 then
        return;
    end;

    if u5.Conn then
        u5.Conn:Disconnect();
    end;

    if u5.SpringConn then
        u5.SpringConn:Disconnect();
    end;

    local v179 = u83;

    if v179 then
        u83 = nil;
        local Rec = v179.Rec;

        if Rec.Model.Parent then
            Rec.Platform.CFrame = Rec.PlatformRest - Vector3.new(0, 0, 0);
            Rec.Stalk.CFrame = Rec.StalkRest - Vector3.new(0, 0, 0);
            Rec.Top.CFrame = Rec.TopRest - Vector3.new(0, 0, 0);
            Rec.Stalk.Size = Rec.StalkSize * (Vector3.new(1, 1, 1) + Rec.Across * 0);

            if Rec.Cap and Rec.Cap.Parent then
                Rec.Cap.CFrame = Rec.CapRest - Vector3.new(0, 0, 0);
                Rec.Cap.Size = Rec.CapSize * Vector3.new(1, 1, 1);
            end;
        end;
    end;

    local v180 = u87;

    if v180 then
        u87 = nil;
        u99 = false;

        if v180.Parent then
            v180:SetStateEnabled(Enum.HumanoidStateType.Jumping, true);
        end;
    end;

    for _, v in ipairs(u97) do
        v:Disconnect();
    end;

    table.clear(u97);
    u96 = nil;
    u98 = nil;
    u99 = false;

    if u5.Token then
        local Token = u5.Token;
        Token.Spin:Cancel();
        Token.Spin:Destroy();
        Token.Body:Destroy();
    end;

    if u5.LockAnchor then
        u5.LockAnchor:Destroy();
    end;

    if u5.TokenTimer then
        removeTokenTimer(u5.TokenTimer);
    end;

    clearShoots(not p178);
    u5 = nil;
end;

local function start(p181) -- Line: 1330
    -- upvalues: u5 (ref), stop (copy), u4 (copy), readShimmer (copy), raiseToken (copy), RunService (copy), step (copy), springStep (copy)
    if u5 then
        stop(true);
    end;

    if typeof(p181.Centre) ~= "Vector3" or type(p181.TimeLeft) ~= "number" then
        return;
    end;

    local v182;

    if typeof(p181.TokenPos) == "Vector3" then
        v182 = p181.TokenPos;
    else
        v182 = p181.Centre + Vector3.new(0, 31, 0);
    end;

    p181.TokenPos = v182;
    p181.ShootName = type(p181.ShootName) ~= "string" and "Bamboo Shoot" or p181.ShootName;
    p181.Status = type(p181.Status) ~= "string" and "Locked" or p181.Status;
    local v183 = {
        OnShoots = false,
        TokenRaised = false,
        TokenTimer = nil,
        Token = nil,
        TokenDrawn = nil,
        LockAnchor = nil,
        LockGui = nil,
        Shimmer = nil,
        ShimmerLast = 0,
        LastSent = nil,
        LastSentClock = 0,
        LastDraw = 0,
        Spring = nil,
        SpringConn = nil,
        Info = p181
    };
    local v184;

    if type(p181.EndTime) == "number" then
        v184 = p181.EndTime;
    else
        v184 = workspace:GetServerTimeNow() + p181.TimeLeft;
    end;

    v183.EndTime = v184;
    local v185;

    if type(p181.Duration) == "number" then
        v185 = p181.Duration;
    else
        v185 = p181.TimeLeft;
    end;

    v183.Duration = math.max(1, v185);
    v183.Status = p181.Status;
    v183.Bars = {};
    v183.ShimmerOffsets = setmetatable({}, {
        __mode = "k"
    });
    u5 = v183;

    if type(p181.Spring) == "table" then
        local v186 = {};

        for i, v in pairs(u4) do
            local v187;

            if type(p181.Spring[i]) == type(v) then
                v187 = p181.Spring[i];
            else
                v187 = v;
            end;

            v186[i] = v187;
        end;

        v186.SquashSeconds = math.max(0.02, v186.SquashSeconds);
        u5.Spring = v186;
    end;

    u5.Shimmer = readShimmer(p181.Shimmer);

    if p181.TokenUp ~= false then
        raiseToken(false);
    end;

    local u188 = u5;
    u5.Conn = RunService.Heartbeat:Connect(function() -- Line: 1383
        -- upvalues: u5 (ref), u188 (copy), step (ref)
        if u5 ~= u188 then
            return;
        end;

        local success, result = pcall(step);

        if not success then
            warn("[BambooMinigame] " .. tostring(result));
        end;
    end);

    if u5.Spring then
        u5.SpringConn = RunService.Stepped:Connect(function() -- Line: 1393
            -- upvalues: u5 (ref), u188 (copy), springStep (ref)
            if u5 ~= u188 then
                return;
            end;

            local success, result = pcall(springStep);

            if not success then
                warn("[BambooMinigame] spring: " .. tostring(result));
            end;
        end);
    end;
end;

local function setState(p189) -- Line: 1404
    -- upvalues: u5 (ref), raiseToken (copy)
    if not u5 then
        return;
    end;

    if type(p189.Status) == "string" then
        u5.Status = p189.Status;
    end;

    u5.OnShoots = p189.OnShoots == true;

    if p189.TokenUp == true then
        raiseToken(true);
    end;

    u5.LastDraw = 0;
end;

local function onMessage(p190) -- Line: 1416
    -- upvalues: start (copy), u5 (ref), raiseToken (copy), stop (copy)
    if type(p190) ~= "table" then
        return;
    end;

    if p190.Action == "Start" then
        start(p190);

        return;
    end;

    if p190.Action ~= "State" then
        if p190.Action == "End" then
            stop();
        end;

        return;
    end;

    if not u5 then
        return;
    end;

    if type(p190.Status) == "string" then
        u5.Status = p190.Status;
    end;

    u5.OnShoots = p190.OnShoots == true;

    if p190.TokenUp == true then
        raiseToken(true);
    end;

    u5.LastDraw = 0;
end;

pcall(function() -- Line: 1435
    -- upvalues: UserInputService (copy), u85 (ref), Events (copy), onMessage (copy)
    UserInputService.JumpRequest:Connect(function() -- Line: 1441
        -- upvalues: u85 (ref)
        u85 = os.clock();
    end);
    Events.ClientListen("BambooMinigameEvent", function(p191) -- Line: 1445
        -- upvalues: onMessage (ref)
        local success, result = pcall(onMessage, p191);

        if not success then
            warn("[BambooMinigame] " .. tostring(result));
        end;
    end);
end);

return {};