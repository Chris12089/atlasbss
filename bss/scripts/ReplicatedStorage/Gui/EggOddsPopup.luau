-- Decompiled with Potassium's decompiler.

local u1 = {};
local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
local EggTypes = require(game.ReplicatedStorage.EggTypes);
local EggOdds = require(game.ReplicatedStorage.EggOdds);
local EggOddsText = require(game.ReplicatedStorage.EggOddsText);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local ContextActionService = game:GetService("ContextActionService");
local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local Value = game.ReplicatedStorage.Gui.ShopMenu:WaitForChild("Color").Value;
local Row = game.ReplicatedStorage.Gui.ShopMenu:WaitForChild("Row");
local u2 = Row.BackgroundColor3:Lerp(Row:WaitForChild("BuyButton").BackgroundColor3, 0.5);
local Color3_fromRGB_ret = Color3.fromRGB(27, 42, 53);
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;

local function uiScale() -- Line: 42
    -- upvalues: ScreenInfo (copy)
    return math.max(0.8, ScreenInfo.GetTileScale());
end;

local function makeLabel(p9, p10, p11) -- Line: 47
    -- upvalues: Color3_fromRGB_ret (copy), ScreenInfo (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = p11 or Enum.Font.SourceSans;
    TextLabel.Text = p9;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextSize = p10 * math.max(0.8, ScreenInfo.GetTileScale());
    TextLabel.TextWrapped = true;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.Size = UDim2.new(1, 0, 0, 0);
    TextLabel.AutomaticSize = Enum.AutomaticSize.Y;
    TextLabel.Selectable = false;

    return TextLabel;
end;

local function makeCellLabel(p12, p13, p14) -- Line: 66
    -- upvalues: makeLabel (copy), ScreenInfo (copy)
    local v15 = makeLabel(p12, 15, Enum.Font.SourceSansBold);
    v15.AutomaticSize = Enum.AutomaticSize.None;
    v15.TextXAlignment = Enum.TextXAlignment.Center;
    v15.TextWrapped = false;
    v15.TextScaled = true;
    v15.Position = UDim2.new(0, 3, 0, p13);
    v15.Size = UDim2.new(1, -6, 0, p14);
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = 15 * math.max(0.8, ScreenInfo.GetTileScale());
    UITextSizeConstraint.Parent = v15;

    return v15;
end;

local function makeBeeCell(p16, p17) -- Line: 85
    -- upvalues: ScreenInfo (copy), BeeTypes (copy), makeCellLabel (copy), EggOdds (copy)
    local math_max_ret = math.max(0.8, ScreenInfo.GetTileScale());
    local v18 = 16 * math_max_ret;
    local v19 = 52 * math_max_ret;
    local v20 = 3 + v18 + 2;
    local v21 = BeeTypes:Get(p16.BeeType);
    local Frame = Instance.new("Frame");
    Frame.Name = p16.BeeType;
    Frame.LayoutOrder = p17;
    Frame.BackgroundColor3 = v21.ColorType3:lerp(Color3.new(1, 1, 1), 0.6);
    Frame.BorderSizePixel = 0;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 4);
    UICorner.Parent = Frame;
    local v22 = makeCellLabel(p16.BeeType .. " Bee", 3, v18);
    v22.Name = "TypeName";
    v22.Parent = Frame;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Icon";
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0);
    ImageLabel.Image = v21.FaceOutline;
    ImageLabel.ImageColor3 = v21.FaceColor;
    ImageLabel.BackgroundColor3 = v21.BodyColor;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Position = UDim2.new(0.5, 0, 0, v20);
    ImageLabel.Size = UDim2.new(0, v19, 0, v19);
    ImageLabel.Parent = Frame;
    local v23 = makeCellLabel(EggOdds.FormatPercent(p16.Chance), v20 + v19 + 2, v18);
    v23.Name = "Chance";
    v23.AutoLocalize = false;
    v23.Parent = Frame;

    if p16.Chance <= 0 then
        Frame.BackgroundTransparency = 0.5;
        ImageLabel.ImageTransparency = 0.55;
        ImageLabel.BackgroundTransparency = 0.55;
        v22.TextTransparency = 0.4;
        v23.TextTransparency = 0.4;
    end;

    return Frame;
end;

