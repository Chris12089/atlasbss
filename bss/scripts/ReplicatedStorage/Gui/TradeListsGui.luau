-- Decompiled with Potassium's decompiler.

local u1 = {};
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local TradeLists = require(game.ReplicatedStorage.TradeLists);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local Color3_fromRGB_ret = Color3.fromRGB(27, 42, 53);
local Color3_fromRGB_ret2 = Color3.fromRGB(220, 220, 220);
local Font_new_ret = Font.new("rbxasset://fonts/families/HighwayGothic.json");
local Font_new_ret2 = Font.new("rbxasset://fonts/families/HighwayGothic.json", Enum.FontWeight.Bold);
local Font_new_ret3 = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 255, 255);
local u2 = {
    LookingFor = "LookingForBubble",
    Trading = "TradingBubble"
};
local u3 = {
    Sticker = 171,
    Beequip = 246,
    LookingFor = 321
};
local Color3_fromRGB_ret4 = Color3.fromRGB(235, 216, 68);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 249, 150);
local Color3_fromRGB_ret6 = Color3.fromRGB(130, 139, 154);
local Color3_fromRGB_ret7 = Color3.fromRGB(250, 248, 255);
local Color3_fromRGB_ret8 = Color3.fromRGB(206, 211, 220);
local Color3_fromRGB_ret9 = Color3.fromRGB(0, 0, 0);
local Color3_fromRGB_ret10 = Color3.fromRGB(0, 0, 0);
local Color3_fromRGB_ret11 = Color3.fromRGB(235, 64, 52);
local Color3_fromRGB_ret12 = Color3.fromRGB(96, 22, 18);
local Color3_fromRGB_ret13 = Color3.fromRGB(217, 205, 67);
local Color3_fromRGB_ret14 = Color3.fromRGB(156, 147, 48);
local Color3_fromRGB_ret15 = Color3.fromRGB(236, 229, 160);
local u4 = {
    LookingFor = {
        Top = Color3.fromRGB(109, 222, 60),
        Base = Color3.fromRGB(88, 175, 47)
    },
    Trading = {
        Top = Color3.fromRGB(255, 175, 38),
        Base = Color3.fromRGB(175, 118, 26)
    }
};
local u5 = {
    LookingFor = "Looking For",
    Trading = "Trading"
};
local u6 = {
    Top = Color3.fromRGB(223, 210, 69),
    Base = Color3.fromRGB(154, 145, 48)
};
local u7 = {
    LookingFor = "LF",
    Trading = "T"
};
local Color3_fromRGB_ret16 = Color3.fromRGB(255, 255, 255);
local u8 = {
    TabLookingFor = "Looking For",
    TitleTradables = "Your Tradables",
    TitlePicker = "Looking For",
    SearchHint = "Search",
    NoMatches = "No Stickers or Beequips match",
    SaveBox = "Save for every trade",
    ShowBox = "Display Looking For",
    ShowHint = "Shows your lists over your head in the Hive Hub",
    OwnBubbleHint = "Change what you are looking for",
    NotOwned = "You don\'t have one",
    RemoveHint = "(press to take off)",
    PostButton = "Post in Chat",
    PostHint = "Tells everyone in this server what is on your lists",
    PostEmptyHint = "Nothing is on your lists",
    PostWaitHint = "You can post again in a few seconds",
    AddBeequipButton = "+ Beequip",
    AddBeequipHint = "Put one of your Beequips on \"Trading:\"",
    ChooserTitle = "Your Beequips",
    ChooserHint = "Press one to put it on \"Trading:\"",
    ChooserEmpty = "You have no Beequips to trade",
    FinderHint = "Press one to add it",
    Full = "You can pick up to " .. TradeLists.MAX_ENTRIES,
    AddSlotHint = {
        LookingFor = "Search for a Sticker or Beequip to add",
        Trading = "Search your Stickers and Beequips to add"
    },
    FinderTitle = {
        LookingFor = "Add to Looking For",
        Trading = "Add to Trading"
    }
};

local function tr(u9) -- Line: 257
    local success, result = pcall(function() -- Line: 259
        -- upvalues: u9 (copy)
        return require(game.ReplicatedStorage.Translate)(u9);
    end);

    if success and type(result) == "string" then
        return result;
    end;

    return u9;
end;

local function registerHover(u10, u11) -- Line: 267
    pcall(function() -- Line: 269
        -- upvalues: u10 (copy), u11 (copy)
        require(game.ReplicatedStorage.Gui.MouseoverBox).Register(u10, u11);
    end);
end;

local function addCorner(p12, p13) -- Line: 275
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p13);
    UICorner.Parent = p12;

    return UICorner;
end;

local function makeLabel(p14, p15, p16, p17) -- Line: 282
    local TextLabel = Instance.new("TextLabel");
    TextLabel.AutoLocalize = false;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.FontFace = p15;
    TextLabel.TextSize = p16;
    TextLabel.TextColor3 = p17;
    TextLabel.Text = p14;

    return TextLabel;
end;

local function assignButton(p18, u19) -- Line: 294
    local u20 = false;
    p18.MouseButton1Click:Connect(function() -- Line: 297
        -- upvalues: u20 (ref), u19 (copy)
        if u20 then
            return;
        end;

        u20 = true;
        u19();
        task.wait(0.1);
        u20 = false;
    end);
end;

local function makeCheckBox(u21, p22, p23) -- Line: 306
    local u24 = game.ReplicatedStorage.Gui.EggMenu.OptionsRow.GridViewButton:Clone();
    u24.Name = "CheckBoxButton";
    u24.Size = UDim2.new(0, p23, 0, 20);
    u24.Label.AutoLocalize = false;
    local Label = u24.Label;
    local success, result = pcall(function() -- Line: 259
        -- upvalues: u21 (copy)
        return require(game.ReplicatedStorage.Translate)(u21);
    end);

    if success then
        if type(result) ~= "string" then
            result = u21;
        end;
    else
        result = u21;
    end;

    Label.Text = result;
    u24.Label.TextColor3 = p22;

    return u24, function(p25) -- Line: 318, Name: setTicked
        -- upvalues: u24 (copy)
        u24.CheckBox.CheckMark.Visible = p25;
    end;
end;

local function getLocalStats() -- Line: 325
    local success, result = pcall(function() -- Line: 326
        return require(game.ReplicatedStorage.ClientStatCache):Get(nil, true);
    end);

    if success then
        return result;
    end;

    return nil;
end;

local u26 = {
    Panel = nil,
    Owner = nil,
    Kept = false
};

local function getStatsLayer() -- Line: 346
    -- upvalues: Players (copy)
    local v27 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if not v27 then
        return nil;
    end;

    local TradeListsStats = v27:FindFirstChild("TradeListsStats");

    if not TradeListsStats then
        TradeListsStats = Instance.new("ScreenGui");
        TradeListsStats.Name = "TradeListsStats";
        TradeListsStats.ResetOnSpawn = false;
        TradeListsStats.IgnoreGuiInset = true;
        TradeListsStats.DisplayOrder = 15;
        TradeListsStats.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
        TradeListsStats.Parent = v27;
    end;

    return TradeListsStats;
end;

local function makeCloseButton() -- Line: 362
    -- upvalues: Color3_fromRGB_ret11 (copy), Font_new_ret2 (copy), Color3_fromRGB_ret12 (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Close";
    TextButton.AutoLocalize = false;
    TextButton.BackgroundColor3 = Color3_fromRGB_ret11;
    TextButton.BorderSizePixel = 0;
    TextButton.FontFace = Font_new_ret2;
    TextButton.Text = "X";
    TextButton.TextSize = 18;
    TextButton.TextColor3 = Color3_fromRGB_ret12;
    TextButton.Size = UDim2.new(0, 22, 0, 22);
    TextButton.ZIndex = 5;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 4);
    UICorner.Parent = TextButton;

    return TextButton;
end;

function u1.CloseBeequipStats() -- Line: 379
    -- upvalues: u26 (copy)
    if u26.Panel then
        u26.Panel:Destroy();
    end;

    u26.Panel = nil;
    u26.Owner = nil;
    u26.Kept = false;
end;

function u1.ShowBeequipStats(p28, p29, p30, p31) -- Line: 388
    -- upvalues: getStatsLayer (copy), u1 (copy), makeCloseButton (copy), ScreenInfo (copy), UserInputService (copy), u26 (copy)
    local v32 = getStatsLayer();

    if not v32 then
        return nil;
    end;

    u1.CloseBeequipStats();
    local v33, u34 = require(game.ReplicatedStorage.Gui.BQInspector).new(p28):ConstructGui();
    local v35 = game.ReplicatedStorage.Gui.TradeGui.TradeItemInspector.ItemInspector:Clone();
    v35.Name = "BeequipStats";
    v35.AnchorPoint = Vector2.new(0, 0);
    v35.Visible = true;
    v35.Active = true;
    local success, result = pcall(function() -- Line: 259
        -- upvalues: u34 (copy)
        return require(game.ReplicatedStorage.Translate)(u34);
    end);

    if not success or type(result) ~= "string" then
        result = u34;
    end;

    for _, v in ipairs({ "TitleLabel", "TitleShadow" }) do
        local v36 = v35.TitleBar:FindFirstChild(v);

        if v36 then
            v36.AutoLocalize = false;
            v36.Text = result;
        end;
    end;

    local v37 = makeCloseButton();
    v37.AnchorPoint = Vector2.new(1, 0);
    v37.Position = UDim2.new(1, -4, 0, 3);
    v37.Parent = v35;
    local CloseBeequipStats = u1.CloseBeequipStats;
    local u38 = false;
    v37.MouseButton1Click:Connect(function() -- Line: 297
        -- upvalues: u38 (ref), CloseBeequipStats (copy)
        if u38 then
            return;
        end;

        u38 = true;
        CloseBeequipStats();
        task.wait(0.1);
        u38 = false;
    end);
    ScreenInfo.ResizeGui(v35);
    v35.Parent = v32;
    local Content = v35.Content;

    for _, child in ipairs(Content:GetChildren()) do
        child:Destroy();
    end;

    v33.Position = UDim2.new(0, 0, 0, 0);
    v33.Parent = Content;
    local UIScale = Instance.new("UIScale");
    UIScale.Scale = Content.AbsoluteSize.X * 0.95 / math.max(1, v33.Size.X.Offset);
    UIScale.Parent = v33;
    Content.CanvasPosition = Vector2.new(0, 0);
    local AbsoluteSize = v32.AbsoluteSize;
    local AbsoluteSize2 = v35.AbsoluteSize;
    local v39 = p29 or UserInputService:GetMouseLocation();
    local v40 = v39.X + 16;
    local math_max_ret = math.max(6, AbsoluteSize.X - AbsoluteSize2.X - 6);
    local math_clamp_ret = math.clamp(v40, 6, math_max_ret);
    local v41 = v39.Y + 16;

    if v41 + AbsoluteSize2.Y > AbsoluteSize.Y - 6 then
        v41 = v39.Y - 16 - AbsoluteSize2.Y;
    end;

    local math_max_ret2 = math.max(6, AbsoluteSize.Y - AbsoluteSize2.Y - 6);
    local math_clamp_ret2 = math.clamp(v41, 6, math_max_ret2);
    v35.Position = UDim2.new(0, math.floor(math_clamp_ret), 0, (math.floor(math_clamp_ret2)));
    u26.Panel = v35;
    u26.Owner = p31;
    u26.Kept = p30 == true;

    return v35;
end;

function u1.AttachBeequipStats(u42, u43, p44, u45) -- Line: 458
    -- upvalues: UserInputService (copy), u1 (copy), u26 (copy)
    local function show(u46) -- Line: 468
        -- upvalues: u43 (copy), u45 (copy), UserInputService (ref), u1 (ref), u42 (copy)
        local success, result = pcall(function() -- Line: 469
            -- upvalues: u43 (ref), u45 (ref), UserInputService (ref), u1 (ref), u46 (copy), u42 (ref)
            local v47 = u43();

            if not v47 then
                return;
            end;

            local v48 = u45 and u45() or UserInputService:GetMouseLocation();
            u1.ShowBeequipStats(v47, v48, u46, u42);
        end);

        if not success then
            warn("[Trade lists] A Beequip\'s stats could not be shown: " .. tostring(result));
        end;
    end;

    u42.MouseEnter:Connect(function() -- Line: 480
        -- upvalues: u26 (ref), u43 (copy), u45 (copy), UserInputService (ref), u1 (ref), u42 (copy)
        if u26.Kept then
            return;
        end;

        local u49 = false;
        local success, result = pcall(function() -- Line: 469
            -- upvalues: u43 (ref), u45 (ref), UserInputService (ref), u1 (ref), u49 (copy), u42 (ref)
            local v50 = u43();

            if not v50 then
                return;
            end;

            local v51 = u45 and u45() or UserInputService:GetMouseLocation();
            u1.ShowBeequipStats(v50, v51, u49, u42);
        end);

        if not success then
            warn("[Trade lists] A Beequip\'s stats could not be shown: " .. tostring(result));
        end;
    end);
    u42.MouseLeave:Connect(function() -- Line: 485
        -- upvalues: u26 (ref), u42 (copy), u1 (ref)
        if u26.Owner == u42 and not u26.Kept then
            u1.CloseBeequipStats();
        end;
    end);

    if not p44 then
        u42.Active = true;
        u42.InputBegan:Connect(function(p52) -- Line: 493
            -- upvalues: u43 (copy), u45 (copy), UserInputService (ref), u1 (ref), u42 (copy)
            if p52.UserInputType == Enum.UserInputType.MouseButton1 or p52.UserInputType == Enum.UserInputType.Touch then
                local u53 = true;
                local success, result = pcall(function() -- Line: 469
                    -- upvalues: u43 (ref), u45 (ref), UserInputService (ref), u1 (ref), u53 (copy), u42 (ref)
                    local v54 = u43();

                    if not v54 then
                        return;
                    end;

                    local v55 = u45 and u45() or UserInputService:GetMouseLocation();
                    u1.ShowBeequipStats(v54, v55, u53, u42);
                end);

                if not success then
                    warn("[Trade lists] A Beequip\'s stats could not be shown: " .. tostring(result));
                end;
            end;
        end);
    end;

    u42.Destroying:Connect(function() -- Line: 500
        -- upvalues: u26 (ref), u42 (copy), u1 (ref)
        if u26.Owner == u42 and not u26.Kept then
            u1.CloseBeequipStats();
        end;
    end);
end;

