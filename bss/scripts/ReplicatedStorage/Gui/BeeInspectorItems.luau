-- Decompiled with Potassium's decompiler.

local v1 = {};
local TweenService = game:GetService("TweenService");
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local Translate = require(game.ReplicatedStorage.Translate);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local EggTypes = require(game.ReplicatedStorage.EggTypes);
local BeeStats = require(game.ReplicatedStorage.BeeStats);
local MouseoverBox = require(game.ReplicatedStorage.Gui.MouseoverBox);
local Color3_fromRGB_ret = Color3.fromRGB(255, 232, 93);
local Color3_fromRGB_ret2 = Color3.fromRGB(131, 118, 47);
local Color3_fromRGB_ret3 = Color3.fromRGB(160, 146, 66);
local Color3_fromRGB_ret4 = Color3.fromRGB(97, 88, 51);
local Color3_fromRGB_ret5 = Color3.fromRGB(27, 42, 53);
local Color3_fromRGB_ret6 = Color3.fromRGB(242, 244, 255);
local Color3_fromRGB_ret7 = Color3.fromRGB(243, 243, 251);
local Color3_fromRGB_ret8 = Color3.fromRGB(39, 41, 43);
local SourceSansBold = Enum.Font.SourceSansBold;
local Highway = Enum.Font.Highway;
local u2 = { "EnergyTitle", "EnergyBar", "GatherTitle", "GatherLabel", "ConvertTitle", "ConvertLabel", "MovespeedTitle", "MovespeedLabel", "AttackTitle", "AttackLabel" };
local u3 = nil;
local u4 = 306;
local u5 = 1;
local u6 = nil;
local u7 = 45;
local u8 = 4;
local u9 = "Stats";
local u10 = nil;
local u11 = nil;
local u12 = nil;
local u13 = nil;
local u14 = {};
local u15 = false;
local u16 = nil;

local function px(p17) -- Line: 124
    -- upvalues: u5 (ref)
    return math.floor(p17 * u5 + 0.5);
end;

local function tint(p18) -- Line: 129
    return p18:Lerp(Color3.new(1, 1, 1), 0.1);
end;

local function getCandidates() -- Line: 134
    -- upvalues: u16 (ref), EggTypes (copy)
    if u16 then
        return u16;
    end;

    u16 = {};

    for _, v in ipairs(EggTypes:GetOrderedNames()) do
        local v19 = EggTypes.Get(v);

        if v19 and (v19.TreatValue or (v19.Transform or v19.WaxEffect)) and not (v19.TrueEgg or (v19.Hidden or v19.HideRow)) then
            table.insert(u16, v);
        end;
    end;

    return u16;
end;

local function getCell(p20, p21) -- Line: 160
    local LocalPlayerHoneycomb = require(game.ReplicatedStorage.HoneycombTools).GetLocalPlayerHoneycomb();

    if LocalPlayerHoneycomb then
        LocalPlayerHoneycomb = LocalPlayerHoneycomb:FindFirstChild("Cells");
    end;

    if LocalPlayerHoneycomb then
        LocalPlayerHoneycomb = LocalPlayerHoneycomb:FindFirstChild("C" .. p20 .. "," .. p21);
    end;

    local v22;

    if LocalPlayerHoneycomb then
        v22 = LocalPlayerHoneycomb:FindFirstChild("CellType");
    else
        v22 = LocalPlayerHoneycomb;
    end;

    if v22 then
        return LocalPlayerHoneycomb, v22.Value;
    end;

    return nil;
end;

local u23 = nil;

local function useItem(u24) -- Line: 181
    -- upvalues: u15 (ref), u11 (ref), u12 (ref), getCell (copy), u3 (ref), u13 (ref), u23 (ref)
    if u15 then
        return;
    end;

    local u25 = u11;
    local u26 = u12;

    if not (u25 and u26) then
        return;
    end;

    u15 = true;
    local success, result = pcall(function() -- Line: 193
        -- upvalues: getCell (ref), u25 (copy), u26 (copy), u24 (copy), u3 (ref)
        local HoneycombTools = require(game.ReplicatedStorage.HoneycombTools);
        local v27, v28 = getCell(u25, u26);

        if not v27 then
            return;
        end;

        local v29 = HoneycombTools.BuildEditor(u24, u3);

        if not v29.CanUseOn(v28, u25, u26) then
            return;
        end;

        local _, v30 = v29.ConstructCell(u24, u25, u26, {
            Eligable = true,
            Body = v27,
            Type = v28,
            X = u25,
            Y = u26
        });

        if v30 then
            require(game.ReplicatedStorage.Gui.QuestMenu).Update();
        end;

        require(game.ReplicatedStorage.Gui.EggMenu).Update();
    end);
    u15 = false;

    if not success then
        warn("BeeInspectorItems could not use " .. tostring(u24) .. ": " .. tostring(result));
    end;

    u13 = nil;
    u23();
