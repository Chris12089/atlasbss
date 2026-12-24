-- Decompiled with Potassium's decompiler.

local u1 = {
    Enabled = true
};
local Quests = require(game.ReplicatedStorage.Quests);
local Menus = require(game.ReplicatedStorage.Menus);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local Translate = require(game.ReplicatedStorage.Translate);
local QuestMenuData = require(script.Parent:WaitForChild("QuestMenuData"));
local NPCIcons = require(script.Parent:WaitForChild("NPCIcons"));
local TweenService = game:GetService("TweenService");
local TextService = game:GetService("TextService");
local TileScale = ScreenInfo.GetTileScale();

local function px(p2) -- Line: 49
    -- upvalues: TileScale (copy)
    return math.floor(p2 * TileScale + 0.5);
end;

local Highway = Enum.Font.Highway;
local math_floor_ret = math.floor(250 * TileScale + 0.5);
local math_floor_ret2 = math.floor(6 * TileScale + 0.5);
local math_floor_ret3 = math.floor(8 * TileScale + 0.5);
local math_floor_ret4 = math.floor(8 * TileScale + 0.5);
local math_floor_ret5 = math.floor(20 * TileScale + 0.5);
local math_floor_ret6 = math.floor(15 * TileScale + 0.5);
local math_max_ret = math.max(11, math_floor_ret6);
local math_floor_ret7 = math.floor(18 * TileScale + 0.5);
local math_max_ret2 = math.max(18, math_floor_ret5);
local math_floor_ret8 = math.floor(18 * TileScale + 0.5);
local math_max_ret3 = math.max(13, math_floor_ret8);
local math_floor_ret9 = math.floor(13 * TileScale + 0.5);
local math_max_ret4 = math.max(10, math_floor_ret9);
local math_floor_ret10 = math.floor(5 * TileScale + 0.5);
local math_floor_ret11 = math.floor(3 * TileScale + 0.5);
local math_floor_ret12 = math.floor(3 * TileScale + 0.5);
local math_floor_ret13 = math.floor(8 * TileScale + 0.5);
local math_floor_ret14 = math.floor(4 * TileScale + 0.5);
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(244, 108, 85);
local Color3_fromRGB_ret3 = Color3.fromRGB(110, 255, 96);
local u3 = script.Parent:WaitForChild("Color").Value:lerp(Color3.new(0, 0, 0), 0.2);
local Y = TextService:GetTextSize("Ag", math_max_ret4, Highway, Vector2.new(1000, 1000)).Y;
local u4 = Y + math.floor(2 * TileScale + 0.5);
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = {};
local u10 = false;
local u11 = {};
local u12 = false;

local function newGui(p13) -- Line: 112
    local Instance_new_ret = Instance.new(p13);
    Instance_new_ret.BorderSizePixel = 0;
    Instance_new_ret.ZIndex = 0;

    return Instance_new_ret;
end;

local function addCorner(p14) -- Line: 119
    -- upvalues: math_floor_ret14 (copy)
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret14);
    UICorner.Parent = p14;
end;

local function menusAreClosed() -- Line: 126
    -- upvalues: u5 (ref)
    local v15 = u5 and u5.Parent;

    if not v15 then
        return false;
    end;

    for _, v in ipairs(v15.Children) do
        if v.IsOpen then
            return false;
        end;
    end;

    return true;
end;

local function clearEntries() -- Line: 144
    -- upvalues: u9 (ref)
    for _, v in pairs(u9) do
        v.Frame:Destroy();
    end;

    u9 = {};
end;