local function hoverForKey(u56, u57, u58, p59) -- Line: 507
    -- upvalues: u1 (copy), TradeLists (copy)
    if p59.BeequipID then
        u1.AttachBeequipStats(u56, function() -- Line: 511
            -- upvalues: TradeLists (ref), u57 (copy), u58 (copy)
            return TradeLists.GetBeequipFile(u57, u58);
        end);

        return;
    end;

    local Name = p59.Name;
    pcall(function() -- Line: 269
        -- upvalues: u56 (copy), Name (copy)
        require(game.ReplicatedStorage.Gui.MouseoverBox).Register(u56, Name);
    end);
end;

local function makeBubble(p60, u61, u62, u63) -- Line: 523
    -- upvalues: u2 (copy), Color3_fromRGB_ret3 (copy), TradeLists (copy), Font_new_ret2 (copy), Color3_fromRGB_ret (copy), TextService (copy), u1 (copy), u8 (copy)
    local Instance_new_ret = Instance.new(u63 and "TextButton" or "Frame");
    Instance_new_ret.Name = u2[u61];
    Instance_new_ret.BackgroundColor3 = Color3_fromRGB_ret3;
    Instance_new_ret.BorderSizePixel = 0;
    Instance_new_ret.ZIndex = 3;
    Instance_new_ret.Visible = false;

    if u63 then
        Instance_new_ret.Text = "";
        Instance_new_ret.AutoButtonColor = false;
    end;

    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 12);
    UICorner.Parent = Instance_new_ret;
    local Frame = Instance.new("Frame");
    Frame.Name = "Tail";
    Frame.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame.BorderSizePixel = 0;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.new(0, 12, 0, 12);
    Frame.Position = UDim2.new(0, 30, 1, -1);
    Frame.Rotation = 45;
    Frame.ZIndex = 1;
    Frame.Parent = Instance_new_ret;
    local u64 = TradeLists.TITLES[u61];
    local success, result = pcall(function() -- Line: 259
        -- upvalues: u64 (copy)
        return require(game.ReplicatedStorage.Translate)(u64);
    end);

    if not success or type(result) ~= "string" then
        result = u64;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.AutoLocalize = false;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.FontFace = Font_new_ret2;
    TextLabel.TextSize = 18;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = result;
    TextLabel.Name = "Title";
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.ZIndex = 2;
    local v65 = TextService:GetTextSize(result, 18, Enum.Font.Highway, Vector2.new(1000, 100)).X * 1.1;
    local u66 = math.ceil(v65) + 2;
    TextLabel.Size = UDim2.new(0, u66, 1, 0);
    TextLabel.Position = UDim2.new(0, 11, 0, 1);
    TextLabel.Parent = Instance_new_ret;
    local u67 = {};

    local function draw() -- Line: 568
        -- upvalues: u67 (copy), TradeLists (ref), u62 (copy), u61 (copy), Instance_new_ret (copy), u66 (copy), u1 (ref)
        for _, v in ipairs(u67) do
            v:Destroy();
        end;

        table.clear(u67);
        local v68 = TradeLists.Get(u62, u61);

        if #v68 == 0 then
            Instance_new_ret.Visible = false;

            return 0;
        end;

        local v69 = u66 + 11 + 6;

        for _, v in ipairs(v68) do
            local Info = TradeLists.GetInfo(v);

            if Info then
                local ImageLabel = Instance.new("ImageLabel");
                ImageLabel.Name = "Icon";
                ImageLabel.BackgroundTransparency = 1;
                ImageLabel.Image = Info.Image;
                ImageLabel.ScaleType = Enum.ScaleType.Fit;
                ImageLabel.AnchorPoint = Vector2.new(0, 0.5);
                ImageLabel.Size = UDim2.new(0, 30, 0, 30);
                ImageLabel.Position = UDim2.new(0, v69, 0.5, 0);
                ImageLabel.ZIndex = 2;
                ImageLabel.Parent = Instance_new_ret;
                local u70 = u62;

                if Info.BeequipID then
                    u1.AttachBeequipStats(ImageLabel, function() -- Line: 511
                        -- upvalues: TradeLists (ref), u70 (copy), v (copy)
                        return TradeLists.GetBeequipFile(u70, v);
                    end);
                else
                    local Name = Info.Name;
                    pcall(function() -- Line: 269
                        -- upvalues: ImageLabel (copy), Name (copy)
                        require(game.ReplicatedStorage.Gui.MouseoverBox).Register(ImageLabel, Name);
                    end);
                end;

                table.insert(u67, ImageLabel);
                v69 = v69 + 33;
            end;
        end;

        local v71 = v69 - 3 + 9;
        Instance_new_ret.Size = UDim2.new(0, v71, 0, 40);
        Instance_new_ret.Visible = true;

        return v71;
    end;

    if u63 then
        local u72 = false;
        Instance_new_ret.MouseButton1Click:Connect(function() -- Line: 297
            -- upvalues: u72 (ref), u63 (copy)
            if u72 then
                return;
            end;

            u72 = true;
            u63();
            task.wait(0.1);
            u72 = false;
        end);
        local OwnBubbleHint = u8.OwnBubbleHint;
        local success2, result2 = pcall(function() -- Line: 259
            -- upvalues: OwnBubbleHint (copy)
            return require(game.ReplicatedStorage.Translate)(OwnBubbleHint);
        end);

        if not success2 or type(result2) ~= "string" then
            result2 = OwnBubbleHint;
        end;

        pcall(function() -- Line: 269
            -- upvalues: Instance_new_ret (copy), result2 (copy)
            require(game.ReplicatedStorage.Gui.MouseoverBox).Register(Instance_new_ret, result2);
        end);
    end;

    Instance_new_ret.Parent = p60;

    return {
        Obj = Instance_new_ret,
        Tail = Frame,
        Draw = draw
    };
end;

local function makeBubbles(p73, p74, p75, p76, u77, p78) -- Line: 615
    -- upvalues: TradeLists (copy), makeBubble (copy)
    local u79 = {};

    for _, v in ipairs(TradeLists.LIST_NAMES) do
        if v == "LookingFor" or TradeLists.TRADE_MENU_TRADING_BUBBLE_ENABLED then
            local v80 = makeBubble(p73, v, p75, v == "LookingFor" and p78 and p78 or nil);
            table.insert(u79, v80);
        end;
    end;

    local Position = p74.Position;
    local u81 = Position.X.Offset + 8;
    local u82 = Position.Y.Offset - 40 - 8;

    local function update() -- Line: 642
        -- upvalues: u79 (copy), u81 (copy), u77 (copy), Position (copy), u82 (copy)
        local v83 = 0;
        local v84 = 0;

        for _, v in ipairs(u79) do
            local v85 = v.Draw();

            if v85 > 0 then
                v83 = v83 + 1;
                local v86 = u81;

                if v83 == 1 then
                    v84 = v85;
                elseif u77 < 0 then
                    v86 = u81 - 6 - v85;
                else
                    v86 = u81 + v84 + 6;
                end;

                v.Obj.Position = UDim2.new(Position.X.Scale, v86, Position.Y.Scale, u82);
                v.Tail.Visible = v83 == 1;
            end;
        end;
    end;

    update();
    table.insert(p76, TradeLists.Watch(p75, update));

    return u79;
end;

local u87 = true;