local function makeRarityGrid(p24, p25) -- Line: 137
    -- upvalues: ScreenInfo (copy)
    local math_max_ret = math.max(0.8, ScreenInfo.GetTileScale());
    local Frame = Instance.new("Frame");
    Frame.Name = p24 .. "Grid";
    Frame.LayoutOrder = p25;
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.new(1, 0, 0, 0);
    Frame.AutomaticSize = Enum.AutomaticSize.Y;
    local UIGridLayout = Instance.new("UIGridLayout");
    UIGridLayout.CellPadding = UDim2.new(0, 5, 0, 5);
    UIGridLayout.CellSize = UDim2.new(0, 84 * math_max_ret, 0, 3 + 16 * math_max_ret + 2 + 52 * math_max_ret + 2 + 16 * math_max_ret + 3);
    UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIGridLayout.Parent = Frame;

    return Frame;
end;

local function makeRarityHeader(p26, p27, p28, p29) -- Line: 159
    -- upvalues: Color3_fromRGB_ret (copy), ScreenInfo (copy), makeLabel (copy), EggOddsText (copy), EggOdds (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = p26 .. "Header";
    Frame.LayoutOrder = p29;
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.new(1, 0, 0, 26 * math.max(0.8, ScreenInfo.GetTileScale()));
    local v30 = makeLabel(EggOddsText.GetRarityHeader(p26), 18, Enum.Font.SourceSansBold);
    v30.AutoLocalize = not EggOddsText.IsKorean();
    v30.AutomaticSize = Enum.AutomaticSize.None;
    v30.TextColor3 = p28;
    v30.Position = UDim2.new(0, 8, 0, 0);
    v30.Size = UDim2.new(0.6, -8, 1, 0);
    v30.Parent = Frame;
    local v31 = makeLabel(EggOdds.FormatPercent(p27), 18, Enum.Font.SourceSansBold);
    v31.AutoLocalize = false;
    v31.AutomaticSize = Enum.AutomaticSize.None;
    v31.TextColor3 = Color3.new(1, 1, 1);
    v31.TextXAlignment = Enum.TextXAlignment.Right;
    v31.Position = UDim2.new(0.6, 0, 0, 0);
    v31.Size = UDim2.new(0.4, -8, 1, 0);
    v31.Parent = Frame;

    return Frame;
end;

local function applyZIndex() -- Line: 190
    -- upvalues: u3 (ref)
    for _, descendant in ipairs(u3:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = 10;
        end;
    end;
end;

local function getSignature(p32) -- Line: 201
    local v33 = {};

    for i, v in ipairs(p32) do
        v33[i] = v.BeeType .. "=" .. v.Chance;
    end;

    return table.concat(v33, ",");
end;

local function fillContent(p34, p35) -- Line: 212
    -- upvalues: u6 (ref), EggOdds (copy), makeLabel (copy), EggOddsText (copy), BeeTypes (copy), makeRarityHeader (copy), makeRarityGrid (copy), makeBeeCell (copy), applyZIndex (copy)
    local CanvasPosition = u6.CanvasPosition;

    for _, child in ipairs(u6:GetChildren()) do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;

    local u36 = 0;

    local function nextOrder() -- Line: 223
        -- upvalues: u36 (ref)
        u36 = u36 + 1;

        return u36;
    end;

    for _, v in ipairs(EggOdds.GetNotes(p34)) do
        local v37 = makeLabel(v, 15, Enum.Font.SourceSansBold);
        v37.Name = "Note";
        v37.AutoLocalize = not EggOddsText.IsKorean();
        u36 = u36 + 1;
        v37.LayoutOrder = u36;
        v37.Parent = u6;
    end;

    local v38 = {};

    for _, v in ipairs(p35) do
        v38[v.Rarity] = (v38[v.Rarity] or 0) + v.Chance;
    end;

    local v39 = nil;
    local v40 = nil;

    for _, v in ipairs(p35) do
        if v.Rarity ~= v39 then
            v39 = v.Rarity;
            local RarityColor3 = BeeTypes:Get(v.BeeType).RarityColor3;
            u36 = u36 + 1;
            makeRarityHeader(v.Rarity, v38[v.Rarity], RarityColor3, u36).Parent = u6;
            u36 = u36 + 1;
            v40 = makeRarityGrid(v.Rarity, u36);
            v40.Parent = u6;
        end;

        u36 = u36 + 1;
        makeBeeCell(v, u36).Parent = v40;
    end;

    applyZIndex();
    u6.CanvasPosition = CanvasPosition;
end;

local function refresh() -- Line: 261
    -- upvalues: u7 (ref), EggOdds (copy), ClientStatCache (copy), getSignature (copy), u8 (ref), fillContent (copy)
    if not u7 then
        return;
    end;

    local Chances = EggOdds.GetChances(u7, ClientStatCache:Get("Honeycomb"));
    local v41 = getSignature(Chances);

    if v41 == u8 then
        return;
    end;

    u8 = v41;
    fillContent(u7, Chances);
end;

local function layoutPanel() -- Line: 276
    -- upvalues: u3 (ref), ScreenInfo (copy), u4 (ref)
    local AbsoluteSize = u3.AbsoluteSize;
    local AbsolutePosition = u3.AbsolutePosition;
    local Menus = ScreenInfo.GetScreenGui():FindFirstChild("Menus");

    if Menus then
        Menus = Menus:FindFirstChild("Children");
    end;

    if Menus then
        Menus = Menus:FindFirstChild("Shop");
    end;

    local math_min_ret = math.min(392, AbsoluteSize.Y * 0.525);

    if Menus then
        local v42 = Menus:FindFirstChild("Content") or Menus;
        local v43 = v42.AbsolutePosition.X + v42.AbsoluteSize.X + 12 - AbsolutePosition.X;
        local v44 = v42.AbsolutePosition.Y - AbsolutePosition.Y;
        local v45 = AbsoluteSize.X - v43 - 8;

        if v45 >= 240 then
            u4.AnchorPoint = Vector2.new(0, 0);
            u4.Position = UDim2.new(0, v43, 0, v44);
            u4.Size = UDim2.new(0, math.min(480, v45), 0, (math.min(math_min_ret, AbsoluteSize.Y - v44 - 8)));

            return;
        end;
    end;

    u4.AnchorPoint = Vector2.new(0.5, 0.5);
    u4.Position = UDim2.new(0.5, 0, 0.5, 0);
    u4.Size = UDim2.new(0, math.min(480, AbsoluteSize.X - 16), 0, math_min_ret);
end;

local function create() -- Line: 314
    -- upvalues: ScreenInfo (copy), u3 (ref), u1 (copy), u4 (ref), u2 (copy), Value (copy), u5 (ref), makeLabel (copy), u6 (ref), Color3_fromRGB_ret (copy), layoutPanel (copy), applyZIndex (copy)
    local math_max_ret = math.max(0.8, ScreenInfo.GetTileScale());
    u3 = Instance.new("Frame");
    u3.Name = "EggOddsPopup";
    u3.BackgroundTransparency = 1;
    u3.Size = UDim2.new(1, 0, 1, 0);
    u3.Visible = false;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Backdrop";
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundColor3 = Color3.new(0, 0, 0);
    TextButton.BackgroundTransparency = 0.5;
    TextButton.BorderSizePixel = 0;
    TextButton.Modal = true;
    TextButton.Selectable = false;
    TextButton.Text = "";
    TextButton.Position = UDim2.new(-1, 0, -1, -40);
    TextButton.Size = UDim2.new(3, 0, 3, 0);
    TextButton.Parent = u3;
    TextButton.Activated:Connect(u1.Close);
    u4 = Instance.new("Frame");
    u4.Name = "Panel";
    u4.Active = true;
    u4.BackgroundColor3 = u2;
    u4.BorderSizePixel = 0;
    u4.Parent = u3;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 8);
    UICorner.Parent = u4;
    local v46 = 40 * math_max_ret;
    local Frame = Instance.new("Frame");
    Frame.Name = "TitleBar";
    Frame.BackgroundColor3 = Value;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.new(1, 0, 0, v46);
    Frame.Parent = u4;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, 8);
    UICorner2.Parent = Frame;
    u5 = makeLabel("", 22, Enum.Font.SourceSansBold);
    u5.Name = "Title";
    u5.AutomaticSize = Enum.AutomaticSize.None;
    u5.Position = UDim2.new(0, 10, 0, 0);
    u5.Size = UDim2.new(1, -(v46 + 20), 1, 0);
    u5.Parent = Frame;
    local TextButton2 = Instance.new("TextButton");
    TextButton2.Name = "CloseButton";
    TextButton2.AnchorPoint = Vector2.new(1, 0.5);
    TextButton2.AutoLocalize = false;
    TextButton2.BackgroundColor3 = Color3.fromRGB(201, 39, 28);
    TextButton2.BorderSizePixel = 0;
    TextButton2.Font = Enum.Font.SourceSansBold;
    TextButton2.Text = "X";
    TextButton2.TextColor3 = Color3.new(1, 1, 1);
    TextButton2.TextSize = 22 * math_max_ret;
    TextButton2.Position = UDim2.new(1, -6, 0.5, 0);
    TextButton2.Size = UDim2.new(0, v46 - 10, 0, v46 - 10);
    TextButton2.Parent = Frame;
    TextButton2.Activated:Connect(u1.Close);
    u6 = Instance.new("ScrollingFrame");
    u6.Name = "Content";
    u6.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    u6.BackgroundTransparency = 1;
    u6.BorderSizePixel = 0;
    u6.CanvasSize = UDim2.new(0, 0, 0, 0);
    u6.Position = UDim2.new(0, 0, 0, v46);
    u6.ScrollBarImageColor3 = Color3_fromRGB_ret;
    u6.ScrollBarThickness = 8;
    u6.ScrollingDirection = Enum.ScrollingDirection.Y;
    u6.Size = UDim2.new(1, 0, 1, -v46);
    u6.Parent = u4;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingTop = UDim.new(0, 8);
    UIPadding.PaddingBottom = UDim.new(0, 8);
    UIPadding.PaddingLeft = UDim.new(0, 8);
    UIPadding.PaddingRight = UDim.new(0, 14);
    UIPadding.Parent = u6;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.Padding = UDim.new(0, 4);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = u6;
    u3.Parent = ScreenInfo.GetScreenGui();
    u3:GetPropertyChangedSignal("AbsoluteSize"):Connect(layoutPanel);
    applyZIndex();
