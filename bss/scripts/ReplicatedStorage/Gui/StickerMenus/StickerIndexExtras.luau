-- Decompiled with Potassium's decompiler.

local u1 = {};
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local TextService = game:GetService("TextService");
local UserInputService = game:GetService("UserInputService");
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
u1.SEARCH_ENABLED = true;
u1.FOLDING_ENABLED = true;
local TileScale = ScreenInfo.GetTileScale();

local function px(p2) -- Line: 54
    -- upvalues: TileScale (copy)
    return math.floor(p2 * TileScale + 0.5);
end;

local Color3_fromRGB_ret = Color3.fromRGB(27, 42, 53);
local math_floor_ret = math.floor(128 * TileScale + 0.5);
local math_floor_ret2 = math.floor(22 * TileScale + 0.5);
local math_floor_ret3 = math.floor(4 * TileScale + 0.5);
local Color3_fromRGB_ret2 = Color3.fromRGB(156, 147, 48);
local Color3_fromRGB_ret3 = Color3.fromRGB(250, 248, 255);
local Color3_fromRGB_ret4 = Color3.fromRGB(236, 229, 160);
local math_floor_ret4 = math.floor(16 * TileScale + 0.5);
local math_max_ret = math.max(11, math_floor_ret4);
local math_floor_ret5 = math.floor(4 * TileScale + 0.5);
local math_floor_ret6 = math.floor(289 * TileScale + 0.5);
local math_floor_ret7 = math.floor(2 * TileScale + 0.5);
local Color3_fromRGB_ret5 = Color3.fromRGB(181, 171, 56);
local math_floor_ret8 = math.floor(22 * TileScale + 0.5);
local math_floor_ret9 = math.floor(8 * TileScale + 0.5);
local math_max_ret2 = math.max(1, 2 * TileScale);
local math_floor_ret10 = math.floor(5 * TileScale + 0.5);
local math_floor_ret11 = math.floor(18 * TileScale + 0.5);
local math_floor_ret12 = math.floor(15 * TileScale + 0.5);
local math_max_ret3 = math.max(10, math_floor_ret12);
local math_floor_ret13 = math.floor(3 * TileScale + 0.5);
local math_floor_ret14 = math.floor(24 * TileScale + 0.5);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 255, 255);
local math_floor_ret15 = math.floor(20 * TileScale + 0.5);
local math_floor_ret16 = math.floor(5 * TileScale + 0.5);
local math_floor_ret17 = math.floor(16 * TileScale + 0.5);
local math_max_ret4 = math.max(10, math_floor_ret17);
local math_floor_ret18 = math.floor(13 * TileScale + 0.5);
local math_max_ret5 = math.max(9, math_floor_ret18);
local math_floor_ret19 = math.floor(289 * TileScale + 0.5);
local Color3_fromRGB_ret7 = Color3.fromRGB(255, 255, 255);
local math_max_ret6 = math.max(2, 3 * TileScale);
local math_max_ret7 = math.max(4, 7 * TileScale);
local math_floor_ret20 = math.floor(6 * TileScale + 0.5);
local math_floor_ret21 = math.floor(1 * TileScale + 0.5);
local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local math_floor_ret22 = math.floor(60 * TileScale + 0.5);
local math_floor_ret23 = math.floor(12 * TileScale + 0.5);
local Color3_fromRGB_ret8 = Color3.fromRGB(255, 255, 255);
local u3 = {};
local u4 = nil;

local function tr(u5) -- Line: 138
    local success, result = pcall(function() -- Line: 140
        -- upvalues: u5 (copy)
        return require(game.ReplicatedStorage.Translate)(u5);
    end);

    if success and type(result) == "string" then
        return result;
    end;

    return u5;
end;

local function addCorner(p6, p7) -- Line: 148
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p7);
    UICorner.Parent = p6;

    return UICorner;
end;

local function makeLabel(p8, p9, p10, p11) -- Line: 155
    local TextLabel = Instance.new("TextLabel");
    TextLabel.AutoLocalize = false;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = p9;
    TextLabel.TextSize = p10;
    TextLabel.TextColor3 = p11;
    TextLabel.Text = p8;

    return TextLabel;
end;

local function endBuild() -- Line: 167
    -- upvalues: u4 (ref)
    local v12 = u4;
    u4 = nil;

    if not v12 then
        return;
    end;

    for _, v in ipairs(v12.Cleanup) do
        pcall(v);
    end;
end;

local function getSection(p13) -- Line: 182
    -- upvalues: u4 (ref)
    local v14 = u4.Sections[p13];

    if not v14 then
        v14 = {
            TitleRow = nil,
            Height = nil,
            Folded = false,
            Slide = nil,
            Type = p13,
            Rows = {}
        };
        u4.Sections[p13] = v14;
        table.insert(u4.SectionList, v14);
    end;

    return v14;
end;