local function makePicker(u88, p89) -- Line: 676
    -- upvalues: Players (copy), u3 (copy), u8 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret6 (copy), Font_new_ret3 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret8 (copy), Font_new_ret2 (copy), Color3_fromRGB_ret2 (copy), makeCheckBox (copy), u87 (ref), TradeLists (copy), Color3_fromRGB_ret9 (copy), TweenService (copy), RunService (copy)
    local TradeInventory = u88:FindFirstChild("TradeInventory");
    local v90;

    if TradeInventory then
        v90 = TradeInventory:FindFirstChild("ButtonsBar");
    else
        v90 = TradeInventory;
    end;

    local v91;

    if TradeInventory then
        v91 = TradeInventory:FindFirstChild("InventoryFrame");
    else
        v91 = TradeInventory;
    end;

    local u92;

    if v91 then
        u92 = v91:FindFirstChild("ScrollingFrame");
    else
        u92 = v91;
    end;

    local v93;

    if TradeInventory then
        v93 = TradeInventory:FindFirstChild("TitleBar");
    else
        v93 = TradeInventory;
    end;

    local v94;

    if v90 then
        v94 = v90:FindFirstChild("ButtonStickers");
    else
        v94 = v90;
    end;

    local v95;

    if v90 then
        v95 = v90:FindFirstChild("ButtonBeequips");
    else
        v95 = v90;
    end;

    if not (u92 and (v93 and (v94 and v95))) then
        return nil;
    end;

    local LocalPlayer = Players.LocalPlayer;
    v93.Size = UDim2.new(0, 146, v93.Size.Y.Scale, v93.Size.Y.Offset);
    local u96 = {};

    for _, child in ipairs(v93:GetChildren()) do
        if child:IsA("TextLabel") then
            child.Size = UDim2.new(0, 134, child.Size.Y.Scale, child.Size.Y.Offset);
            child.TextSize = 21;
            table.insert(u96, child);
        end;
    end;

    local v97 = v94:Clone();
    v97.Name = "ButtonLookingFor";
    v97.Parent = v90;
    local u98 = {
        Sticker = {
            Width = 70,
            Button = v94
        },
        Beequip = {
            Width = 70,
            Button = v95
        },
        LookingFor = {
            Width = 84,
            Button = v97
        }
    };

    for i, v in pairs(u98) do
        local Button = v.Button;
        Button.Position = UDim2.new(0, u3[i], Button.Position.Y.Scale, Button.Position.Y.Offset);
        Button.Size = UDim2.new(0, v.Width, Button.Size.Y.Scale, Button.Size.Y.Offset);
        v.Top = Button:FindFirstChild("ButtonTop");
        v.Label = Button:FindFirstChildWhichIsA("TextLabel");

        if v.Label then
            v.Label.Size = UDim2.new(1, 0, v.Label.Size.Y.Scale, v.Label.Size.Y.Offset);
            v.Label.Position = UDim2.new(0, 0, v.Label.Position.Y.Scale, v.Label.Position.Y.Offset);
            v.Label.TextXAlignment = Enum.TextXAlignment.Center;
            v.LabelRest = v.Label.Position;
        end;

        if v.Top then
            v.TopRest = v.Top.Position;
        end;
    end;

    if u98.LookingFor.Label then
        u98.LookingFor.Label.AutoLocalize = false;
        local Label = u98.LookingFor.Label;
        local TabLookingFor = u8.TabLookingFor;
        local success, result = pcall(function() -- Line: 259
            -- upvalues: TabLookingFor (copy)
            return require(game.ReplicatedStorage.Translate)(TabLookingFor);
        end);

        if success then
            if type(result) ~= "string" then
                result = TabLookingFor;
            end;
        else
            result = TabLookingFor;
        end;

        Label.Text = result;
    end;

    local function drawTabs(p99) -- Line: 740
        -- upvalues: u98 (copy), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret4 (ref)
        for i, v in pairs(u98) do
            local v100 = i == p99;
            local v101 = v100 and 2 or 0;

            if v.Top then
                v.Top.BackgroundColor3 = v100 and Color3_fromRGB_ret5 or Color3_fromRGB_ret4;
                v.Top.Position = v.TopRest + UDim2.new(0, 0, 0, v101);
            end;

            if v.Label then
                v.Label.Position = v.LabelRest + UDim2.new(0, 0, 0, v101);
            end;
        end;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "LookingForPicker";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.new(1, 0, 1, 0);
    Frame.Visible = false;
    Frame.Parent = v91;
    local TextBox = Instance.new("TextBox");
    TextBox.Name = "SearchField";
    TextBox.BackgroundColor3 = Color3_fromRGB_ret6;
    TextBox.BorderSizePixel = 0;
    TextBox.FontFace = Font_new_ret3;
    TextBox.TextSize = 18;
    TextBox.TextColor3 = Color3_fromRGB_ret7;
    TextBox.PlaceholderColor3 = Color3_fromRGB_ret8;
    local SearchHint = u8.SearchHint;
    local success, result = pcall(function() -- Line: 259
        -- upvalues: SearchHint (copy)
        return require(game.ReplicatedStorage.Translate)(SearchHint);
    end);

    if success then
        if type(result) ~= "string" then
            result = SearchHint;
        end;
    else
        result = SearchHint;
    end;

    TextBox.PlaceholderText = result;
    TextBox.Text = "";
    TextBox.ClearTextOnFocus = false;
    TextBox.TextXAlignment = Enum.TextXAlignment.Left;
    TextBox.Position = UDim2.new(0, 8, 0, 6);
    TextBox.Size = UDim2.new(1, -16, 0, 24);
    TextBox.Parent = Frame;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, 8);
    UIPadding.PaddingRight = UDim.new(0, 8);
    UIPadding.Parent = TextBox;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "PickScroll";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.Position = UDim2.new(0, 8, 0, 36);
    ScrollingFrame.Size = UDim2.new(1, -10, 1, -38);
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0);
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarThickness = u92.ScrollBarThickness;
    ScrollingFrame.ScrollBarImageColor3 = u92.ScrollBarImageColor3;
    ScrollingFrame.Parent = Frame;
    local UIGridLayout = Instance.new("UIGridLayout");
    UIGridLayout.CellSize = UDim2.new(0, 55, 0, 55);
    UIGridLayout.CellPadding = UDim2.new(0, 4, 0, 4);
    UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIGridLayout.Parent = ScrollingFrame;
    local NoMatches = u8.NoMatches;
    local success2, result2 = pcall(function() -- Line: 259
        -- upvalues: NoMatches (copy)
        return require(game.ReplicatedStorage.Translate)(NoMatches);
    end);

    if success2 then
        if type(result2) ~= "string" then
            result2 = NoMatches;
        end;
    else
        result2 = NoMatches;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.AutoLocalize = false;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.FontFace = Font_new_ret2;
    TextLabel.TextSize = 16;
    TextLabel.TextColor3 = Color3_fromRGB_ret2;
    TextLabel.Text = result2;
    TextLabel.Name = "NoMatches";
    TextLabel.Position = ScrollingFrame.Position;
    TextLabel.Size = UDim2.new(1, -16, 0, 40);
    TextLabel.Visible = false;
    TextLabel.Parent = Frame;
    local u102, u103 = makeCheckBox(u8.SaveBox, Color3_fromRGB_ret2, 190);
    u102.Name = "SaveForEveryTrade";
    u102.Position = UDim2.new(v91.Position.X.Scale, v91.Position.X.Offset + 4, v91.Position.Y.Scale, v91.Position.Y.Offset + v91.Size.Y.Offset);
    u102.Visible = false;
    u102.Parent = TradeInventory;
    u103(u87);

    local function toggleSave() -- Line: 823
        -- upvalues: u87 (ref), u103 (copy), TradeLists (ref), LocalPlayer (copy)
        u87 = not u87;
        u103(u87);

        if u87 then
            TradeLists.Set("LookingFor", TradeLists.Get(LocalPlayer, "LookingFor"), true);
        end;
    end;

    local u104 = false;
    u102.MouseButton1Click:Connect(function() -- Line: 297
        -- upvalues: u104 (ref), toggleSave (copy)
        if u104 then
            return;
        end;

        u104 = true;
        toggleSave();
        task.wait(0.1);
        u104 = false;
    end);
    local u105 = {};
    local u106 = false;

    local function drawTile(p107, p108, p109) -- Line: 840
        local v110 = p108[p107.Info.Key] == true;
        p107.Check.Visible = v110;
        p107.Add.Visible = not v110 and not p109;
        p107.Image.ImageTransparency = (v110 or not p109) and 0 or 0.6;
    end;

    local function drawTiles() -- Line: 847
        -- upvalues: TradeLists (ref), LocalPlayer (copy), u105 (copy)
        local v111 = TradeLists.Get(LocalPlayer, "LookingFor");
        local v112 = {};

        for _, v in ipairs(v111) do
            v112[v] = true;
        end;

        local v113 = #v111 >= TradeLists.MAX_ENTRIES;

        for _, v in ipairs(u105) do
            local v114 = v112[v.Info.Key] == true;
            v.Check.Visible = v114;
            v.Add.Visible = not v114 and not v113;
            v.Image.ImageTransparency = (v114 or not v113) and 0 or 0.6;
        end;
    end;

    local function filterTiles() -- Line: 857
        -- upvalues: TextBox (copy), u105 (copy), TextLabel (copy), u106 (ref)
        local string_lower_ret = string.lower(TextBox.Text);
        local string_gsub_ret = string.gsub(string_lower_ret, "^%s+", "");
        local string_gsub_ret2 = string.gsub(string_gsub_ret, "%s+$", "");
        local v115 = false;

        for _, v in ipairs(u105) do
            local v116 = string_gsub_ret2 == "" and true or string.find(v.SearchName, string_gsub_ret2, 1, true) ~= nil;
            v.Obj.Visible = v116;

            if v116 then
                v115 = true;
            end;
        end;

        local v117 = u106;

        if v117 then
            if #u105 > 0 then
                v117 = not v115;
            else
                v117 = false;
            end;
        end;

        TextLabel.Visible = v117;
    end;

    local function pressTile(p118) -- Line: 870
        -- upvalues: TradeLists (ref), u87 (ref)
        TradeLists.Toggle("LookingFor", p118.Info.Key, u87);
    end;

    local AddButton = game.ReplicatedStorage.Gui.TradeGui.TradableGrid:FindFirstChild("AddButton");
    local CheckMark = game.ReplicatedStorage.Gui.GuiTile:FindFirstChild("CheckMark");

    local function makeTile(p119, p120) -- Line: 878
        -- upvalues: Color3_fromRGB_ret9 (ref), AddButton (copy), CheckMark (copy), Font_new_ret3 (ref), TradeLists (ref), u87 (ref), TweenService (ref)
        local ImageButton = Instance.new("ImageButton");
        ImageButton.Name = "Pick";
        ImageButton.Image = "";
        ImageButton.AutoButtonColor = false;
        ImageButton.BackgroundColor3 = Color3_fromRGB_ret9;
        ImageButton.BackgroundTransparency = 0.82;
        ImageButton.BorderSizePixel = 0;
        ImageButton.LayoutOrder = p120;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Picture";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = p119.Image;
        ImageLabel.ScaleType = Enum.ScaleType.Fit;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
        ImageLabel.Size = UDim2.new(0.87, 0, 0.87, 0);
        ImageLabel.Parent = ImageButton;
        local v121;

        if AddButton then
            v121 = AddButton:Clone();
        else
            v121 = Instance.new("ImageButton");
            v121.BackgroundTransparency = 1;
            v121.Size = UDim2.new(0, 24, 0, 24);
        end;

        v121.Name = "Add";
        v121.Parent = ImageButton;
        local v122;

        if CheckMark then
            v122 = CheckMark:Clone();
        else
            local Color3_fromRGB_ret17 = Color3.fromRGB(0, 255, 8);
            v122 = Instance.new("TextLabel");
            v122.AutoLocalize = false;
            v122.BackgroundTransparency = 1;
            v122.BorderSizePixel = 0;
            v122.FontFace = Font_new_ret3;
            v122.TextSize = 18;
            v122.TextColor3 = Color3_fromRGB_ret17;
            v122.Text = "✓";
            v122.AnchorPoint = Vector2.new(1, 1);
            v122.Position = UDim2.new(1, 0, 1, 0);
            v122.Size = UDim2.new(0.3, 0, 0.3, 0);
        end;

        v122.Name = "Check";
        v122.Visible = false;
        v122.Parent = ImageButton;
        local u123 = {
            Obj = ImageButton,
            Image = ImageLabel,
            Add = v121,
            Check = v122,
            Info = p119,
            SearchName = string.lower(p119.Name)
        };

        local function u124() -- Line: 933
            -- upvalues: u123 (copy), TradeLists (ref), u87 (ref)
            TradeLists.Toggle("LookingFor", u123.Info.Key, u87);
        end;

        local u125 = false;
        ImageButton.MouseButton1Click:Connect(function() -- Line: 297
            -- upvalues: u125 (ref), u124 (copy)
            if u125 then
                return;
            end;

            u125 = true;
            u124();
            task.wait(0.1);
            u125 = false;
        end);

        if v121:IsA("GuiButton") then
            local function u126() -- Line: 935
                -- upvalues: u123 (copy), TradeLists (ref), u87 (ref)
                TradeLists.Toggle("LookingFor", u123.Info.Key, u87);
            end;

            local u127 = false;
            v121.MouseButton1Click:Connect(function() -- Line: 297
                -- upvalues: u127 (ref), u126 (copy)
                if u127 then
                    return;
                end;

                u127 = true;
                u126();
                task.wait(0.1);
                u127 = false;
            end);
        end;

        ImageButton.MouseEnter:Connect(function() -- Line: 939
            -- upvalues: TweenService (ref), ImageLabel (copy)
            TweenService:Create(ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.new(1, 0, 1, 0)
            }):Play();
        end);
        ImageButton.MouseLeave:Connect(function() -- Line: 942
            -- upvalues: TweenService (ref), ImageLabel (copy)
            TweenService:Create(ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.new(0.87, 0, 0.87, 0)
            }):Play();
        end);
        local Name = p119.Name;
        pcall(function() -- Line: 269
            -- upvalues: ImageButton (copy), Name (copy)
            require(game.ReplicatedStorage.Gui.MouseoverBox).Register(ImageButton, Name);
        end);

        return u123;
    end;

    local function startTiles() -- Line: 951
        -- upvalues: u106 (ref), TradeLists (ref), u88 (copy), makeTile (copy), u105 (copy), ScrollingFrame (copy), drawTiles (copy), filterTiles (copy), RunService (ref)
        if u106 then
            return;
        end;

        u106 = true;
        task.spawn(function() -- Line: 958
            -- upvalues: TradeLists (ref), u88 (ref), makeTile (ref), u105 (ref), ScrollingFrame (ref), drawTiles (ref), filterTiles (ref), RunService (ref)
            local v128 = {};

            for _, v in ipairs({ "Sticker", "Beequip" }) do
                for _, v2 in ipairs(TradeLists.GetAllInfos(v)) do
                    table.insert(v128, v2);
                end;
            end;

            for i, v in ipairs(v128) do
                if not u88.Parent then
                    return;
                end;

                local v129 = makeTile(v, i);
                table.insert(u105, v129);
                v129.Obj.Parent = ScrollingFrame;

                if i % 48 == 0 then
                    drawTiles();
                    filterTiles();
                    RunService.Heartbeat:Wait();
                end;
            end;

            drawTiles();
            filterTiles();
        end);
    end;

    TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 986
        -- upvalues: filterTiles (copy), ScrollingFrame (copy)
        filterTiles();
        ScrollingFrame.CanvasPosition = Vector2.new(0, 0);
    end);
    table.insert(p89, TradeLists.Watch(LocalPlayer, drawTiles));
    local u130 = "Sticker";

    local function showTab(p131) -- Line: 998
        -- upvalues: u130 (ref), u92 (copy), Frame (copy), u102 (copy), u8 (ref), u96 (copy), drawTabs (copy), u106 (ref), TradeLists (ref), u88 (copy), makeTile (copy), u105 (copy), ScrollingFrame (copy), drawTiles (copy), filterTiles (copy), RunService (ref)
        u130 = p131;
        local v132 = p131 == "LookingFor";
        u92.Visible = not v132;
        Frame.Visible = v132;
        u102.Visible = v132;
        local v133 = v132 and u8.TitlePicker or u8.TitleTradables;

        for _, v in ipairs(u96) do
            v.Text = v133;
        end;

        drawTabs(p131);

        if v132 then
            if not u106 then
                u106 = true;
                task.spawn(function() -- Line: 958
                    -- upvalues: TradeLists (ref), u88 (ref), makeTile (ref), u105 (ref), ScrollingFrame (ref), drawTiles (ref), filterTiles (ref), RunService (ref)
                    local v134 = {};

                    for _, v in ipairs({ "Sticker", "Beequip" }) do
                        for _, v2 in ipairs(TradeLists.GetAllInfos(v)) do
                            table.insert(v134, v2);
                        end;
                    end;

                    for i, v in ipairs(v134) do
                        if not u88.Parent then
                            return;
                        end;

                        local v135 = makeTile(v, i);
                        table.insert(u105, v135);
                        v135.Obj.Parent = ScrollingFrame;

                        if i % 48 == 0 then
                            drawTiles();
                            filterTiles();
                            RunService.Heartbeat:Wait();
                        end;
                    end;

                    drawTiles();
                    filterTiles();
                end);
            end;

            drawTiles();
        end;
    end;

    if u98.Sticker.Top then
        u98.Sticker.Top.MouseButton1Click:Connect(function() -- Line: 1023
            -- upvalues: u130 (ref), u92 (copy), Frame (copy), u102 (copy), u8 (ref), u96 (copy), drawTabs (copy)
            u130 = "Sticker";
            u92.Visible = true;
            Frame.Visible = false;
            u102.Visible = false;
            local TitleTradables = u8.TitleTradables;

            for _, v in ipairs(u96) do
                v.Text = TitleTradables;
            end;

            drawTabs("Sticker");
        end);
    end;

    if u98.Beequip.Top then
        u98.Beequip.Top.MouseButton1Click:Connect(function() -- Line: 1026
            -- upvalues: u130 (ref), u92 (copy), Frame (copy), u102 (copy), u8 (ref), u96 (copy), drawTabs (copy)
            u130 = "Beequip";
            u92.Visible = true;
            Frame.Visible = false;
            u102.Visible = false;
            local TitleTradables = u8.TitleTradables;

            for _, v in ipairs(u96) do
                v.Text = TitleTradables;
            end;

            drawTabs("Beequip");
        end);
    end;

    if u98.LookingFor.Top then
        local function u139() -- Line: 1029
            -- upvalues: u130 (ref), u92 (copy), Frame (copy), u102 (copy), u8 (ref), u96 (copy), drawTabs (copy), u106 (ref), TradeLists (ref), u88 (copy), makeTile (copy), u105 (copy), ScrollingFrame (copy), drawTiles (copy), filterTiles (copy), RunService (ref)
            u130 = "LookingFor";
            u92.Visible = false;
            Frame.Visible = true;
            u102.Visible = true;
            local v136 = u8.TitlePicker or u8.TitleTradables;

            for _, v in ipairs(u96) do
                v.Text = v136;
            end;

            drawTabs("LookingFor");

            if not u106 then
                u106 = true;
                task.spawn(function() -- Line: 958
                    -- upvalues: TradeLists (ref), u88 (ref), makeTile (ref), u105 (ref), ScrollingFrame (ref), drawTiles (ref), filterTiles (ref), RunService (ref)
                    local v137 = {};

                    for _, v in ipairs({ "Sticker", "Beequip" }) do
                        for _, v2 in ipairs(TradeLists.GetAllInfos(v)) do
                            table.insert(v137, v2);
                        end;
                    end;

                    for i, v in ipairs(v137) do
                        if not u88.Parent then
                            return;
                        end;

                        local v138 = makeTile(v, i);
                        table.insert(u105, v138);
                        v138.Obj.Parent = ScrollingFrame;

                        if i % 48 == 0 then
                            drawTiles();
                            filterTiles();
                            RunService.Heartbeat:Wait();
                        end;
                    end;

                    drawTiles();
                    filterTiles();
                end);
            end;

            drawTiles();
        end;

        local u140 = false;
        u98.LookingFor.Top.MouseButton1Click:Connect(function() -- Line: 297
            -- upvalues: u140 (ref), u139 (copy)
            if u140 then
                return;
            end;

            u140 = true;
            u139();
            task.wait(0.1);
            u140 = false;
        end);
    end;

    drawTabs(u130);

    return {
        Open = function() -- Line: 1035, Name: Open
            -- upvalues: u130 (ref), u92 (copy), Frame (copy), u102 (copy), u8 (ref), u96 (copy), drawTabs (copy), u106 (ref), TradeLists (ref), u88 (copy), makeTile (copy), u105 (copy), ScrollingFrame (copy), drawTiles (copy), filterTiles (copy), RunService (ref)
            if u130 ~= "LookingFor" then
                u130 = "LookingFor";
                u92.Visible = false;
                Frame.Visible = true;
                u102.Visible = true;
                local v141 = u8.TitlePicker or u8.TitleTradables;

                for _, v in ipairs(u96) do
                    v.Text = v141;
                end;

                drawTabs("LookingFor");

                if not u106 then
                    u106 = true;
                    task.spawn(function() -- Line: 958
                        -- upvalues: TradeLists (ref), u88 (ref), makeTile (ref), u105 (ref), ScrollingFrame (ref), drawTiles (ref), filterTiles (ref), RunService (ref)
                        local v142 = {};

                        for _, v in ipairs({ "Sticker", "Beequip" }) do
                            for _, v2 in ipairs(TradeLists.GetAllInfos(v)) do
                                table.insert(v142, v2);
                            end;
                        end;

                        for i, v in ipairs(v142) do
                            if not u88.Parent then
                                return;
                            end;

                            local v143 = makeTile(v, i);
                            table.insert(u105, v143);
                            v143.Obj.Parent = ScrollingFrame;

                            if i % 48 == 0 then
                                drawTiles();
                                filterTiles();
                                RunService.Heartbeat:Wait();
                            end;
                        end;

                        drawTiles();
                        filterTiles();
                    end);
                end;

                drawTiles();
            end;
        end,

        ShowTab = showTab,

        SetSearch = function(p144) -- Line: 1042, Name: SetSearch
            -- upvalues: TextBox (copy)
            TextBox.Text = p144;
        end,

        Press = function(p145) -- Line: 1043, Name: Press
            -- upvalues: u105 (copy), TradeLists (ref), u87 (ref)
            for _, v in ipairs(u105) do
                if v.Info.Key == p145 then
                    TradeLists.Toggle("LookingFor", v.Info.Key, u87);

                    return true;
                end;
            end;

            return false;
        end,

        SetSave = function(p146) -- Line: 1052, Name: SetSave
            -- upvalues: u87 (ref), u103 (copy), TradeLists (ref), LocalPlayer (copy)
            if u87 ~= (p146 == true) then
                u87 = not u87;
                u103(u87);

                if u87 then
                    TradeLists.Set("LookingFor", TradeLists.Get(LocalPlayer, "LookingFor"), true);
                end;
            end;
        end,

        ResetSave = function() -- Line: 1055, Name: ResetSave
            -- upvalues: u87 (ref), u103 (copy)
            u87 = true;
            u103(true);
        end,

        TileObject = function(p147) -- Line: 1059, Name: TileObject
            -- upvalues: u105 (copy)
            for _, v in ipairs(u105) do
                if v.Info.Key == p147 then
                    return v.Obj;
                end;
            end;

            return nil;
        end,

        Search = TextBox,
        SaveBox = u102,
        TabButtons = {
            Sticker = v94,
            Beequip = v95,
            LookingFor = v97
        }
    };
