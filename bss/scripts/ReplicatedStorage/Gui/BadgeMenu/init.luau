-- Decompiled with Potassium's decompiler.

local u1 = {};
local Quests = require(game.ReplicatedStorage.Quests);
local Badges = require(game.ReplicatedStorage.Badges);
local Menus = require(game.ReplicatedStorage.Menus);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local Translate = require(game.ReplicatedStorage.Translate);
local MouseoverBox = require(game.ReplicatedStorage.Gui.MouseoverBox);
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
local MoneyLib = require(game.ReplicatedStorage.Utils.MoneyLib);
local TweenService = game:GetService("TweenService");
local TextService = game:GetService("TextService");
local RunService = game:GetService("RunService");
local TaskTypes = Quests:GetTaskTypes();
local TierNames = Badges.GetTierNames();
local Highway = Enum.Font.Highway;
local SourceSansBold = Enum.Font.SourceSansBold;
local Value = script:WaitForChild("Color").Value;
local Texture = game.ReplicatedStorage.Menus:WaitForChild("AlertDecal").Texture;
local BarColorChange = script.Parent:WaitForChild("QuestMenu"):WaitForChild("BarColorChange");
local TileScale = ScreenInfo.GetTileScale();

local function px(p2) -- Line: 114
    -- upvalues: TileScale (copy)
    return math.floor(p2 * TileScale + 0.5);
end;

local function textPx(p3) -- Line: 118
    -- upvalues: TileScale (copy)
    local math_floor_ret = math.floor(p3 * TileScale + 0.5);

    return math.max(8, math_floor_ret);
end;

local Color3_new_ret = Color3.new(0, 0, 0);
local Color3_new_ret2 = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(27, 42, 53);
local Color3_fromRGB_ret2 = Color3.fromRGB(254, 208, 145);
local u4 = {
    Color3.fromRGB(217, 103, 35),
    Color3.fromRGB(223, 223, 223),
    Color3.fromRGB(250, 194, 0),
    Color3.fromRGB(93, 250, 240),
    Color3.fromRGB(100, 221, 81)
};
local Color3_fromRGB_ret3 = Color3.fromRGB(110, 255, 96);
local Color3_fromRGB_ret4 = Color3.fromRGB(101, 162, 89);
local Color3_fromRGB_ret5 = Color3.fromRGB(100, 100, 100);
local math_floor_ret = math.floor(2 * TileScale + 0.5);
local math_max_ret = math.max(1, math_floor_ret);
local math_floor_ret2 = math.floor(4 * TileScale + 0.5);
local math_floor_ret3 = math.floor(6 * TileScale + 0.5);
local math_floor_ret4 = math.floor(108 * TileScale + 0.5);
local math_floor_ret5 = math.floor(6 * TileScale + 0.5);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 244, 223);
local math_floor_ret6 = math.floor(8 * TileScale + 0.5);
local math_floor_ret7 = math.floor(76 * TileScale + 0.5);
local math_floor_ret8 = math.floor(2 * TileScale + 0.5);
local math_max_ret2 = math.max(1, math_floor_ret8);
local math_floor_ret9 = math.floor(66 * TileScale + 0.5);
local math_floor_ret10 = math.floor(6 * TileScale + 0.5);
local math_floor_ret11 = math.floor(22 * TileScale + 0.5);
local math_floor_ret12 = math.floor(20 * TileScale + 0.5);
local math_max_ret3 = math.max(8, math_floor_ret12);
local math_floor_ret13 = math.floor(13 * TileScale + 0.5);
local math_max_ret4 = math.max(8, math_floor_ret13);
local math_floor_ret14 = math.floor(18 * TileScale + 0.5);
local math_floor_ret15 = math.floor(6 * TileScale + 0.5);
local math_floor_ret16 = math.floor(6 * TileScale + 0.5);
local math_floor_ret17 = math.floor(16 * TileScale + 0.5);
local math_max_ret5 = math.max(8, math_floor_ret17);
local math_floor_ret18 = math.floor(29 * TileScale + 0.5);
local math_floor_ret19 = math.floor(16 * TileScale + 0.5);
local math_floor_ret20 = math.floor(16 * TileScale + 0.5);
local math_max_ret6 = math.max(8, math_floor_ret20);
local math_floor_ret21 = math.floor(11 * TileScale + 0.5);
local math_max_ret7 = math.max(8, math_floor_ret21);
local math_floor_ret22 = math.floor(47 * TileScale + 0.5);
local math_floor_ret23 = math.floor(20 * TileScale + 0.5);
local math_floor_ret24 = math.floor(3 * TileScale + 0.5);
local math_floor_ret25 = math.floor(16 * TileScale + 0.5);
local math_max_ret8 = math.max(8, math_floor_ret25);
local math_floor_ret26 = math.floor(10 * TileScale + 0.5);
local math_max_ret9 = math.max(8, math_floor_ret26);
local math_floor_ret27 = math.floor(72 * TileScale + 0.5);
local math_floor_ret28 = math.floor(30 * TileScale + 0.5);
local math_floor_ret29 = math.floor(5 * TileScale + 0.5);
local Color3_fromRGB_ret7 = Color3.fromRGB(244, 108, 85);
local math_floor_ret30 = math.floor(6 * TileScale + 0.5);
local math_floor_ret31 = math.floor(16 * TileScale + 0.5);
local math_max_ret10 = math.max(8, math_floor_ret31);
local math_floor_ret32 = math.floor(10 * TileScale + 0.5);
local math_max_ret11 = math.max(8, math_floor_ret32);
local math_floor_ret33 = math.floor(18 * TileScale + 0.5);
local math_floor_ret34 = math.floor(35 * TileScale + 0.5);
local math_floor_ret35 = math.floor(10 * TileScale + 0.5);
local u5 = math_floor_ret35 + math_floor_ret34 + math.floor(2 * TileScale + 0.5);
local math_floor_ret36 = math.floor(20 * TileScale + 0.5);
local math_max_ret12 = math.max(8, math_floor_ret36);
local Color3_fromRGB_ret8 = Color3.fromRGB(240, 237, 235);
local math_floor_ret37 = math.floor(6 * TileScale + 0.5);
local math_floor_ret38 = math.floor(6 * TileScale + 0.5);
local math_floor_ret39 = math.floor(4 * TileScale + 0.5);
local math_max_ret13 = math.max(2, math_floor_ret39);
local math_floor_ret40 = math.floor(20 * TileScale + 0.5);
local math_floor_ret41 = math.floor(3 * TileScale + 0.5);
local math_floor_ret42 = math.floor(26 * TileScale + 0.5);
local math_floor_ret43 = math.floor(8 * TileScale + 0.5);
local math_floor_ret44 = math.floor(20 * TileScale + 0.5);
local math_max_ret14 = math.max(8, math_floor_ret44);
local math_floor_ret45 = math.floor(16 * TileScale + 0.5);
local math_max_ret15 = math.max(8, math_floor_ret45);
local math_floor_ret46 = math.floor(4 * TileScale + 0.5);
local math_floor_ret47 = math.floor(28 * TileScale + 0.5);
local math_floor_ret48 = math.floor(30 * TileScale + 0.5);
local math_max_ret16 = math.max(8, math_floor_ret48);
local math_floor_ret49 = math.floor(2 * TileScale + 0.5);
local math_max_ret17 = math.max(1, math_floor_ret49);
local math_floor_ret50 = math.floor(6 * TileScale + 0.5);
local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out);
local u6 = { 0, 0.25, 0.35, 0.5, 1 };
local u7 = { 1, 0.6, 0.5, 0.42, 0.2 };
local u8 = { 0, 0.2, 0.22, 0.24, 0.34 };
local u9 = { 0, 0, 12, 9, 6 };

local function darker(p10) -- Line: 286
    -- upvalues: Color3_new_ret (copy)
    return p10:lerp(Color3_new_ret, 0.2);
end;