local function ensureGui() -- Line: 155
    -- upvalues: u5 (ref), u6 (ref), u9 (ref), u10 (ref), math_floor_ret2 (copy), Menus (copy), math_floor_ret3 (copy), math_floor_ret (copy), u7 (ref), u8 (ref), Highway (copy), math_max_ret4 (copy), math_floor_ret10 (copy), u4 (copy)
    local v16 = u5 and u5.Parent;

    if v16 then
        v16 = v16.Frame;
    end;

    if v16 then
        v16 = v16:FindFirstChild("Backstage");
    end;

    if not v16 then
        return false;
    end;

    if u6 and u6.Parent == v16 then
        return true;
    end;

    if u6 then
        u6:Destroy();
    end;

    u9 = {};
    u10 = false;
    local Frame = Instance.new("Frame");
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 0;
    u6 = Frame;
    u6.Name = "QuestTracker";
    u6.BackgroundTransparency = 1;
    u6.Position = UDim2.new(0, math_floor_ret2, 0, Menus:GetDefaultRowSize().Y.Offset + math_floor_ret3);
    u6.Size = UDim2.new(0, math_floor_ret, 0, 0);
    local Frame2 = Instance.new("Frame");
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 0;
    u7 = Frame2;
    u7.Name = "Holder";
    u7.BackgroundTransparency = 1;
    u7.Size = UDim2.new(1, 0, 1, 0);
    u7.Visible = false;
    u7.Parent = u6;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BorderSizePixel = 0;
    TextLabel.ZIndex = 0;
    u8 = TextLabel;
    u8.Name = "MoreLabel";
    u8.BackgroundTransparency = 1;
    u8.Font = Highway;
    u8.TextSize = math_max_ret4;
    u8.TextColor3 = Color3.fromRGB(255, 255, 255);
    u8.TextStrokeTransparency = 0.5;
    u8.TextXAlignment = Enum.TextXAlignment.Left;
    u8.Size = UDim2.new(1, -math_floor_ret10, 0, u4);
    u8.Visible = false;
    u8.AutoLocalize = false;
    u8.Parent = u7;
    u6.Parent = v16;

    return true;
end;

local function getMaxHeight() -- Line: 208
    -- upvalues: u6 (ref), u5 (ref), ScreenInfo (copy), TileScale (copy), math_floor_ret4 (copy)
    local Y2 = u6.AbsolutePosition.Y;
    local Frame = u5.Parent.Frame;
    local v17 = Frame.AbsolutePosition.Y + Frame.AbsoluteSize.Y;
    local Bonuses = ScreenInfo.GetScreenGui():FindFirstChild("Bonuses");

    if Bonuses and (Bonuses:IsA("GuiObject") and Bonuses.Visible) then
        v17 = math.min(v17, Bonuses.AbsolutePosition.Y);
    end;

    local math_floor_ret15 = math.floor(60 * TileScale + 0.5);

    return math.max(math_floor_ret15, v17 - math_floor_ret4 - Y2);
end;

local function setShown(p18) -- Line: 228
    -- upvalues: u7 (ref), u10 (ref)
    if not u7 then
        return;
    end;

    if p18 == u10 then
        return;
    end;

    u10 = p18;

    if not p18 then
        u7.Visible = false;

        return;
    end;

    u7.Visible = true;

    if not u7:IsDescendantOf(game) then
        u7.Position = UDim2.new(0, 0, 0, 0);

        return;
    end;

    u7.Position = UDim2.new(-1.1, 0, 0, 0);
    u7:TweenPosition(UDim2.new(0, 0, 0, 0), "Out", "Quint", 0.25, true);
end;

local function makeBar(p19, p20) -- Line: 258
    -- upvalues: Color3_fromRGB_ret2 (copy), Y (copy), math_floor_ret11 (copy), math_floor_ret14 (copy), Color3_fromRGB_ret3 (copy), Highway (copy), math_max_ret4 (copy), math_floor_ret10 (copy)
    local Frame = Instance.new("Frame");
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 0;
    Frame.Name = p20;
    Frame.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame.BackgroundTransparency = 0.45;
    Frame.Size = UDim2.new(1, 0, 0, Y + 2 * math_floor_ret11);
    Frame.Visible = false;
    Frame.AutoLocalize = false;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret14);
    UICorner.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 0;
    Frame2.Name = "FillBar";
    Frame2.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame2.BackgroundTransparency = 0.3;
    Frame2.Size = UDim2.new(0, 0, 1, 0);
    Frame2.Parent = Frame;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, math_floor_ret14);
    UICorner2.Parent = Frame2;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BorderSizePixel = 0;
    TextLabel.ZIndex = 0;
    TextLabel.Name = "Description";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret4;
    TextLabel.TextWrapped = true;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.Text = "";
    TextLabel.AnchorPoint = Vector2.new(0.5, 0);
    TextLabel.Position = UDim2.new(0.5, 0, 0, 0);
    TextLabel.Size = UDim2.new(1, -2 * math_floor_ret10, 1, 0);
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = Frame;
    Frame.Parent = p19;

    return {
        Text = nil,
        Percent = nil,
        Frame = Frame,
        Fill = Frame2,
        Label = TextLabel,
        Height = Frame.Size.Y.Offset
    };