end;

function u1.AttachToTradeMenu(u148, p149) -- Line: 1071
    -- upvalues: TradeLists (copy), makePicker (copy), makeBubbles (copy), Players (copy)
    if not (TradeLists.TRADE_LISTS_ENABLED and TradeLists.TRADE_MENU_ENABLED) then
        return;
    end;

    if not u148:GetAttribute("TradeListsAttached") then
        u148:SetAttribute("TradeListsAttached", true);
        local u150 = {};
        u148.Destroying:Connect(function() -- Line: 1081
            -- upvalues: u150 (copy)
            for _, v in ipairs(u150) do
                pcall(v);
            end;

            table.clear(u150);
        end);
        local u151 = nil;
        local success, result = pcall(function() -- Line: 1089
            -- upvalues: u151 (ref), makePicker (ref), u148 (copy), u150 (copy)
            u151 = makePicker(u148, u150);
        end);

        if not success then
            warn("[Trade lists] The picker could not be made: " .. tostring(result));
        end;

        local TradeFrame = u148:FindFirstChild("TradeFrame");

        if not TradeFrame then
            return u151;
        end;

        local TitleBar = TradeFrame:FindFirstChild("TitleBar");

        if TitleBar then
            local v152;

            if u151 then
                v152 = u151.Open or nil;
            else
                v152 = nil;
            end;

            makeBubbles(TradeFrame, TitleBar, Players.LocalPlayer, u150, -1, v152);
        end;

        local TheirOfferBar = TradeFrame:FindFirstChild("TheirOfferBar");

        if TheirOfferBar and (typeof(p149) == "Instance" and (p149:IsA("Player") or p149:FindFirstChild(TradeLists.FOLDER_NAME))) then
            makeBubbles(TradeFrame, TheirOfferBar, p149, u150, 1, nil);
        end;

        return u151;
    end;
end;

local u153 = {};

local function drawIndexTags() -- Line: 1121
    -- upvalues: Players (copy), TradeLists (copy), u153 (copy)
    local LocalPlayer = Players.LocalPlayer;
    local v154 = {};

    for _, v in ipairs(TradeLists.LIST_NAMES) do
        v154[v] = {};
        local v155 = v;

        for _, v2 in ipairs(TradeLists.Get(LocalPlayer, v)) do
            v154[v155][v2] = true;
        end;
    end;

    for i, v in pairs(u153) do
        local v156 = i;

        for i2, v2 in pairs(v) do
            v2.Visible = v154[i2][v156] == true;
        end;
    end;
end;

local u157 = {
    Panel = nil,
    Stop = nil
};
local u158 = {
    Panel = nil,
    Stop = nil,
    ListName = nil
};

local function closeFinder() -- Line: 1153
    -- upvalues: u158 (copy), u1 (copy)
    if u158.Stop then
        pcall(u158.Stop);
    end;

    if u158.Panel then
        u158.Panel:Destroy();
    end;

    u158.Panel = nil;
    u158.Stop = nil;
    u158.ListName = nil;
    u1._Finder = nil;
end;

local function closeBeequipChooser() -- Line: 1162
    -- upvalues: u157 (copy)
    if u157.Stop then
        pcall(u157.Stop);
    end;

    if u157.Panel then
        u157.Panel:Destroy();
    end;

    u157.Panel = nil;
    u157.Stop = nil;
end;

local function openBeequipChooser(u159) -- Line: 1169
    -- upvalues: getStatsLayer (copy), u157 (copy), u158 (copy), u1 (copy), Players (copy), TradeLists (copy), Color3_fromRGB_ret13 (copy), u8 (copy), Font_new_ret (copy), Color3_fromRGB_ret (copy), makeCloseButton (copy), closeBeequipChooser (copy), Font_new_ret3 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret16 (copy), u4 (copy), GuiService (copy), ScreenInfo (copy)
    local v160 = getStatsLayer();

    if not v160 then
        return;
    end;

    if u157.Stop then
        pcall(u157.Stop);
    end;

    if u157.Panel then
        u157.Panel:Destroy();
    end;

    u157.Panel = nil;
    u157.Stop = nil;

    if u158.Stop then
        pcall(u158.Stop);
    end;

    if u158.Panel then
        u158.Panel:Destroy();
    end;

    u158.Panel = nil;
    u158.Stop = nil;
    u158.ListName = nil;
    u1._Finder = nil;
    local LocalPlayer = Players.LocalPlayer;
    local GetOwnBeequipKeys = TradeLists.GetOwnBeequipKeys;
    local success, result = pcall(function() -- Line: 326
        return require(game.ReplicatedStorage.ClientStatCache):Get(nil, true);
    end);

    if not success then
        result = nil;
    end;

    local u161 = GetOwnBeequipKeys(result);
    local math_ceil_ret = math.ceil(#u161 / 5);
    local math_max_ret = math.max(1, math_ceil_ret);
    local math_min_ret = math.min(math_max_ret, 3);
    local v162 = math_min_ret < math_max_ret and 10 or 0;
    local v163 = math_min_ret * 44 + (math_min_ret - 1) * 4;
    local v164 = 256 + v162;
    local Frame = Instance.new("Frame");
    Frame.Name = "BeequipChooser";
    Frame.BackgroundColor3 = Color3_fromRGB_ret13;
    Frame.BorderSizePixel = 0;
    Frame.Active = true;
    Frame.Size = UDim2.new(0, v164, 0, v163 + 62 + 10);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 8);
    UICorner.Parent = Frame;
    local ChooserTitle = u8.ChooserTitle;
    local success2, result2 = pcall(function() -- Line: 259
        -- upvalues: ChooserTitle (copy)
        return require(game.ReplicatedStorage.Translate)(ChooserTitle);
    end);

    if not success2 or type(result2) ~= "string" then
        result2 = ChooserTitle;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.AutoLocalize = false;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = 22;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = result2;
    TextLabel.Name = "Title";
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.Position = UDim2.new(0, 10, 0, 8);
    TextLabel.Size = UDim2.new(0, v164 - 20 - 22, 0, 28);
    TextLabel.Parent = Frame;
    local v165 = makeCloseButton();
    v165.AnchorPoint = Vector2.new(1, 0);
    v165.Position = UDim2.new(1, -7, 0, 7);
    v165.Parent = Frame;
    local u166 = closeBeequipChooser;
    local u167 = false;
    v165.MouseButton1Click:Connect(function() -- Line: 297
        -- upvalues: u167 (ref), u166 (copy)
        if u167 then
            return;
        end;

        u167 = true;
        u166();
        task.wait(0.1);
        u167 = false;
    end);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.AutoLocalize = false;
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.BorderSizePixel = 0;
    TextLabel2.FontFace = Font_new_ret3;
    TextLabel2.TextSize = 15;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.Text = "";
    TextLabel2.Name = "Hint";
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.Position = UDim2.new(0, 10, 0, 38);
    TextLabel2.Size = UDim2.new(0, v164 - 20, 0, 20);
    TextLabel2.Parent = Frame;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Grid";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.Position = UDim2.new(0, 10, 0, 62);
    ScrollingFrame.Size = UDim2.new(0, 236 + v162, 0, v163);
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0);
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarThickness = v162;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret;
    ScrollingFrame.Parent = Frame;
    local u168 = {};

    for i, v in ipairs(u161) do
        local Info = TradeLists.GetInfo(v.Key);
        local math_floor_ret = math.floor((i - 1) / 5);
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Slot" .. i;
        Frame2.BackgroundColor3 = Color3_fromRGB_ret10;
        Frame2.BackgroundTransparency = 0.86;
        Frame2.BorderSizePixel = 0;
        Frame2.Position = UDim2.new(0, (i - 1) % 5 * 48, 0, math_floor_ret * 48);
        Frame2.Size = UDim2.new(0, 44, 0, 44);
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, 4);
        UICorner2.Parent = Frame2;
        Frame2.Parent = ScrollingFrame;
        local ImageButton = Instance.new("ImageButton");
        ImageButton.Name = "Picture";
        ImageButton.BackgroundTransparency = 1;
        ImageButton.AutoButtonColor = false;
        ImageButton.Image = Info.Image;
        ImageButton.ScaleType = Enum.ScaleType.Fit;
        ImageButton.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageButton.Position = UDim2.new(0.5, 0, 0.5, 0);
        ImageButton.Size = UDim2.new(0.9, 0, 0.9, 0);
        ImageButton.Parent = Frame2;
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.AutoLocalize = false;
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.BorderSizePixel = 0;
        TextLabel3.FontFace = Font_new_ret3;
        TextLabel3.TextSize = 14;
        TextLabel3.TextColor3 = Color3_fromRGB_ret16;
        TextLabel3.Text = "T";
        TextLabel3.Name = "TagTrading";
        TextLabel3.BackgroundTransparency = 0;
        TextLabel3.BackgroundColor3 = u4.Trading.Base;
        TextLabel3.TextScaled = true;
        TextLabel3.AnchorPoint = Vector2.new(1, 0);
        TextLabel3.Position = UDim2.new(1, 0, 0, 0);
        TextLabel3.Size = UDim2.new(0.38, 0, 0.3, 0);
        TextLabel3.Visible = false;
        local UICorner3 = Instance.new("UICorner");
        UICorner3.CornerRadius = UDim.new(0, 4);
        UICorner3.Parent = TextLabel3;
        TextLabel3.Parent = Frame2;

        local function u169() -- Line: 1274
            -- upvalues: TradeLists (ref), v (copy)
            TradeLists.Toggle("Trading", v.Key, true);
        end;

        local u170 = false;
        ImageButton.MouseButton1Click:Connect(function() -- Line: 297
            -- upvalues: u170 (ref), u169 (copy)
            if u170 then
                return;
            end;

            u170 = true;
            u169();
            task.wait(0.1);
            u170 = false;
        end);
        u1.AttachBeequipStats(ImageButton, function() -- Line: 1277
            -- upvalues: v (copy)
            return v.File;
        end, true, function() -- Line: 1279
            -- upvalues: Frame (copy), GuiService (ref)
            return Frame.AbsolutePosition + Vector2.new(Frame.AbsoluteSize.X, 0) + Vector2.new(-8, GuiService:GetGuiInset().Y - 16);
        end);
        u168[i] = {
            Key = v.Key,
            Picture = ImageButton,
            Tag = TextLabel3
        };
    end;

    if #u161 == 0 then
        local ChooserEmpty = u8.ChooserEmpty;
        local success3, result3 = pcall(function() -- Line: 259
            -- upvalues: ChooserEmpty (copy)
            return require(game.ReplicatedStorage.Translate)(ChooserEmpty);
        end);

        if success3 and type(result3) == "string" then
            ChooserEmpty = result3;
        end;

        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.AutoLocalize = false;
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.BorderSizePixel = 0;
        TextLabel3.FontFace = Font_new_ret3;
        TextLabel3.TextSize = 16;
        TextLabel3.TextColor3 = Color3_fromRGB_ret;
        TextLabel3.Text = ChooserEmpty;
        TextLabel3.Name = "None";
        TextLabel3.TextWrapped = true;
        TextLabel3.Position = UDim2.new(0, 10, 0, 62);
        TextLabel3.Size = UDim2.new(0, 236, 0, v163);
        TextLabel3.Parent = Frame;
    end;

    local function redraw() -- Line: 1297
        -- upvalues: TradeLists (ref), LocalPlayer (copy), u168 (copy), u161 (copy), TextLabel2 (copy), u8 (ref)
        local v171 = TradeLists.Get(LocalPlayer, "Trading");
        local v172 = #v171 >= TradeLists.MAX_ENTRIES;

        for _, v in ipairs(u168) do
            local v173 = table.find(v171, v.Key) ~= nil;
            v.Tag.Visible = v173;
            v.Picture.ImageTransparency = v172 and not v173 and 0.6 or 0;
        end;

        if #u161 == 0 then
            TextLabel2.Text = "";

            return;
        end;

        local v174, u175, v176;

        if v172 then
            local Full = u8.Full;
            local v177;
            v177, v174 = pcall(function() -- Line: 259
                -- upvalues: Full (copy)
                return require(game.ReplicatedStorage.Translate)(Full);
            end);

            if v177 then
                if type(v174) ~= "string" then
                    v174 = Full;
                end;
            else
                v174 = Full;
            end;

            if not v174 then
                u175 = u8.ChooserHint;
                v176, v174 = pcall(function() -- Line: 259
                    -- upvalues: u175 (copy)
                    return require(game.ReplicatedStorage.Translate)(u175);
                end);

                if v176 then
                    if type(v174) ~= "string" then
                        v174 = u175;
                    end;
                else
                    v174 = u175;
                end;
            end;
        else
            u175 = u8.ChooserHint;
            v176, v174 = pcall(function() -- Line: 259
                -- upvalues: u175 (copy)
                return require(game.ReplicatedStorage.Translate)(u175);
            end);

            if v176 then
                if type(v174) ~= "string" then
                    v174 = u175;
                end;
            else
                v174 = u175;
            end;
        end;

        TextLabel2.Text = v174;
    end;

    redraw();
    u157.Stop = TradeLists.Watch(LocalPlayer, redraw);
    ScreenInfo.ResizeGui(Frame);
    Frame.Parent = v160;
    local GuiInset = GuiService:GetGuiInset();
    local AbsoluteSize = v160.AbsoluteSize;
    local AbsoluteSize2 = Frame.AbsoluteSize;
    local v178 = u159.AbsolutePosition.X + u159.AbsoluteSize.X + 34;
    local v179 = u159.AbsolutePosition.Y + GuiInset.Y;
    local math_max_ret2 = math.max(6, AbsoluteSize.X - AbsoluteSize2.X - 6);
    local math_clamp_ret = math.clamp(v178, 6, math_max_ret2);
    local math_max_ret3 = math.max(6, AbsoluteSize.Y - AbsoluteSize2.Y - 6);
    local math_clamp_ret2 = math.clamp(v179, 6, math_max_ret3);
    Frame.Position = UDim2.new(0, math.floor(math_clamp_ret), 0, (math.floor(math_clamp_ret2)));
    u157.Panel = Frame;
    task.spawn(function() -- Line: 1334
        -- upvalues: u157 (ref), Frame (copy), u159 (copy)
        while true do
            if u157.Panel ~= Frame then
                return;
            end;

            local v180 = u159:IsDescendantOf(game) and u159.AbsolutePosition.X + u159.AbsoluteSize.X > 0;

            if v180 then
                local v181 = u159;

                while v181 and v181 ~= game do
                    if v181:IsA("GuiObject") and not v181.Visible or v181:IsA("ScreenGui") and not v181.Enabled then
                        v180 = false;
                        break;
                    end;

                    v181 = v181.Parent;
                end;
            end;

            if not v180 then
                if u157.Stop then
                    pcall(u157.Stop);
                end;

                if u157.Panel then
                    u157.Panel:Destroy();
                end;

                u157.Panel = nil;
                u157.Stop = nil;

                return;
            end;

            task.wait(0.3);
        end;
    end);