end;

local function paintTab(p31, p32) -- Line: 229
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy)
    p31.BackgroundColor3 = (p32 and Color3_fromRGB_ret or Color3_fromRGB_ret2):Lerp(Color3.new(1, 1, 1), 0.1);
    p31.TextColor3 = p32 and Color3_fromRGB_ret5 or Color3_fromRGB_ret6;
    p31.TextStrokeTransparency = p32 and 1 or 0.2;
end;

local function makeTab(p33, p34, p35, p36) -- Line: 238
    -- upvalues: Color3_fromRGB_ret4 (copy), Highway (copy), Translate (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = p33;
    TextButton.AutoButtonColor = false;
    TextButton.AutoLocalize = false;
    TextButton.BorderColor3 = Color3_fromRGB_ret4;
    TextButton.BorderSizePixel = p36;
    TextButton.Position = UDim2.new(p35 * 0.5, 0, 1, p36);
    TextButton.Size = UDim2.new(0.5, 0, 0.07387862796833773, 0);
    TextButton.Font = Highway;
    TextButton.Text = Translate(p34);
    TextButton.TextScaled = true;
    TextButton.TextStrokeColor3 = Color3.new(0, 0, 0);
    TextButton.ZIndex = 2;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingTop = UDim.new(0.09999999999999998, 0);
    UIPadding.PaddingBottom = UDim.new(0.09999999999999998, 0);
    UIPadding.Parent = TextButton;

    return TextButton;
end;

local function makeTile(u37) -- Line: 268
    -- upvalues: EggTypes (copy), Color3_fromRGB_ret2 (copy), u7 (ref), u5 (ref), SourceSansBold (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret8 (copy), TweenService (copy), Color3_fromRGB_ret3 (copy), MouseoverBox (copy), useItem (copy), u6 (ref)
    local v38 = EggTypes.Get(u37);
    local TextButton = Instance.new("TextButton");
    TextButton.Name = u37;
    TextButton.AutoButtonColor = false;
    TextButton.Text = "";
    TextButton.BackgroundColor3 = Color3_fromRGB_ret2:Lerp(Color3.new(1, 1, 1), 0.1);
    TextButton.BorderSizePixel = 0;
    TextButton.Size = UDim2.fromOffset(u7, u7);
    TextButton.ZIndex = 4;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, (math.floor(8 * u5 + 0.5)));
    UICorner.Parent = TextButton;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Icon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromScale(0.84, 0.84);
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Image = v38.Icon or "";
    ImageLabel.ZIndex = 5;
    ImageLabel.Parent = TextButton;
    require(game.ReplicatedStorage.Gui.EggBeeFace).Attach(ImageLabel, u37);
    local math_floor_ret = math.floor(2 * u5 + 0.5);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Count";
    TextLabel.AutoLocalize = false;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AnchorPoint = Vector2.new(1, 1);
    TextLabel.Position = UDim2.new(1, -math_floor_ret, 1, 0);
    TextLabel.Size = UDim2.new(1, -math_floor_ret * 2, 0, (math.floor(16 * u5 + 0.5)));
    TextLabel.Font = SourceSansBold;
    TextLabel.TextScaled = true;
    TextLabel.TextColor3 = Color3_fromRGB_ret7;
    TextLabel.TextStrokeColor3 = Color3.new(0, 0, 0);
    TextLabel.TextStrokeTransparency = 0;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel.ZIndex = 6;
    TextLabel.Parent = TextButton;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret8;
    UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
    UIStroke.Thickness = math.max(1.5, u5 * 1.5);
    UIStroke.Parent = TextLabel;
    local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    TextButton.MouseEnter:Connect(function() -- Line: 329
        -- upvalues: TweenService (ref), TextButton (copy), TweenInfo_new_ret (copy), Color3_fromRGB_ret3 (ref)
        TweenService:Create(TextButton, TweenInfo_new_ret, {
            BackgroundColor3 = Color3_fromRGB_ret3:Lerp(Color3.new(1, 1, 1), 0.1)
        }):Play();
    end);
    TextButton.MouseLeave:Connect(function() -- Line: 332
        -- upvalues: TweenService (ref), TextButton (copy), TweenInfo_new_ret (copy), Color3_fromRGB_ret2 (ref)
        TweenService:Create(TextButton, TweenInfo_new_ret, {
            BackgroundColor3 = Color3_fromRGB_ret2:Lerp(Color3.new(1, 1, 1), 0.1)
        }):Play();
    end);
    MouseoverBox.Register(TextButton, v38.DisplayName or u37);
    TextButton.MouseButton1Click:Connect(function() -- Line: 339
        -- upvalues: useItem (ref), u37 (copy)
        useItem(u37);
    end);
    TextButton.Parent = u6.Scroll;

    return {
        Obj = TextButton,
        Count = TextLabel
    };
end;

local function showItems(p39) -- Line: 350
    -- upvalues: u14 (ref), u7 (ref), u8 (ref), makeTile (copy), u6 (ref)
    local v40 = {};

    for _, v in ipairs(p39) do
        v40[v] = true;
    end;

    for i, v in pairs(u14) do
        if not v40[i] then
            v.Obj:Destroy();
            u14[i] = nil;
        end;
    end;

    local v41 = u7 + u8;

    for i, v in ipairs(p39) do
        local v42 = u14[v];

        if not v42 then
            v42 = makeTile(v);
            u14[v] = v42;
        end;

        v42.Obj.Position = UDim2.fromOffset((i - 1) % 6 * v41, math.floor((i - 1) / 6) * v41);
    end;

    local math_ceil_ret = math.ceil(#p39 / 6);
    u6.Scroll.CanvasSize = UDim2.fromOffset(0, (math.max(0, math_ceil_ret * v41 - u8)));
    u6.Nothing.Visible = #p39 == 0;
end;

u23 = function() -- Line: 385, Name: refresh
    -- upvalues: u6 (ref), u9 (ref), u10 (ref), u11 (ref), u12 (ref), ClientStatCache (copy), getCell (copy), BeeStats (copy), getCandidates (copy), u13 (ref), u3 (ref), showItems (copy), u14 (ref)
    if not (u6 and (u9 == "Use" and (u10 and (u11 and u12)))) then
        return;
    end;

    local v43 = ClientStatCache:Get();

    if v43 then
        v43 = v43.Eggs;
    end;

    if not v43 then
        return;
    end;

    local v44, u45 = getCell(u11, u12);
    local v46 = {};
    local v47 = tostring(u45);
    local v48 = tostring(u10.Type);
    local v49 = tostring(BeeStats.HasTrait(u10, "Gifted"));
    local v50 = BeeStats.GetBeequip(u10) ~= nil;
    v46[1], v46[2], v46[3], v46[4], v46[5], v46[6] = u11, u12, v47, v48, v49, tostring(v50);
    local v51 = {};

    for _, v in ipairs((getCandidates())) do
        local v52 = v43[v];

        if v52 and v52 > 0 then
            table.insert(v51, v);
            table.insert(v46, v);
        end;
    end;

    local table_concat_ret = table.concat(v46, "|");

    if table_concat_ret ~= u13 then
        u13 = table_concat_ret;
        local v53 = {};

        if v44 then
            local HoneycombTools = require(game.ReplicatedStorage.HoneycombTools);

            for _, v in ipairs(v51) do
                local success, result = pcall(function() -- Line: 422
                    -- upvalues: HoneycombTools (copy), v (copy), u3 (ref), u45 (copy), u11 (ref), u12 (ref)
                    return HoneycombTools.BuildEditor(v, u3).CanUseOn(u45, u11, u12);
                end);

                if success and result then
                    table.insert(v53, v);
                end;
            end;
        end;

        showItems(v53);
    end;

    for i, v in pairs(u14) do
        v.Count.Text = "x" .. tostring(v43[i] or 0);
    end;
end;

local function showTab(p54) -- Line: 442
    -- upvalues: u9 (ref), u6 (ref), u3 (ref), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), u2 (copy), u13 (ref), u23 (ref)
    u9 = p54;

    if not (u6 and u3) then
        return;
    end;

    local v55 = u9 == "Use";
    local StatsTab = u6.StatsTab;
    local v56 = not v55;
    StatsTab.BackgroundColor3 = (v56 and Color3_fromRGB_ret or Color3_fromRGB_ret2):Lerp(Color3.new(1, 1, 1), 0.1);
    StatsTab.TextColor3 = v56 and Color3_fromRGB_ret5 or Color3_fromRGB_ret6;
    StatsTab.TextStrokeTransparency = v56 and 1 or 0.2;
    local UseTab = u6.UseTab;
    UseTab.BackgroundColor3 = (v55 and Color3_fromRGB_ret or Color3_fromRGB_ret2):Lerp(Color3.new(1, 1, 1), 0.1);
    UseTab.TextColor3 = v55 and Color3_fromRGB_ret5 or Color3_fromRGB_ret6;
    UseTab.TextStrokeTransparency = v55 and 1 or 0.2;
    local DescBackground = u3:FindFirstChild("DescBackground");

    if DescBackground then
        for _, v in ipairs(u2) do
            local v57 = DescBackground:FindFirstChild(v);

            if v57 then
                v57.Visible = not v55;
            end;
        end;
    end;

    u6.Area.Visible = v55;

    if v55 then
        u13 = nil;
        u23();
    end;
end;

local function build() -- Line: 473
    -- upvalues: u3 (ref), u14 (ref), u13 (ref), u8 (ref), u5 (ref), u7 (ref), makeTab (copy), Color3_fromRGB_ret4 (copy), Highway (copy), Color3_fromRGB_ret5 (copy), Translate (copy), u6 (ref), showTab (copy), u4 (ref)
    for _, v in ipairs({ "StatsTab", "UseItemTab", "UseItemArea" }) do
        local v58 = u3:FindFirstChild(v);

        if v58 then
            v58:Destroy();
        end;
    end;

    u14 = {};
    u13 = nil;
    local DescBackground = u3:FindFirstChild("DescBackground");
    local v59 = DescBackground and DescBackground.BorderSizePixel or 2;
    u8 = math.floor(4 * u5 + 0.5);
    local v60 = (math.floor(292 * u5 + 0.5) - u8 * 5) / 6;
    u7 = math.floor(v60);
    local v61 = makeTab("StatsTab", "Stats", 0, v59);
    local v62 = makeTab("UseItemTab", "Use Item", 1, v59);
    local Frame = Instance.new("Frame");
    Frame.Name = "UseItemArea";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Position = UDim2.fromScale(0.02287581699346405, 0.5857519788918206);
    Frame.Size = UDim2.fromOffset(math.floor(298 * u5 + 0.5), u7 * 3 + u8 * 2);
    Frame.Visible = false;
    Frame.ZIndex = 3;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = Frame;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Shield";
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.Text = "";
    TextButton.ZIndex = 3;
    TextButton.Parent = Frame;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Items";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.Size = UDim2.fromScale(1, 1);
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0);
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    local math_floor_ret = math.floor(4 * u5 + 0.5);
    ScrollingFrame.ScrollBarThickness = math.max(2, math_floor_ret);
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret4;
    ScrollingFrame.VerticalScrollBarInset = Enum.ScrollBarInset.None;
    ScrollingFrame.ZIndex = 4;
    ScrollingFrame.Parent = Frame;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Nothing";
    TextLabel.AutoLocalize = false;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Size = UDim2.new(0, math.floor(292 * u5 + 0.5), 1, 0);
    TextLabel.Font = Highway;
    local math_floor_ret2 = math.floor(17 * u5 + 0.5);
    TextLabel.TextSize = math.max(9, math_floor_ret2);
    TextLabel.TextColor3 = Color3_fromRGB_ret5;
    TextLabel.TextTransparency = 0.5;
    TextLabel.TextWrapped = true;
    TextLabel.Text = Translate("(No items for this bee)");
    TextLabel.Visible = false;
    TextLabel.ZIndex = 4;
    TextLabel.Parent = Frame;
    u6 = {
        StatsTab = v61,
        UseTab = v62,
        Area = Frame,
        Scale = UIScale,
        Scroll = ScrollingFrame,
        Nothing = TextLabel
    };
    v61.MouseButton1Click:Connect(function() -- Line: 550
        -- upvalues: showTab (ref)
        showTab("Stats");
    end);
    v62.MouseButton1Click:Connect(function() -- Line: 553
        -- upvalues: showTab (ref)
        showTab("Use");
    end);
    local u63 = u3;

    local function follow() -- Line: 559
        -- upvalues: UIScale (copy), u63 (copy), u4 (ref)
        UIScale.Scale = math.max(0.001, u63.AbsoluteSize.X / u4);
    end;

    u63:GetPropertyChangedSignal("AbsoluteSize"):Connect(follow);
    UIScale.Scale = math.max(0.001, u63.AbsoluteSize.X / u4);
    v61.Parent = u3;
    v62.Parent = u3;
    Frame.Parent = u3;
end;

function v1.Init(p64, p65) -- Line: 575
    -- upvalues: u3 (ref), u4 (ref), ScreenInfo (copy), u5 (ref), build (copy), showTab (copy), u9 (ref)
    if not p64 then
        return;
    end;

    u3 = p64;
    u4 = p65 and p65.X.Offset or 0;

    if u4 <= 0 then
        u4 = 306 * ScreenInfo.GetTileScale();
    end;

    u5 = u4 / 306;
    build();
    showTab(u9);
end;

function v1.Update(p66, p67, p68) -- Line: 596
    -- upvalues: u6 (ref), u10 (ref), u11 (ref), u12 (ref), u9 (ref), u23 (ref)
    if not u6 then
        return;
    end;

    u10 = p66;
    u11 = p67;
    u12 = p68;

    if u9 == "Use" then
        u23();
    end;
end;

function v1.BoxOpened() -- Line: 613
    -- upvalues: u6 (ref)
    if u6 then
    end;
end;

function v1.BoxClosed() -- Line: 624
    -- upvalues: u10 (ref), u11 (ref), u12 (ref)
    u10 = nil;
    u11 = nil;
    u12 = nil;
end;

return v1;