end;

local function setBarText(p21, p22) -- Line: 305
    -- upvalues: math_floor_ret (copy), math_floor_ret10 (copy), TextService (copy), math_max_ret4 (copy), Highway (copy), Y (copy), math_floor_ret11 (copy)
    if p21.Text == p22 then
        return;
    end;

    p21.Text = p22;
    p21.Label.Text = p22;
    local v23 = TextService:GetTextSize(p22, math_max_ret4, Highway, Vector2.new(math_floor_ret - 2 * math_floor_ret10, 10000)).Y / Y + 0.5;
    local math_floor_ret15 = math.floor(v23);
    p21.Height = math.clamp(math_floor_ret15, 1, 2) * Y + 2 * math_floor_ret11;
    p21.Frame.Size = UDim2.new(1, 0, 0, p21.Height);
end;

local function setBarPercent(p24, p25, p26) -- Line: 325
    -- upvalues: u10 (ref), TweenService (copy)
    if p24.Percent == p25 then
        return;
    end;

    p24.Percent = p25;

    if p24.Tween then
        p24.Tween:Cancel();
        p24.Tween = nil;
    end;

    local UDim2_new_ret = UDim2.new(p25, 0, 1, 0);

    if p26 or not (u10 and p24.Frame.Visible) then
        p24.Fill.Size = UDim2_new_ret;

        return;
    end;

    p24.Tween = TweenService:Create(p24.Fill, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2_new_ret
    });
    p24.Tween:Play();
end;

local function makeEntry(u27, p28, p29) -- Line: 347
    -- upvalues: math_floor_ret5 (copy), Color3_fromRGB_ret (copy), math_floor_ret14 (copy), math_floor_ret10 (copy), NPCIcons (copy), math_floor_ret7 (copy), u3 (copy), TileScale (copy), Highway (copy), math_max_ret (copy), QuestMenuData (copy), math_max_ret2 (copy), math_max_ret3 (copy), u1 (copy), makeBar (copy), u7 (ref)
    local Frame = Instance.new("Frame");
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 0;
    Frame.Name = "Quest";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.new(1, 0, 0, math_floor_ret5);
    local Frame2 = Instance.new("Frame");
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 0;
    Frame2.Name = "NameBar";
    Frame2.BackgroundColor3 = Color3_fromRGB_ret;
    Frame2.BackgroundTransparency = 0.4;
    Frame2.Size = UDim2.new(1, 0, 0, math_floor_ret5);
    Frame2.Parent = Frame;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret14);
    UICorner.Parent = Frame2;
    local v30 = math_floor_ret10;
    local v31 = NPCIcons.Make(p28.NPC);

    if v31 then
        local math_floor_ret15 = math.floor((math_floor_ret5 - math_floor_ret7) / 2);
        local Frame3 = Instance.new("Frame");
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = 0;
        Frame3.Name = "NpcIconBG";
        Frame3.BackgroundColor3 = u3;
        Frame3.BackgroundTransparency = 0.3;
        Frame3.AnchorPoint = Vector2.new(0, 0.5);
        Frame3.Position = UDim2.new(0, math_floor_ret15, 0.5, 0);
        Frame3.Size = UDim2.new(0, math_floor_ret7, 0, math_floor_ret7);
        Frame3.Parent = Frame2;
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0.5, 0);
        UICorner2.Parent = Frame3;
        v31.ZIndex = 0;
        v31.AnchorPoint = Vector2.new(0.5, 0.5);
        v31.Position = UDim2.new(0.5, 0, 0.5, 0);
        local v32 = v31:IsA("ViewportFrame") and 1.12 or 1;
        v31.Size = UDim2.new(v32, 0, v32, 0);
        NPCIcons.SetTransparency(v31, 0.1);
        v31.Parent = Frame3;
        v30 = math_floor_ret15 + math_floor_ret7 + math.floor(4 * TileScale + 0.5);
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.BorderSizePixel = 0;
    TextLabel.ZIndex = 0;
    TextLabel.Name = "QuestName";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.Text = QuestMenuData.GetTitle(p28, u27, p29);
    TextLabel.Position = UDim2.new(0, v30, 0, 0);
    TextLabel.Size = UDim2.new(1, -(v30 + math_max_ret2), 1, 0);
    TextLabel.Parent = Frame2;
    local TextButton = Instance.new("TextButton");
    TextButton.BorderSizePixel = 0;
    TextButton.ZIndex = 0;
    TextButton.Name = "RemoveButton";
    TextButton.BackgroundTransparency = 1;
    TextButton.AutoButtonColor = false;
    TextButton.Font = Enum.Font.SourceSansBold;
    TextButton.TextSize = math_max_ret3;
    TextButton.Text = "×";
    TextButton.TextTransparency = 0.45;
    TextButton.AnchorPoint = Vector2.new(1, 0);
    TextButton.Position = UDim2.new(1, 0, 0, 0);
    TextButton.Size = UDim2.new(0, math_max_ret2, 1, 0);
    TextButton.AutoLocalize = false;
    TextButton.Parent = Frame2;
    TextButton.MouseEnter:Connect(function() -- Line: 421
        -- upvalues: TextButton (copy)
        TextButton.TextTransparency = 0;
    end);
    TextButton.MouseLeave:Connect(function() -- Line: 425
        -- upvalues: TextButton (copy)
        TextButton.TextTransparency = 0.45;
    end);
    TextButton.MouseButton1Click:Connect(function() -- Line: 429
        -- upvalues: QuestMenuData (ref), u27 (copy), u1 (ref)
        QuestMenuData.SetTracked(u27, false);
        u1.Update(true);
    end);
    local v33 = {
        DoneBar = nil,
        Name = u27,
        Quest = p28,
        Frame = Frame,
        Bars = {},
        Height = math_floor_ret5
    };
    local Tasks = QuestMenuData.GetTasks(p28, p29);

    for i, _ in ipairs(Tasks) do
        v33.Bars[i] = makeBar(Frame, "TaskBar");
    end;

    v33.DoneBar = makeBar(Frame, "DoneBar");
    v33.DoneBar.Fill.Size = UDim2.new(1, 0, 1, 0);
    v33.DoneBar.Percent = 1;
    Frame.Parent = u7;

    return v33;