end;

u1._CloseBeequipChooser = closeBeequipChooser;

local function openFinder(u182, u183, p184) -- Line: 1362
    -- upvalues: getStatsLayer (copy), u157 (copy), u158 (copy), u1 (copy), Players (copy), TradeLists (copy), Color3_fromRGB_ret13 (copy), u8 (copy), Font_new_ret (copy), Color3_fromRGB_ret (copy), makeCloseButton (copy), closeFinder (copy), Color3_fromRGB_ret14 (copy), Font_new_ret3 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret15 (copy), Color3_fromRGB_ret10 (copy), TweenService (copy), GuiService (copy), ScreenInfo (copy), RunService (copy), UserInputService (copy)
    local v185 = getStatsLayer();

    if not v185 then
        return;
    end;

    if u157.Stop then
        pcall(u157.Stop);
    end;

    if u157.Panel then
        u157.Panel:Destroy();
    end;

    u157.Panel = nil;
    u157.Stop = nil;

    if u158.Stop then
        pcall(u158.Stop);
    end;

    if u158.Panel then
        u158.Panel:Destroy();
    end;

    u158.Panel = nil;
    u158.Stop = nil;
    u158.ListName = nil;
    u1._Finder = nil;
    local LocalPlayer = Players.LocalPlayer;
    local success, result = pcall(function() -- Line: 326
        return require(game.ReplicatedStorage.ClientStatCache):Get(nil, true);
    end);

    if not success then
        result = nil;
    end;

    local v186;

    if u183 == "Trading" then
        v186 = TradeLists.TRADING_NEEDS_OWNED_ENABLED;
    else
        v186 = false;
    end;

    local u187 = {};

    if v186 then
        local v188 = {};

        for _, v in ipairs(TradeLists.GetAllInfos("Sticker")) do
            if TradeLists.PlayerHas(result, v.Key) then
                table.insert(u187, {
                    Owned = true,
                    Info = v
                });
            else
                table.insert(v188, {
                    Owned = false,
                    Info = v
                });
            end;
        end;

        for _, v in ipairs(TradeLists.GetOwnBeequipKeys(result)) do
            local Info = TradeLists.GetInfo(v.Key);

            if Info then
                table.insert(u187, {
                    Owned = true,
                    Info = Info,
                    File = v.File
                });
            end;
        end;

        for _, v in ipairs(v188) do
            table.insert(u187, v);
        end;
    else
        for _, v in ipairs({ "Sticker", "Beequip" }) do
            for _, v2 in ipairs(TradeLists.GetAllInfos(v)) do
                table.insert(u187, {
                    Owned = true,
                    Info = v2
                });
            end;
        end;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "ListFinder";
    Frame.BackgroundColor3 = Color3_fromRGB_ret13;
    Frame.BorderSizePixel = 0;
    Frame.Active = true;
    Frame.Size = UDim2.new(0, 266, 0, 286);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 8);
    UICorner.Parent = Frame;
    local u189 = u8.FinderTitle[u183];
    local success2, result2 = pcall(function() -- Line: 259
        -- upvalues: u189 (copy)
        return require(game.ReplicatedStorage.Translate)(u189);
    end);

    if success2 and type(result2) == "string" then
        u189 = result2;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.AutoLocalize = false;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = 22;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = u189;
    TextLabel.Name = "Title";
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.Position = UDim2.new(0, 10, 0, 8);
    TextLabel.Size = UDim2.new(0, 224, 0, 28);
    TextLabel.Parent = Frame;
    local v190 = makeCloseButton();
    v190.AnchorPoint = Vector2.new(1, 0);
    v190.Position = UDim2.new(1, -7, 0, 7);
    v190.Parent = Frame;
    local u191 = closeFinder;
    local u192 = false;
    v190.MouseButton1Click:Connect(function() -- Line: 297
        -- upvalues: u192 (ref), u191 (copy)
        if u192 then
            return;
        end;

        u192 = true;
        u191();
        task.wait(0.1);
        u192 = false;
    end);
    local TextBox = Instance.new("TextBox");
    TextBox.Name = "SearchField";
    TextBox.BackgroundColor3 = Color3_fromRGB_ret14;
    TextBox.BorderSizePixel = 0;
    TextBox.FontFace = Font_new_ret3;
    TextBox.TextSize = 18;
    TextBox.TextColor3 = Color3_fromRGB_ret7;
    TextBox.PlaceholderColor3 = Color3_fromRGB_ret15;
    local SearchHint = u8.SearchHint;
    local success3, result3 = pcall(function() -- Line: 259
        -- upvalues: SearchHint (copy)
        return require(game.ReplicatedStorage.Translate)(SearchHint);
    end);

    if success3 and type(result3) == "string" then
        SearchHint = result3;
    end;

    TextBox.PlaceholderText = SearchHint;
    TextBox.Text = "";
    TextBox.ClearTextOnFocus = false;
    TextBox.TextXAlignment = Enum.TextXAlignment.Left;
    TextBox.Position = UDim2.new(0, 10, 0, 38);
    TextBox.Size = UDim2.new(0, 246, 0, 24);
    TextBox.Parent = Frame;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, 8);
    UIPadding.PaddingRight = UDim.new(0, 8);
    UIPadding.Parent = TextBox;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.AutoLocalize = false;
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.BorderSizePixel = 0;
    TextLabel2.FontFace = Font_new_ret3;
    TextLabel2.TextSize = 15;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.Text = "";
    TextLabel2.Name = "Hint";
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.Position = UDim2.new(0, 10, 0, 65);
    TextLabel2.Size = UDim2.new(0, 246, 0, 20);
    TextLabel2.Parent = Frame;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Grid";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.Position = UDim2.new(0, 10, 0, 88);
    ScrollingFrame.Size = UDim2.new(0, 246, 0, 188);
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0);
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarThickness = 10;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret;
    ScrollingFrame.Parent = Frame;
    local UIGridLayout = Instance.new("UIGridLayout");
    UIGridLayout.CellSize = UDim2.new(0, 44, 0, 44);
    UIGridLayout.CellPadding = UDim2.new(0, 4, 0, 4);
    UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIGridLayout.Parent = ScrollingFrame;
    local NoMatches = u8.NoMatches;
    local success4, result4 = pcall(function() -- Line: 259
        -- upvalues: NoMatches (copy)
        return require(game.ReplicatedStorage.Translate)(NoMatches);
    end);

    if not success4 or type(result4) ~= "string" then
        result4 = NoMatches;
    end;

    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.AutoLocalize = false;
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.BorderSizePixel = 0;
    TextLabel3.FontFace = Font_new_ret3;
    TextLabel3.TextSize = 16;
    TextLabel3.TextColor3 = Color3_fromRGB_ret;
    TextLabel3.Text = result4;
    TextLabel3.Name = "NoMatches";
    TextLabel3.TextWrapped = true;
    TextLabel3.Position = UDim2.new(0, 10, 0, 88);
    TextLabel3.Size = UDim2.new(0, 236, 0, 40);
    TextLabel3.Visible = false;
    TextLabel3.Parent = Frame;
    local u193 = {};
    local u194 = false;
    local u195 = nil;
    local u196 = nil;

    local function drawHint() -- Line: 1508
        -- upvalues: TradeLists (ref), LocalPlayer (copy), u183 (copy), u196 (ref), u195 (ref), TextLabel2 (copy), u8 (ref)
        local v197 = TradeLists.Get(LocalPlayer, u183);
        local v198 = #v197 >= TradeLists.MAX_ENTRIES;
        local v199 = u196 and u196.Tile or u195;

        if v199 then
            local Name = v199.Info.Name;
            local success5, result5 = pcall(function() -- Line: 259
                -- upvalues: Name (copy)
                return require(game.ReplicatedStorage.Translate)(Name);
            end);

            if success5 then
                if type(result5) ~= "string" then
                    result5 = Name;
                end;
            else
                result5 = Name;
            end;

            local v200 = table.find(v197, v199.Info.Key) ~= nil;

            if not v199.Owned then
                local NotOwned = u8.NotOwned;
                local success6, result6 = pcall(function() -- Line: 259
                    -- upvalues: NotOwned (copy)
                    return require(game.ReplicatedStorage.Translate)(NotOwned);
                end);

                if success6 then
                    if type(result6) ~= "string" then
                        result6 = NotOwned;
                    end;
                else
                    result6 = NotOwned;
                end;

                TextLabel2.Text = result6 .. ": " .. result5;

                return;
            end;

            if not v198 or v200 then
                TextLabel2.Text = result5;

                return;
            end;

            local Full = u8.Full;
            local success6, result6 = pcall(function() -- Line: 259
                -- upvalues: Full (copy)
                return require(game.ReplicatedStorage.Translate)(Full);
            end);

            if success6 then
                if type(result6) ~= "string" then
                    result6 = Full;
                end;
            else
                result6 = Full;
            end;

            TextLabel2.Text = result6 .. ": " .. result5;

            return;
        end;

        local v201, u202, v203;

        if v198 then
            local Full = u8.Full;
            local v204;
            v204, v201 = pcall(function() -- Line: 259
                -- upvalues: Full (copy)
                return require(game.ReplicatedStorage.Translate)(Full);
            end);

            if v204 then
                if type(v201) ~= "string" then
                    v201 = Full;
                end;
            else
                v201 = Full;
            end;

            if not v201 then
                u202 = u8.FinderHint;
                v203, v201 = pcall(function() -- Line: 259
                    -- upvalues: u202 (copy)
                    return require(game.ReplicatedStorage.Translate)(u202);
                end);

                if v203 then
                    if type(v201) ~= "string" then
                        v201 = u202;
                    end;
                else
                    v201 = u202;
                end;
            end;
        else
            u202 = u8.FinderHint;
            v203, v201 = pcall(function() -- Line: 259
                -- upvalues: u202 (copy)
                return require(game.ReplicatedStorage.Translate)(u202);
            end);

            if v203 then
                if type(v201) ~= "string" then
                    v201 = u202;
                end;
            else
                v201 = u202;
            end;
        end;

        TextLabel2.Text = v201;
    end;

    local function u208() -- Line: 1528
        -- upvalues: TradeLists (ref), LocalPlayer (copy), u183 (copy), u193 (copy), drawHint (copy)
        local v205 = TradeLists.Get(LocalPlayer, u183);
        local v206 = #v205 >= TradeLists.MAX_ENTRIES;

        for _, v in ipairs(u193) do
            local v207 = table.find(v205, v.Info.Key) ~= nil;
            v.Check.Visible = v207;
            v.Image.ImageTransparency = v.Owned and (not v206 or v207) and 0 or 0.6;
        end;

        drawHint();
    end;

    local function filter() -- Line: 1541
        -- upvalues: TextBox (copy), u193 (copy), TextLabel3 (copy), u194 (ref)
        local string_lower_ret = string.lower(TextBox.Text);
        local string_gsub_ret = string.gsub(string_lower_ret, "^%s+", "");
        local string_gsub_ret2 = string.gsub(string_gsub_ret, "%s+$", "");
        local v209 = false;

        for _, v in ipairs(u193) do
            local v210 = string_gsub_ret2 == "" and true or string.find(v.SearchName, string_gsub_ret2, 1, true) ~= nil;
            v.Obj.Visible = v210;

            if v210 then
                v209 = true;
            end;
        end;

        TextLabel3.Visible = u194 and not v209;
    end;

    local function u214(p211) -- Line: 1554
        -- upvalues: TradeLists (ref), u183 (copy), u196 (ref), drawHint (copy)
        local v212, v213;

        if p211.Owned then
            v212, v213 = TradeLists.Toggle(u183, p211.Info.Key, true);
        else
            v212 = false;
            v213 = "NotOwned";
        end;

        u196 = not v212 and {
            Tile = p211,
            Why = v213
        } or nil;
        drawHint();
    end;

    local CheckMark = game.ReplicatedStorage.Gui.GuiTile:FindFirstChild("CheckMark");

    local function u221(u215, p216) -- Line: 1566
        -- upvalues: Color3_fromRGB_ret10 (ref), CheckMark (copy), Font_new_ret3 (ref), u214 (copy), u195 (ref), u196 (ref), drawHint (copy), TweenService (ref), u1 (ref), Frame (copy), GuiService (ref)
        local Info = u215.Info;
        local ImageButton = Instance.new("ImageButton");
        ImageButton.Name = "Pick";
        ImageButton.Image = "";
        ImageButton.AutoButtonColor = false;
        ImageButton.BackgroundColor3 = Color3_fromRGB_ret10;
        ImageButton.BackgroundTransparency = 0.86;
        ImageButton.BorderSizePixel = 0;
        ImageButton.LayoutOrder = p216;
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, 4);
        UICorner2.Parent = ImageButton;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Picture";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = Info.Image;
        ImageLabel.ScaleType = Enum.ScaleType.Fit;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
        ImageLabel.Size = UDim2.new(0.87, 0, 0.87, 0);
        ImageLabel.Parent = ImageButton;
        local v217;

        if CheckMark then
            v217 = CheckMark:Clone();
        else
            local Color3_fromRGB_ret17 = Color3.fromRGB(0, 255, 8);
            v217 = Instance.new("TextLabel");
            v217.AutoLocalize = false;
            v217.BackgroundTransparency = 1;
            v217.BorderSizePixel = 0;
            v217.FontFace = Font_new_ret3;
            v217.TextSize = 18;
            v217.TextColor3 = Color3_fromRGB_ret17;
            v217.Text = "✓";
            v217.AnchorPoint = Vector2.new(1, 1);
            v217.Position = UDim2.new(1, 0, 1, 0);
            v217.Size = UDim2.new(0.3, 0, 0.3, 0);
        end;

        v217.Name = "Check";
        v217.Visible = false;
        v217.Parent = ImageButton;
        local u218 = {
            Obj = ImageButton,
            Image = ImageLabel,
            Check = v217,
            Info = Info,
            Owned = u215.Owned,
            SearchName = string.lower(Info.Name)
        };

        local function u219() -- Line: 1612
            -- upvalues: u214 (ref), u218 (copy)
            u214(u218);
        end;

        local u220 = false;
        ImageButton.MouseButton1Click:Connect(function() -- Line: 297
            -- upvalues: u220 (ref), u219 (copy)
            if u220 then
                return;
            end;

            u220 = true;
            u219();
            task.wait(0.1);
            u220 = false;
        end);
        ImageButton.MouseEnter:Connect(function() -- Line: 1616
            -- upvalues: u195 (ref), u218 (copy), u196 (ref), drawHint (ref), TweenService (ref), ImageLabel (copy)
            u195 = u218;
            u196 = nil;
            drawHint();
            TweenService:Create(ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.new(1, 0, 1, 0)
            }):Play();
        end);
        ImageButton.MouseLeave:Connect(function() -- Line: 1622
            -- upvalues: u195 (ref), u218 (copy), u196 (ref), drawHint (ref), TweenService (ref), ImageLabel (copy)
            if u195 == u218 then
                u195 = nil;
            end;

            if u196 and u196.Tile == u218 then
                u196 = nil;
            end;

            drawHint();
            TweenService:Create(ImageLabel, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.new(0.87, 0, 0.87, 0)
            }):Play();
        end);

        if u215.File then
            u1.AttachBeequipStats(ImageButton, function() -- Line: 1632
                -- upvalues: u215 (copy)
                return u215.File;
            end, true, function() -- Line: 1634
                -- upvalues: Frame (ref), GuiService (ref)
                return Frame.AbsolutePosition + Vector2.new(Frame.AbsoluteSize.X, 0) + Vector2.new(-8, GuiService:GetGuiInset().Y - 16);
            end);
        end;

        return u218;
    end;

    TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1643
        -- upvalues: filter (copy), ScrollingFrame (copy)
        filter();
        ScrollingFrame.CanvasPosition = Vector2.new(0, 0);
    end);
    u158.Stop = TradeLists.Watch(LocalPlayer, u208);
    u158.ListName = u183;
    ScreenInfo.ResizeGui(Frame);
    local v222 = ScrollingFrame.Size.Y.Offset / 188;
    UIGridLayout.CellSize = UDim2.new(0, math.floor(44 * v222), 0, (math.floor(44 * v222)));
    UIGridLayout.CellPadding = UDim2.new(0, math.floor(4 * v222), 0, (math.floor(4 * v222)));
    Frame.Parent = v185;
    local GuiInset = GuiService:GetGuiInset();
    local AbsoluteSize = v185.AbsoluteSize;
    local AbsoluteSize2 = Frame.AbsoluteSize;
    local v223 = u182.AbsolutePosition.X + u182.AbsoluteSize.X + 34;
    local v224 = u182.AbsolutePosition.Y + GuiInset.Y;
    local math_max_ret = math.max(6, AbsoluteSize.X - AbsoluteSize2.X - 6);
    local math_clamp_ret = math.clamp(v223, 6, math_max_ret);
    local math_max_ret2 = math.max(6, AbsoluteSize.Y - AbsoluteSize2.Y - 6);
    local math_clamp_ret2 = math.clamp(v224, 6, math_max_ret2);
    Frame.Position = UDim2.new(0, math.floor(math_clamp_ret), 0, (math.floor(math_clamp_ret2)));
    u158.Panel = Frame;
    u208();
    task.spawn(function() -- Line: 1674
        -- upvalues: u187 (copy), u158 (ref), Frame (copy), u221 (copy), u193 (copy), ScrollingFrame (copy), u208 (copy), filter (copy), RunService (ref), u194 (ref)
        for i, v in ipairs(u187) do
            if u158.Panel ~= Frame then
                return;
            end;

            local v225 = u221(v, i);
            table.insert(u193, v225);
            v225.Obj.Parent = ScrollingFrame;

            if i % 48 == 0 then
                u208();
                filter();
                RunService.Heartbeat:Wait();
            end;
        end;

        if u158.Panel ~= Frame then
            return;
        end;

        u194 = true;
        u208();
        filter();
    end);
    task.spawn(function() -- Line: 1695
        -- upvalues: u158 (ref), Frame (copy), u182 (copy), u1 (ref)
        while true do
            if u158.Panel ~= Frame then
                return;
            end;

            local v226 = u182:IsDescendantOf(game) and u182.AbsolutePosition.X + u182.AbsoluteSize.X > 0;

            if v226 then
                local v227 = u182;

                while v227 and v227 ~= game do
                    if v227:IsA("GuiObject") and not v227.Visible or v227:IsA("ScreenGui") and not v227.Enabled then
                        v226 = false;
                        break;
                    end;

                    v227 = v227.Parent;
                end;
            end;

            if not v226 then
                if u158.Stop then
                    pcall(u158.Stop);
                end;

                if u158.Panel then
                    u158.Panel:Destroy();
                end;

                u158.Panel = nil;
                u158.Stop = nil;
                u158.ListName = nil;
                u1._Finder = nil;

                return;
            end;

            task.wait(0.3);
        end;
    end);

    if not (p184 or (not UserInputService.KeyboardEnabled or UserInputService.TouchEnabled)) then
        task.defer(function() -- Line: 1718
            -- upvalues: u158 (ref), Frame (copy), TextBox (copy)
            if u158.Panel == Frame then
                pcall(function() -- Line: 1720
                    -- upvalues: TextBox (ref)
                    TextBox:CaptureFocus();
                end);
            end;
        end);
    end;

    u1._Finder = {
        Panel = Frame,
        Search = TextBox,
        ListName = u183,

        SetSearch = function(p228) -- Line: 1730, Name: SetSearch
            -- upvalues: TextBox (copy)
            TextBox.Text = p228;
        end,

        Press = function(p229) -- Line: 1731, Name: Press
            -- upvalues: u193 (copy), u214 (copy)
            for _, v in ipairs(u193) do
                if v.Info.Key == p229 then
                    u214(v);

                    return true;
                end;
            end;

            return false;
        end,

        TileObject = function(p230) -- Line: 1740, Name: TileObject
            -- upvalues: u193 (copy)
            for _, v in ipairs(u193) do
                if v.Info.Key == p230 then
                    return v.Obj;
                end;
            end;

            return nil;
        end,

        AllMade = function() -- Line: 1746, Name: AllMade
            -- upvalues: u194 (ref)
            return u194;
        end
    };
