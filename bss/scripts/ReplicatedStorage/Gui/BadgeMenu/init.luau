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

local function px(p2) -- Line: 101
    -- upvalues: TileScale (copy)
    return math.floor(p2 * TileScale + 0.5);
end;

local function textPx(p3) -- Line: 105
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

local function darker(p10) -- Line: 273
    -- upvalues: Color3_new_ret (copy)
    return p10:lerp(Color3_new_ret, 0.2);
end;

local function tierColor(p11) -- Line: 278
    -- upvalues: u4 (copy), Color3_fromRGB_ret2 (copy)
    if p11 and p11 > 0 then
        return u4[p11] or u4[#u4];
    end;

    return Color3_fromRGB_ret2;
end;

local function newFrame(p12, p13) -- Line: 285
    local Frame = Instance.new("Frame");
    Frame.Name = p12;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p13;

    return Frame;
end;

local function newLabel(p14, p15, p16, p17) -- Line: 294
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

local function addCorner(p18, p19) -- Line: 308
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = p19;
    UICorner.Parent = p18;

    return UICorner;
end;

local function addSharpCorner(p20, p21) -- Line: 315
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

local function setPulsing(p22, p23) -- Line: 334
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

local function measure(p25, p26, p27) -- Line: 353
    -- upvalues: TextService (copy)
    return TextService:GetTextSize(p25, p26, p27, Vector2.new(100000, 100000)).X;
end;

local function fitText(p28, p29, p30, p31, p32) -- Line: 358
    -- upvalues: TextService (copy)
    while p31 < p30 and p32 < TextService:GetTextSize(p29, p30, p28.Font, Vector2.new(100000, 100000)).X do
        p30 = p30 - 1;
    end;

    p28.Text = p29;
    p28.TextSize = p30;
    p28.TextScaled = p32 < TextService:GetTextSize(p29, p30, p28.Font, Vector2.new(100000, 100000)).X;

    return p30;
end;

local function inGame(p33) -- Line: 377
    return p33:IsDescendantOf(game);
end;

local function amountText(p34, p35, p36) -- Line: 386
    -- upvalues: MoneyLib (copy), NumberCommas (copy)
    if p34.ValueString then
        return p34.ValueString(p35);
    end;

    if p36 then
        return MoneyLib.ToString(p35);
    end;

    return NumberCommas(p35);
end;

local function progressText(p37) -- Line: 396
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

local function hoverText(p44) -- Line: 434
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

local function shinePlace(p55) -- Line: 474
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

local function setGlimmer(p58, p59) -- Line: 513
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
        v61.Completed:Connect(function(p62) -- Line: 562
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

local function emitSparkle(p63) -- Line: 584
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
    task.delay(0.5249999999999999, function() -- Line: 608
        -- upvalues: TweenService (ref), ImageLabel (copy), TweenInfo_new_ret6 (ref)
        TweenService:Create(ImageLabel, TweenInfo_new_ret6, {
            ImageTransparency = 1
        }):Play();
        task.wait(0.175);
        ImageLabel:Destroy();
    end);
end;

local function setRimColor(p67, p68) -- Line: 616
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

local function colorShine(p69) -- Line: 682
    -- upvalues: u52 (ref)
    local v70 = u52 * 0.25 + p69.ColorOffset;
    local v71 = (math.sin(v70 * 25 + 11.1) + 1) * 0.5;
    local v72 = (math.cos(v70 * 11.5213) + 1) * 0.5;
    local v73 = (math.sin(v70 * 6.1415) + 1) * 0.5;
    p69.Rim.ImageColor3 = Color3.new(1 - (1 - v71) * 0.4, 1 - (1 - v72) * 0.05, 1 - (1 - v73) * 0.4);
end;

local function startShineWaves() -- Line: 703
    -- upvalues: u49 (ref), u50 (ref), u51 (ref)
    local os_clock_ret = os.clock();
    u49 = os_clock_ret + 0.5;
    u50 = os_clock_ret + 0.5 + 0.8;
    u51 = true;
end;

local function stepShines(p74) -- Line: 716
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

local function setShine(p81, p82, p83) -- Line: 848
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

local function makeBadgeImage(u87) -- Line: 891
    -- upvalues: u46 (copy), Badges (copy), Color3_new_ret2 (copy), Color3_fromRGB_ret5 (copy), setShine (copy), TweenService (copy), TweenInfo_new_ret3 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Badge";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.new(0, u87, 0, u87);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Subject";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Size = UDim2.new(1, 0, 1, 0);
    ImageLabel.Parent = Frame;
    local u88 = ImageLabel:Clone();
    u88.Name = "Rim";
    u88.ZIndex = 2;
    u88.Parent = Frame;
    local u89 = {
        Holder = Frame,
        Subject = ImageLabel,
        Rim = u88
    };
    Frame.Destroying:Connect(function() -- Line: 919
        -- upvalues: u46 (ref), u89 (copy)
        u46[u89] = nil;
    end);

    return {
        Obj = Frame,

        Set = function(p90, p91, p92) -- Line: 927, Name: Set
            -- upvalues: Badges (ref), ImageLabel (copy), u88 (copy), Color3_new_ret2 (ref), Color3_fromRGB_ret5 (ref), setShine (ref), u89 (copy)
            local WholeImage = Badges.GetWholeImage(p90, p91);
            local Images, v93 = Badges.GetImages(p90, p91);

            if WholeImage then
                ImageLabel.Image = WholeImage;
                u88.Visible = false;
            else
                ImageLabel.Image = v93 or "";
                u88.Image = Images or "";
                u88.Visible = true;
            end;

            local v94 = p92 and Color3_new_ret2 or Color3_fromRGB_ret5;
            ImageLabel.ImageColor3 = v94;
            u88.ImageColor3 = v94;
            setShine(u89, p92 and p91 and p91 or 0, Images);
        end,

        Pop = function() -- Line: 950, Name: Pop
            -- upvalues: Frame (copy), u87 (copy), TweenService (ref), TweenInfo_new_ret3 (ref)
            if not Frame:IsDescendantOf(game) then
                return;
            end;

            Frame.Size = UDim2.new(0, u87 * 0.5, 0, u87 * 0.5);
            TweenService:Create(Frame, TweenInfo_new_ret3, {
                Size = UDim2.new(0, u87, 0, u87)
            }):Play();
        end
    };
end;

local function makeRing(p95) -- Line: 965
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), BarColorChange (copy), TweenService (copy), TweenInfo_new_ret2 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "ProgressRing";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.BackgroundTransparency = 0.55;
    Frame.Size = UDim2.new(0, p95, 0, p95);
    local UDim_new_ret = UDim.new(0.5, 0);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret;
    UICorner.Parent = Frame;

    local function makeHalf(p96, p97, p98, p99, p100) -- Line: 981
        -- upvalues: Frame (copy), Color3_fromRGB_ret3 (ref)
        local Frame2 = Instance.new("Frame");
        Frame2.Name = p96;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        Frame2.ClipsDescendants = true;
        Frame2.Position = UDim2.new(p97, 0, 0, 0);
        Frame2.Size = UDim2.new(0.5, 0, 1, 0);
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Fill";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = Frame2;
        Frame3.BackgroundTransparency = 0;
        Frame3.BackgroundColor3 = Color3_fromRGB_ret3;
        Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame3.Position = UDim2.new(p98, 0, 0.5, 0);
        Frame3.Size = UDim2.new(2, 0, 1, 0);
        local UDim_new_ret2 = UDim.new(0.5, 0);
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim_new_ret2;
        UICorner2.Parent = Frame3;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, p99),
            NumberSequenceKeypoint.new(0.5, p99),
            NumberSequenceKeypoint.new(0.501, p100),
            NumberSequenceKeypoint.new(1, p100)
        });
        UIGradient.Parent = Frame3;

        return Frame3, UIGradient;
    end;

    local u101, u102 = makeHalf("RightHalf", 0.5, 0, 0, 1);
    local u103, u104 = makeHalf("LeftHalf", 0, 1, 1, 0);
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Name = "Shown";
    NumberValue.Parent = Frame;
    NumberValue.Changed:Connect(function(p105) -- Line: 1022, Name: apply
        -- upvalues: u102 (copy), u104 (copy), u101 (copy), u103 (copy)
        local v106 = math.clamp(p105, 0, 1) * 360;
        u102.Rotation = math.clamp(v106, 0, 180);
        u104.Rotation = math.clamp(v106 - 180, 0, 180);
        u101.Visible = v106 > 0;
        u103.Visible = v106 > 180;
    end);
    u102.Rotation = 0;
    u104.Rotation = 0;
    u101.Visible = false;
    u103.Visible = false;
    local v107 = {
        Obj = Frame
    };
    local u108 = nil;

    function v107.SetPulsing(p109) -- Line: 1040
        -- upvalues: u101 (copy), BarColorChange (ref), Color3_fromRGB_ret3 (ref), u103 (copy)
        local v110 = u101;
        local v111 = v110:FindFirstChild(BarColorChange.Name);

        if p109 then
            if not v111 then
                v110.BackgroundColor3 = Color3_fromRGB_ret3;
                BarColorChange:Clone().Parent = v110;
            end;
        elseif v111 then
            v111:Destroy();
            v110.BackgroundColor3 = Color3_fromRGB_ret3;
        end;

        local v112 = u103;
        local v113 = v112:FindFirstChild(BarColorChange.Name);

        if p109 then
            if not v113 then
                v112.BackgroundColor3 = Color3_fromRGB_ret3;
                BarColorChange:Clone().Parent = v112;
            end;
        elseif v113 then
            v113:Destroy();
            v112.BackgroundColor3 = Color3_fromRGB_ret3;
        end;
    end;

    function v107.Set(p114, p115) -- Line: 1046
        -- upvalues: u108 (ref), Frame (copy), NumberValue (copy), u102 (copy), u104 (copy), u101 (copy), u103 (copy), TweenService (ref), TweenInfo_new_ret2 (ref)
        local math_clamp_ret = math.clamp(p114 or 0, 0, 1);

        if u108 then
            u108:Cancel();
            u108 = nil;
        end;

        if not p115 and Frame:IsDescendantOf(game) then
            u108 = TweenService:Create(NumberValue, TweenInfo_new_ret2, {
                Value = math_clamp_ret
            });
            u108:Play();

            return;
        end;

        NumberValue.Value = math_clamp_ret;
        local v116 = math.clamp(math_clamp_ret, 0, 1) * 360;
        u102.Rotation = math.clamp(v116, 0, 180);
        u104.Rotation = math.clamp(v116 - 180, 0, 180);
        u101.Visible = v116 > 0;
        u103.Visible = v116 > 180;
    end;

    return v107;