end;

function u1.Show(p47) -- Line: 418
    -- upvalues: EggTypes (copy), u3 (ref), create (copy), u7 (ref), u8 (ref), u5 (ref), EggOddsText (copy), u6 (ref), layoutPanel (copy), EggOdds (copy), ClientStatCache (copy), getSignature (copy), fillContent (copy), UserInputService (copy), ContextActionService (copy), u1 (copy), GuiService (copy)
    local v48 = EggTypes.Get(p47);

    if not v48 then
        return;
    end;

    if not (u3 and u3.Parent) then
        create();
    end;

    u7 = p47;
    u8 = nil;
    u5.AutoLocalize = not EggOddsText.IsKorean();
    u5.Text = EggOddsText.Get("ChancesTitle", EggOddsText.GetEggName(p47, v48.DisplayName));
    u6.CanvasPosition = Vector2.new(0, 0);
    u3.Visible = true;
    layoutPanel();

    if u7 then
        local Chances = EggOdds.GetChances(u7, ClientStatCache:Get("Honeycomb"));
        local v49 = getSignature(Chances);

        if v49 ~= u8 then
            u8 = v49;
            fillContent(u7, Chances);
        end;
    end;

    if UserInputService.GamepadEnabled then
        ContextActionService:BindActionAtPriority("EggOddsPopupClose", function(p50, p51, p52) -- Line: 439
            -- upvalues: u1 (ref)
            if p51 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            u1.Close();

            return Enum.ContextActionResult.Sink;
        end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.ButtonB);
        GuiService.SelectedObject = u6;
    end;
end;

function u1.Close() -- Line: 451
    -- upvalues: u7 (ref), u8 (ref), u3 (ref), ContextActionService (copy), GuiService (copy), u6 (ref)
    if not u7 then
        return;
    end;

    u7 = nil;
    u8 = nil;

    if u3 then
        u3.Visible = false;
    end;

    ContextActionService:UnbindAction("EggOddsPopupClose");

    if GuiService.SelectedObject == u6 then
        GuiService.SelectedObject = nil;
    end;
end;

ClientStatCache:OnRefresh(refresh);

return u1;