end;

u1._CloseFinder = closeFinder;

function u1.MakeIndexRow() -- Line: 1752
    -- upvalues: u153 (copy), Players (copy), TradeLists (copy), u158 (copy), u1 (copy), openFinder (copy), Font_new_ret (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret10 (copy), Font_new_ret2 (copy), u8 (copy), makeCheckBox (copy), u157 (copy), drawIndexTags (copy), ScreenInfo (copy)
    table.clear(u153);
    local LocalPlayer = Players.LocalPlayer;
    local Frame = Instance.new("Frame");
    Frame.Name = "TradeListsRow";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    local v231 = 86 + (TradeLists.CHAT_POST_ENABLED and 28 or 0);
    Frame.Size = UDim2.new(0, 289, 0, v231);

    function u1._PressAddSlot(p232, p233) -- Line: 1779
        -- upvalues: u158 (ref), u1 (ref), openFinder (ref), Frame (copy)
        if not u158.Panel or u158.ListName ~= p232 then
            openFinder(Frame, p232, p233);

            return;
        end;

        if u158.Stop then
            pcall(u158.Stop);
        end;

        if u158.Panel then
            u158.Panel:Destroy();
        end;

        u158.Panel = nil;
        u158.Stop = nil;
        u158.ListName = nil;
        u1._Finder = nil;
    end;

    local AddButton = game.ReplicatedStorage.Gui.TradeGui.TradableGrid:FindFirstChild("AddButton");
    local u234 = {};
    local u235 = {};
    local u236 = {};

    for i, v in ipairs(TradeLists.LIST_NAMES) do
        local v237 = 26 + (i - 1) * 30;
        local u238 = TradeLists.TITLES[v];
        local success, result = pcall(function() -- Line: 259
            -- upvalues: u238 (copy)
            return require(game.ReplicatedStorage.Translate)(u238);
        end);

        if not success or type(result) ~= "string" then
            result = u238;
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.AutoLocalize = false;
        TextLabel.BackgroundTransparency = 1;
        TextLabel.BorderSizePixel = 0;
        TextLabel.FontFace = Font_new_ret;
        TextLabel.TextSize = 19;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.Text = result;
        TextLabel.Name = "Title" .. v;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel.Position = UDim2.new(0, 0, 0, v237);
        TextLabel.Size = UDim2.new(0, 94, 0, 26);
        TextLabel.Parent = Frame;
        table.insert(u236, TextLabel);
        u234[v] = TextLabel;
        local u239 = v;
        local v240 = {};

        for i2 = 1, TradeLists.MAX_ENTRIES do
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "Slot" .. u239 .. i2;
            Frame2.BackgroundColor3 = Color3_fromRGB_ret10;
            Frame2.BackgroundTransparency = 0.86;
            Frame2.BorderSizePixel = 0;
            Frame2.Position = UDim2.new(0, (i2 - 1) * 29 + 98, 0, v237);
            Frame2.Size = UDim2.new(0, 26, 0, 26);
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, 4);
            UICorner.Parent = Frame2;
            Frame2.Parent = Frame;
            table.insert(u236, Frame2);
            local ImageButton = Instance.new("ImageButton");
            ImageButton.Name = "Picture";
            ImageButton.BackgroundTransparency = 1;
            ImageButton.AutoButtonColor = false;
            ImageButton.ScaleType = Enum.ScaleType.Fit;
            ImageButton.Size = UDim2.new(1, 0, 1, 0);
            ImageButton.Visible = false;
            ImageButton.Parent = Frame2;
            local TextButton = Instance.new("TextButton");
            TextButton.Name = "Add";
            TextButton.AutoLocalize = false;
            TextButton.Text = "";
            TextButton.BackgroundTransparency = 1;
            TextButton.AutoButtonColor = false;
            TextButton.Size = UDim2.new(1, 0, 1, 0);
            TextButton.Visible = false;
            TextButton.Parent = Frame2;
            local v241;

            if AddButton then
                v241 = AddButton:Clone();
            else
                v241 = Instance.new("TextButton");
                v241.AutoLocalize = false;
                v241.BackgroundTransparency = 1;
                v241.FontFace = Font_new_ret2;
                v241.Text = "+";
                v241.TextScaled = true;
                v241.TextColor3 = Color3_fromRGB_ret;
            end;

            v241.Name = "Plus";
            v241.AnchorPoint = Vector2.new(0.5, 0.5);
            v241.Position = UDim2.new(0.5, 0, 0.5, 0);
            v241.Size = UDim2.new(0.72, 0, 0.72, 0);
            v241.Parent = TextButton;

            local function u243() -- Line: 1853
                -- upvalues: u239 (copy), u158 (ref), u1 (ref), openFinder (ref), Frame (copy)
                local v242 = u239;

                if not u158.Panel or u158.ListName ~= v242 then
                    openFinder(Frame, v242, nil);

                    return;
                end;

                if u158.Stop then
                    pcall(u158.Stop);
                end;

                if u158.Panel then
                    u158.Panel:Destroy();
                end;

                u158.Panel = nil;
                u158.Stop = nil;
                u158.ListName = nil;
                u1._Finder = nil;
            end;

            local u244 = false;
            TextButton.MouseButton1Click:Connect(function() -- Line: 297
                -- upvalues: u244 (ref), u243 (copy)
                if u244 then
                    return;
                end;

                u244 = true;
                u243();
                task.wait(0.1);
                u244 = false;
            end);

            if v241:IsA("GuiButton") then
                local function u246() -- Line: 1855
                    -- upvalues: u239 (copy), u158 (ref), u1 (ref), openFinder (ref), Frame (copy)
                    local v245 = u239;

                    if not u158.Panel or u158.ListName ~= v245 then
                        openFinder(Frame, v245, nil);

                        return;
                    end;

                    if u158.Stop then
                        pcall(u158.Stop);
                    end;

                    if u158.Panel then
                        u158.Panel:Destroy();
                    end;

                    u158.Panel = nil;
                    u158.Stop = nil;
                    u158.ListName = nil;
                    u1._Finder = nil;
                end;

                local u247 = false;
                v241.MouseButton1Click:Connect(function() -- Line: 297
                    -- upvalues: u247 (ref), u246 (copy)
                    if u247 then
                        return;
                    end;

                    u247 = true;
                    u246();
                    task.wait(0.1);
                    u247 = false;
                end);
            end;

            local u248 = u8.AddSlotHint[u239];
            local success2, result2 = pcall(function() -- Line: 259
                -- upvalues: u248 (copy)
                return require(game.ReplicatedStorage.Translate)(u248);
            end);

            if success2 and type(result2) == "string" then
                u248 = result2;
            end;

            pcall(function() -- Line: 269
                -- upvalues: TextButton (copy), u248 (copy)
                require(game.ReplicatedStorage.Gui.MouseoverBox).Register(TextButton, u248);
            end);
            local u249 = {
                Key = nil,
                HoverText = "",
                Slot = Frame2,
                Picture = ImageButton,
                Add = TextButton
            };
            v240[i2] = u249;

            local function u250() -- Line: 1863
                -- upvalues: u249 (copy), TradeLists (ref), u239 (copy)
                if u249.Key then
                    TradeLists.Toggle(u239, u249.Key, true);
                end;
            end;

            local u251 = false;
            ImageButton.MouseButton1Click:Connect(function() -- Line: 297
                -- upvalues: u251 (ref), u250 (copy)
                if u251 then
                    return;
                end;

                u251 = true;
                u250();
                task.wait(0.1);
                u251 = false;
            end);

            local function u252() -- Line: 1868
                -- upvalues: u249 (copy)
                return u249.HoverText;
            end;

            pcall(function() -- Line: 269
                -- upvalues: ImageButton (copy), u252 (copy)
                require(game.ReplicatedStorage.Gui.MouseoverBox).Register(ImageButton, u252);
            end);
            u1.AttachBeequipStats(ImageButton, function() -- Line: 1873
                -- upvalues: u249 (copy), TradeLists (ref), LocalPlayer (copy)
                local v253 = u249.Key and TradeLists.GetInfo(u249.Key);

                if v253 and v253.BeequipID then
                    return TradeLists.GetBeequipFile(LocalPlayer, u249.Key);
                end;

                return nil;
            end, true);
            local _ = i2;
        end;

        u235[u239] = v240;
    end;

    local u254, u255 = makeCheckBox(u8.ShowBox, Color3_fromRGB_ret, 170);
    u254.Name = "DisplayLookingFor";
    u254.Position = UDim2.new(0, 0, 0, 2);
    u254.Parent = Frame;
    local ShowHint = u8.ShowHint;
    local success, result = pcall(function() -- Line: 259
        -- upvalues: ShowHint (copy)
        return require(game.ReplicatedStorage.Translate)(ShowHint);
    end);

    if not success or type(result) ~= "string" then
        result = ShowHint;
    end;

    pcall(function() -- Line: 269
        -- upvalues: u254 (copy), result (copy)
        require(game.ReplicatedStorage.Gui.MouseoverBox).Register(u254, result);
    end);

    local function u256() -- Line: 1927
        -- upvalues: TradeLists (ref), LocalPlayer (copy)
        TradeLists.SetHidden(not TradeLists.IsHidden(LocalPlayer));
    end;

    local u257 = false;
    u254.MouseButton1Click:Connect(function() -- Line: 297
        -- upvalues: u257 (ref), u256 (copy)
        if u257 then
            return;
        end;

        u257 = true;
        u256();
        task.wait(0.1);
        u257 = false;
    end);

    local function u258() -- Line: 1933
    end;

    if TradeLists.CHAT_POST_ENABLED then
        local u259 = game.ReplicatedStorage.Gui.EggMenu.SubmenuButtons.ButtonStickerBook:Clone();
        u259.Name = "PostInChat";
        u259.Position = UDim2.new(0.5, -54, 0, 87);
        u259.Size = UDim2.new(0, 108, 0, 24);
        local ButtonTop = u259:FindFirstChild("ButtonTop");
        ButtonTop = ButtonTop;
        local v260;

        if ButtonTop then
            v260 = ButtonTop:FindFirstChildOfClass("ImageLabel");
        end;

        if v260 then
            v260:Destroy();
        end;

        ButtonTop = ButtonTop;
        local u261;

        if ButtonTop then
            u261 = ButtonTop:FindFirstChildOfClass("TextLabel");
        else
            u261 = ButtonTop;
        end;

        if ButtonTop and u261 then
            u261.AutoLocalize = false;
            u261.Position = UDim2.new(0.06, 0, 0, 0);
            u261.Size = UDim2.new(0.88, 0, 1, 0);
            local PostButton = u8.PostButton;
            local success2, result2 = pcall(function() -- Line: 259
                -- upvalues: PostButton (copy)
                return require(game.ReplicatedStorage.Translate)(PostButton);
            end);

            if not success2 or type(result2) ~= "string" then
                result2 = PostButton;
            end;

            local function isEmpty() -- Line: 1954
                -- upvalues: TradeLists (ref), LocalPlayer (copy)
                local v262;

                if #TradeLists.Get(LocalPlayer, "LookingFor") == 0 then
                    v262 = #TradeLists.Get(LocalPlayer, "Trading") == 0;
                else
                    v262 = false;
                end;

                return v262;
            end;

            u258 = function() -- Line: 1958
                -- upvalues: TradeLists (ref), LocalPlayer (copy), u259 (copy), ButtonTop (copy), u261 (copy), result2 (copy)
                local v263 = TradeLists.ChatPostWaitLeft();
                local math_ceil_ret = math.ceil(v263);
                local v264;

                if #TradeLists.Get(LocalPlayer, "LookingFor") == 0 then
                    v264 = #TradeLists.Get(LocalPlayer, "Trading") == 0;
                else
                    v264 = false;
                end;

                local v265 = (v264 or math_ceil_ret > 0) and 0.65 or 0;
                u259.BackgroundTransparency = v265;
                ButtonTop.BackgroundTransparency = v265;
                ButtonTop.AutoButtonColor = v265 == 0;
                u261.TextTransparency = v265;
                u261.Text = math_ceil_ret > 0 and result2 .. " (" .. math_ceil_ret .. ")" or result2;
            end;

            local u266 = false;

            local function countDown() -- Line: 1971
                -- upvalues: u266 (ref), u259 (copy), TradeLists (ref), u258 (ref)
                if u266 then
                    return;
                end;

                u266 = true;
                task.spawn(function() -- Line: 1974
                    -- upvalues: u259 (ref), TradeLists (ref), u258 (ref), u266 (ref)
                    while u259.Parent and TradeLists.ChatPostWaitLeft() > 0 do
                        u258();
                        task.wait(0.25);
                    end;

                    u266 = false;

                    if u259.Parent then
                        u258();
                    end;
                end);
            end;

            local function pressPost() -- Line: 1984
                -- upvalues: TradeLists (ref), u266 (ref), u259 (copy), u258 (ref)
                if TradeLists.PostInChat() then
                    if u266 then
                        return;
                    end;

                    u266 = true;
                    task.spawn(function() -- Line: 1974
                        -- upvalues: u259 (ref), TradeLists (ref), u258 (ref), u266 (ref)
                        while u259.Parent and TradeLists.ChatPostWaitLeft() > 0 do
                            u258();
                            task.wait(0.25);
                        end;

                        u266 = false;

                        if u259.Parent then
                            u258();
                        end;
                    end);
                end;
            end;

            local u267 = false;
            ButtonTop.MouseButton1Click:Connect(function() -- Line: 297
                -- upvalues: u267 (ref), pressPost (copy)
                if u267 then
                    return;
                end;

                u267 = true;
                pressPost();
                task.wait(0.1);
                u267 = false;
            end);
            u1._PressPostInChat = pressPost;

            local function u269() -- Line: 1992
                -- upvalues: TradeLists (ref), LocalPlayer (copy), u8 (ref)
                local v268;

                if #TradeLists.Get(LocalPlayer, "LookingFor") == 0 then
                    v268 = #TradeLists.Get(LocalPlayer, "Trading") == 0;
                else
                    v268 = false;
                end;

                if v268 then
                    local PostEmptyHint = u8.PostEmptyHint;
                    local success3, result3 = pcall(function() -- Line: 259
                        -- upvalues: PostEmptyHint (copy)
                        return require(game.ReplicatedStorage.Translate)(PostEmptyHint);
                    end);

                    if success3 and type(result3) == "string" then
                        return result3;
                    end;

                    return PostEmptyHint;
                end;

                if TradeLists.ChatPostWaitLeft() > 0 then
                    local PostWaitHint = u8.PostWaitHint;
                    local success3, result3 = pcall(function() -- Line: 259
                        -- upvalues: PostWaitHint (copy)
                        return require(game.ReplicatedStorage.Translate)(PostWaitHint);
                    end);

                    if success3 and type(result3) == "string" then
                        return result3;
                    end;

                    return PostWaitHint;
                end;

                local PostHint = u8.PostHint;
                local success3, result3 = pcall(function() -- Line: 259
                    -- upvalues: PostHint (copy)
                    return require(game.ReplicatedStorage.Translate)(PostHint);
                end);

                if success3 and type(result3) == "string" then
                    return result3;
                end;

                return PostHint;
            end;

            pcall(function() -- Line: 269
                -- upvalues: ButtonTop (copy), u269 (copy)
                require(game.ReplicatedStorage.Gui.MouseoverBox).Register(ButtonTop, u269);
            end);
            u259.Parent = Frame;
            table.insert(u236, u259);

            if TradeLists.ChatPostWaitLeft() > 0 and not u266 then
                u266 = true;
                task.spawn(function() -- Line: 1974
                    -- upvalues: u259 (copy), TradeLists (ref), u258 (ref), u266 (ref)
                    while u259.Parent and TradeLists.ChatPostWaitLeft() > 0 do
                        u258();
                        task.wait(0.25);
                    end;

                    u266 = false;

                    if u259.Parent then
                        u258();
                    end;
                end);
            end;
        end;
    end;

    local RemoveHint = u8.RemoveHint;
    local success2, result2 = pcall(function() -- Line: 259
        -- upvalues: RemoveHint (copy)
        return require(game.ReplicatedStorage.Translate)(RemoveHint);
    end);

    if not success2 or type(result2) ~= "string" then
        result2 = RemoveHint;
    end;

    local u270 = nil;
    local u271 = nil;

    local function fold() -- Line: 2010
        -- upvalues: TradeLists (ref), LocalPlayer (copy), u236 (copy), u157 (ref), u158 (ref), u1 (ref), u270 (ref), u271 (ref), Frame (copy)
        local v272 = not TradeLists.IsHidden(LocalPlayer);

        for _, v in ipairs(u236) do
            v.Visible = v272;
        end;

        if not v272 then
            if u157.Stop then
                pcall(u157.Stop);
            end;

            if u157.Panel then
                u157.Panel:Destroy();
            end;

            u157.Panel = nil;
            u157.Stop = nil;

            if u158.Stop then
                pcall(u158.Stop);
            end;

            if u158.Panel then
                u158.Panel:Destroy();
            end;

            u158.Panel = nil;
            u158.Stop = nil;
            u158.ListName = nil;
            u1._Finder = nil;
        end;

        if not u270 then
            return;
        end;

        local v273 = v272 and u270 or u271;
        local v274 = v273 - Frame.Size.Y.Offset;

        if v274 == 0 then
            return;
        end;

        Frame.Size = UDim2.new(Frame.Size.X.Scale, Frame.Size.X.Offset, 0, v273);
        local Parent = Frame.Parent;

        if not Parent then
            return;
        end;

        local Offset = Frame.Position.Y.Offset;

        for _, child in ipairs(Parent:GetChildren()) do
            if child ~= Frame and (child:IsA("GuiObject") and Offset < child.Position.Y.Offset) then
                child.Position = child.Position + UDim2.new(0, 0, 0, v274);
            end;
        end;

        if Parent:IsA("ScrollingFrame") then
            Parent.CanvasSize = Parent.CanvasSize + UDim2.new(0, 0, 0, v274);
        end;
    end;

    local u275 = nil;

    local function readSlotBase() -- Line: 2051
        -- upvalues: u235 (copy), TradeLists (ref), u275 (ref), u234 (copy), Frame (copy)
        local v276 = u235[TradeLists.LIST_NAMES[1]];
        u275 = {
            Step = v276[2] and (v276[2].Slot.Position.X.Offset - v276[1].Slot.Position.X.Offset or 0) or 0,
            Label = {},
            Slot = {}
        };

        for _, v in ipairs(TradeLists.LIST_NAMES) do
            u275.Label[v] = u234[v].Position.X.Offset;
            u275.Slot[v] = {};
            local v277 = v;

            for i, v2 in ipairs(u235[v]) do
                u275.Slot[v277][i] = v2.Slot.Position.X.Offset;
            end;
        end;

        local Slot = v276[#v276].Slot;
        u275.LabelX = u234[TradeLists.LIST_NAMES[1]].Position.X.Offset;
        u275.Free = math.max(0, Frame.Size.X.Offset - (Slot.Position.X.Offset + Slot.Size.X.Offset));
    end;

    readSlotBase();

    local function setX(p278, p279) -- Line: 2072
        local Position = p278.Position;
        p278.Position = UDim2.new(Position.X.Scale, p279, Position.Y.Scale, Position.Y.Offset);
    end;

    local function placeSlots(p280) -- Line: 2077
        -- upvalues: TradeLists (ref), LocalPlayer (copy), u275 (ref), u234 (copy), u235 (copy)
        local v281 = not TradeLists.IsHidden(LocalPlayer);
        local v282 = 3;

        for _, v in ipairs(TradeLists.LIST_NAMES) do
            local v283 = #TradeLists.Get(LocalPlayer, v) + 1;
            v282 = math.max(v282, v283);
        end;

        local math_min_ret = math.min(v282, TradeLists.MAX_ENTRIES);

        if p280 then
            math_min_ret = TradeLists.MAX_ENTRIES;
        end;

        local v284 = (TradeLists.MAX_ENTRIES - math_min_ret) * u275.Step;

        if not p280 then
            v284 = math.floor((v284 + u275.Free - u275.LabelX) / 2 + 0.5);
        end;

        for _, v in ipairs(TradeLists.LIST_NAMES) do
            local v285 = u234[v];
            local Position = v285.Position;
            v285.Position = UDim2.new(Position.X.Scale, u275.Label[v] + v284, Position.Y.Scale, Position.Y.Offset);
            local v286 = v;

            for i, v2 in ipairs(u235[v]) do
                local Slot = v2.Slot;
                local Position2 = Slot.Position;
                Slot.Position = UDim2.new(Position2.X.Scale, u275.Slot[v286][i] + v284, Position2.Y.Scale, Position2.Y.Offset);
                local v287;

                if v281 then
                    v287 = i <= math_min_ret;
                else
                    v287 = v281;
                end;

                v2.Slot.Visible = v287;
            end;
        end;
    end;

    local function v292() -- Line: 2104
        -- upvalues: TradeLists (ref), LocalPlayer (copy), u235 (copy), result2 (copy), u255 (copy), fold (copy), placeSlots (copy), u258 (ref), drawIndexTags (ref), u1 (ref)
        for _, v in ipairs(TradeLists.LIST_NAMES) do
            local v288 = TradeLists.Get(LocalPlayer, v);

            for i, v2 in ipairs(u235[v]) do
                local v289 = v288[i] and TradeLists.GetInfo(v288[i]);
                local v290;

                if i == #v288 + 1 then
                    v290 = #v288 < TradeLists.MAX_ENTRIES;
                else
                    v290 = false;
                end;

                v2.Add.Visible = v290;

                if v289 then
                    v2.Key = v289.Key;
                    local v291;

                    if v289.BeequipID then
                        v291 = "";
                    else
                        local Name = v289.Name;
                        local success3, result3 = pcall(function() -- Line: 259
                            -- upvalues: Name (copy)
                            return require(game.ReplicatedStorage.Translate)(Name);
                        end);

                        if success3 then
                            if type(result3) ~= "string" then
                                result3 = Name;
                            end;
                        else
                            result3 = Name;
                        end;

                        v291 = result3 .. "\n" .. result2;
                    end;

                    v2.HoverText = v291;
                    v2.Picture.Image = v289.Image;
                    v2.Picture.Visible = true;
                else
                    v2.Key = nil;
                    v2.Picture.Visible = false;
                end;
            end;
        end;

        u255(not TradeLists.IsHidden(LocalPlayer));
        fold();
        placeSlots();
        u258();
        drawIndexTags();

        if u1._CurrentInspector then
            u1.UpdateInspector(u1._CurrentInspector);
        end;
    end;

    v292();
    local u293 = TradeLists.Watch(LocalPlayer, v292);
    Frame.Destroying:Connect(function() -- Line: 2135
        -- upvalues: u293 (copy), u157 (ref), u158 (ref), u1 (ref)
        u293();

        if u157.Stop then
            pcall(u157.Stop);
        end;

        if u157.Panel then
            u157.Panel:Destroy();
        end;

        u157.Panel = nil;
        u157.Stop = nil;

        if u158.Stop then
            pcall(u158.Stop);
        end;

        if u158.Panel then
            u158.Panel:Destroy();
        end;

        u158.Panel = nil;
        u158.Stop = nil;
        u158.ListName = nil;
        u1._Finder = nil;
    end);
    placeSlots(true);
    ScreenInfo.ResizeGui(Frame);
    readSlotBase();
    local Offset = Frame.Size.Y.Offset;
    local math_floor_ret = math.floor(Offset * 26 / v231 + 0.5);
    u270 = math.max(0, Offset - math_floor_ret);
    local v294 = math.floor(Offset * 26 / v231 + 0.5) - math_floor_ret;
    u271 = math.max(0, v294);
    fold();
    placeSlots();

    return Frame;
end;

function u1.MarkIndexTile(p295, p296) -- Line: 2160
    -- upvalues: TradeLists (copy), Players (copy), u7 (copy), Font_new_ret3 (copy), Color3_fromRGB_ret16 (copy), u4 (copy), u153 (copy)
    if not (TradeLists.TRADE_LISTS_ENABLED and TradeLists.STICKER_INDEX_ENABLED) then
        return;
    end;

    local v297 = TradeLists.KeyForSticker(p296);

    if not TradeLists.GetInfo(v297) then
        return;
    end;

    local Overlay = p295.Overlay;

    if not Overlay then
        return;
    end;

    local LocalPlayer = Players.LocalPlayer;
    local v298 = {};

    for i, v in ipairs(TradeLists.LIST_NAMES) do
        local v299 = u7[v];
        local TextLabel = Instance.new("TextLabel");
        TextLabel.AutoLocalize = false;
        TextLabel.BackgroundTransparency = 1;
        TextLabel.BorderSizePixel = 0;
        TextLabel.FontFace = Font_new_ret3;
        TextLabel.TextSize = 14;
        TextLabel.TextColor3 = Color3_fromRGB_ret16;
        TextLabel.Text = v299;
        TextLabel.Name = "Tag" .. v;
        TextLabel.BackgroundTransparency = 0;
        TextLabel.BackgroundColor3 = u4[v].Base;
        TextLabel.TextScaled = true;
        TextLabel.Size = UDim2.new(0.38, 0, 0.3, 0);

        if i == 1 then
            TextLabel.Position = UDim2.new(0, 0, 0, 0);
        else
            TextLabel.AnchorPoint = Vector2.new(1, 0);
            TextLabel.Position = UDim2.new(1, 0, 0, 0);
        end;

        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 4);
        UICorner.Parent = TextLabel;
        TextLabel.Visible = table.find(TradeLists.Get(LocalPlayer, v), v297) ~= nil;
        TextLabel.Parent = Overlay;
        v298[v] = TextLabel;
    end;

    u153[v297] = v298;