end;

local function updateEntry(p34, p35, p36, p37) -- Line: 460
    -- upvalues: math_floor_ret5 (copy), math_floor_ret12 (copy), QuestMenuData (copy), setBarText (copy), Translate (copy), setBarPercent (copy)
    local Quest = p34.Quest;
    local u38 = math_floor_ret5 + math_floor_ret12;

    local function place(p39) -- Line: 468
        -- upvalues: u38 (ref), math_floor_ret12 (ref)
        p39.Frame.Position = UDim2.new(0, 0, 0, u38);
        p39.Frame.Visible = true;
        u38 = u38 + (p39.Height + math_floor_ret12);
    end;

    if QuestMenuData.IsComplete(p35) then
        for _, v in ipairs(p34.Bars) do
            v.Frame.Visible = false;
        end;

        setBarText(p34.DoneBar, Translate(QuestMenuData.GetCompleteMessage(Quest, true)));
        local DoneBar = p34.DoneBar;
        DoneBar.Frame.Position = UDim2.new(0, 0, 0, u38);
        DoneBar.Frame.Visible = true;
        u38 = u38 + (DoneBar.Height + math_floor_ret12);
    else
        p34.DoneBar.Frame.Visible = false;
        local Tasks = QuestMenuData.GetTasks(Quest, p36);

        for i, v in ipairs(p34.Bars) do
            local v40 = p35[i];
            local v41 = Tasks[i];

            if v40 and (v41 and v40[1] < 1) then
                local v42 = Translate(QuestMenuData.GetTaskText(v41, v40, "Complete!", p36));
                setBarText(v, (string.gsub(v42, "\n", " ")));
                setBarPercent(v, v40[1], p37);
                v.Frame.Position = UDim2.new(0, 0, 0, u38);
                v.Frame.Visible = true;
                u38 = u38 + (v.Height + math_floor_ret12);
            else
                v.Frame.Visible = false;
            end;
        end;
    end;

    p34.Height = u38 - math_floor_ret12;
    p34.Frame.Size = UDim2.new(1, 0, 0, p34.Height);

    return p34.Height;