end;

local function setBonusBoxLit(p117, p118) -- Line: 1073
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), math_max_ret (copy), Color3_new_ret (copy)
    if not p118 then
        p117.BackgroundColor3 = Color3_new_ret;
        p117.BackgroundTransparency = 0.8;
        p117.BorderSizePixel = 0;
        p117.TextTransparency = 0.4;

        return;
    end;

    p117.BackgroundColor3 = Color3_fromRGB_ret3;
    p117.BackgroundTransparency = 0;
    p117.BorderColor3 = Color3_fromRGB_ret4;
    p117.BorderSizePixel = math_max_ret;
    p117.TextTransparency = 0;
end;

local function makeCard(p119, p120) -- Line: 1093
    -- upvalues: math_floor_ret4 (copy), TileScale (copy), Color3_fromRGB_ret6 (copy), math_floor_ret5 (copy), addSharpCorner (copy), math_floor_ret7 (copy), math_max_ret2 (copy), makeBadgeImage (copy), math_floor_ret9 (copy), Highway (copy), math_max_ret3 (copy), Color3_fromRGB_ret (copy), SourceSansBold (copy), math_max_ret5 (copy), math_max_ret (copy), math_max_ret6 (copy), math_max_ret8 (copy), Color3_new_ret (copy), Color3_fromRGB_ret7 (copy), math_floor_ret29 (copy), Color3_fromRGB_ret3 (copy), math_max_ret10 (copy), math_floor_ret35 (copy), math_floor_ret34 (copy), math_floor_ret33 (copy), math_max_ret12 (copy), Color3_fromRGB_ret8 (copy), Badges (copy), MouseoverBox (copy), math_floor_ret30 (copy), u5 (copy), fitText (copy), math_max_ret11 (copy), math_floor_ret6 (copy), TextService (copy), math_floor_ret15 (copy), math_floor_ret16 (copy), math_max_ret4 (copy), math_floor_ret10 (copy), math_floor_ret11 (copy), math_floor_ret14 (copy), math_floor_ret18 (copy), math_floor_ret19 (copy), math_max_ret7 (copy), math_floor_ret24 (copy), math_floor_ret23 (copy), math_floor_ret22 (copy), math_max_ret9 (copy), math_floor_ret27 (copy), math_floor_ret28 (copy), u4 (copy), Color3_fromRGB_ret2 (copy), Translate (copy), TierNames (copy), Color3_fromRGB_ret4 (copy), BarColorChange (copy), progressText (copy)
    local Set = p119.Set;
    local u121 = {
        Obj = nil,
        Width = 0,
        LastTier = nil,
        LastAmount = nil,
        LastCollectible = nil,
        HoverText = nil,
        Entry = p119,
        Height = math_floor_ret4
    };
    local v122 = Set.Name .. " Card";
    local Frame = Instance.new("Frame");
    Frame.Name = v122;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    Frame.Size = UDim2.new(0, math.floor(298 * TileScale + 0.5), 0, math_floor_ret4);
    u121.Obj = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Fill";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame2.Size = UDim2.new(1, 0, 1, 0);
    local u123 = nil;
    local u124 = nil;
    local u125 = nil;
    local u126 = nil;
    local u127 = nil;

    if p120 then
        local UDim_new_ret = UDim.new(0, math_floor_ret5);
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim_new_ret;
        UICorner.Parent = Frame2;
    else
        addSharpCorner(Frame2, math_floor_ret5);
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Well";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = Frame;
        u123 = Frame3;
        u123.BackgroundTransparency = 0;
        u123.Size = UDim2.new(0, math_floor_ret7, 1, 0);
        u124 = addSharpCorner(u123, math_floor_ret5);
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "WellFlat";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Parent = Frame;
        u125 = Frame4;
        u125.BackgroundTransparency = 0;
        u125.Position = UDim2.new(0, math_floor_ret7 - math_floor_ret5, 0, 0);
        u125.Size = UDim2.new(0, math_floor_ret5, 1, 0);
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "WellDivider";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.Parent = Frame;
        u126 = Frame5;
        u126.BackgroundTransparency = 0;
        u126.Position = UDim2.new(0, math_floor_ret7, 0, 0);
        u126.Size = UDim2.new(0, math_max_ret2, 1, 0);
        u127 = makeBadgeImage(math_floor_ret9);
        u127.Obj.Position = UDim2.new(0, math.floor(math_floor_ret7 / 2), 0.5, 0);
        u127.Obj.Parent = Frame;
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
    TextLabel.Parent = Frame;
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
    TextLabel2.Parent = Frame;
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
    TextLabel3.Parent = Frame;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextTransparency = 0.1;
    local u128 = {};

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
        TextLabel4.Parent = Frame;
        TextLabel4.AnchorPoint = Vector2.new(0.5, 0.5);
        TextLabel4.BackgroundColor3 = Color3_new_ret;
        TextLabel4.BackgroundTransparency = 0.8;
        TextLabel4.BorderSizePixel = 0;
        TextLabel4.TextTransparency = 0.4;
        u128[i] = TextLabel4;
        local _ = i;
    end;

    local UDim2_new_ret = UDim2.new(0, 0, 0, 0);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "ProgressBar";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = Frame;
    Frame3.BackgroundTransparency = 0;
    Frame3.BackgroundColor3 = Color3_fromRGB_ret7;
    local UDim_new_ret = UDim.new(0, math_floor_ret29);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret;
    UICorner.Parent = Frame3;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "FillBar";
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundColor3 = Color3_fromRGB_ret3;
    TextButton.BorderSizePixel = 0;
    TextButton.Size = UDim2.new(0, 0, 1, 0);
    TextButton.Parent = Frame3;
    local UDim_new_ret2 = UDim.new(0, math_floor_ret29);
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim_new_ret2;
    UICorner2.Parent = TextButton;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Progress";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.BorderSizePixel = 0;
    TextLabel4.Font = Highway;
    TextLabel4.TextSize = math_max_ret10;
    TextLabel4.TextColor3 = Color3_fromRGB_ret;
    TextLabel4.Text = "";
    TextLabel4.AutoLocalize = false;
    TextLabel4.Parent = Frame3;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "TicketIcon";
    ImageLabel.Image = "rbxassetid://1674686518";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.AnchorPoint = Vector2.new(1, 0.5);
    ImageLabel.Position = UDim2.new(1, -math_floor_ret35, 0.5, 0);
    ImageLabel.Size = UDim2.new(0, math_floor_ret34, 0, math_floor_ret33);
    ImageLabel.Parent = Frame3;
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
    local u129 = false;
    TextButton.MouseButton1Click:Connect(function() -- Line: 1225
        -- upvalues: u121 (copy), u129 (ref), Badges (ref), Set (copy)
        if not u121.LastCollectible or u129 then
            return;
        end;

        u129 = true;
        Badges.ClientCollect(Set.Name);
        task.wait(0.2);
        u129 = false;
    end);
    MouseoverBox.Register(Frame, function() -- Line: 1233
        -- upvalues: u121 (copy)
        return u121.HoverText;
    end);
    local u130 = "";
    local u131 = "";
    local u132 = "";
    local u133 = "";
    local u134 = false;

    local function fitProgressText() -- Line: 1245
        -- upvalues: Frame3 (copy), math_floor_ret30 (ref), u134 (ref), u5 (ref), TileScale (ref), TextLabel4 (copy), fitText (ref), u133 (ref), math_max_ret10 (ref), math_max_ret11 (ref)
        local v135 = Frame3.Size.X.Offset - 2 * math_floor_ret30;

        if u134 then
            v135 = v135 - u5;
        end;

        local math_floor_ret51 = math.floor(20 * TileScale + 0.5);
        local math_max_ret18 = math.max(math_floor_ret51, v135);
        TextLabel4.Position = UDim2.new(0, math_floor_ret30, 0, 0);
        TextLabel4.Size = UDim2.new(0, math_max_ret18, 1, 0);
        fitText(TextLabel4, u133, math_max_ret10, math_max_ret11, math_max_ret18);
    end;

    local function layout() -- Line: 1261
        -- upvalues: math_floor_ret6 (ref), u123 (ref), math_floor_ret7 (ref), math_max_ret2 (ref), TileScale (ref), u121 (copy), u131 (ref), math_max_ret5 (ref), SourceSansBold (ref), TextService (ref), math_floor_ret15 (ref), math_floor_ret16 (ref), math_max_ret (ref), fitText (ref), TextLabel (copy), u130 (ref), math_max_ret3 (ref), math_max_ret4 (ref), Highway (ref), math_floor_ret10 (ref), math_floor_ret11 (ref), TextLabel2 (copy), math_floor_ret14 (ref), TextLabel3 (copy), math_floor_ret18 (ref), math_floor_ret19 (ref), u132 (ref), math_max_ret6 (ref), math_max_ret7 (ref), u128 (copy), math_floor_ret24 (ref), UDim2_new_ret (ref), math_floor_ret23 (ref), math_floor_ret22 (ref), Set (copy), math_max_ret8 (ref), math_max_ret9 (ref), Frame3 (copy), math_floor_ret27 (ref), math_floor_ret28 (ref), fitProgressText (copy)
        local v136 = math_floor_ret6;

        if u123 then
            v136 = math_floor_ret7 + math_max_ret2 + math_floor_ret6;
        end;

        local math_floor_ret51 = math.floor(60 * TileScale + 0.5);
        local math_max_ret18 = math.max(math_floor_ret51, u121.Width - v136 - math_floor_ret6);
        local X = TextService:GetTextSize(u131, math_max_ret5, SourceSansBold, Vector2.new(100000, 100000)).X;
        local v137 = math.ceil(X) + 2 * math_floor_ret15;
        local math_floor_ret52 = math.floor(20 * TileScale + 0.5);
        local math_max_ret19 = math.max(math_floor_ret52, math_max_ret18 - math_floor_ret16 - v137 - math_max_ret * 2);
        local X2 = TextService:GetTextSize(u130, fitText(TextLabel, u130, math_max_ret3, math_max_ret4, math_max_ret19), Highway, Vector2.new(100000, 100000)).X;
        local v138 = math.ceil(X2) + 1;
        local math_min_ret = math.min(math_max_ret19, v138);
        TextLabel.Position = UDim2.new(0, v136, 0, math_floor_ret10);
        TextLabel.Size = UDim2.new(0, math_min_ret, 0, math_floor_ret11);
        TextLabel2.Text = u131;
        TextLabel2.Position = UDim2.new(0, v136 + math_min_ret + math_floor_ret16 + math_max_ret, 0, math_floor_ret10 + math.floor((math_floor_ret11 - math_floor_ret14) / 2));
        TextLabel2.Size = UDim2.new(0, v137, 0, math_floor_ret14);
        TextLabel3.Position = UDim2.new(0, v136, 0, math_floor_ret18);
        TextLabel3.Size = UDim2.new(0, math_max_ret18, 0, math_floor_ret19);
        fitText(TextLabel3, u132, math_max_ret6, math_max_ret7, math_max_ret18);
        local v139 = #u128;
        local math_floor_ret53 = math.floor((math_max_ret18 - (v139 - 1) * math_floor_ret24) / v139);
        UDim2_new_ret = UDim2.new(0, math_floor_ret53 - math_max_ret * 2, 0, math_floor_ret23 - math_max_ret * 2);

        for i, v in ipairs(u128) do
            v.Position = UDim2.new(0, v136 + (i - 1) * (math_floor_ret53 + math_floor_ret24) + math.floor(math_floor_ret53 / 2), 0, math_floor_ret22 + math.floor(math_floor_ret23 / 2));
            v.Size = UDim2_new_ret;
            fitText(v, Set.BonusLabels[i] or "", math_max_ret8, math_max_ret9, math_floor_ret53 - math_max_ret * 2 - math.floor(2 * TileScale + 0.5));
        end;

        Frame3.Position = UDim2.new(0, v136, 0, math_floor_ret27);
        Frame3.Size = UDim2.new(0, math_max_ret18, 0, math_floor_ret28);
        fitProgressText();
    end;

    function u121.Layout(p140) -- Line: 1314
        -- upvalues: u121 (copy), Frame (copy), math_floor_ret4 (ref), layout (copy)
        u121.Width = p140;
        Frame.Size = UDim2.new(0, p140, 0, math_floor_ret4);
        layout();
    end;

    function u121.Update(p141, p142) -- Line: 1321
        -- upvalues: u121 (copy), u4 (ref), Color3_fromRGB_ret2 (ref), u123 (ref), u124 (ref), u125 (ref), u126 (ref), Color3_new_ret (ref), u127 (ref), Set (copy), u130 (ref), Translate (ref), u131 (ref), TierNames (ref), TextLabel2 (copy), u132 (ref), u128 (copy), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret4 (ref), math_max_ret (ref), u134 (ref), ImageLabel (copy), TextLabel5 (copy), Badges (ref), layout (copy), UDim2_new_ret (ref), TextButton (copy), BarColorChange (ref), progressText (ref), u133 (ref), fitProgressText (copy)
        local v143 = p141.LastTier or 0;
        local NextTier = p141.NextTier;

        if v143 ~= u121.LastTier then
            local v144 = u121.LastTier == nil;
            u121.LastTier = v143;
            local v145;

            if v143 and v143 > 0 then
                v145 = u4[v143] or u4[#u4];
            else
                v145 = Color3_fromRGB_ret2;
            end;

            if u123 then
                u123.BackgroundColor3 = v145;
                u124.BackgroundColor3 = v145;
                u125.BackgroundColor3 = v145;
                u126.BackgroundColor3 = v145:lerp(Color3_new_ret, 0.2);
                u127.Set(Set.Name, math.max(v143, 1), v143 > 0);
            end;

            u130 = Translate(Set.Name);
            u131 = Translate(TierNames[v143 + 1] or "");
            TextLabel2.BackgroundColor3 = v145;
            TextLabel2.BorderColor3 = v145:lerp(Color3_new_ret, 0.2);
            u132 = Translate("Badge Bonus") .. ": " .. Translate(Set.BonusName);

            for i, v in ipairs(u128) do
                if i == v143 then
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

            u134 = NextTier ~= nil;
            ImageLabel.Visible = u134;

            if NextTier then
                TextLabel5.Text = "x" .. tostring(Badges.TierTickets[NextTier] or 0);
            end;

            layout();

            if not v144 then
                if u127 then
                    u127.Pop();
                end;

                local v146 = u128[v143];

                if v146 and v146:IsDescendantOf(game) then
                    v146.Size = UDim2.new(0, UDim2_new_ret.X.Offset * 0.5, 0, UDim2_new_ret.Y.Offset * 0.5);
                    v146:TweenSize(UDim2_new_ret, "Out", "Elastic", 0.5, true);
                end;
            end;

            u121.LastAmount = nil;
            u121.LastCollectible = nil;
        end;

        local Set2 = p141.Set;
        local TierName = p141.TierName;

        if p141.LastTier then
            TierName = TierName .. "\n" .. Set2.BonusLabels[p141.LastTier] .. " " .. Set2.BonusName;
        end;

        u121.HoverText = TierName .. "\n" .. p141.TierDesc;
        local CurrentAmount = p141.CurrentAmount;
        local v147 = p141.Collectible == true;

        if not (p142 or (CurrentAmount ~= u121.LastAmount or v147 ~= u121.LastCollectible)) then
            return;
        end;

        u121.LastAmount = CurrentAmount;
        u121.LastCollectible = v147;
        local UDim2_new_ret2 = UDim2.new(math.clamp(p141.PercentProgress or 0, 0, 1), 0, 1, 0);

        if p142 or not TextButton:IsDescendantOf(game) then
            TextButton.Size = UDim2_new_ret2;
        else
            TextButton:TweenSize(UDim2_new_ret2, "Out", "Quad", 0.4, true);
        end;

        TextButton.AutoButtonColor = v147;
        local v148 = TextButton;
        local v149 = v148:FindFirstChild(BarColorChange.Name);

        if v147 then
            if not v149 then
                v148.BackgroundColor3 = Color3_fromRGB_ret3;
                BarColorChange:Clone().Parent = v148;
            end;
        elseif v149 then
            v149:Destroy();
            v148.BackgroundColor3 = Color3_fromRGB_ret3;
        end;

        local v150;

        if v147 then
            v150 = Translate("Collect");
        else
            v150 = Translate((progressText(p141)));
        end;

        if v150 ~= u133 then
            u133 = v150;
            fitProgressText();
        end;
    end;

    return u121;
end;

local function makeTile(p151, p152) -- Line: 1432
    -- upvalues: makeRing (copy), math_max_ret13 (copy), Color3_fromRGB_ret (copy), makeBadgeImage (copy), Texture (copy), math_floor_ret40 (copy), MouseoverBox (copy)
    local Set = p151.Set;
    local u153 = {
        Obj = nil,
        LastTier = nil,
        LastAmount = nil,
        LastCollectible = nil,
        AlertShown = false,
        HoverText = nil,
        Entry = p151
    };
    local TextButton = Instance.new("TextButton");
    TextButton.Name = Set.Name .. " Tile";
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Size = UDim2.new(0, p152, 0, p152);
    u153.Obj = TextButton;
    local v154 = p152 - p152 % 2;
    local u155 = makeRing(v154);
    u155.Obj.Position = UDim2.new(0, v154 / 2, 0, v154 / 2);
    u155.Obj.Parent = TextButton;
    local v156 = v154 - math_max_ret13 * 2;
    local Frame = Instance.new("Frame");
    Frame.Name = "BadgeBack";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = TextButton;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.new(0, v154 / 2, 0, v154 / 2);
    Frame.Size = UDim2.new(0, v156, 0, v156);
    local UDim_new_ret = UDim.new(0.5, 0);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret;
    UICorner.Parent = Frame;
    local u157 = makeBadgeImage(v156);
    u157.Obj.Position = UDim2.new(0, v154 / 2, 0, v154 / 2);
    u157.Obj.Parent = TextButton;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Alert";
    ImageLabel.Image = Texture;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.new(1, -math.floor(math_floor_ret40 * 0.4), 0, (math.floor(math_floor_ret40 * 0.4)));
    ImageLabel.Size = UDim2.new(0, 0, 0, 0);
    ImageLabel.Parent = TextButton;
    MouseoverBox.Register(TextButton, function() -- Line: 1495
        -- upvalues: u153 (copy)
        return u153.HoverText;
    end);

    function u153.Update(p158, p159) -- Line: 1499
        -- upvalues: u153 (copy), u157 (copy), Set (copy), u155 (copy), math_floor_ret40 (ref), ImageLabel (copy)
        local v160 = p158.LastTier or 0;

        if v160 ~= u153.LastTier then
            local v161 = u153.LastTier == nil;
            u153.LastTier = v160;
            u157.Set(Set.Name, math.max(v160, 1), v160 > 0);

            if not v161 then
                u157.Pop();
            end;

            u153.LastAmount = nil;
            u153.LastCollectible = nil;
        end;

        local Set2 = p158.Set;
        local TierName = p158.TierName;

        if p158.LastTier then
            TierName = TierName .. "\n" .. Set2.BonusLabels[p158.LastTier] .. " " .. Set2.BonusName;
        end;

        u153.HoverText = TierName .. "\n" .. p158.TierDesc;
        local CurrentAmount = p158.CurrentAmount;
        local v162 = p158.Collectible == true;

        if not (p159 or (CurrentAmount ~= u153.LastAmount or v162 ~= u153.LastCollectible)) then
            return;
        end;

        u153.LastAmount = CurrentAmount;
        u153.LastCollectible = v162;
        u155.Set(p158.PercentProgress, p159);
        u155.SetPulsing(v162);

        if v162 ~= u153.AlertShown then
            u153.AlertShown = v162;
            local v163 = v162 and UDim2.new(0, math_floor_ret40, 0, math_floor_ret40) or UDim2.new(0, 0, 0, 0);

            if p159 or not ImageLabel:IsDescendantOf(game) then
                ImageLabel.Size = v163;

                return;
            end;

            if v162 then
                ImageLabel:TweenSize(v163, "Out", "Elastic", 0.5, true);

                return;
            end;

            ImageLabel:TweenSize(v163, "Out", "Quad", 0.25, true);
        end;
    end;

    return u153;
end;

local function makeMenuTitle(p164, p165, p166) -- Line: 1556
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
    TextLabel.Size = UDim2.new(0, p166, 0, math_floor_ret47);
    TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
    TextLabel.TextTransparency = 0.4;
    TextLabel.TextStrokeColor3 = Color3_fromRGB_ret;
    TextLabel.TextStrokeTransparency = 0.4;
    TextLabel.Text = p164;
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
    TextLabel2.TextColor3 = p165;
    TextLabel2.TextStrokeColor3 = Color3_fromRGB_ret;
    TextLabel2.TextStrokeTransparency = 0;
    TextLabel2.Text = p164;

    return TextLabel;
end;

local function makeSectionHeader(p167, p168) -- Line: 1586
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
    TextLabel.Text = Translate(p167);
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
    TextLabel2.Size = UDim2.new(1, -2 * math_floor_ret43 - p168, 1, 0);

    return {
        Obj = Frame,
        Count = TextLabel2
    };
end;

local u169 = false;
local u170 = 1;
local u171 = nil;
local u172 = nil;
local u173 = nil;

local function isGridView() -- Line: 1629
    -- upvalues: u173 (ref)
    if u173 == nil then
        return require(game.ReplicatedStorage.ClientStatTools).GetSetting("BadgeMenuGridView", false) == true;
    end;

    return u173;
end;

local function createInstance(u174, p175) -- Line: 1638
    -- upvalues: u170 (ref), Badges (copy), u173 (ref), TweenService (copy), TweenInfo_new_ret (copy), math_floor_ret37 (copy), math_floor_ret38 (copy), TileScale (copy), math_floor_ret41 (copy), math_floor_ret42 (copy), math_floor_ret46 (copy), math_floor_ret2 (copy), math_floor_ret3 (copy), math_floor_ret50 (copy), makeCard (copy), u49 (ref), u50 (ref), u51 (ref), Color3_fromRGB_ret6 (copy), math_floor_ret5 (copy), makeSectionHeader (copy), makeTile (copy), ClientStatCache (copy), Translate (copy), u169 (ref), u171 (ref), u172 (ref)
    u170 = u170 + 1;
    local u176 = u170;
    local u177 = p175 or u174.Frame:FindFirstChild("Content");
    local Frame = Instance.new("Frame");
    Frame.Name = "BadgeList";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = nil;
    local u178 = 0;

    local function measureWidth() -- Line: 1655
        -- upvalues: u178 (ref), u177 (ref), u174 (copy)
        u178 = u177.AbsoluteSize.X;

        if u178 <= 0 then
            u178 = u174.RowSize.X.Offset;
        end;

        local math_floor_ret51 = math.floor(u178 - u177.ScrollBarThickness - 2 + 0.5);
        local X = u177.AbsoluteWindowSize.X;

        if X > 0 then
            if X >= math_floor_ret51 then
                X = math_floor_ret51;
            end;
        else
            X = math_floor_ret51;
        end;

        return X;
    end;

    u178 = u177.AbsoluteSize.X;

    if u178 <= 0 then
        u178 = u174.RowSize.X.Offset;
    end;

    local math_floor_ret51 = math.floor(u178 - u177.ScrollBarThickness - 2 + 0.5);
    local X = u177.AbsoluteWindowSize.X;

    if X <= 0 or X >= math_floor_ret51 then
        X = math_floor_ret51;
    end;

    Frame.Size = UDim2.new(0, X, 0, u174.RowSize.Y.Offset);
    local u179 = {};

    for _, v in ipairs(Badges.GetOrderedSets()) do
        local v180 = {
            State = nil,
            Card = nil,
            Tile = nil,
            Set = v,
            Name = v.Name
        };
        local v181;

        if v.Task == nil then
            v181 = false;
        else
            v181 = v.Task.Zone ~= nil;
        end;

        v180.IsField = v181;
        table.insert(u179, v180);
    end;

    local u182;

    if u173 == nil then
        u182 = require(game.ReplicatedStorage.ClientStatTools).GetSetting("BadgeMenuGridView", false) == true;
    else
        u182 = u173;
    end;

    local u183 = {};
    local u184 = nil;
    local u185 = nil;
    local u186 = {};
    local u187 = {};

    local function place(p188, p189, p190, p191) -- Line: 1706
        -- upvalues: u186 (ref), u187 (ref), u174 (copy), TweenService (ref), TweenInfo_new_ret (ref)
        local UDim2_new_ret = UDim2.new(0, p189, 0, p190);
        local v192 = u186[p188] ~= nil;

        if u186[p188] == UDim2_new_ret and not p191 then
            return;
        end;

        u186[p188] = UDim2_new_ret;

        if u187[p188] then
            u187[p188]:Cancel();
            u187[p188] = nil;
        end;

        if p191 or not (v192 and (u174.IsOpen and p188:IsDescendantOf(game))) then
            p188.Position = UDim2_new_ret;

            return;
        end;

        local v193 = TweenService:Create(p188, TweenInfo_new_ret, {
            Position = UDim2_new_ret
        });
        u187[p188] = v193;
        v193:Play();
    end;

    local function forget(p194) -- Line: 1732
        -- upvalues: u187 (ref), u186 (ref)
        if u187[p194] then
            u187[p194]:Cancel();
            u187[p194] = nil;
        end;

        u186[p194] = nil;
    end;

    local function gridMetrics() -- Line: 1740
        -- upvalues: X (ref), math_floor_ret37 (ref), math_floor_ret38 (ref), TileScale (ref)
        local math_floor_ret52 = math.floor((X - math_floor_ret37 * 2 - math_floor_ret38 * 3) / 4);
        local math_floor_ret53 = math.floor(24 * TileScale + 0.5);

        return math.max(math_floor_ret52, math_floor_ret53);
    end;

    local function openCardWidth() -- Line: 1747
        -- upvalues: X (ref), math_floor_ret37 (ref), math_floor_ret38 (ref), TileScale (ref), math_floor_ret41 (ref)
        local math_floor_ret52 = math.floor((X - math_floor_ret37 * 2 - math_floor_ret38 * 3) / 4);
        local math_floor_ret53 = math.floor(24 * TileScale + 0.5);

        return 4 * math.max(math_floor_ret52, math_floor_ret53) + 3 * math_floor_ret38 + 2 * math_floor_ret41;
    end;

    local function listTop() -- Line: 1755
        -- upvalues: u174 (copy)
        local RowPadY = u174.RowPadY;

        if u174.TitleRow and u174.TitleRow.Parent then
            RowPadY = RowPadY + u174.TitleRow.Size.Y.Offset + u174.RowPadY;
        end;

        if u174.OptionsRow and u174.OptionsRow.Parent then
            RowPadY = RowPadY + u174.OptionsRow.Size.Y.Offset + u174.RowPadY;
        end;

        return RowPadY;
    end;

    local function arrange(p195) -- Line: 1768
        -- upvalues: u182 (ref), X (ref), math_floor_ret37 (ref), math_floor_ret38 (ref), TileScale (ref), u183 (ref), place (copy), math_floor_ret42 (ref), u184 (ref), u185 (ref), math_floor_ret41 (ref), math_floor_ret46 (ref), u179 (copy), math_floor_ret2 (ref), math_floor_ret3 (ref), u174 (copy), math_floor_ret50 (ref), u177 (ref)
        local v196 = 0;

        if u182 then
            local math_floor_ret52 = math.floor((X - math_floor_ret37 * 2 - math_floor_ret38 * 3) / 4);
            local math_floor_ret53 = math.floor(24 * TileScale + 0.5);
            local v197 = math.max(math_floor_ret52, math_floor_ret53) + math_floor_ret38;

            for _, v in ipairs(u183) do
                place(v.Header.Obj, 0, v196, p195);
                local v198 = v196 + math_floor_ret42 + math_floor_ret38;
                local v199 = v;

                for i = 0, math.ceil(#v.Entries / 4) - 1 do
                    local v200 = i;
                    local v201 = false;

                    for i2 = 0, 3 do
                        local v202 = v199.Entries[v200 * 4 + i2 + 1];
                        local v203;

                        if v202 and v202.Tile then
                            local v204 = math_floor_ret37 + i2 * v197;
                            place(v202.Tile.Obj, v204, v198, p195);

                            if v202 == u184 and v202.Card then
                                place(u185, v204 - math_floor_ret41, v198 - math_floor_ret41, p195);
                                v203 = i2;
                                v201 = true;
                            else
                                v203 = i2;
                            end;
                        else
                            v203 = i2;
                        end;
                    end;

                    v198 = v198 + v197;

                    if v201 then
                        place(u184.Card.Obj, math_floor_ret37 - math_floor_ret41, v198, p195);
                        v198 = v198 + u184.Card.Height + math_floor_ret38;
                    end;
                end;

                v196 = v198 + math_floor_ret46;
            end;
        else
            for _, v in ipairs(u179) do
                if v.Card then
                    place(v.Card.Obj, math_floor_ret2, v196, p195);
                    v196 = v196 + v.Card.Height + math_floor_ret3;
                end;
            end;
        end;

        local RowPadY = u174.RowPadY;

        if u174.TitleRow and u174.TitleRow.Parent then
            RowPadY = RowPadY + u174.TitleRow.Size.Y.Offset + u174.RowPadY;
        end;

        if u174.OptionsRow and u174.OptionsRow.Parent then
            RowPadY = RowPadY + u174.OptionsRow.Size.Y.Offset + u174.RowPadY;
        end;

        local math_max_ret18 = math.max(RowPadY + v196 + math_floor_ret50, u177.AbsoluteSize.Y + 1);
        u174.ForceContentCanvasSize(UDim2.new(1, 0, 0, math_max_ret18));
    end;

    local function setExpanded(p205) -- Line: 1847
        -- upvalues: u184 (ref), u187 (ref), u186 (ref), makeCard (ref), X (ref), math_floor_ret37 (ref), math_floor_ret38 (ref), TileScale (ref), math_floor_ret41 (ref), Frame (copy), u185 (ref), arrange (copy), u174 (copy), u177 (ref)
        if u184 and u184.Card then
            local Obj = u184.Card.Obj;

            if u187[Obj] then
                u187[Obj]:Cancel();
                u187[Obj] = nil;
            end;

            u186[Obj] = nil;
            u184.Card.Obj:Destroy();
            u184.Card = nil;
        end;

        u184 = p205;

        if p205 then
            local v206 = makeCard(p205, true);
            local Layout = v206.Layout;
            local math_floor_ret52 = math.floor((X - math_floor_ret37 * 2 - math_floor_ret38 * 3) / 4);
            local math_floor_ret53 = math.floor(24 * TileScale + 0.5);
            Layout(4 * math.max(math_floor_ret52, math_floor_ret53) + 3 * math_floor_ret38 + 2 * math_floor_ret41);

            if p205.State then
                v206.Update(p205.State, true);
            end;

            v206.Obj.Parent = Frame;
            p205.Card = v206;
        end;

        if u185 then
            u185.Visible = p205 ~= nil;
            local v207 = u185;

            if u187[v207] then
                u187[v207]:Cancel();
                u187[v207] = nil;
            end;

            u186[v207] = nil;
        end;

        arrange(false);

        if p205 and (p205.Card and u186[p205.Card.Obj]) then
            local RowPadY = u174.RowPadY;

            if u174.TitleRow and u174.TitleRow.Parent then
                RowPadY = RowPadY + u174.TitleRow.Size.Y.Offset + u174.RowPadY;
            end;

            if u174.OptionsRow and u174.OptionsRow.Parent then
                RowPadY = RowPadY + u174.OptionsRow.Size.Y.Offset + u174.RowPadY;
            end;

            local v208 = RowPadY + u186[p205.Card.Obj].Y.Offset + p205.Card.Height + math_floor_ret38;
            local Y = u177.AbsoluteWindowSize.Y;

            if Y > 0 and u177.CanvasPosition.Y + Y < v208 then
                u177.CanvasPosition = Vector2.new(0, v208 - Y);
            end;
        end;
    end;

    local function clear() -- Line: 1898
        -- upvalues: u179 (copy), u183 (ref), u185 (ref), u187 (ref), u184 (ref), u186 (ref)
        for _, v in ipairs(u179) do
            if v.Card then
                v.Card.Obj:Destroy();
                v.Card = nil;
            end;

            if v.Tile then
                v.Tile.Obj:Destroy();
                v.Tile = nil;
            end;
        end;

        for _, v in ipairs(u183) do
            v.Header.Obj:Destroy();
        end;

        if u185 then
            u185:Destroy();
            u185 = nil;
        end;

        for _, v in pairs(u187) do
            v:Cancel();
        end;

        u183 = {};
        u184 = nil;
        u186 = {};
        u187 = {};
    end;

    local function build() -- Line: 1931
        -- upvalues: clear (copy), u49 (ref), u50 (ref), u51 (ref), u182 (ref), u185 (ref), Frame (copy), Color3_fromRGB_ret6 (ref), math_floor_ret5 (ref), X (ref), math_floor_ret37 (ref), math_floor_ret38 (ref), TileScale (ref), math_floor_ret41 (ref), u179 (copy), makeSectionHeader (ref), u178 (ref), math_floor_ret42 (ref), u183 (ref), makeTile (ref), u184 (ref), u187 (ref), u186 (ref), arrange (copy), setExpanded (copy), makeCard (ref), math_floor_ret2 (ref)
        clear();
        local os_clock_ret = os.clock();
        u49 = os_clock_ret + 0.5;
        u50 = os_clock_ret + 0.5 + 0.8;
        u51 = true;

        if not u182 then
            for _, v in ipairs(u179) do
                local v209 = makeCard(v);
                v209.Layout(X - math_floor_ret2 * 2);
                v209.Obj.Parent = Frame;
                v.Card = v209;
            end;

            return;
        end;

        local Frame2 = Instance.new("Frame");
        Frame2.Name = "SelectedTab";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        u185 = Frame2;
        u185.Visible = false;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Top";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = u185;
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
        Frame4.Parent = u185;
        Frame4.BackgroundTransparency = 0;
        Frame4.BackgroundColor3 = Color3_fromRGB_ret6;
        Frame4.Position = UDim2.new(0, 0, 0, math_floor_ret5);
        Frame4.Size = UDim2.new(1, 0, 1, -math_floor_ret5);
        local math_floor_ret52 = math.floor((X - math_floor_ret37 * 2 - math_floor_ret38 * 3) / 4);
        local math_floor_ret53 = math.floor(24 * TileScale + 0.5);
        local math_max_ret18 = math.max(math_floor_ret52, math_floor_ret53);
        u185.Size = UDim2.new(0, math_max_ret18 + 2 * math_floor_ret41, 0, math_floor_ret41 + math_max_ret18 + math_floor_ret38 + math_floor_ret5);
        local v210 = {
            Name = "Fields",
            Entries = {}
        };
        local v211 = {
            Name = "General",
            Entries = {}
        };

        for _, v in ipairs(u179) do
            table.insert(v.IsField and v210.Entries or v211.Entries, v);
        end;

        for _, v in ipairs({ v211, v210 }) do
            if #v.Entries > 0 then
                v.Header = makeSectionHeader(v.Name, u178 - X);
                v.Header.Obj.Size = UDim2.new(0, u178, 0, math_floor_ret42);
                v.Header.Obj.Parent = Frame;
                table.insert(u183, v);
            end;
        end;

        for _, v in ipairs(u179) do
            local v212 = makeTile(v, math_max_ret18);
            v212.Obj.Parent = Frame;
            v.Tile = v212;
            v212.Obj.MouseButton1Click:Connect(function() -- Line: 1986
                -- upvalues: u184 (ref), v (copy), u187 (ref), u186 (ref), u185 (ref), arrange (ref), setExpanded (ref)
                if u184 ~= v then
                    setExpanded(v);

                    return;
                end;

                if u184 and u184.Card then
                    local Obj = u184.Card.Obj;

                    if u187[Obj] then
                        u187[Obj]:Cancel();
                        u187[Obj] = nil;
                    end;

                    u186[Obj] = nil;
                    u184.Card.Obj:Destroy();
                    u184.Card = nil;
                end;

                u184 = nil;

                if u185 then
                    u185.Visible = false;
                    local v213 = u185;

                    if u187[v213] then
                        u187[v213]:Cancel();
                        u187[v213] = nil;
                    end;

                    u186[v213] = nil;
                end;

                arrange(false);
            end);
        end;
    end;

    local function refresh(p214) -- Line: 2013
        -- upvalues: ClientStatCache (ref), u179 (copy), Badges (ref), u183 (ref), u174 (copy), Translate (ref)
        local v215 = ClientStatCache:Get();

        if not v215 then
            return false;
        end;

        local v216 = 0;
        local v217 = 0;
        local v218 = {};
        local v219 = {};

        for _, v in ipairs(u179) do
            local SetData = Badges.GetSetData(v.Name, v215);

            if SetData then
                v.State = SetData;

                if v.Card then
                    v.Card.Update(SetData, p214);
                end;

                if v.Tile then
                    v.Tile.Update(SetData, p214);
                end;

                local v220 = SetData.LastTier or 0;
                local Count = v.Set.Count;
                v216 = v216 + v220;
                v217 = v217 + Count;
                v218[v.IsField] = (v218[v.IsField] or 0) + v220;
                v219[v.IsField] = (v219[v.IsField] or 0) + Count;
            end;
        end;

        for _, v in ipairs(u183) do
            local v221 = v.Name == "Fields";
            v.Header.Count.Text = (v218[v221] or 0) .. " / " .. (v219[v221] or 0);
        end;

        if u174.OptionsRow and u174.OptionsRow.Parent then
            u174.OptionsRow.Count.Text = v216 .. " / " .. v217 .. " " .. Translate("Badges");
        end;

        return true;
    end;

    local function setView(p222) -- Line: 2063
        -- upvalues: u182 (ref), build (copy), refresh (copy), arrange (copy), u177 (ref)
        u182 = p222 == true;
        build();
        refresh(true);
        arrange(true);
        u177.CanvasPosition = Vector2.new(0, 0);
    end;

    local u223 = u177:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function() -- Line: 2078
        -- upvalues: u178 (ref), u177 (ref), u174 (copy), X (ref), Frame (copy), build (copy), refresh (copy), arrange (copy)
        u178 = u177.AbsoluteSize.X;

        if u178 <= 0 then
            u178 = u174.RowSize.X.Offset;
        end;

        local math_floor_ret52 = math.floor(u178 - u177.ScrollBarThickness - 2 + 0.5);
        local X2 = u177.AbsoluteWindowSize.X;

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
        Frame.Size = UDim2.new(0, X, 0, u174.RowSize.Y.Offset);
        build();
        refresh(true);
        arrange(true);
    end);
    u169 = true;

    u171 = function(p224) -- Line: 2095, Name: privateInstanceUpdate
        -- upvalues: u169 (ref), u176 (copy), u170 (ref), u174 (copy), refresh (copy)
        if not u169 then
            return;
        end;

        u169 = false;

        if u176 ~= u170 or not u174.IsOpen then
            return;
        end;

        if not refresh(p224) then
            u169 = true;
        end;
    end;

    u172 = setView;
    Frame.Destroying:Connect(function() -- Line: 2112
        -- upvalues: u223 (copy), u172 (ref), setView (copy)
        u223:Disconnect();

        if u172 == setView then
            u172 = nil;
        end;
    end);
    build();

    if not refresh(true) then
        u169 = true;
    end;

    arrange(true);

    return Frame;
end;

function u1.SetGridView(p225) -- Line: 2135
    -- upvalues: u173 (ref), u45 (ref), u172 (ref)
    local u226 = p225 == true;
    local v227;

    if u173 == nil then
        v227 = require(game.ReplicatedStorage.ClientStatTools).GetSetting("BadgeMenuGridView", false) == true;
    else
        v227 = u173;
    end;

    if v227 ~= u226 then
        u173 = u226;
        local ClientStatTools = require(game.ReplicatedStorage.ClientStatTools);
        local success, result = pcall(function() -- Line: 2147
            -- upvalues: ClientStatTools (copy), u226 (ref)
            ClientStatTools.SetSetting("BadgeMenuGridView", u226);
        end);

        if not success then
            warn("BadgeMenu: the Grid View setting wasn\'t saved: " .. tostring(result));
        end;
    end;

    local v228 = u45;

    if not (v228 and v228.IsOpen) then
        return;
    end;

    if v228.OptionsRow and v228.OptionsRow.Parent then
        v228.OptionsRow.GridViewButton.CheckBox.CheckMark.Visible = u226;
    end;

    if u172 then
        u172(u226);
    end;
end;

function u1.Create() -- Line: 2171
    -- upvalues: Menus (copy), Value (copy), makeMenuTitle (copy), Translate (copy), Color3_fromRGB_ret6 (copy), ScreenInfo (copy), math_floor_ret2 (copy), u173 (ref), u1 (copy), createInstance (copy), ClientStatCache (copy), u45 (ref)
    local u229 = Menus.Make("Badges", Value);
    u229.HasTab = true;
    u229.Decal = script:WaitForChild("Icon").Texture;
    u229.BackgroundTransparency = 0.2;
    u229.PreserveScrollPosition = true;
    u229.ForceVerticalScrollBarVisible = true;
    u229.TitleRow = nil;
    u229.OptionsRow = nil;
    u229.AddRow(function() -- Line: 2187
        -- upvalues: makeMenuTitle (ref), Translate (ref), Color3_fromRGB_ret6 (ref), u229 (copy)
        local v230 = makeMenuTitle(Translate("Badges"), Color3_fromRGB_ret6, u229.RowSize.X.Offset - u229.ScrollBarThickness - 2);
        u229.TitleRow = v230;

        return v230;
    end, {
        Center = true
    });
    u229.AddRow(function() -- Line: 2198
        -- upvalues: ScreenInfo (ref), u229 (copy), math_floor_ret2 (ref), u173 (ref), u1 (ref)
        local v231 = script.OptionsRow:Clone();
        ScreenInfo.ResizeGui(v231);
        v231.Size = UDim2.new(0, u229.RowSize.X.Offset - u229.ScrollBarThickness - 2 - math_floor_ret2 * 2, 0, v231.Size.Y.Offset);
        u229.OptionsRow = v231;
        local GridViewButton = v231.GridViewButton;
        local CheckMark = GridViewButton.CheckBox.CheckMark;
        local v232;

        if u173 == nil then
            v232 = require(game.ReplicatedStorage.ClientStatTools).GetSetting("BadgeMenuGridView", false) == true;
        else
            v232 = u173;
        end;

        CheckMark.Visible = v232;
        local u233 = false;
        GridViewButton.MouseButton1Click:Connect(function() -- Line: 2213
            -- upvalues: u233 (ref), u1 (ref), u173 (ref)
            if u233 then
                return;
            end;

            u233 = true;
            local SetGridView = u1.SetGridView;
            local v234;

            if u173 == nil then
                v234 = require(game.ReplicatedStorage.ClientStatTools).GetSetting("BadgeMenuGridView", false) == true;
            else
                v234 = u173;
            end;

            SetGridView(not v234);
            task.wait(0.1);
            u233 = false;
        end);

        return v231;
    end, {
        Center = true
    });
    u229.AddRow(function(p235) -- Line: 2225
        -- upvalues: createInstance (ref), u229 (copy)
        return createInstance(u229, p235);
    end);
    ClientStatCache:OnFullReset(function() -- Line: 2227
        -- upvalues: u1 (ref)
        u1.Update();
    end);
    u45 = u229;

    return u229;
end;

function u1.Update(p236) -- Line: 2242
    -- upvalues: u169 (ref)
    u169 = true;
end;

local u237 = -1;

function u1.CheckUpdates() -- Line: 2250
    -- upvalues: u171 (ref), u45 (ref), u237 (ref), u1 (copy)
    if u171 then
        u171();
    end;

    if u45 and u45.IsOpen then
        return;
    end;

    local v238 = tick();

    if v238 - u237 >= 5 then
        u237 = v238;
        u1.AlertIfReadyToClaim();
    end;
end;

function u1.Alert() -- Line: 2271
    -- upvalues: u45 (ref)
    if u45 then
        u45.Alert();
    end;
end;

function u1.AlertIfReadyToClaim() -- Line: 2276
    -- upvalues: u45 (ref), ClientStatCache (copy), Badges (copy)
    if not u45 then
        return;
    end;

    if u45.AlertOn then
        return;
    end;

    local v239 = ClientStatCache:Get();

    if not v239 then
        return;
    end;

    local OrderedSets = Badges.GetOrderedSets();

    for _, v in ipairs(OrderedSets) do
        if Badges.CheckIfSetIsReadyToCollect(v.Name, v239) then
            u45.Alert();

            return;
        end;
    end;
end;

return u1;