end;

function u1.GetIndexTileObject(p300) -- Line: 2197
    -- upvalues: u153 (copy)
    local v301 = u153[p300];

    if v301 then
        v301 = v301.LookingFor;
    end;

    if v301 and (v301.Parent and v301:IsDescendantOf(game)) then
        return v301.Parent;
    end;

    return nil;
end;

local function setBoxButtonLook(p302, p303, p304, p305) -- Line: 2209
    -- upvalues: u5 (copy)
    local ButtonTop = p302:FindFirstChild("ButtonTop");
    local v306;

    if ButtonTop then
        v306 = ButtonTop:FindFirstChildWhichIsA("TextLabel");
    else
        v306 = ButtonTop;
    end;

    local v307 = p305 and 0.65 or 0;
    p302.BackgroundTransparency = v307;

    if ButtonTop then
        ButtonTop.BackgroundTransparency = v307;
        ButtonTop.AutoButtonColor = not p305;
    end;

    if v306 then
        v306.TextTransparency = v307;
        local u308 = u5[p303];
        local success, result = pcall(function() -- Line: 259
            -- upvalues: u308 (copy)
            return require(game.ReplicatedStorage.Translate)(u308);
        end);

        if success then
            if type(result) ~= "string" then
                result = u308;
            end;
        else
            result = u308;
        end;

        if p304 then
            result = "✓ " .. result;
        end;

        v306.Text = result;
    end;