local function shiftBelow(p15, p16) -- Line: 199
    -- upvalues: u4 (ref)
    if p16 == 0 then
        return;
    end;

    local Content = u4.Content;
    local v17 = u4.Order[p15.Rows[#p15.Rows]];

    if not (Content and v17) then
        return;
    end;

    for i, v in pairs(u4.Order) do
        if v17 < v and i.Parent == Content then
            i.Position = i.Position + UDim2.new(0, 0, 0, p16);
        end;
    end;

    Content.CanvasSize = Content.CanvasSize + UDim2.new(0, 0, 0, p16);
end;

local function slideBelow(u18, u19, p20, u21) -- Line: 221
    -- upvalues: shiftBelow (copy), u4 (ref), RunService (copy), TweenService (copy)
    if u18.Slide then
        u18.Slide.Finish();
    end;

    if p20 then
        shiftBelow(u18, u19);

        if u21 then
            u21();
        end;

        return;
    end;

    local u22 = u4;
    local os_clock_ret = os.clock();
    local u23 = 0;
    local u24 = nil;
    local u25 = {};

    local function stop() -- Line: 241
        -- upvalues: u24 (ref), u18 (copy), u25 (copy)
        if u24 then
            u24:Disconnect();
        end;

        if u18.Slide == u25 then
            u18.Slide = nil;
        end;
    end;

    function u25.Finish() -- Line: 246
        -- upvalues: u24 (ref), u18 (copy), u25 (copy), u4 (ref), u22 (copy), shiftBelow (ref), u19 (copy), u23 (ref), u21 (copy)
        if u24 then
            u24:Disconnect();
        end;

        if u18.Slide == u25 then
            u18.Slide = nil;
        end;

        if u4 ~= u22 then
            return;
        end;

        shiftBelow(u18, u19 - u23);
        u23 = u19;

        if u21 then
            u21();
        end;
    end;

    u18.Slide = u25;
    u24 = RunService.RenderStepped:Connect(function() -- Line: 255
        -- upvalues: u4 (ref), u22 (copy), u24 (ref), u18 (copy), u25 (copy), os_clock_ret (copy), TweenService (ref), u19 (copy), shiftBelow (ref), u23 (ref)
        if u4 ~= u22 then
            if u24 then
                u24:Disconnect();
            end;

            if u18.Slide == u25 then
                u18.Slide = nil;
            end;

            return;
        end;

        local v26 = (os.clock() - os_clock_ret) / 0.15;

        if v26 >= 1 then
            u25.Finish();

            return;
        end;

        local v27 = u19 * TweenService:GetValue(v26, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) + 0.5;
        local math_floor_ret24 = math.floor(v27);
        shiftBelow(u18, math_floor_ret24 - u23);
        u23 = math_floor_ret24;
    end);
end;

local function setFolded(u28, p29, p30) -- Line: 266
    -- upvalues: u3 (copy), slideBelow (copy)
    if u28.Folded == p29 then
        return;
    end;

    if not u28.Height or #u28.Rows <= 0 then
        return;
    end;

    if u28.Slide then
        u28.Slide.Finish();
    end;

    u28.Folded = p29;
    u3[u28.Type] = p29 or nil;

    if not p29 then
        slideBelow(u28, u28.Height, p30, function() -- Line: 286
            -- upvalues: u28 (copy)
            for _, v in ipairs(u28.Rows) do
                v.Visible = true;
            end;
        end);

        return;
    end;

    for _, v in ipairs(u28.Rows) do
        v.Visible = false;
    end;

    slideBelow(u28, -u28.Height, p30);
end;

local function findMatches(p31) -- Line: 299
    -- upvalues: u4 (ref)
    local v32 = {};

    for i, v in ipairs(u4.Tiles) do
        local v33 = i;
        local v34 = v;
        local v35 = nil;

        for _, v2 in ipairs(v.Names) do
            local string_find_ret = string.find(v2, p31, 1, true);

            if string_find_ret then
                local v36 = v2 == p31 and 1 or (string_find_ret == 1 and 2 or (not string.match(string.sub(v2, string_find_ret - 1, string_find_ret - 1), "%w") and 3 or 4));

                if not v35 or v36 < v35 then
                    v35 = v36;
                end;
            end;
        end;

        if v35 then
            table.insert(v32, {
                Entry = v34,
                Rank = v35,
                Order = v33
            });
        end;
    end;

    table.sort(v32, function(p37, p38) -- Line: 326
        if p37.Rank == p38.Rank then
            return p37.Order < p38.Order;
        end;

        return p37.Rank < p38.Rank;
    end);

    return v32;
end;

local function makeGlass(p39) -- Line: 334
    -- upvalues: math_floor_ret8 (copy), math_floor_ret10 (copy), math_floor_ret9 (copy), Color3_fromRGB_ret4 (copy), math_max_ret2 (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Glass";
    TextButton.AutoLocalize = false;
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.Selectable = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Size = UDim2.new(0, math_floor_ret8, 1, 0);
    TextButton.Parent = p39;
    local v40 = -math.floor(math_floor_ret10 * 0.3 + 0.5);
    local Frame = Instance.new("Frame");
    Frame.Name = "Ring";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.new(0.5, v40, 0.5, v40);
    Frame.Size = UDim2.new(0, math_floor_ret9, 0, math_floor_ret9);
    Frame.Parent = TextButton;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = Frame;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret4;
    UIStroke.Thickness = math_max_ret2;
    UIStroke.Parent = Frame;
    local v41 = (math_floor_ret9 / 2 + math_max_ret2 + math_floor_ret10 / 2) * 0.7071;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Handle";
    Frame2.BackgroundColor3 = Color3_fromRGB_ret4;
    Frame2.BorderSizePixel = 0;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.new(0.5, v40 + math.floor(v41 + 0.5), 0.5, v40 + math.floor(v41 + 0.5));
    local UDim2_new = UDim2.new;
    local math_floor_ret24 = math.floor(math_max_ret2 + 0.5);
    Frame2.Size = UDim2_new(0, math.max(2, math_floor_ret24), 0, math_floor_ret10);
    Frame2.Rotation = -45;
    Frame2.Parent = TextButton;

    return TextButton;
end;

local function makeSearch() -- Line: 386
    -- upvalues: u4 (ref), math_floor_ret2 (copy), Color3_fromRGB_ret2 (copy), math_floor_ret (copy), math_floor_ret3 (copy), math_floor_ret5 (copy), Color3_fromRGB_ret5 (copy), math_floor_ret7 (copy), makeGlass (copy), math_max_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), math_floor_ret8 (copy), math_floor_ret11 (copy), math_max_ret3 (copy), Color3_fromRGB_ret6 (copy), math_floor_ret13 (copy), math_floor_ret14 (copy), math_floor_ret16 (copy), math_floor_ret15 (copy), math_max_ret4 (copy), Color3_fromRGB_ret (copy), math_max_ret5 (copy), math_floor_ret21 (copy), math_floor_ret20 (copy), Color3_fromRGB_ret7 (copy), math_max_ret7 (copy), TweenService (copy), TweenInfo_new_ret (copy), math_max_ret6 (copy), math_floor_ret22 (copy), math_floor_ret23 (copy), TweenInfo_new_ret2 (copy), TextService (copy), math_floor_ret19 (copy), u3 (copy), shiftBelow (copy), findMatches (copy), UserInputService (copy)
    local u42 = u4;
    local Menu = u42.Menu;
    local Frame = Menu.Frame;
    local Content = u42.Content;

    if not (Frame and Content) then
        return;
    end;

    local u43 = Content:FindFirstChild("TradeListsRow") or Content:FindFirstChild("IndexSearchRow");

    if not u43 then
        return;
    end;

    local DisplayLookingFor = u43:FindFirstChild("DisplayLookingFor");
    local u44 = not DisplayLookingFor and 0 or DisplayLookingFor.Position.Y.Offset + math.floor((DisplayLookingFor.Size.Y.Offset - math_floor_ret2) / 2 + 0.5);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "IndexSearch";
    Frame2.Active = true;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame2.BorderSizePixel = 0;
    Frame2.Size = UDim2.new(0, math_floor_ret, 0, math_floor_ret2);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret3);
    UICorner.Parent = Frame2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "IndexSearchBand";
    Frame3.Active = true;
    Frame3.BackgroundColor3 = Content.BackgroundColor3;
    Frame3.BorderSizePixel = 0;
    Frame3.Position = UDim2.new(0, Content.Position.X.Offset, 0, Content.Position.Y.Offset);
    Frame3.Size = UDim2.new(0, math.floor(Content.Size.X.Offset - (Menu.ScrollBarThickness or 0) + 0.5), 0, math_floor_ret5 * 2 + math_floor_ret2);
    Frame3.Visible = false;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Line";
    Frame4.BackgroundColor3 = Color3_fromRGB_ret5;
    Frame4.BorderSizePixel = 0;
    Frame4.Position = UDim2.new(0, 0, 1, -math_floor_ret7);
    Frame4.Size = UDim2.new(1, 0, 0, math_floor_ret7);
    Frame4.Parent = Frame3;
    Frame3.Parent = Frame;

    local function place() -- Line: 437
        -- upvalues: u43 (copy), u44 (ref), Content (copy), math_floor_ret (ref), math_floor_ret5 (ref), Frame2 (copy), Frame3 (copy)
        local v45 = u43.Position.Y.Offset + u44 - Content.CanvasPosition.Y;
        local v46 = Content.Position.X.Offset + u43.Position.X.Offset + u43.Size.X.Offset - math_floor_ret;
        local v47 = Content.Position.Y.Offset + math.max(math_floor_ret5, v45);
        Frame2.Position = UDim2.new(0, v46, 0, v47);
        Frame3.Visible = v45 < math_floor_ret5;
    end;

    place();
    local v48 = makeGlass(Frame2);
    local TextBox = Instance.new("TextBox");
    TextBox.Name = "SearchField";
    TextBox.AutoLocalize = false;
    TextBox.BackgroundTransparency = 1;
    TextBox.BorderSizePixel = 0;
    TextBox.ClipsDescendants = true;
    TextBox.Font = Enum.Font.SourceSansBold;
    TextBox.TextSize = math_max_ret;
    TextBox.TextColor3 = Color3_fromRGB_ret3;
    TextBox.PlaceholderColor3 = Color3_fromRGB_ret4;
    local u49 = "Search";
    local success, result = pcall(function() -- Line: 140
        -- upvalues: u49 (copy)
        return require(game.ReplicatedStorage.Translate)(u49);
    end);
    TextBox.PlaceholderText = (not success or type(result) ~= "string") and "Search" or result;
    TextBox.Text = "";
    TextBox.ClearTextOnFocus = false;
    TextBox.TextXAlignment = Enum.TextXAlignment.Left;
    TextBox.Position = UDim2.new(0, math_floor_ret8, 0, 0);
    TextBox.Size = UDim2.new(1, -math_floor_ret8 - math_floor_ret11, 1, 0);
    TextBox.Parent = Frame2;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Clear";
    TextButton.AutoLocalize = false;
    TextButton.AutoButtonColor = false;
    TextButton.Selectable = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Font = Enum.Font.SourceSansBold;
    TextButton.TextSize = math_max_ret3;
    TextButton.TextColor3 = Color3_fromRGB_ret4;
    TextButton.Text = "X";
    TextButton.AnchorPoint = Vector2.new(1, 0);
    TextButton.Position = UDim2.new(1, 0, 0, 0);
    TextButton.Size = UDim2.new(0, math_floor_ret11, 1, 0);
    TextButton.Visible = false;
    TextButton.Parent = Frame2;
    local TextButton2 = Instance.new("TextButton");
    TextButton2.Name = "Result";
    TextButton2.AutoLocalize = false;
    TextButton2.Text = "";
    TextButton2.AutoButtonColor = false;
    TextButton2.Selectable = false;
    TextButton2.BackgroundColor3 = Color3_fromRGB_ret6;
    TextButton2.BackgroundTransparency = 0.08;
    TextButton2.BorderSizePixel = 0;
    TextButton2.AnchorPoint = Vector2.new(1, 0);
    TextButton2.Position = UDim2.new(1, 0, 1, math_floor_ret13);
    TextButton2.Size = UDim2.new(0, math_floor_ret, 0, math_floor_ret14);
    TextButton2.Visible = false;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, math_floor_ret3);
    UICorner2.Parent = TextButton2;
    TextButton2.Parent = Frame2;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Picture";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.AnchorPoint = Vector2.new(0, 0.5);
    ImageLabel.Position = UDim2.new(0, math_floor_ret16, 0.5, 0);
    ImageLabel.Size = UDim2.new(0, math_floor_ret15, 0, math_floor_ret15);
    ImageLabel.Parent = TextButton2;
    local Highway = Enum.Font.Highway;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.AutoLocalize = false;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret4;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.Name = "StickerName";
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.Parent = TextButton2;
    local SourceSansBold = Enum.Font.SourceSansBold;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.AutoLocalize = false;
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.BorderSizePixel = 0;
    TextLabel2.Font = SourceSansBold;
    TextLabel2.TextSize = math_max_ret5;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.Text = "";
    TextLabel2.Name = "Count";
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel2.TextTransparency = 0.3;
    TextLabel2.AnchorPoint = Vector2.new(1, 0);
    TextLabel2.Parent = TextButton2;
    Frame2.Parent = Frame;
    local u50 = "";
    local u51 = {};
    local u52 = 0;
    local u53 = nil;
    local u54 = false;
    local u55 = nil;
    local u56 = nil;

    local function readNames() -- Line: 534
        -- upvalues: u42 (copy)
        for _, v in ipairs(u42.Tiles) do
            if not v.Names then
                local Name = v.Def.Name;
                local success2, result2 = pcall(function() -- Line: 140
                    -- upvalues: Name (copy)
                    return require(game.ReplicatedStorage.Translate)(Name);
                end);

                if success2 then
                    if type(result2) ~= "string" then
                        result2 = Name;
                    end;
                else
                    result2 = Name;
                end;

                v.Shown = result2;
                v.Names = { string.lower(v.Def.Name) };

                if v.Shown ~= v.Def.Name then
                    table.insert(v.Names, string.lower(v.Shown));
                end;
            end;
        end;
    end;

    local function drawRing(p57) -- Line: 548
        -- upvalues: u53 (ref), math_floor_ret21 (ref), math_floor_ret20 (ref), Color3_fromRGB_ret7 (ref), math_max_ret7 (ref), TweenService (ref), TweenInfo_new_ret (ref), math_max_ret6 (ref)
        if u53 then
            u53:Destroy();
            u53 = nil;
        end;

        if not p57 then
            return;
        end;

        local Obj = p57.Tile:GetObj();

        if not (Obj and Obj.Parent) then
            return;
        end;

        u53 = Instance.new("Frame");
        u53.Name = "SearchRing";
        u53.BackgroundTransparency = 1;
        u53.BorderSizePixel = 0;
        u53.Position = UDim2.new(0, math_floor_ret21, 0, math_floor_ret21);
        u53.Size = UDim2.new(1, -2 * math_floor_ret21, 1, -2 * math_floor_ret21);
        u53.ZIndex = 10;
        local UICorner3 = Instance.new("UICorner");
        UICorner3.CornerRadius = UDim.new(0, math_floor_ret20);
        UICorner3.Parent = u53;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = Color3_fromRGB_ret7;
        UIStroke.Thickness = math_max_ret7;
        UIStroke.Transparency = 1;
        UIStroke.Parent = u53;
        u53.Parent = Obj;
        TweenService:Create(UIStroke, TweenInfo_new_ret, {
            Transparency = 0,
            Thickness = math_max_ret6
        }):Play();
    end;

    local function scrollTo(p58) -- Line: 576
        -- upvalues: Content (copy), u56 (ref), math_floor_ret22 (ref), math_floor_ret23 (ref), u55 (ref), TweenService (ref), TweenInfo_new_ret2 (ref)
        local Obj = p58.Tile:GetObj();

        if not (Obj and Obj.Parent) then
            return;
        end;

        local v59 = Obj;

        while Obj.Parent and Obj.Parent ~= Content do
            Obj = Obj.Parent;
        end;

        if Obj.Parent ~= Content then
            return;
        end;

        local v60 = Obj.Position.Y.Offset + (v59.AbsolutePosition.Y - Obj.AbsolutePosition.Y);
        local Y = Content.AbsoluteWindowSize.Y;
        local v61 = v60 - (u56 or Content.CanvasPosition.Y);

        if math_floor_ret22 <= v61 and v61 + v59.AbsoluteSize.Y <= Y - math_floor_ret23 then
            return;
        end;

        local math_max_ret8 = math.max(0, Content.CanvasSize.Y.Offset - Y);
        local math_floor_ret24 = math.floor(v60 - Y * 0.35 + 0.5);
        local math_clamp_ret = math.clamp(math_floor_ret24, 0, math_max_ret8);

        if u55 then
            u55:Cancel();
        end;

        u56 = math_clamp_ret;
        local u62 = TweenService:Create(Content, TweenInfo_new_ret2, {
            CanvasPosition = Vector2.new(0, math_clamp_ret)
        });
        u55 = u62;
        u62.Completed:Connect(function() -- Line: 605
            -- upvalues: u55 (ref), u62 (copy), u56 (ref)
            if u55 == u62 then
                u55 = nil;
                u56 = nil;
            end;
        end);
        u62:Play();
    end;

    local function drawResult() -- Line: 613
        -- upvalues: u50 (ref), u54 (ref), TextButton2 (copy), u51 (ref), u52 (ref), math_floor_ret16 (ref), ImageLabel (copy), math_floor_ret15 (ref), TextLabel (copy), TextLabel2 (copy), math_floor_ret14 (ref), TextService (ref), math_max_ret4 (ref), math_max_ret5 (ref), math_floor_ret (ref), math_floor_ret19 (ref)
        if u50 == "" or u54 then
            TextButton2.Visible = false;

            return;
        end;

        local v63 = u51[u52];
        local v64 = math_floor_ret16;

        if v63 then
            ImageLabel.Image = v63.Entry.Def.Image or "";
            ImageLabel.Visible = true;
            v64 = v64 + (math_floor_ret15 + math_floor_ret16);
            TextLabel.Text = v63.Entry.Shown;
            TextLabel2.Text = #u51 > 1 and u52 .. "/" .. #u51 or "";
        else
            ImageLabel.Visible = false;
            local u65 = "No Stickers match";
            local success2, result2 = pcall(function() -- Line: 140
                -- upvalues: u65 (copy)
                return require(game.ReplicatedStorage.Translate)(u65);
            end);
            TextLabel.Text = (not success2 or type(result2) ~= "string") and "No Stickers match" or result2;
            TextLabel2.Text = "";
        end;

        local Vector2_new_ret = Vector2.new(10000, math_floor_ret14);
        local v66 = TextService:GetTextSize(TextLabel.Text, math_max_ret4, TextLabel.Font, Vector2_new_ret).X + 2;
        local v67 = TextLabel2.Text == "" and 0 or TextService:GetTextSize(TextLabel2.Text, math_max_ret5, TextLabel2.Font, Vector2_new_ret).X + 2 + math_floor_ret16;
        local math_clamp_ret = math.clamp(v64 + v66 + v67 + math_floor_ret16, math_floor_ret, math_floor_ret19);
        TextButton2.Size = UDim2.new(0, math_clamp_ret, 0, math_floor_ret14);
        TextLabel.Position = UDim2.new(0, v64, 0, 0);
        TextLabel.Size = UDim2.new(0, math_clamp_ret - v64 - v67 - math_floor_ret16, 1, 0);
        TextLabel2.Position = UDim2.new(1, -math_floor_ret16, 0, 0);
        TextLabel2.Size = UDim2.new(0, math.max(0, v67 - math_floor_ret16), 1, 0);
        TextButton2.Visible = true;
    end;

    local function showCurrent() -- Line: 656
        -- upvalues: u51 (ref), u52 (ref), drawResult (copy), u53 (ref), u42 (copy), u3 (ref), shiftBelow (ref), drawRing (copy), scrollTo (copy)
        local v68 = u51[u52];
        drawResult();

        if not v68 then
            if u53 then
                u53:Destroy();
                u53 = nil;
            end;

            return;
        end;

        local u69 = u42.Sections[v68.Entry.Type];

        if u69 and (u69.Folded and (u69.Folded ~= false and (u69.Height and #u69.Rows > 0))) then
            if u69.Slide then
                u69.Slide.Finish();
            end;

            u69.Folded = false;
            u3[u69.Type] = nil;
            local Height = u69.Height;

            local function v70() -- Line: 286
                -- upvalues: u69 (copy)
                for _, v in ipairs(u69.Rows) do
                    v.Visible = true;
                end;
            end;

            if u69.Slide then
                u69.Slide.Finish();
            end;

            shiftBelow(u69, Height);

            if v70 then
                for _, v in ipairs(u69.Rows) do
                    v.Visible = true;
                end;
            end;
        end;

        drawRing(v68.Entry);
        scrollTo(v68.Entry);
    end;

    local function search() -- Line: 672
        -- upvalues: TextBox (copy), TextButton (copy), u50 (ref), u54 (ref), u51 (ref), u52 (ref), readNames (copy), findMatches (ref), showCurrent (copy)
        local Text = TextBox.Text;
        TextButton.Visible = Text ~= "";
        local string_lower_ret = string.lower((string.gsub(Text, "^%s*(.-)%s*$", "%1")));

        if string_lower_ret == u50 then
            return;
        end;

        u50 = string_lower_ret;
        u54 = false;

        if u50 == "" then
            u51 = {};
            u52 = 0;
        else
            readNames();
            u51 = findMatches(u50);
            u52 = #u51 > 0 and 1 or 0;
        end;

        showCurrent();
    end;

    local function step(p71) -- Line: 691
        -- upvalues: u51 (ref), u54 (ref), u52 (ref), showCurrent (copy)
        if #u51 < 2 then
            return;
        end;

        u54 = false;
        u52 = (u52 - 1 + p71) % #u51 + 1;
        showCurrent();
    end;

    local function choose() -- Line: 699
        -- upvalues: u51 (ref), u52 (ref), TextBox (copy), u54 (ref), drawResult (copy)
        local v72 = u51[u52];

        if not v72 then
            return;
        end;

        local Entry = v72.Entry;

        if TextBox.Text ~= Entry.Shown then
            TextBox.Text = Entry.Shown;
        end;

        u54 = true;
        drawResult();

        if Entry.Inspect then
            Entry.Inspect(Entry.File);
        end;
    end;

    local u73 = {};
    local PropertyChangedSignal = TextBox:GetPropertyChangedSignal("Text");
    table.insert(u73, PropertyChangedSignal:Connect(search));
    table.insert(u73, TextBox.FocusLost:Connect(function(p74) -- Line: 718
        -- upvalues: u51 (ref), u52 (ref), TextBox (copy), u54 (ref), drawResult (copy)
        if p74 then
            local v75 = u51[u52];

            if not v75 then
                return;
            end;

            local Entry = v75.Entry;

            if TextBox.Text ~= Entry.Shown then
                TextBox.Text = Entry.Shown;
            end;

            u54 = true;
            drawResult();

            if Entry.Inspect then
                Entry.Inspect(Entry.File);
            end;
        end;
    end));
    table.insert(u73, TextButton2.MouseButton1Click:Connect(choose));
    table.insert(u73, v48.MouseButton1Click:Connect(function() -- Line: 722
        -- upvalues: TextBox (copy)
        TextBox:CaptureFocus();
    end));
    table.insert(u73, TextButton.MouseButton1Click:Connect(function() -- Line: 725
        -- upvalues: TextBox (copy)
        TextBox.Text = "";
        TextBox:CaptureFocus();
    end));
    table.insert(u73, UserInputService.InputBegan:Connect(function(p76) -- Line: 729
        -- upvalues: TextBox (copy), u51 (ref), u54 (ref), u52 (ref), showCurrent (copy)
        if not TextBox:IsFocused() then
            return;
        end;

        if p76.KeyCode ~= Enum.KeyCode.Down then
            if p76.KeyCode == Enum.KeyCode.Up then
                if #u51 < 2 then
                    return;
                end;

                u54 = false;
                u52 = (u52 - 1 + -1) % #u51 + 1;
                showCurrent();
            end;

            return;
        end;

        if #u51 < 2 then
            return;
        end;

        u54 = false;
        u52 = (u52 - 1 + 1) % #u51 + 1;
        showCurrent();
    end));
    local PropertyChangedSignal2 = Content:GetPropertyChangedSignal("CanvasPosition");
    table.insert(u73, PropertyChangedSignal2:Connect(place));
    local PropertyChangedSignal3 = u43:GetPropertyChangedSignal("Position");
    table.insert(u73, PropertyChangedSignal3:Connect(place));
    table.insert(u42.Cleanup, function() -- Line: 741
        -- upvalues: u73 (copy), u55 (ref), u53 (ref), Frame2 (copy), Frame3 (copy)
        for _, v in ipairs(u73) do
            v:Disconnect();
        end;

        if u55 then
            u55:Cancel();
        end;

        if u53 then
            u53:Destroy();
        end;

        Frame2:Destroy();
        Frame3:Destroy();
    end);
    table.insert(u73, u43.Destroying:Connect(function() -- Line: 750
        -- upvalues: u4 (ref), u42 (copy)
        if u4 == u42 then
            local v77 = u4;
            u4 = nil;

            if not v77 then
                return;
            end;

            for _, v in ipairs(v77.Cleanup) do
                pcall(v);
            end;
        end;
    end));
end;

function u1.BeginBuild(p78) -- Line: 760
    -- upvalues: u4 (ref)
    local v79 = u4;
    u4 = nil;

    if v79 then
        for _, v in ipairs(v79.Cleanup) do
            pcall(v);
        end;
    end;

    u4 = {
        Content = nil,
        Menu = p78,
        Sections = {},
        SectionList = {},
        Order = {},
        Tiles = {},
        Cleanup = {}
    };
end;

function u1.MakeSearchRow() -- Line: 774
    -- upvalues: u1 (copy), u4 (ref), math_floor_ret6 (copy), math_floor_ret2 (copy)
    if not (u1.SEARCH_ENABLED and u4) then
        return nil;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "IndexSearchRow";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.new(0, math_floor_ret6, 0, math_floor_ret2);

    return Frame;
end;

function u1.MakeSectionBar(p80, p81) -- Line: 785
    -- upvalues: u1 (copy), u4 (ref), getSection (copy), Color3_fromRGB_ret8 (copy), setFolded (copy)
    if not (u1.FOLDING_ENABLED and u4) then
        return;
    end;

    local u82 = getSection(p81);
    u82.TitleRow = p80;
    local v83 = p80.Size.Y.Offset / 45;
    local Menu = u4.Menu;
    local Offset = p80.Size.X.Offset;
    local v84 = Menu.Frame and Menu.Frame:FindFirstChild("Content");

    if v84 then
        local math_floor_ret24 = math.floor(v84.Size.X.Offset - (Menu.ScrollBarThickness or 0) + 0.5);
        Offset = math.max(Offset, math_floor_ret24);
    end;

    local TextButton = Instance.new("TextButton");
    TextButton.Name = "SectionBar";
    TextButton.AutoLocalize = false;
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.Selectable = false;
    TextButton.BorderSizePixel = 0;
    TextButton.BackgroundColor3 = Color3_fromRGB_ret8;
    TextButton.BackgroundTransparency = 0.25;
    TextButton.AnchorPoint = Vector2.new(0.5, 0);
    TextButton.Position = UDim2.new(0.5, 0, 0, (math.floor(24 * v83 + 0.5)));
    TextButton.Size = UDim2.new(0, Offset + 2, 0, (math.floor(28 * v83 + 0.5)));
    TextButton.ZIndex = 0;
    TextButton.Parent = p80;
    local Offset2 = TextButton.Position.Y.Offset;
    local Offset3 = TextButton.Size.Y.Offset;
    local math_floor_ret24 = math.floor(24 * v83 + 0.5);
    local math_max_ret8 = math.max(10, math_floor_ret24);
    local TextLabel = p80:FindFirstChild("TextLabel");

    if TextLabel and TextLabel:IsA("TextLabel") then
        TextLabel.TextSize = math_max_ret8;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel.Position = UDim2.new(TextLabel.Position.X.Scale, TextLabel.Position.X.Offset, 0, Offset2 + 1);
        TextLabel.Size = UDim2.new(TextLabel.Size.X.Scale, TextLabel.Size.X.Offset, 0, Offset3);
        local v85 = TextLabel:FindFirstChildOfClass("TextLabel");

        if v85 then
            v85.TextSize = math_max_ret8;
            v85.TextYAlignment = Enum.TextYAlignment.Center;
        end;
    end;

    for _, child in ipairs(p80:GetChildren()) do
        if child ~= TextButton and child:IsA("GuiButton") then
            local v86 = child.Position.X.Offset + child.Size.X.Offset * (0.5 - child.AnchorPoint.X);
            child.AnchorPoint = Vector2.new(0.5, 0.5);
            child.Position = UDim2.new(child.Position.X.Scale, math.floor(v86 + 0.5), 0, Offset2 + math.floor(Offset3 / 2 + 0.5));
            child.Size = UDim2.new(0, math.floor(24 * v83 + 0.5), 0, (math.floor(27 * v83 + 0.5)));
        end;
    end;

    TextButton.MouseEnter:Connect(function() -- Line: 849
        -- upvalues: TextButton (copy)
        TextButton.BackgroundTransparency = 0.1;
    end);
    TextButton.MouseLeave:Connect(function() -- Line: 852
        -- upvalues: TextButton (copy)
        TextButton.BackgroundTransparency = 0.25;
    end);

    local function press() -- Line: 856
        -- upvalues: setFolded (ref), u82 (copy)
        setFolded(u82, not u82.Folded, false);
    end;

    TextButton.MouseButton1Click:Connect(press);

    for _, child in ipairs(p80:GetChildren()) do
        if child ~= TextButton and child:IsA("GuiButton") then
            child.AutoButtonColor = false;
            child.MouseButton1Click:Connect(press);
        end;
    end;
end;

function u1.AddToSection(p87, p88) -- Line: 869
    -- upvalues: u1 (copy), u4 (ref), getSection (copy)
    if not (u1.FOLDING_ENABLED and u4) then
        return;
    end;

    local Rows = getSection(p87).Rows;
    table.insert(Rows, p88);
end;

function u1.RegisterTile(p89, p90, p91, p92, p93) -- Line: 875
    -- upvalues: u1 (copy), u4 (ref)
    if not (u1.SEARCH_ENABLED and u4) then
        return;
    end;

    table.insert(u4.Tiles, {
        Names = nil,
        Type = p89,
        Def = p90,
        File = p91,
        Tile = p92,
        Inspect = p93,
        Shown = p90.Name
    });
end;

function u1.FinishBuild() -- Line: 889
    -- upvalues: u4 (ref), u3 (copy), shiftBelow (copy), u1 (copy), makeSearch (copy)
    if not u4 then
        return;
    end;

    local u94 = u4;
    local Menu = u94.Menu;
    local v95 = Menu.Frame and Menu.Frame:FindFirstChild("Content");

    if not v95 then
        return;
    end;

    u94.Content = v95;
    local v96 = {};

    for _, child in ipairs(v95:GetChildren()) do
        if child:IsA("GuiObject") then
            table.insert(v96, child);
            u94.Order[child] = #v96;
        end;
    end;

    for _, v in ipairs(u94.SectionList) do
        local v97 = v.Rows[1];
        local v98 = v.Rows[#v.Rows];

        if v.TitleRow and (v97 and (v98 and (u94.Order[v97] and u94.Order[v98]))) then
            local v99 = v96[u94.Order[v98] + 1];
            local v100;

            if v99 then
                v100 = v99.Position.Y.Offset;
            else
                v100 = v98.Position.Y.Offset + v98.Size.Y.Offset + math.floor((Menu.RowPadY or 0) + 0.5);
            end;

            v.Height = v100 - v97.Position.Y.Offset;
        end;
    end;

    task.defer(function() -- Line: 927
        -- upvalues: u4 (ref), u94 (copy), u3 (ref), shiftBelow (ref)
        if u4 ~= u94 then
            return;
        end;

        for _, v in ipairs(u94.SectionList) do
            if u3[v.Type] then
                if v.Folded ~= true then
                    if v.Height then
                        if #v.Rows > 0 then
                            if v.Slide then
                                v.Slide.Finish();
                            end;

                            v.Folded = true;
                            u3[v.Type] = true;
                            local v101 = v;

                            for _, v2 in ipairs(v.Rows) do
                                v2.Visible = false;
                            end;

                            local v102 = -v101.Height;

                            if v101.Slide then
                                v101.Slide.Finish();
                            end;

                            shiftBelow(v101, v102);
                        end;
                    end;
                end;
            end;
        end;
    end);

    if u1.SEARCH_ENABLED then
        makeSearch();
    end;
end;

return u1;