end;

local function update(p43) -- Line: 524
    -- upvalues: ClientStatCache (copy), QuestMenuData (copy), u7 (ref), u10 (ref), clearEntries (copy), u5 (ref), ensureGui (copy), u9 (ref), makeEntry (copy), Quests (copy), getMaxHeight (copy), updateEntry (copy), u4 (copy), math_floor_ret13 (copy), u8 (ref), math_floor_ret10 (copy), TileScale (copy), setShown (copy)
    local v44 = ClientStatCache:Get();

    if not v44 then
        return;
    end;

    local v45 = {};

    for _, v in ipairs(QuestMenuData.Sync(v44)) do
        if QuestMenuData.IsTracked(v) then
            table.insert(v45, v);
        end;
    end;

    if #v45 == 0 then
        if u7 and u10 ~= false then
            u10 = false;
            u7.Visible = false;
        end;

        clearEntries();

        return;
    end;

    local v46 = u5 and u5.Parent;
    local v47;

    if v46 then
        v47 = true;

        for _, v in ipairs(v46.Children) do
            if v.IsOpen then
                v47 = false;
                break;
            end;
        end;
    else
        v47 = false;
    end;

    if not v47 then
        if not u7 then
            return;
        end;

        if u10 == false then
            return;
        end;

        u10 = false;
        u7.Visible = false;

        return;
    end;

    if not ensureGui() then
        return;
    end;

    local v48 = {};

    for _, v in ipairs(v45) do
        v48[v] = true;

        if not u9[v] then
            u9[v] = makeEntry(v, Quests:Get(v), v44);
        end;
    end;

    for i, v in pairs(u9) do
        if not v48[i] then
            v.Frame:Destroy();
            u9[i] = nil;
        end;
    end;

    local v49 = getMaxHeight();
    local v50 = 0;
    local v51 = 0;
    local v52 = 0;

    for i, v in ipairs(v45) do
        local v53 = u9[v];
        local v54 = Quests:Progress(v, v44);
        local v55;

        if v54 and v50 == 0 then
            local v56 = updateEntry(v53, v54, v44, p43);
            local v57;

            if i < #v45 then
                v57 = v49 - u4;
            else
                v57 = v49;
            end;

            v55 = v51 == 0 and true or v52 + v56 <= v57;

            if v55 then
                v53.Frame.Position = UDim2.new(0, 0, 0, v52);
                v52 = v52 + (v56 + math_floor_ret13);
                v51 = v51 + 1;
            end;
        else
            v55 = false;
        end;

        v53.Frame.Visible = v55;

        if not v55 then
            v50 = v50 + 1;
        end;
    end;

    if v50 > 0 then
        u8.Text = "+" .. v50 .. " more";
        u8.Position = UDim2.new(0, math_floor_ret10, 0, v52 - math_floor_ret13 + math.floor(2 * TileScale + 0.5));
        u8.Visible = true;
    else
        u8.Visible = false;
    end;

    setShown(true);
end;

function u1.Update(p58) -- Line: 627
    -- upvalues: u1 (copy), u5 (ref), update (copy), u12 (ref)
    if not u1.Enabled then
        return;
    end;

    if not u5 then
        return;
    end;

    local success, result = pcall(update, p58);

    if not (success or u12) then
        u12 = true;
        warn("QuestTracker error: " .. tostring(result));
    end;
end;

function u1.Init(u59) -- Line: 646
    -- upvalues: u5 (ref), u1 (copy), u11 (copy)
    u5 = u59;

    if not u1.Enabled then
        return;
    end;

    local function onMenusChanged() -- Line: 654
        -- upvalues: u1 (ref)
        u1.Update(true);
    end;

    u59.DoOnConstruct(function() -- Line: 659
        -- upvalues: u59 (copy), u11 (ref), onMenusChanged (copy)
        local Parent = u59.Parent;

        if not Parent then
            return;
        end;

        for _, v in ipairs(Parent.Children) do
            if not u11[v] then
                u11[v] = true;
                v.DoOnOpen(onMenusChanged);
                v.DoOnClose(onMenusChanged);
            end;
        end;

        task.defer(onMenusChanged);
    end);
end;

return u1;