end;

local function getInspectorKey(p309) -- Line: 2226
    -- upvalues: TradeLists (copy)
    local Sticker = p309.Sticker;

    if not Sticker then
        return nil;
    end;

    local success, result = pcall(function() -- Line: 2230
        -- upvalues: Sticker (copy)
        return Sticker:GetTypeDef();
    end);

    if not (success and result) then
        return nil;
    end;

    local v310 = TradeLists.KeyForSticker(result);

    if TradeLists.GetInfo(v310) then
        return v310;
    end;

    return nil;
end;

local function ensureInspectorBox(u311) -- Line: 2237
    -- upvalues: TradeLists (copy), u6 (copy), getInspectorKey (copy), u1 (copy)
    if u311._TradeListsBox then
        return u311._TradeListsBox;
    end;

    local Obj = u311.InfoBox.Obj;
    local BoxButtons = Obj:FindFirstChild("BoxButtons");

    if not BoxButtons then
        return nil;
    end;

    local v312 = BoxButtons:Clone();
    v312.Name = "BoxTradeLists";
    v312.LayoutOrder = BoxButtons.LayoutOrder + 1;
    v312.Visible = false;
    local v313 = {
        LookingFor = v312:FindFirstChild("ButtonPeel"),
        Trading = v312:FindFirstChild("ButtonDiscard")
    };

    if not (v313.LookingFor and v313.Trading) then
        v312:Destroy();

        return nil;
    end;

    for i, v in ipairs(TradeLists.LIST_NAMES) do
        local v314 = v313[v];
        v314.Name = "Button" .. v;
        v314.LayoutOrder = i;
        v314.Visible = true;
        v314.BackgroundColor3 = u6.Base;
        v314.Size = UDim2.new(0, math.floor(v314.Size.X.Offset * 1.3611111111111112 + 0.5), v314.Size.Y.Scale, v314.Size.Y.Offset);
        local ButtonTop = v314:FindFirstChild("ButtonTop");

        if ButtonTop then
            ButtonTop.BackgroundColor3 = u6.Top;
            ButtonTop.Size = UDim2.new(1, 0, ButtonTop.Size.Y.Scale, ButtonTop.Size.Y.Offset);
            local v315 = ButtonTop:FindFirstChildWhichIsA("TextLabel");

            if v315 then
                v315.AutoLocalize = false;
                v315.Size = UDim2.new(0.9, 0, v315.Size.Y.Scale, v315.Size.Y.Offset);
                v315.Position = UDim2.new(0.05, 0, v315.Position.Y.Scale, v315.Position.Y.Offset);
            end;

            local function u317() -- Line: 2281
                -- upvalues: getInspectorKey (ref), u311 (copy), TradeLists (ref), v (copy), u1 (ref)
                local v316 = getInspectorKey(u311);

                if not v316 then
                    return;
                end;

                if u311.Mode ~= "Index" then
                    return;
                end;

                TradeLists.Toggle(v, v316, true);
                u1.UpdateInspector(u311);
            end;

            local u318 = false;
            ButtonTop.MouseButton1Click:Connect(function() -- Line: 297
                -- upvalues: u318 (ref), u317 (copy)
                if u318 then
                    return;
                end;

                u318 = true;
                u317();
                task.wait(0.1);
                u318 = false;
            end);
        end;
    end;

    local TextStackReward = Obj:FindFirstChild("TextStackReward");
    local v319;

    if TextStackReward then
        v319 = TextStackReward:Clone();
        v319.Name = "TextTradeListsNote";
        v319.AutoLocalize = false;
        v319.LayoutOrder = v312.LayoutOrder + 1;
        v319.TextScaled = true;
        v319.TextXAlignment = Enum.TextXAlignment.Center;
        v319.TextTransparency = 0.25;
        v319.Visible = false;
        v319.Parent = Obj;
    else
        v319 = nil;
    end;

    v312.Parent = Obj;
    u311._TradeListsBox = {
        Box = v312,
        Buttons = v313,
        Note = v319
    };

    return u311._TradeListsBox;
end;

local function resizeInspector(u320) -- Line: 2315
    -- upvalues: RunService (copy)
    task.spawn(function() -- Line: 2317
        -- upvalues: u320 (copy), RunService (ref)
        pcall(function() -- Line: 2318
            -- upvalues: u320 (ref)
            u320.InfoBox:ResizeToContent();
        end);
        RunService.Heartbeat:Wait();
        pcall(function() -- Line: 2320
            -- upvalues: u320 (ref)
            u320.InfoBox:ResizeToContent();
        end);
    end);
end;

function u1.UpdateInspector(u321) -- Line: 2324
    -- upvalues: TradeLists (copy), u1 (copy), ensureInspectorBox (copy), Players (copy), getInspectorKey (copy), RunService (copy), u5 (copy), u8 (copy)
    if not (TradeLists.TRADE_LISTS_ENABLED and TradeLists.STICKER_INDEX_ENABLED) then
        return;
    end;

    if not u321 then
        return;
    end;

    u1._CurrentInspector = u321;
    local v322 = ensureInspectorBox(u321);

    if not v322 then
        return;
    end;

    local v323;

    if TradeLists.IsHidden(Players.LocalPlayer) or u321.Mode ~= "Index" then
        v323 = nil;
    else
        v323 = getInspectorKey(u321) or nil;
    end;

    if not v323 then
        if v322.Box.Visible or v322.Note and v322.Note.Visible then
            v322.Box.Visible = false;

            if v322.Note then
                v322.Note.Visible = false;
            end;

            task.spawn(function() -- Line: 2317
                -- upvalues: u321 (copy), RunService (ref)
                pcall(function() -- Line: 2318
                    -- upvalues: u321 (ref)
                    u321.InfoBox:ResizeToContent();
                end);
                RunService.Heartbeat:Wait();
                pcall(function() -- Line: 2320
                    -- upvalues: u321 (ref)
                    u321.InfoBox:ResizeToContent();
                end);
            end);
        end;

        return;
    end;

    local LocalPlayer = Players.LocalPlayer;
    local v324 = nil;

    for _, v in ipairs(TradeLists.LIST_NAMES) do
        local v325 = table.find(TradeLists.Get(LocalPlayer, v), v323) ~= nil;
        local v326, v327;

        if v325 then
            v326 = true;
            v327 = nil;
        else
            v326, v327 = TradeLists.CanAdd(v, v323);
        end;

        local v328 = v322.Buttons[v];
        local v329 = not v326;
        local ButtonTop = v328:FindFirstChild("ButtonTop");
        local v330;

        if ButtonTop then
            v330 = ButtonTop:FindFirstChildWhichIsA("TextLabel");
        else
            v330 = ButtonTop;
        end;

        local v331 = v329 and 0.65 or 0;
        v328.BackgroundTransparency = v331;

        if ButtonTop then
            ButtonTop.BackgroundTransparency = v331;
            ButtonTop.AutoButtonColor = not v329;
        end;

        if v330 then
            v330.TextTransparency = v331;
            local u332 = u5[v];
            local success, result = pcall(function() -- Line: 259
                -- upvalues: u332 (copy)
                return require(game.ReplicatedStorage.Translate)(u332);
            end);

            if success then
                if type(result) ~= "string" then
                    result = u332;
                end;
            else
                result = u332;
            end;

            if v325 then
                result = "✓ " .. result;
            end;

            v330.Text = result;
        end;

        if not (v326 or v324) then
            local u333 = v327 == "NotOwned" and u8.NotOwned or u8.Full;
            local u334 = TradeLists.TITLES[v];
            local success, result = pcall(function() -- Line: 259
                -- upvalues: u334 (copy)
                return require(game.ReplicatedStorage.Translate)(u334);
            end);

            if success then
                if type(result) ~= "string" then
                    result = u334;
                end;
            else
                result = u334;
            end;

            local success2, result2 = pcall(function() -- Line: 259
                -- upvalues: u333 (copy)
                return require(game.ReplicatedStorage.Translate)(u333);
            end);

            if success2 then
                if type(result2) ~= "string" then
                    result2 = u333;
                end;
            else
                result2 = u333;
            end;

            v324 = result .. " " .. result2;
        end;
    end;

    v322.Box.Visible = true;

    if v322.Note then
        v322.Note.Visible = v324 ~= nil;
        v322.Note.Text = v324 or "";
    end;

    task.spawn(function() -- Line: 2317
        -- upvalues: u321 (copy), RunService (ref)
        pcall(function() -- Line: 2318
            -- upvalues: u321 (ref)
            u321.InfoBox:ResizeToContent();
        end);
        RunService.Heartbeat:Wait();
        pcall(function() -- Line: 2320
            -- upvalues: u321 (ref)
            u321.InfoBox:ResizeToContent();
        end);
    end);
end;

function u1.HideInspectorButtons(u335) -- Line: 2376
    -- upvalues: RunService (copy)
    if not u335 then
        return;
    end;

    local _TradeListsBox = u335._TradeListsBox;

    if not _TradeListsBox then
        return;
    end;

    _TradeListsBox.Box.Visible = false;

    if _TradeListsBox.Note then
        _TradeListsBox.Note.Visible = false;
    end;

    task.spawn(function() -- Line: 2317
        -- upvalues: u335 (copy), RunService (ref)
        pcall(function() -- Line: 2318
            -- upvalues: u335 (ref)
            u335.InfoBox:ResizeToContent();
        end);
        RunService.Heartbeat:Wait();
        pcall(function() -- Line: 2320
            -- upvalues: u335 (ref)
            u335.InfoBox:ResizeToContent();
        end);
    end);
end;

return u1;