local function tierColor(p11) -- Line: 291
    -- upvalues: u4 (copy), Color3_fromRGB_ret2 (copy)
    if p11 and p11 > 0 then
        return u4[p11] or u4[#u4];
    end;

    return Color3_fromRGB_ret2;
end;

local function newFrame(p12, p13) -- Line: 298
    local Frame = Instance.new("Frame");
    Frame.Name = p12;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p13;

    return Frame;
end;

local function newLabel(p14, p15, p16, p17) -- Line: 307
    -- upvalues: Color3_fromRGB_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p14;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = p16;
    TextLabel.TextSize = p17;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = p15;

    return TextLabel;
end;

local function addCorner(p18, p19) -- Line: 321
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = p19;
    UICorner.Parent = p18;

    return UICorner;
end;

local function addSharpCorner(p20, p21) -- Line: 328
    local UDim_new_ret = UDim.new(0, p21);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret;
    UICorner.Parent = p20;
    local Frame = Instance.new("Frame");
    Frame.Name = "SharpCorner";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p20;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = p20.BackgroundColor3;
    Frame.Size = UDim2.new(0, p21, 0, p21);

    return Frame;
end;

local function setPulsing(p22, p23) -- Line: 347
    -- upvalues: BarColorChange (copy), Color3_fromRGB_ret3 (copy)
    local v24 = p22:FindFirstChild(BarColorChange.Name);

    if p23 then
        if not v24 then
            p22.BackgroundColor3 = Color3_fromRGB_ret3;
            BarColorChange:Clone().Parent = p22;
        end;
    elseif v24 then
        v24:Destroy();
        p22.BackgroundColor3 = Color3_fromRGB_ret3;
    end;
end;

local function measure(p25, p26, p27) -- Line: 366
    -- upvalues: TextService (copy)
    return TextService:GetTextSize(p25, p26, p27, Vector2.new(100000, 100000)).X;
end;

local function fitText(p28, p29, p30, p31, p32) -- Line: 371
    -- upvalues: TextService (copy)
    while p31 < p30 and p32 < TextService:GetTextSize(p29, p30, p28.Font, Vector2.new(100000, 100000)).X do
        p30 = p30 - 1;
    end;

    p28.Text = p29;
    p28.TextSize = p30;
    p28.TextScaled = p32 < TextService:GetTextSize(p29, p30, p28.Font, Vector2.new(100000, 100000)).X;

    return p30;
end;

local function inGame(p33) -- Line: 390
    return p33:IsDescendantOf(game);
end;

local function amountText(p34, p35, p36) -- Line: 399
    -- upvalues: MoneyLib (copy), NumberCommas (copy)
    if p34.ValueString then
        return p34.ValueString(p35);
    end;

    if p36 then
        return MoneyLib.ToString(p35);
    end;

    return NumberCommas(p35);
end;

local function progressText(p37) -- Line: 409
    -- upvalues: MoneyLib (copy), NumberCommas (copy), TaskTypes (copy)
    if not p37.NextTier then
        return p37.TierDesc;
    end;

    local Set = p37.Set;
    local v38 = p37.GoalAmount >= 1000000;
    local CurrentAmount = p37.CurrentAmount;
    local v39;

    if Set.ValueString then
        v39 = Set.ValueString(CurrentAmount);
    elseif v38 then
        v39 = MoneyLib.ToString(CurrentAmount);
    else
        v39 = NumberCommas(CurrentAmount);
    end;

    local GoalAmount = p37.GoalAmount;
    local v40;

    if Set.ValueString then
        v40 = Set.ValueString(GoalAmount);
    elseif v38 then
        v40 = MoneyLib.ToString(GoalAmount);
    else
        v40 = NumberCommas(GoalAmount);
    end;

    local v41 = v39 .. " / " .. v40;
    local v42 = nil;
    local Task = p37.Task;

    if Task then
        if Task.Zone then
            v42 = "Pollen";
        else
            local v43 = TaskTypes[Task.Type];

            if v43 and v43.UnitName then
                v42 = v43.UnitName(Task);
            end;
        end;
    end;

    if v42 and (v42 ~= "" and v42 ~= Set.Name) then
        v41 = v41 .. " " .. v42;
    end;

    return v41;
end;

local function hoverText(p44) -- Line: 447
    local Set = p44.Set;
    local TierName = p44.TierName;

    if p44.LastTier then
        TierName = TierName .. "\n" .. Set.BonusLabels[p44.LastTier] .. " " .. Set.BonusName;
    end;

    return TierName .. "\n" .. p44.TierDesc;
end;

local u45 = nil;
local TweenInfo_new_ret4 = TweenInfo.new(0.45, Enum.EasingStyle.Linear);
local TweenInfo_new_ret5 = TweenInfo.new(0.7, Enum.EasingStyle.Linear);
local TweenInfo_new_ret6 = TweenInfo.new(0.175, Enum.EasingStyle.Linear);
local u46 = {};
local u47 = nil;
local u48 = false;
local u49 = 0;
local u50 = 0;
local u51 = true;
local u52 = math.random() * 60;
local u53 = 0;
local u54 = 0;

local function shinePlace(p55) -- Line: 487
    -- upvalues: u45 (ref)
    local Holder = p55.Holder;

    if not (u45 and (u45.IsOpen and Holder:IsDescendantOf(game))) then
        return false;
    end;

    local Window = p55.Window;

    if not (Window and Holder:IsDescendantOf(Window)) then
        Window = Holder:FindFirstAncestorWhichIsA("ScrollingFrame");
        p55.Window = Window;
    end;

    if not Window then
        return false;
    end;

    local AbsoluteWindowSize = Window.AbsoluteWindowSize;
    local v56 = Holder.AbsolutePosition + Holder.AbsoluteSize / 2;
    local v57 = v56 - Window.AbsolutePosition;

    if AbsoluteWindowSize.X <= 0 or AbsoluteWindowSize.Y <= 0 then
        return false;
    end;

    if v57.X < 0 or (v57.X > AbsoluteWindowSize.X or (v57.Y < 0 or v57.Y > AbsoluteWindowSize.Y)) then
        return false;
    end;

    if v56.X < 0 then
        return false;
    end;

    return true, v57.X / AbsoluteWindowSize.X * 0.4 + v57.Y / AbsoluteWindowSize.Y * 0.6;
end;

local function setGlimmer(p58, p59) -- Line: 526
    -- upvalues: u7 (copy), u8 (copy), u6 (copy), Color3_new_ret2 (copy), TweenService (copy), TweenInfo_new_ret4 (copy)
    local v60 = u7[p59] or 1;
    local math_min_ret = math.min((u8[p59] or 0) / 2, 0.49);

    if v60 >= 1 or (math_min_ret <= 0 or (u6[p59] or 0) <= 0) then
        if p58.Glimmer then
            p58.Glimmer:Destroy();
            p58.Glimmer = nil;
            p58.Gradient = nil;
            p58.Sweep = nil;
        end;

        return;
    end;

    if not p58.Glimmer then
        local CanvasGroup = Instance.new("CanvasGroup");
        CanvasGroup.Name = "Glimmer";
        CanvasGroup.BackgroundTransparency = 1;
        CanvasGroup.BorderSizePixel = 0;
        CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5);
        CanvasGroup.Position = UDim2.new(0.5, 0, 0.5, 0);
        CanvasGroup.Size = UDim2.new(0.96, 0, 0.96, 0);
        CanvasGroup.ZIndex = 4;
        CanvasGroup.Visible = false;
        local UDim_new_ret = UDim.new(0.5, 0);
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim_new_ret;
        UICorner.Parent = CanvasGroup;
        local Frame = Instance.new("Frame");
        Frame.Name = "Stripe";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = CanvasGroup;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_new_ret2;
        Frame.Size = UDim2.new(1, 0, 1, 0);
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = 20;
        UIGradient.Offset = Vector2.new(-1, 0);
        UIGradient.Parent = Frame;
        CanvasGroup.Parent = p58.Holder;
        local v61 = TweenService:Create(UIGradient, TweenInfo_new_ret4, {
            Offset = Vector2.new(1, 0)
        });
        v61.Completed:Connect(function(p62) -- Line: 575
            -- upvalues: CanvasGroup (copy)
            if p62 == Enum.PlaybackState.Completed then
                CanvasGroup.Visible = false;
            end;
        end);
        p58.Glimmer = CanvasGroup;
        p58.Gradient = UIGradient;
        p58.Sweep = v61;
    end;

    p58.Gradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5 - math_min_ret, 1),
        NumberSequenceKeypoint.new(0.5, v60),
        NumberSequenceKeypoint.new(math_min_ret + 0.5, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
end;

local function emitSparkle(p63) -- Line: 597
    -- upvalues: TweenService (copy), TweenInfo_new_ret5 (copy), TweenInfo_new_ret6 (copy)
    local v64 = 0.7 * (1 + (math.random() * 2 - 1) * 0.25);
    local v65 = math.random() * 3.141592653589793 * 2;
    local v66 = (0.6 + math.random() * 0.32000000000000006) / 2;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Sparkle";
    ImageLabel.Image = "rbxassetid://271354416";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.ImageTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.new(0.5 + math.cos(v65) * v66, 0, 0.5 + math.sin(v65) * v66, 0);
    ImageLabel.Size = UDim2.new(v64 * 0.3, 0, v64 * 0.3, 0);
    ImageLabel.ZIndex = 5;
    ImageLabel.Parent = p63.Holder;
    TweenService:Create(ImageLabel, TweenInfo_new_ret5, {
        Size = UDim2.new(v64, 0, v64, 0)
    }):Play();
    TweenService:Create(ImageLabel, TweenInfo_new_ret6, {
        ImageTransparency = 0
    }):Play();
    task.delay(0.5249999999999999, function() -- Line: 621
        -- upvalues: TweenService (ref), ImageLabel (copy), TweenInfo_new_ret6 (ref)
        TweenService:Create(ImageLabel, TweenInfo_new_ret6, {
            ImageTransparency = 1
        }):Play();
        task.wait(0.175);
        ImageLabel:Destroy();
    end);
end;

local function setRimColor(p67, p68) -- Line: 629
    local Rim = p67.Rim;

    if not p68 then
        if p67.Face then
            p67.Face:Destroy();
            p67.Face = nil;
            p67.FaceImage = nil;
        end;

        if p67.RimLaidOver then
            p67.RimLaidOver = nil;
            Rim.Visible = false;
        end;

        return;
    end;

    if not Rim.Visible then
        Rim.Image = p68;
        Rim.Visible = true;
        p67.RimLaidOver = true;
    end;

    if not p67.Face then
        local Frame = Instance.new("Frame");
        Frame.Name = "Face";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = nil;
        Frame.ClipsDescendants = true;
        Frame.Position = UDim2.new(0.26666666666666666, 0, 0.6666666666666666, 0);
        Frame.Size = UDim2.new(0.4666666666666667, 0, 0.3333333333333333, 0);
        Frame.ZIndex = 3;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Rim";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.BorderSizePixel = 0;
        ImageLabel.Position = UDim2.new(-0.5714285714285714, 0, -2, 0);
        ImageLabel.Size = UDim2.new(2.142857142857143, 0, 3, 0);
        ImageLabel.Parent = Frame;
        Frame.Parent = p67.Holder;
        p67.Face = Frame;
        p67.FaceImage = ImageLabel;
    end;

    p67.FaceImage.Image = p68;
end;

local function colorShine(p69) -- Line: 695
    -- upvalues: u52 (ref)
    local v70 = u52 * 0.25 + p69.ColorOffset;
    local v71 = (math.sin(v70 * 25 + 11.1) + 1) * 0.5;
    local v72 = (math.cos(v70 * 11.5213) + 1) * 0.5;
    local v73 = (math.sin(v70 * 6.1415) + 1) * 0.5;
    p69.Rim.ImageColor3 = Color3.new(1 - (1 - v71) * 0.4, 1 - (1 - v72) * 0.05, 1 - (1 - v73) * 0.4);
end;

local function startShineWaves() -- Line: 716
    -- upvalues: u49 (ref), u50 (ref), u51 (ref)
    local os_clock_ret = os.clock();
    u49 = os_clock_ret + 0.5;
    u50 = os_clock_ret + 0.5 + 0.8;
    u51 = true;
end;

local function stepShines(p74) -- Line: 729
    -- upvalues: u46 (copy), u47 (ref), u45 (ref), u48 (ref), u49 (ref), u50 (ref), u51 (ref), shinePlace (copy), emitSparkle (copy), u52 (ref), u53 (ref), colorShine (copy), u54 (ref)
    if next(u46) == nil then
        u47:Disconnect();
        u47 = nil;

        return;
    end;

    if not (u45 and u45.IsOpen) then
        u48 = false;

        return;
    end;

    if not u48 then
        u48 = true;
        local os_clock_ret = os.clock();
        u49 = os_clock_ret + 0.5;
        u50 = os_clock_ret + 0.5 + 0.8;
        u51 = true;
    end;

    local os_clock_ret = os.clock();

    if u49 <= os_clock_ret then
        u49 = os_clock_ret + 3.5;

        for i in pairs(u46) do
            if i.Sweep and math.random() < i.Catches then
                local v75, v76 = shinePlace(i);

                if v75 then
                    i.GlimmerAt = os_clock_ret + 0.8 * v76;
                end;
            end;
        end;
    end;

    for i in pairs(u46) do
        if i.GlimmerAt and i.GlimmerAt <= os_clock_ret then
            i.GlimmerAt = nil;

            if i.Sweep and shinePlace(i) then
                i.Gradient.Offset = Vector2.new(-1, 0);
                i.Glimmer.Visible = true;
                i.Sweep:Play();
            end;
        end;
    end;

    if u50 <= os_clock_ret then
        local v77 = 0;
        local v78 = {};

        for i in pairs(u46) do
            if i.Sparkles > 0 and shinePlace(i) then
                v77 = v77 + i.Sparkles;
                table.insert(v78, i);
            end;
        end;

        if v77 > 0 then
            local math_max_ret18 = math.max(1.5, 1 / v77);

            if u51 then
                u51 = false;
                u50 = os_clock_ret + math_max_ret18 * math.random();
            else
                local v79 = math.random() * v77;
                local v80 = v78[#v78];

                for _, v in ipairs(v78) do
                    v79 = v79 - v.Sparkles;

                    if v79 <= 0 then
                        v80 = v;
                        break;
                    end;
                end;

                emitSparkle(v80);
                u50 = os_clock_ret + math_max_ret18 * (1 + (math.random() * 2 - 1) * 0.5);
            end;
        else
            u50 = os_clock_ret + 1;
        end;
    end;

    u52 = u52 + p74;
    u53 = u53 - p74;

    if u53 <= 0 then
        u53 = math.max(u53 + 0.05, 0);

        for i in pairs(u46) do
            if i.Colored and shinePlace(i) then
                colorShine(i);
            end;
        end;
    end;

    u54 = u54 - p74;

    if u54 <= 0 then
        u54 = 1;

        for i in pairs(u46) do
            if os_clock_ret - i.Since > 5 and not i.Holder:IsDescendantOf(game) then
                u46[i] = nil;
            end;
        end;
    end;
end;

local function setShine(p81, p82, p83) -- Line: 861
    -- upvalues: u6 (copy), u9 (copy), setGlimmer (copy), setRimColor (copy), u46 (copy), colorShine (copy), u47 (ref), RunService (copy), stepShines (copy)
    local v84 = u6[p82] or 0;
    local v85 = u9[p82] or 0;
    local v86;

    if p82 >= 5 then
        v86 = p83 ~= nil;
    else
        v86 = false;
    end;

    setGlimmer(p81, p82);
    setRimColor(p81, v86 and p83 and p83 or nil);

    if p82 <= 0 or not (p81.Sweep or (v85 > 0 or v86)) then
        u46[p81] = nil;

        return;
    end;

    p81.Catches = v84;
    p81.Sparkles = v85 > 0 and 1 / v85 or 0;
    p81.Colored = v86;
    p81.ColorOffset = p81.ColorOffset or math.random() * 4;
    p81.Since = p81.Since or os.clock();

    if v86 then
        colorShine(p81);
    end;

    u46[p81] = true;

    if not u47 then
        u47 = RunService.Heartbeat:Connect(stepShines);
    end;
end;

function u1.GlimmerOnce(u87, p88, p89) -- Line: 900
    -- upvalues: u6 (copy), setGlimmer (copy)
    if math.random() >= (u6[p88] or 0) then
        return false;
    end;

    local u90 = {
        Holder = u87
    };
    setGlimmer(u90, p88);

    if not u90.Sweep then
        return false;
    end;

    task.delay(math.max((p89 or 0) - 0.225, 0), function() -- Line: 924
        -- upvalues: u87 (copy), u90 (copy)
        if not u87:IsDescendantOf(game) then
            return;
        end;

        u90.Gradient.Offset = Vector2.new(-1, 0);
        u90.Glimmer.Visible = true;
        u90.Sweep:Play();
    end);

    return true;
end;

local function makeBadgeImage(u91) -- Line: 939
    -- upvalues: u46 (copy), Badges (copy), Color3_new_ret2 (copy), Color3_fromRGB_ret5 (copy), setShine (copy), TweenService (copy), TweenInfo_new_ret3 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Badge";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.new(0, u91, 0, u91);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Subject";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Size = UDim2.new(1, 0, 1, 0);
    ImageLabel.Parent = Frame;
    local u92 = ImageLabel:Clone();
    u92.Name = "Rim";
    u92.ZIndex = 2;
    u92.Parent = Frame;
    local u93 = {
        Holder = Frame,
        Subject = ImageLabel,
        Rim = u92
    };
    Frame.Destroying:Connect(function() -- Line: 967
        -- upvalues: u46 (ref), u93 (copy)
        u46[u93] = nil;
    end);

    return {
        Obj = Frame,

        Set = function(p94, p95, p96) -- Line: 975, Name: Set
            -- upvalues: Badges (ref), ImageLabel (copy), u92 (copy), Color3_new_ret2 (ref), Color3_fromRGB_ret5 (ref), setShine (ref), u93 (copy)
            local WholeImage = Badges.GetWholeImage(p94, p95);
            local Images, v97 = Badges.GetImages(p94, p95);

            if WholeImage then
                ImageLabel.Image = WholeImage;
                u92.Visible = false;
            else
                ImageLabel.Image = v97 or "";
                u92.Image = Images or "";
                u92.Visible = true;
            end;

            local v98 = p96 and Color3_new_ret2 or Color3_fromRGB_ret5;
            ImageLabel.ImageColor3 = v98;
            u92.ImageColor3 = v98;
            setShine(u93, p96 and p95 and p95 or 0, Images);
        end,

        Pop = function() -- Line: 998, Name: Pop
            -- upvalues: Frame (copy), u91 (copy), TweenService (ref), TweenInfo_new_ret3 (ref)
            if not Frame:IsDescendantOf(game) then
                return;
            end;

            Frame.Size = UDim2.new(0, u91 * 0.5, 0, u91 * 0.5);
            TweenService:Create(Frame, TweenInfo_new_ret3, {
                Size = UDim2.new(0, u91, 0, u91)
            }):Play();
        end
    };
end;

local function makeRing(p99) -- Line: 1013
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), BarColorChange (copy), TweenService (copy), TweenInfo_new_ret2 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "ProgressRing";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.BackgroundTransparency = 0.55;
    Frame.Size = UDim2.new(0, p99, 0, p99);
    local UDim_new_ret = UDim.new(0.5, 0);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret;
    UICorner.Parent = Frame;

    local function makeHalf(p100, p101, p102, p103, p104) -- Line: 1029
        -- upvalues: Frame (copy), Color3_fromRGB_ret3 (ref)
        local Frame2 = Instance.new("Frame");
        Frame2.Name = p100;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        Frame2.ClipsDescendants = true;
        Frame2.Position = UDim2.new(p101, 0, 0, 0);
        Frame2.Size = UDim2.new(0.5, 0, 1, 0);
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Fill";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = Frame2;
        Frame3.BackgroundTransparency = 0;
        Frame3.BackgroundColor3 = Color3_fromRGB_ret3;
        Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame3.Position = UDim2.new(p102, 0, 0.5, 0);
        Frame3.Size = UDim2.new(2, 0, 1, 0);
        local UDim_new_ret2 = UDim.new(0.5, 0);
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim_new_ret2;
        UICorner2.Parent = Frame3;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, p103),
            NumberSequenceKeypoint.new(0.5, p103),
            NumberSequenceKeypoint.new(0.501, p104),
            NumberSequenceKeypoint.new(1, p104)
        });
        UIGradient.Parent = Frame3;

        return Frame3, UIGradient;
    end;

    local u105, u106 = makeHalf("RightHalf", 0.5, 0, 0, 1);
    local u107, u108 = makeHalf("LeftHalf", 0, 1, 1, 0);
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Name = "Shown";
    NumberValue.Parent = Frame;
    NumberValue.Changed:Connect(function(p109) -- Line: 1070, Name: apply
        -- upvalues: u106 (copy), u108 (copy), u105 (copy), u107 (copy)
        local v110 = math.clamp(p109, 0, 1) * 360;
        u106.Rotation = math.clamp(v110, 0, 180);
        u108.Rotation = math.clamp(v110 - 180, 0, 180);
        u105.Visible = v110 > 0;
        u107.Visible = v110 > 180;
    end);
    u106.Rotation = 0;
    u108.Rotation = 0;
    u105.Visible = false;
    u107.Visible = false;
    local v111 = {
        Obj = Frame
    };
    local u112 = nil;

    function v111.SetPulsing(p113) -- Line: 1088
        -- upvalues: u105 (copy), BarColorChange (ref), Color3_fromRGB_ret3 (ref), u107 (copy)
        local v114 = u105;
        local v115 = v114:FindFirstChild(BarColorChange.Name);

        if p113 then
            if not v115 then
                v114.BackgroundColor3 = Color3_fromRGB_ret3;
                BarColorChange:Clone().Parent = v114;
            end;
        elseif v115 then
            v115:Destroy();
            v114.BackgroundColor3 = Color3_fromRGB_ret3;
        end;

        local v116 = u107;
        local v117 = v116:FindFirstChild(BarColorChange.Name);

        if p113 then
            if not v117 then
                v116.BackgroundColor3 = Color3_fromRGB_ret3;
                BarColorChange:Clone().Parent = v116;
            end;
        elseif v117 then
            v117:Destroy();
            v116.BackgroundColor3 = Color3_fromRGB_ret3;
        end;
    end;

    function v111.Set(p118, p119) -- Line: 1094
        -- upvalues: u112 (ref), Frame (copy), NumberValue (copy), u106 (copy), u108 (copy), u105 (copy), u107 (copy), TweenService (ref), TweenInfo_new_ret2 (ref)
        local math_clamp_ret = math.clamp(p118 or 0, 0, 1);

        if u112 then
            u112:Cancel();
            u112 = nil;
        end;

        if not p119 and Frame:IsDescendantOf(game) then
            u112 = TweenService:Create(NumberValue, TweenInfo_new_ret2, {
                Value = math_clamp_ret
            });
            u112:Play();

            return;
        end;

        NumberValue.Value = math_clamp_ret;
        local v120 = math.clamp(math_clamp_ret, 0, 1) * 360;
        u106.Rotation = math.clamp(v120, 0, 180);
        u108.Rotation = math.clamp(v120 - 180, 0, 180);
        u105.Visible = v120 > 0;
        u107.Visible = v120 > 180;
    end;

    return v111;
end;

local u121 = nil;

local function showOff(p122, p123) -- Line: 1131
    -- upvalues: u121 (ref)
    if not p123 or p123 < 1 then
        return;
    end;

    local os_clock_ret = os.clock();

    if u121 and os_clock_ret - u121 < 3 then
        return;
    end;

    u121 = os_clock_ret;
    require(game.ReplicatedStorage.Events).ClientCall("BadgeEvent", "ShowOff", p122);
end;

local function setBonusBoxLit(p124, p125) -- Line: 1152
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), math_max_ret (copy), Color3_new_ret (copy)
    if not p125 then
        p124.BackgroundColor3 = Color3_new_ret;
        p124.BackgroundTransparency = 0.8;
        p124.BorderSizePixel = 0;
        p124.TextTransparency = 0.4;

        return;
    end;

    p124.BackgroundColor3 = Color3_fromRGB_ret3;
    p124.BackgroundTransparency = 0;
    p124.BorderColor3 = Color3_fromRGB_ret4;
    p124.BorderSizePixel = math_max_ret;
    p124.TextTransparency = 0;
end;

local function makeCard(p126, p127) -- Line: 1172
    -- upvalues: math_floor_ret4 (copy), TileScale (copy), Color3_fromRGB_ret6 (copy), math_floor_ret5 (copy), addSharpCorner (copy), math_floor_ret7 (copy), math_max_ret2 (copy), makeBadgeImage (copy), math_floor_ret9 (copy), Highway (copy), math_max_ret3 (copy), Color3_fromRGB_ret (copy), SourceSansBold (copy), math_max_ret5 (copy), math_max_ret (copy), math_max_ret6 (copy), math_max_ret8 (copy), Color3_new_ret (copy), Color3_fromRGB_ret7 (copy), math_floor_ret29 (copy), Color3_fromRGB_ret3 (copy), math_max_ret10 (copy), math_floor_ret35 (copy), math_floor_ret34 (copy), math_floor_ret33 (copy), math_max_ret12 (copy), Color3_fromRGB_ret8 (copy), showOff (copy), Badges (copy), MouseoverBox (copy), math_floor_ret30 (copy), u5 (copy), fitText (copy), math_max_ret11 (copy), math_floor_ret6 (copy), TextService (copy), math_floor_ret15 (copy), math_floor_ret16 (copy), math_max_ret4 (copy), math_floor_ret10 (copy), math_floor_ret11 (copy), math_floor_ret14 (copy), math_floor_ret18 (copy), math_floor_ret19 (copy), math_max_ret7 (copy), math_floor_ret24 (copy), math_floor_ret23 (copy), math_floor_ret22 (copy), math_max_ret9 (copy), math_floor_ret27 (copy), math_floor_ret28 (copy), u4 (copy), Color3_fromRGB_ret2 (copy), Translate (copy), TierNames (copy), Color3_fromRGB_ret4 (copy), BarColorChange (copy), progressText (copy)
    local Set = p126.Set;
    local u128 = {
        Obj = nil,
        Width = 0,
        LastTier = nil,
        LastAmount = nil,
        LastCollectible = nil,
        HoverText = nil,
        Entry = p126,
        Height = math_floor_ret4
    };
    local TextButton = Instance.new("TextButton");
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.Selectable = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Name = Set.Name .. " Card";
    TextButton.Size = UDim2.new(0, math.floor(298 * TileScale + 0.5), 0, math_floor_ret4);
    u128.Obj = TextButton;
    local Frame = Instance.new("Frame");
    Frame.Name = "Fill";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = TextButton;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame.Size = UDim2.new(1, 0, 1, 0);
    local u129 = nil;
    local u130 = nil;
    local u131 = nil;
    local u132 = nil;
    local u133 = nil;

    if p127 then
        local UDim_new_ret = UDim.new(0, math_floor_ret5);
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim_new_ret;
        UICorner.Parent = Frame;
    else
        addSharpCorner(Frame, math_floor_ret5);
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Well";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = TextButton;
        u129 = Frame2;
        u129.BackgroundTransparency = 0;
        u129.Size = UDim2.new(0, math_floor_ret7, 1, 0);
        u130 = addSharpCorner(u129, math_floor_ret5);
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "WellFlat";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = TextButton;
        u131 = Frame3;
        u131.BackgroundTransparency = 0;
        u131.Position = UDim2.new(0, math_floor_ret7 - math_floor_ret5, 0, 0);
        u131.Size = UDim2.new(0, math_floor_ret5, 1, 0);
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "WellDivider";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Parent = TextButton;
        u132 = Frame4;
        u132.BackgroundTransparency = 0;
        u132.Position = UDim2.new(0, math_floor_ret7, 0, 0);
        u132.Size = UDim2.new(0, math_max_ret2, 1, 0);
        u133 = makeBadgeImage(math_floor_ret9);
        u133.Obj.Position = UDim2.new(0, math.floor(math_floor_ret7 / 2), 0.5, 0);
        u133.Obj.Parent = TextButton;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "SetName";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret3;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = TextButton;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Rank";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.BorderSizePixel = 0;
    TextLabel2.Font = SourceSansBold;
    TextLabel2.TextSize = math_max_ret5;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.Text = "";
    TextLabel2.AutoLocalize = false;
    TextLabel2.Parent = TextButton;
    TextLabel2.BackgroundTransparency = 0;
    TextLabel2.BorderSizePixel = math_max_ret;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "BonusName";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.BorderSizePixel = 0;
    TextLabel3.Font = SourceSansBold;
    TextLabel3.TextSize = math_max_ret6;
    TextLabel3.TextColor3 = Color3_fromRGB_ret;
    TextLabel3.Text = "";
    TextLabel3.AutoLocalize = false;
    TextLabel3.Parent = TextButton;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextTransparency = 0.1;
    local u134 = {};

    for i = 1, Set.Count do
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Bonus" .. i;
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.BorderSizePixel = 0;
        TextLabel4.Font = SourceSansBold;
        TextLabel4.TextSize = math_max_ret8;
        TextLabel4.TextColor3 = Color3_fromRGB_ret;
        TextLabel4.Text = "";
        TextLabel4.AutoLocalize = false;
        TextLabel4.Parent = TextButton;
        TextLabel4.AnchorPoint = Vector2.new(0.5, 0.5);
        TextLabel4.BackgroundColor3 = Color3_new_ret;
        TextLabel4.BackgroundTransparency = 0.8;
        TextLabel4.BorderSizePixel = 0;
        TextLabel4.TextTransparency = 0.4;
        u134[i] = TextLabel4;
        local _ = i;
    end;

    local UDim2_new_ret = UDim2.new(0, 0, 0, 0);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "ProgressBar";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = TextButton;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret7;
    local UDim_new_ret = UDim.new(0, math_floor_ret29);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret;
    UICorner.Parent = Frame2;
    local TextButton2 = Instance.new("TextButton");
    TextButton2.Name = "FillBar";
    TextButton2.Text = "";
    TextButton2.AutoButtonColor = false;
    TextButton2.BackgroundColor3 = Color3_fromRGB_ret3;
    TextButton2.BorderSizePixel = 0;
    TextButton2.Size = UDim2.new(0, 0, 1, 0);
    TextButton2.Parent = Frame2;
    local UDim_new_ret2 = UDim.new(0, math_floor_ret29);
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim_new_ret2;
    UICorner2.Parent = TextButton2;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Progress";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.BorderSizePixel = 0;
    TextLabel4.Font = Highway;
    TextLabel4.TextSize = math_max_ret10;
    TextLabel4.TextColor3 = Color3_fromRGB_ret;
    TextLabel4.Text = "";
    TextLabel4.AutoLocalize = false;
    TextLabel4.Parent = Frame2;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "TicketIcon";
    ImageLabel.Image = "rbxassetid://1674686518";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.AnchorPoint = Vector2.new(1, 0.5);
    ImageLabel.Position = UDim2.new(1, -math_floor_ret35, 0.5, 0);
    ImageLabel.Size = UDim2.new(0, math_floor_ret34, 0, math_floor_ret33);
    ImageLabel.Parent = Frame2;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "Count";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.BorderSizePixel = 0;
    TextLabel5.Font = SourceSansBold;
    TextLabel5.TextSize = math_max_ret12;
    TextLabel5.TextColor3 = Color3_fromRGB_ret;
    TextLabel5.Text = "";
    TextLabel5.AutoLocalize = false;
    TextLabel5.Parent = ImageLabel;
    TextLabel5.AnchorPoint = Vector2.new(0.5, 0.5);
    TextLabel5.Position = UDim2.new(0.894, 0, 0.792, 0);
    TextLabel5.Size = UDim2.new(0.981, 0, 0.417, 0);
    TextLabel5.TextColor3 = Color3_fromRGB_ret8;
    TextLabel5.TextStrokeTransparency = 0;
    local u135 = false;
    TextButton2.MouseButton1Click:Connect(function() -- Line: 1319
        -- upvalues: u128 (copy), showOff (ref), Set (copy), u135 (ref), Badges (ref)
        if not u128.LastCollectible then
            showOff(Set.Name, u128.LastTier);

            return;
        end;

        if u135 then
            return;
        end;

        u135 = true;
        Badges.ClientCollect(Set.Name);
        task.wait(0.2);
        u135 = false;
    end);

    if TextButton:IsA("GuiButton") then
        TextButton.MouseButton1Click:Connect(function() -- Line: 1333
            -- upvalues: showOff (ref), Set (copy), u128 (copy)
            showOff(Set.Name, u128.LastTier);
        end);
    end;

    if not p127 then
        MouseoverBox.Register(TextButton, function() -- Line: 1343
            -- upvalues: u128 (copy)
            return u128.HoverText;
        end);
    end;

    local u136 = "";
    local u137 = "";
    local u138 = "";
    local u139 = "";
    local u140 = false;

    local function fitProgressText() -- Line: 1356
        -- upvalues: Frame2 (copy), math_floor_ret30 (ref), u140 (ref), u5 (ref), TileScale (ref), TextLabel4 (copy), fitText (ref), u139 (ref), math_max_ret10 (ref), math_max_ret11 (ref)
        local v141 = Frame2.Size.X.Offset - 2 * math_floor_ret30;

        if u140 then
            v141 = v141 - u5;
        end;

        local math_floor_ret51 = math.floor(20 * TileScale + 0.5);
        local math_max_ret18 = math.max(math_floor_ret51, v141);
        TextLabel4.Position = UDim2.new(0, math_floor_ret30, 0, 0);
        TextLabel4.Size = UDim2.new(0, math_max_ret18, 1, 0);
        fitText(TextLabel4, u139, math_max_ret10, math_max_ret11, math_max_ret18);
    end;

    local function layout() -- Line: 1372
        -- upvalues: math_floor_ret6 (ref), u129 (ref), math_floor_ret7 (ref), math_max_ret2 (ref), TileScale (ref), u128 (copy), u137 (ref), math_max_ret5 (ref), SourceSansBold (ref), TextService (ref), math_floor_ret15 (ref), math_floor_ret16 (ref), math_max_ret (ref), fitText (ref), TextLabel (copy), u136 (ref), math_max_ret3 (ref), math_max_ret4 (ref), Highway (ref), math_floor_ret10 (ref), math_floor_ret11 (ref), TextLabel2 (copy), math_floor_ret14 (ref), TextLabel3 (copy), math_floor_ret18 (ref), math_floor_ret19 (ref), u138 (ref), math_max_ret6 (ref), math_max_ret7 (ref), u134 (copy), math_floor_ret24 (ref), UDim2_new_ret (ref), math_floor_ret23 (ref), math_floor_ret22 (ref), Set (copy), math_max_ret8 (ref), math_max_ret9 (ref), Frame2 (copy), math_floor_ret27 (ref), math_floor_ret28 (ref), fitProgressText (copy)
        local v142 = math_floor_ret6;

        if u129 then
            v142 = math_floor_ret7 + math_max_ret2 + math_floor_ret6;
        end;

        local math_floor_ret51 = math.floor(60 * TileScale + 0.5);
        local math_max_ret18 = math.max(math_floor_ret51, u128.Width - v142 - math_floor_ret6);
        local X = TextService:GetTextSize(u137, math_max_ret5, SourceSansBold, Vector2.new(100000, 100000)).X;
        local v143 = math.ceil(X) + 2 * math_floor_ret15;
        local math_floor_ret52 = math.floor(20 * TileScale + 0.5);
        local math_max_ret19 = math.max(math_floor_ret52, math_max_ret18 - math_floor_ret16 - v143 - math_max_ret * 2);
        local X2 = TextService:GetTextSize(u136, fitText(TextLabel, u136, math_max_ret3, math_max_ret4, math_max_ret19), Highway, Vector2.new(100000, 100000)).X;
        local v144 = math.ceil(X2) + 1;
        local math_min_ret = math.min(math_max_ret19, v144);
        TextLabel.Position = UDim2.new(0, v142, 0, math_floor_ret10);
        TextLabel.Size = UDim2.new(0, math_min_ret, 0, math_floor_ret11);
        TextLabel2.Text = u137;
        TextLabel2.Position = UDim2.new(0, v142 + math_min_ret + math_floor_ret16 + math_max_ret, 0, math_floor_ret10 + math.floor((math_floor_ret11 - math_floor_ret14) / 2));
        TextLabel2.Size = UDim2.new(0, v143, 0, math_floor_ret14);
        TextLabel3.Position = UDim2.new(0, v142, 0, math_floor_ret18);
        TextLabel3.Size = UDim2.new(0, math_max_ret18, 0, math_floor_ret19);
        fitText(TextLabel3, u138, math_max_ret6, math_max_ret7, math_max_ret18);
        local v145 = #u134;
        local math_floor_ret53 = math.floor((math_max_ret18 - (v145 - 1) * math_floor_ret24) / v145);
        UDim2_new_ret = UDim2.new(0, math_floor_ret53 - math_max_ret * 2, 0, math_floor_ret23 - math_max_ret * 2);

        for i, v in ipairs(u134) do
            v.Position = UDim2.new(0, v142 + (i - 1) * (math_floor_ret53 + math_floor_ret24) + math.floor(math_floor_ret53 / 2), 0, math_floor_ret22 + math.floor(math_floor_ret23 / 2));
            v.Size = UDim2_new_ret;
            fitText(v, Set.BonusLabels[i] or "", math_max_ret8, math_max_ret9, math_floor_ret53 - math_max_ret * 2 - math.floor(2 * TileScale + 0.5));
        end;

        Frame2.Position = UDim2.new(0, v142, 0, math_floor_ret27);
        Frame2.Size = UDim2.new(0, math_max_ret18, 0, math_floor_ret28);
        fitProgressText();
    end;

    function u128.Layout(p146) -- Line: 1425
        -- upvalues: u128 (copy), TextButton (ref), math_floor_ret4 (ref), layout (copy)
        u128.Width = p146;
        TextButton.Size = UDim2.new(0, p146, 0, math_floor_ret4);
        layout();
    end;

    function u128.Update(p147, p148) -- Line: 1432
        -- upvalues: u128 (copy), u4 (ref), Color3_fromRGB_ret2 (ref), u129 (ref), u130 (ref), u131 (ref), u132 (ref), Color3_new_ret (ref), u133 (ref), Set (copy), u136 (ref), Translate (ref), u137 (ref), TierNames (ref), TextLabel2 (copy), u138 (ref), u134 (copy), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret4 (ref), math_max_ret (ref), u140 (ref), ImageLabel (copy), TextLabel5 (copy), Badges (ref), layout (copy), UDim2_new_ret (ref), TextButton2 (copy), BarColorChange (ref), progressText (ref), u139 (ref), fitProgressText (copy)
        local v149 = p147.LastTier or 0;
        local NextTier = p147.NextTier;

        if v149 ~= u128.LastTier then
            local v150 = u128.LastTier == nil;
            u128.LastTier = v149;
            local v151;

            if v149 and v149 > 0 then
                v151 = u4[v149] or u4[#u4];
            else
                v151 = Color3_fromRGB_ret2;
            end;

            if u129 then
                u129.BackgroundColor3 = v151;
                u130.BackgroundColor3 = v151;
                u131.BackgroundColor3 = v151;
                u132.BackgroundColor3 = v151:lerp(Color3_new_ret, 0.2);
                u133.Set(Set.Name, math.max(v149, 1), v149 > 0);
            end;

            u136 = Translate(Set.Name);
            u137 = Translate(TierNames[v149 + 1] or "");
            TextLabel2.BackgroundColor3 = v151;
            TextLabel2.BorderColor3 = v151:lerp(Color3_new_ret, 0.2);
            u138 = Translate("Badge Bonus") .. ": " .. Translate(Set.BonusName);

            for i, v in ipairs(u134) do
                if i == v149 then
                    v.BackgroundColor3 = Color3_fromRGB_ret3;
                    v.BackgroundTransparency = 0;
                    v.BorderColor3 = Color3_fromRGB_ret4;
                    v.BorderSizePixel = math_max_ret;
                    v.TextTransparency = 0;
                else
                    v.BackgroundColor3 = Color3_new_ret;
                    v.BackgroundTransparency = 0.8;
                    v.BorderSizePixel = 0;
                    v.TextTransparency = 0.4;
                end;
            end;

            u140 = NextTier ~= nil;
            ImageLabel.Visible = u140;

            if NextTier then
                TextLabel5.Text = "x" .. tostring(Badges.TierTickets[NextTier] or 0);
            end;

            layout();

            if not v150 then
                if u133 then
                    u133.Pop();
                end;

                local v152 = u134[v149];

                if v152 and v152:IsDescendantOf(game) then
                    v152.Size = UDim2.new(0, UDim2_new_ret.X.Offset * 0.5, 0, UDim2_new_ret.Y.Offset * 0.5);
                    v152:TweenSize(UDim2_new_ret, "Out", "Elastic", 0.5, true);
                end;
            end;

            u128.LastAmount = nil;
            u128.LastCollectible = nil;
        end;

        local Set2 = p147.Set;
        local TierName = p147.TierName;

        if p147.LastTier then
            TierName = TierName .. "\n" .. Set2.BonusLabels[p147.LastTier] .. " " .. Set2.BonusName;
        end;

        u128.HoverText = TierName .. "\n" .. p147.TierDesc;
        local CurrentAmount = p147.CurrentAmount;
        local v153 = p147.Collectible == true;

        if not (p148 or (CurrentAmount ~= u128.LastAmount or v153 ~= u128.LastCollectible)) then
            return;
        end;

        u128.LastAmount = CurrentAmount;
        u128.LastCollectible = v153;
        local UDim2_new_ret2 = UDim2.new(math.clamp(p147.PercentProgress or 0, 0, 1), 0, 1, 0);

        if p148 or not TextButton2:IsDescendantOf(game) then
            TextButton2.Size = UDim2_new_ret2;
        else
            TextButton2:TweenSize(UDim2_new_ret2, "Out", "Quad", 0.4, true);
        end;

        TextButton2.AutoButtonColor = v153;
        local v154 = TextButton2;
        local v155 = v154:FindFirstChild(BarColorChange.Name);

        if v153 then
            if not v155 then
                v154.BackgroundColor3 = Color3_fromRGB_ret3;
                BarColorChange:Clone().Parent = v154;
            end;
        elseif v155 then
            v155:Destroy();
            v154.BackgroundColor3 = Color3_fromRGB_ret3;
        end;

        local v156;

        if v153 then
            v156 = Translate("Collect");
        else
            v156 = Translate((progressText(p147)));
        end;

        if v156 ~= u139 then
            u139 = v156;
            fitProgressText();
        end;
    end;

    return u128;
end;

local function makeTile(p157, p158) -- Line: 1543
    -- upvalues: makeRing (copy), math_max_ret13 (copy), Color3_fromRGB_ret (copy), makeBadgeImage (copy), Texture (copy), math_floor_ret40 (copy), MouseoverBox (copy)
    local Set = p157.Set;
    local u159 = {
        Obj = nil,
        LastTier = nil,
        LastAmount = nil,
        LastCollectible = nil,
        AlertShown = false,
        HoverText = nil,
        Entry = p157
    };
    local TextButton = Instance.new("TextButton");
    TextButton.Name = Set.Name .. " Tile";
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Size = UDim2.new(0, p158, 0, p158);
    u159.Obj = TextButton;
    local v160 = p158 - p158 % 2;
    local u161 = makeRing(v160);
    u161.Obj.Position = UDim2.new(0, v160 / 2, 0, v160 / 2);
    u161.Obj.Parent = TextButton;
    local v162 = v160 - math_max_ret13 * 2;
    local Frame = Instance.new("Frame");
    Frame.Name = "BadgeBack";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = TextButton;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.new(0, v160 / 2, 0, v160 / 2);
    Frame.Size = UDim2.new(0, v162, 0, v162);
    local UDim_new_ret = UDim.new(0.5, 0);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret;
    UICorner.Parent = Frame;
    local u163 = makeBadgeImage(v162);
    u163.Obj.Position = UDim2.new(0, v160 / 2, 0, v160 / 2);
    u163.Obj.Parent = TextButton;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Alert";
    ImageLabel.Image = Texture;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.new(1, -math.floor(math_floor_ret40 * 0.4), 0, (math.floor(math_floor_ret40 * 0.4)));
    ImageLabel.Size = UDim2.new(0, 0, 0, 0);
    ImageLabel.Parent = TextButton;
    MouseoverBox.Register(TextButton, function() -- Line: 1606
        -- upvalues: u159 (copy)
        return u159.HoverText;
    end);

    function u159.Update(p164, p165) -- Line: 1610
        -- upvalues: u159 (copy), u163 (copy), Set (copy), u161 (copy), math_floor_ret40 (ref), ImageLabel (copy)
        local v166 = p164.LastTier or 0;

        if v166 ~= u159.LastTier then
            local v167 = u159.LastTier == nil;
            u159.LastTier = v166;
            u163.Set(Set.Name, math.max(v166, 1), v166 > 0);

            if not v167 then
                u163.Pop();
            end;

            u159.LastAmount = nil;
            u159.LastCollectible = nil;
        end;

        local Set2 = p164.Set;
        local TierName = p164.TierName;

        if p164.LastTier then
            TierName = TierName .. "\n" .. Set2.BonusLabels[p164.LastTier] .. " " .. Set2.BonusName;
        end;

        u159.HoverText = TierName .. "\n" .. p164.TierDesc;
        local CurrentAmount = p164.CurrentAmount;
        local v168 = p164.Collectible == true;

        if not (p165 or (CurrentAmount ~= u159.LastAmount or v168 ~= u159.LastCollectible)) then
            return;
        end;

        u159.LastAmount = CurrentAmount;
        u159.LastCollectible = v168;
        u161.Set(p164.PercentProgress, p165);
        u161.SetPulsing(v168);

        if v168 ~= u159.AlertShown then
            u159.AlertShown = v168;
            local v169 = v168 and UDim2.new(0, math_floor_ret40, 0, math_floor_ret40) or UDim2.new(0, 0, 0, 0);

            if p165 or not ImageLabel:IsDescendantOf(game) then
                ImageLabel.Size = v169;

                return;
            end;

            if v168 then
                ImageLabel:TweenSize(v169, "Out", "Elastic", 0.5, true);

                return;
            end;

            ImageLabel:TweenSize(v169, "Out", "Quad", 0.25, true);
        end;
    end;

    return u159;
end;

local function makeMenuTitle(p170, p171, p172) -- Line: 1667
    -- upvalues: Highway (copy), math_max_ret16 (copy), Color3_fromRGB_ret (copy), math_floor_ret47 (copy), math_max_ret17 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "MenuTitle";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret16;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = nil;
    TextLabel.Size = UDim2.new(0, p172, 0, math_floor_ret47);
    TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
    TextLabel.TextTransparency = 0.4;
    TextLabel.TextStrokeColor3 = Color3_fromRGB_ret;
    TextLabel.TextStrokeTransparency = 0.4;
    TextLabel.Text = p170;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Words";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.BorderSizePixel = 0;
    TextLabel2.Font = Highway;
    TextLabel2.TextSize = math_max_ret16;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.Text = "";
    TextLabel2.AutoLocalize = false;
    TextLabel2.Parent = TextLabel;
    TextLabel2.Position = UDim2.new(0, -math_max_ret17, 0, -math_max_ret17);
    TextLabel2.Size = UDim2.new(1, 0, 1, 0);
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Bottom;
    TextLabel2.TextColor3 = p171;
    TextLabel2.TextStrokeColor3 = Color3_fromRGB_ret;
    TextLabel2.TextStrokeTransparency = 0;
    TextLabel2.Text = p170;

    return TextLabel;
end;

local function makeSectionHeader(p173, p174) -- Line: 1697
    -- upvalues: Color3_new_ret2 (copy), Highway (copy), math_max_ret14 (copy), Color3_fromRGB_ret (copy), math_floor_ret43 (copy), Translate (copy), math_max_ret15 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Section";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.BackgroundColor3 = Color3_new_ret2;
    Frame.BackgroundTransparency = 0.25;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret14;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = Frame;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.Position = UDim2.new(0, math_floor_ret43, 0, 0);
    TextLabel.Size = UDim2.new(1, -2 * math_floor_ret43, 1, 0);
    TextLabel.Text = Translate(p173);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Count";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.BorderSizePixel = 0;
    TextLabel2.Font = Highway;
    TextLabel2.TextSize = math_max_ret15;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.Text = "";
    TextLabel2.AutoLocalize = false;
    TextLabel2.Parent = Frame;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel2.Position = UDim2.new(0, math_floor_ret43, 0, 0);
    TextLabel2.Size = UDim2.new(1, -2 * math_floor_ret43 - p174, 1, 0);

    return {
        Obj = Frame,
        Count = TextLabel2
    };
end;

local u175 = false;
local u176 = 1;
local u177 = nil;
local u178 = nil;
local u179 = nil;

local function isGridView() -- Line: 1740
    -- upvalues: u179 (ref)
    if u179 == nil then
        return require(game.ReplicatedStorage.ClientStatTools).GetSetting("BadgeMenuGridView", true) == true;
    end;

    return u179;
end;

local function createInstance(u180, p181) -- Line: 1749
    -- upvalues: u176 (ref), Badges (copy), u179 (ref), TweenService (copy), TweenInfo_new_ret (copy), math_floor_ret37 (copy), math_floor_ret38 (copy), TileScale (copy), math_floor_ret41 (copy), math_floor_ret42 (copy), math_floor_ret46 (copy), math_floor_ret2 (copy), math_floor_ret3 (copy), math_floor_ret50 (copy), makeCard (copy), u49 (ref), u50 (ref), u51 (ref), Color3_fromRGB_ret6 (copy), math_floor_ret5 (copy), makeSectionHeader (copy), makeTile (copy), ClientStatCache (copy), Translate (copy), u175 (ref), u177 (ref), u178 (ref)
    u176 = u176 + 1;
    local u182 = u176;
    local u183 = p181 or u180.Frame:FindFirstChild("Content");
    local Frame = Instance.new("Frame");
    Frame.Name = "BadgeList";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    local u184 = 0;

    local function measureWidth() -- Line: 1766
        -- upvalues: u184 (ref), u183 (ref), u180 (copy)
        u184 = u183.AbsoluteSize.X;

        if u184 <= 0 then
            u184 = u180.RowSize.X.Offset;
        end;

        local math_floor_ret51 = math.floor(u184 - u183.ScrollBarThickness - 2 + 0.5);
        local X = u183.AbsoluteWindowSize.X;

        if X > 0 then
            if X >= math_floor_ret51 then
                X = math_floor_ret51;
            end;
        else
            X = math_floor_ret51;
        end;

        return X;
    end;

    u184 = u183.AbsoluteSize.X;

    if u184 <= 0 then
        u184 = u180.RowSize.X.Offset;
    end;

    local math_floor_ret51 = math.floor(u184 - u183.ScrollBarThickness - 2 + 0.5);
    local X = u183.AbsoluteWindowSize.X;

    if X <= 0 or X >= math_floor_ret51 then
        X = math_floor_ret51;
    end;

    Frame.Size = UDim2.new(0, X, 0, u180.RowSize.Y.Offset);
    local u185 = {};

    for _, v in ipairs(Badges.GetOrderedSets()) do
        local v186 = {
            State = nil,
            Card = nil,
            Tile = nil,
            Set = v,
            Name = v.Name
        };
        local v187;

        if v.Task == nil then
            v187 = false;
        else
            v187 = v.Task.Zone ~= nil;
        end;

        v186.IsField = v187;
        table.insert(u185, v186);
    end;

    local u188;

    if u179 == nil then
        u188 = require(game.ReplicatedStorage.ClientStatTools).GetSetting("BadgeMenuGridView", true) == true;
    else
        u188 = u179;
    end;

    local u189 = {};
    local u190 = nil;
    local u191 = nil;
    local u192 = {};
    local u193 = {};

    local function place(p194, p195, p196, p197) -- Line: 1817
        -- upvalues: u192 (ref), u193 (ref), u180 (copy), TweenService (ref), TweenInfo_new_ret (ref)
        local UDim2_new_ret = UDim2.new(0, p195, 0, p196);
        local v198 = u192[p194] ~= nil;

        if u192[p194] == UDim2_new_ret and not p197 then
            return;
        end;

        u192[p194] = UDim2_new_ret;

        if u193[p194] then
            u193[p194]:Cancel();
            u193[p194] = nil;
        end;

        if p197 or not (v198 and (u180.IsOpen and p194:IsDescendantOf(game))) then
            p194.Position = UDim2_new_ret;

            return;
        end;

        local v199 = TweenService:Create(p194, TweenInfo_new_ret, {
            Position = UDim2_new_ret
        });
        u193[p194] = v199;
        v199:Play();
    end;

    local function forget(p200) -- Line: 1843
        -- upvalues: u193 (ref), u192 (ref)
        if u193[p200] then
            u193[p200]:Cancel();
            u193[p200] = nil;
        end;

        u192[p200] = nil;
    end;

    local function gridMetrics() -- Line: 1851
        -- upvalues: X (ref), math_floor_ret37 (ref), math_floor_ret38 (ref), TileScale (ref)
        local math_floor_ret52 = math.floor((X - math_floor_ret37 * 2 - math_floor_ret38 * 3) / 4);
        local math_floor_ret53 = math.floor(24 * TileScale + 0.5);

        return math.max(math_floor_ret52, math_floor_ret53);
    end;

    local function openCardWidth() -- Line: 1858
        -- upvalues: X (ref), math_floor_ret37 (ref), math_floor_ret38 (ref), TileScale (ref), math_floor_ret41 (ref)
        local math_floor_ret52 = math.floor((X - math_floor_ret37 * 2 - math_floor_ret38 * 3) / 4);
        local math_floor_ret53 = math.floor(24 * TileScale + 0.5);

        return 4 * math.max(math_floor_ret52, math_floor_ret53) + 3 * math_floor_ret38 + 2 * math_floor_ret41;
    end;

    local function listTop() -- Line: 1866
        -- upvalues: u180 (copy)
        local RowPadY = u180.RowPadY;

        if u180.TitleRow and u180.TitleRow.Parent then
            RowPadY = RowPadY + u180.TitleRow.Size.Y.Offset + u180.RowPadY;
        end;

        if u180.OptionsRow and u180.OptionsRow.Parent then
            RowPadY = RowPadY + u180.OptionsRow.Size.Y.Offset + u180.RowPadY;
        end;

        return RowPadY;
    end;

    local function arrange(p201) -- Line: 1879
        -- upvalues: u188 (ref), X (ref), math_floor_ret37 (ref), math_floor_ret38 (ref), TileScale (ref), u189 (ref), place (copy), math_floor_ret42 (ref), u190 (ref), u191 (ref), math_floor_ret41 (ref), math_floor_ret46 (ref), u185 (copy), math_floor_ret2 (ref), math_floor_ret3 (ref), u180 (copy), math_floor_ret50 (ref), u183 (ref)
        local v202 = 0;

        if u188 then
            local math_floor_ret52 = math.floor((X - math_floor_ret37 * 2 - math_floor_ret38 * 3) / 4);
            local math_floor_ret53 = math.floor(24 * TileScale + 0.5);
            local v203 = math.max(math_floor_ret52, math_floor_ret53) + math_floor_ret38;

            for _, v in ipairs(u189) do
                place(v.Header.Obj, 0, v202, p201);
                local v204 = v202 + math_floor_ret42 + math_floor_ret38;
                local v205 = v;

                for i = 0, math.ceil(#v.Entries / 4) - 1 do
                    local v206 = i;
                    local v207 = false;

                    for i2 = 0, 3 do
                        local v208 = v205.Entries[v206 * 4 + i2 + 1];
                        local v209;

                        if v208 and v208.Tile then
                            local v210 = math_floor_ret37 + i2 * v203;
                            place(v208.Tile.Obj, v210, v204, p201);

                            if v208 == u190 and v208.Card then
                                place(u191, v210 - math_floor_ret41, v204 - math_floor_ret41, p201);
                                v209 = i2;
                                v207 = true;
                            else
                                v209 = i2;
                            end;
                        else
                            v209 = i2;
                        end;
                    end;

                    v204 = v204 + v203;

                    if v207 then
                        place(u190.Card.Obj, math_floor_ret37 - math_floor_ret41, v204, p201);
                        v204 = v204 + u190.Card.Height + math_floor_ret38;
                    end;
                end;

                v202 = v204 + math_floor_ret46;
            end;
        else
            for _, v in ipairs(u185) do
                if v.Card then
                    place(v.Card.Obj, math_floor_ret2, v202, p201);
                    v202 = v202 + v.Card.Height + math_floor_ret3;
                end;
            end;
        end;

        local RowPadY = u180.RowPadY;

        if u180.TitleRow and u180.TitleRow.Parent then
            RowPadY = RowPadY + u180.TitleRow.Size.Y.Offset + u180.RowPadY;
        end;

        if u180.OptionsRow and u180.OptionsRow.Parent then
            RowPadY = RowPadY + u180.OptionsRow.Size.Y.Offset + u180.RowPadY;
        end;

        local math_max_ret18 = math.max(RowPadY + v202 + math_floor_ret50, u183.AbsoluteSize.Y + 1);
        u180.ForceContentCanvasSize(UDim2.new(1, 0, 0, math_max_ret18));
    end;

    local function setExpanded(p211) -- Line: 1958
        -- upvalues: u190 (ref), u193 (ref), u192 (ref), makeCard (ref), X (ref), math_floor_ret37 (ref), math_floor_ret38 (ref), TileScale (ref), math_floor_ret41 (ref), Frame (copy), u191 (ref), arrange (copy), u180 (copy), u183 (ref)
        if u190 and u190.Card then
            local Obj = u190.Card.Obj;

            if u193[Obj] then
                u193[Obj]:Cancel();
                u193[Obj] = nil;
            end;

            u192[Obj] = nil;
            u190.Card.Obj:Destroy();
            u190.Card = nil;
        end;

        u190 = p211;

        if p211 then
            local v212 = makeCard(p211, true);
            local Layout = v212.Layout;
            local math_floor_ret52 = math.floor((X - math_floor_ret37 * 2 - math_floor_ret38 * 3) / 4);
            local math_floor_ret53 = math.floor(24 * TileScale + 0.5);
            Layout(4 * math.max(math_floor_ret52, math_floor_ret53) + 3 * math_floor_ret38 + 2 * math_floor_ret41);

            if p211.State then
                v212.Update(p211.State, true);
            end;

            v212.Obj.Parent = Frame;
            p211.Card = v212;
        end;

        if u191 then
            u191.Visible = p211 ~= nil;
            local v213 = u191;

            if u193[v213] then
                u193[v213]:Cancel();
                u193[v213] = nil;
            end;

            u192[v213] = nil;
        end;

        arrange(false);

        if p211 and (p211.Card and u192[p211.Card.Obj]) then
            local RowPadY = u180.RowPadY;

            if u180.TitleRow and u180.TitleRow.Parent then
                RowPadY = RowPadY + u180.TitleRow.Size.Y.Offset + u180.RowPadY;
            end;

            if u180.OptionsRow and u180.OptionsRow.Parent then
                RowPadY = RowPadY + u180.OptionsRow.Size.Y.Offset + u180.RowPadY;
            end;

            local v214 = RowPadY + u192[p211.Card.Obj].Y.Offset + p211.Card.Height + math_floor_ret38;
            local Y = u183.AbsoluteWindowSize.Y;

            if Y > 0 and u183.CanvasPosition.Y + Y < v214 then
                u183.CanvasPosition = Vector2.new(0, v214 - Y);
            end;
        end;
    end;

    local function clear() -- Line: 2009
        -- upvalues: u185 (copy), u189 (ref), u191 (ref), u193 (ref), u190 (ref), u192 (ref)
        for _, v in ipairs(u185) do
            if v.Card then
                v.Card.Obj:Destroy();
                v.Card = nil;
            end;

            if v.Tile then
                v.Tile.Obj:Destroy();
                v.Tile = nil;
            end;
        end;

        for _, v in ipairs(u189) do
            v.Header.Obj:Destroy();
        end;

        if u191 then
            u191:Destroy();
            u191 = nil;
        end;

        for _, v in pairs(u193) do
            v:Cancel();
        end;

        u189 = {};
        u190 = nil;
        u192 = {};
        u193 = {};
    end;

    local function build() -- Line: 2042
        -- upvalues: clear (copy), u49 (ref), u50 (ref), u51 (ref), u188 (ref), u191 (ref), Frame (copy), Color3_fromRGB_ret6 (ref), math_floor_ret5 (ref), X (ref), math_floor_ret37 (ref), math_floor_ret38 (ref), TileScale (ref), math_floor_ret41 (ref), u185 (copy), makeSectionHeader (ref), u184 (ref), math_floor_ret42 (ref), u189 (ref), makeTile (ref), u190 (ref), u193 (ref), u192 (ref), arrange (copy), setExpanded (copy), makeCard (ref), math_floor_ret2 (ref)
        clear();
        local os_clock_ret = os.clock();
        u49 = os_clock_ret + 0.5;
        u50 = os_clock_ret + 0.5 + 0.8;
        u51 = true;

        if not u188 then
            for _, v in ipairs(u185) do
                local v215 = makeCard(v);
                v215.Layout(X - math_floor_ret2 * 2);
                v215.Obj.Parent = Frame;
                v.Card = v215;
            end;

            return;
        end;

        local Frame2 = Instance.new("Frame");
        Frame2.Name = "SelectedTab";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        u191 = Frame2;
        u191.Visible = false;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Top";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = u191;
        Frame3.BackgroundTransparency = 0;
        Frame3.BackgroundColor3 = Color3_fromRGB_ret6;
        Frame3.Size = UDim2.new(1, 0, 0, math_floor_ret5 * 3);
        local UDim_new_ret = UDim.new(0, math_floor_ret5);
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim_new_ret;
        UICorner.Parent = Frame3;
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Rest";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Parent = u191;
        Frame4.BackgroundTransparency = 0;
        Frame4.BackgroundColor3 = Color3_fromRGB_ret6;
        Frame4.Position = UDim2.new(0, 0, 0, math_floor_ret5);
        Frame4.Size = UDim2.new(1, 0, 1, -math_floor_ret5);
        local math_floor_ret52 = math.floor((X - math_floor_ret37 * 2 - math_floor_ret38 * 3) / 4);
        local math_floor_ret53 = math.floor(24 * TileScale + 0.5);
        local math_max_ret18 = math.max(math_floor_ret52, math_floor_ret53);
        u191.Size = UDim2.new(0, math_max_ret18 + 2 * math_floor_ret41, 0, math_floor_ret41 + math_max_ret18 + math_floor_ret38 + math_floor_ret5);
        local v216 = {
            Name = "Fields",
            Entries = {}
        };
        local v217 = {
            Name = "General",
            Entries = {}
        };

        for _, v in ipairs(u185) do
            table.insert(v.IsField and v216.Entries or v217.Entries, v);
        end;

        for _, v in ipairs({ v217, v216 }) do
            if #v.Entries > 0 then
                v.Header = makeSectionHeader(v.Name, u184 - X);
                v.Header.Obj.Size = UDim2.new(0, u184, 0, math_floor_ret42);
                v.Header.Obj.Parent = Frame;
                table.insert(u189, v);
            end;
        end;

        for _, v in ipairs(u185) do
            local v218 = makeTile(v, math_max_ret18);
            v218.Obj.Parent = Frame;
            v.Tile = v218;
            v218.Obj.MouseButton1Click:Connect(function() -- Line: 2097
                -- upvalues: u190 (ref), v (copy), u193 (ref), u192 (ref), u191 (ref), arrange (ref), setExpanded (ref)
                if u190 ~= v then
                    setExpanded(v);

                    return;
                end;

                if u190 and u190.Card then
                    local Obj = u190.Card.Obj;

                    if u193[Obj] then
                        u193[Obj]:Cancel();
                        u193[Obj] = nil;
                    end;

                    u192[Obj] = nil;
                    u190.Card.Obj:Destroy();
                    u190.Card = nil;
                end;

                u190 = nil;

                if u191 then
                    u191.Visible = false;
                    local v219 = u191;

                    if u193[v219] then
                        u193[v219]:Cancel();
                        u193[v219] = nil;
                    end;

                    u192[v219] = nil;
                end;

                arrange(false);
            end);
        end;
    end;

    local function refresh(p220) -- Line: 2124
        -- upvalues: ClientStatCache (ref), u185 (copy), Badges (ref), u189 (ref), u180 (copy), Translate (ref)
        local v221 = ClientStatCache:Get();

        if not v221 then
            return false;
        end;

        local v222 = 0;
        local v223 = 0;
        local v224 = {};
        local v225 = {};

        for _, v in ipairs(u185) do
            local SetData = Badges.GetSetData(v.Name, v221);

            if SetData then
                v.State = SetData;

                if v.Card then
                    v.Card.Update(SetData, p220);
                end;

                if v.Tile then
                    v.Tile.Update(SetData, p220);
                end;

                local v226 = SetData.LastTier or 0;
                local Count = v.Set.Count;
                v222 = v222 + v226;
                v223 = v223 + Count;
                v224[v.IsField] = (v224[v.IsField] or 0) + v226;
                v225[v.IsField] = (v225[v.IsField] or 0) + Count;
            end;
        end;

        for _, v in ipairs(u189) do
            local v227 = v.Name == "Fields";
            v.Header.Count.Text = (v224[v227] or 0) .. " / " .. (v225[v227] or 0);
        end;

        if u180.OptionsRow and u180.OptionsRow.Parent then
            u180.OptionsRow.Count.Text = v222 .. " / " .. v223 .. " " .. Translate("Badges");
        end;

        return true;
    end;

    local function setView(p228) -- Line: 2174
        -- upvalues: u188 (ref), build (copy), refresh (copy), arrange (copy), u183 (ref)
        u188 = p228 == true;
        build();
        refresh(true);
        arrange(true);
        u183.CanvasPosition = Vector2.new(0, 0);
    end;

    local u229 = u183:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function() -- Line: 2189
        -- upvalues: u184 (ref), u183 (ref), u180 (copy), X (ref), Frame (copy), build (copy), refresh (copy), arrange (copy)
        u184 = u183.AbsoluteSize.X;

        if u184 <= 0 then
            u184 = u180.RowSize.X.Offset;
        end;

        local math_floor_ret52 = math.floor(u184 - u183.ScrollBarThickness - 2 + 0.5);
        local X2 = u183.AbsoluteWindowSize.X;

        if X2 > 0 then
            if X2 >= math_floor_ret52 then
                X2 = math_floor_ret52;
            end;
        else
            X2 = math_floor_ret52;
        end;

        if X2 == X then
            return;
        end;

        X = X2;
        Frame.Size = UDim2.new(0, X, 0, u180.RowSize.Y.Offset);
        build();
        refresh(true);
        arrange(true);
    end);
    u175 = true;

    u177 = function(p230) -- Line: 2206, Name: privateInstanceUpdate
        -- upvalues: u175 (ref), u182 (copy), u176 (ref), u180 (copy), refresh (copy)
        if not u175 then
            return;
        end;

        u175 = false;

        if u182 ~= u176 or not u180.IsOpen then
            return;
        end;

        if not refresh(p230) then
            u175 = true;
        end;
    end;

    u178 = setView;
    Frame.Destroying:Connect(function() -- Line: 2223
        -- upvalues: u229 (copy), u178 (ref), setView (copy)
        u229:Disconnect();

        if u178 == setView then
            u178 = nil;
        end;
    end);
    build();

    if not refresh(true) then
        u175 = true;
    end;

    arrange(true);

    return Frame;
end;

function u1.SetGridView(p231) -- Line: 2246
    -- upvalues: u179 (ref), u45 (ref), u178 (ref)
    local u232 = p231 == true;
    local v233;

    if u179 == nil then
        v233 = require(game.ReplicatedStorage.ClientStatTools).GetSetting("BadgeMenuGridView", true) == true;
    else
        v233 = u179;
    end;

    if v233 ~= u232 then
        u179 = u232;
        local ClientStatTools = require(game.ReplicatedStorage.ClientStatTools);
        local success, result = pcall(function() -- Line: 2258
            -- upvalues: ClientStatTools (copy), u232 (ref)
            ClientStatTools.SetSetting("BadgeMenuGridView", u232);
        end);

        if not success then
            warn("BadgeMenu: the Grid View setting wasn\'t saved: " .. tostring(result));
        end;
    end;

    local v234 = u45;

    if not (v234 and v234.IsOpen) then
        return;
    end;

    if v234.OptionsRow and v234.OptionsRow.Parent then
        v234.OptionsRow.GridViewButton.CheckBox.CheckMark.Visible = u232;
    end;

    if u178 then
        u178(u232);
    end;
end;

function u1.Create() -- Line: 2282
    -- upvalues: Menus (copy), Value (copy), makeMenuTitle (copy), Translate (copy), Color3_fromRGB_ret6 (copy), ScreenInfo (copy), math_floor_ret2 (copy), u179 (ref), u1 (copy), createInstance (copy), ClientStatCache (copy), u45 (ref)
    local u235 = Menus.Make("Badges", Value);
    u235.HasTab = true;
    u235.DisplayName = "Badge Menu";
    u235.Decal = script:WaitForChild("Icon").Texture;
    u235.BackgroundTransparency = 0.2;
    u235.PreserveScrollPosition = true;
    u235.ForceVerticalScrollBarVisible = true;
    u235.TitleRow = nil;
    u235.OptionsRow = nil;
    u235.AddRow(function() -- Line: 2299
        -- upvalues: makeMenuTitle (ref), Translate (ref), Color3_fromRGB_ret6 (ref), u235 (copy)
        local v236 = makeMenuTitle(Translate("Badge Menu"), Color3_fromRGB_ret6, u235.RowSize.X.Offset - u235.ScrollBarThickness - 2);
        u235.TitleRow = v236;

        return v236;
    end, {
        Center = true
    });
    u235.AddRow(function() -- Line: 2310
        -- upvalues: ScreenInfo (ref), u235 (copy), math_floor_ret2 (ref), u179 (ref), u1 (ref)
        local v237 = script.OptionsRow:Clone();
        ScreenInfo.ResizeGui(v237);
        v237.Size = UDim2.new(0, u235.RowSize.X.Offset - u235.ScrollBarThickness - 2 - math_floor_ret2 * 2, 0, v237.Size.Y.Offset);
        u235.OptionsRow = v237;
        local GridViewButton = v237.GridViewButton;
        local CheckMark = GridViewButton.CheckBox.CheckMark;
        local v238;

        if u179 == nil then
            v238 = require(game.ReplicatedStorage.ClientStatTools).GetSetting("BadgeMenuGridView", true) == true;
        else
            v238 = u179;
        end;

        CheckMark.Visible = v238;
        local u239 = false;
        GridViewButton.MouseButton1Click:Connect(function() -- Line: 2325
            -- upvalues: u239 (ref), u1 (ref), u179 (ref)
            if u239 then
                return;
            end;

            u239 = true;
            local SetGridView = u1.SetGridView;
            local v240;

            if u179 == nil then
                v240 = require(game.ReplicatedStorage.ClientStatTools).GetSetting("BadgeMenuGridView", true) == true;
            else
                v240 = u179;
            end;

            SetGridView(not v240);
            task.wait(0.1);
            u239 = false;
        end);

        return v237;
    end, {
        Center = true
    });
    u235.AddRow(function(p241) -- Line: 2337
        -- upvalues: createInstance (ref), u235 (copy)
        return createInstance(u235, p241);
    end);
    ClientStatCache:OnFullReset(function() -- Line: 2339
        -- upvalues: u1 (ref)
        u1.Update();
    end);
    u45 = u235;

    return u235;
end;

function u1.Update(p242) -- Line: 2354
    -- upvalues: u175 (ref)
    u175 = true;
end;

local u243 = -1;

function u1.CheckUpdates() -- Line: 2362
    -- upvalues: u177 (ref), u45 (ref), u243 (ref), u1 (copy)
    if u177 then
        u177();
    end;

    if u45 and u45.IsOpen then
        return;
    end;

    local v244 = tick();

    if v244 - u243 >= 5 then
        u243 = v244;
        u1.AlertIfReadyToClaim();
    end;
end;

function u1.Alert() -- Line: 2383
    -- upvalues: u45 (ref)
    if u45 then
        u45.Alert();
    end;
end;

function u1.AlertIfReadyToClaim() -- Line: 2388
    -- upvalues: u45 (ref), ClientStatCache (copy), Badges (copy)
    if not u45 then
        return;
    end;

    if u45.AlertOn then
        return;
    end;

    local v245 = ClientStatCache:Get();

    if not v245 then
        return;
    end;

    local OrderedSets = Badges.GetOrderedSets();

    for _, v in ipairs(OrderedSets) do
        if Badges.CheckIfSetIsReadyToCollect(v.Name, v245) then
            u45.Alert();

            return;
        end;
    end;
end;

return u1;