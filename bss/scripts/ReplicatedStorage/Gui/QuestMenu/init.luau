-- Decompiled with Potassium's decompiler.

local u1 = {};
local Quests = require(game.ReplicatedStorage.Quests);
local Menus = require(game.ReplicatedStorage.Menus);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local Translate = require(game.ReplicatedStorage.Translate);
local MouseoverBox = require(game.ReplicatedStorage.Gui.MouseoverBox);
local QuestMenuData = require(script:WaitForChild("QuestMenuData"));
local NPCIcons = require(script:WaitForChild("NPCIcons"));
local QuestTracker = require(script:WaitForChild("QuestTracker"));
local TweenService = game:GetService("TweenService");
local TextService = game:GetService("TextService");
local UserInputService = game:GetService("UserInputService");
local RunService = game:GetService("RunService");
ClientStatCache.WaitUntilLoad();
local Value = script:WaitForChild("Color").Value;
local u2 = Value:lerp(Color3.fromRGB(255, 255, 255), 0.25);
local TileScale = ScreenInfo.GetTileScale();

local function px(p3) -- Line: 64
    -- upvalues: TileScale (copy)
    return math.floor(p3 * TileScale + 0.5);
end;

local math_floor_ret = math.floor(30 * TileScale + 0.5);
local math_floor_ret2 = math.floor(4 * TileScale + 0.5);
local math_floor_ret3 = math.floor(21 * TileScale + 0.5);
local math_floor_ret4 = math.floor(6 * TileScale + 0.5);
local math_floor_ret5 = math.floor(10 * TileScale + 0.5);
local math_floor_ret6 = math.floor(40 * TileScale + 0.5);
local math_floor_ret7 = math.floor(9 * TileScale + 0.5);
local math_floor_ret8 = math.floor(10 * TileScale + 0.5);
local math_floor_ret9 = math.floor(5 * TileScale + 0.5);
local math_floor_ret10 = math.floor(16 * TileScale + 0.5);
local math_floor_ret11 = math.floor(10 * TileScale + 0.5);
local math_max_ret = math.max(7, math_floor_ret11);
local math_floor_ret12 = math.floor(2 * TileScale + 0.5);
local math_max_ret2 = math.max(1, math_floor_ret12);
local math_floor_ret13 = math.floor(8 * TileScale + 0.5);
local math_floor_ret14 = math.floor(2 * TileScale + 0.5);
local math_floor_ret15 = math.floor(34 * TileScale + 0.5);
local math_floor_ret16 = math.floor(6 * TileScale + 0.5);
local math_floor_ret17 = math.floor(1 * TileScale + 0.5);
local u4 = math_floor_ret16 + math_floor_ret15 + math_floor_ret16;
local u5 = Value:lerp(Color3.new(0, 0, 0), 0.2);
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local u6 = 2 * TileScale;
local math_floor_ret18 = math.floor(15 * TileScale + 0.5);
local math_max_ret3 = math.max(11, math_floor_ret18);
local u7 = 2 * TileScale;
local math_floor_ret19 = math.floor(4 * TileScale + 0.5);
local math_floor_ret20 = math.floor(6 * TileScale + 0.5);
local Color3_fromRGB_ret2 = Color3.fromRGB(106, 119, 127);
local Color3_fromRGB_ret3 = Color3.fromRGB(164, 174, 179);
local math_max_ret4 = math.max(12, 17 * TileScale);
local math_ceil_ret = math.ceil(u7);
local u8 = math_floor_ret20 + (math_max_ret3 + math_ceil_ret * 2) + math.floor(4 * TileScale + 0.5);
local math_floor_ret21 = math.floor(8 * TileScale + 0.5);

if QuestTracker.Enabled then
    math_floor_ret21 = u8;
end;

local math_floor_ret22 = math.floor(16 * TileScale + 0.5);
local u9 = math_floor_ret4 + math_floor_ret22 + math.floor(4 * TileScale + 0.5);
local math_floor_ret23 = math.floor(5 * TileScale + 0.5);
local math_floor_ret24 = math.floor(40 * TileScale + 0.5);
local math_floor_ret25 = math.floor(700 * TileScale + 0.5);
local TweenInfo_new_ret = TweenInfo.new(0.7, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

local function makeControl(p10, p11, p12, p13, p14, p15) -- Line: 145
    -- upvalues: Color3_fromRGB_ret2 (copy), math_max_ret3 (copy), math_floor_ret19 (copy), u7 (copy), Color3_fromRGB_ret3 (copy), math_max_ret4 (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = p11;
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.AnchorPoint = Vector2.new(1, 0);
    TextButton.Position = UDim2.new(1, -p13, 0, 0);
    TextButton.Size = UDim2.new(0, p12, 1, 0);
    TextButton.Parent = p10;
    local Frame = Instance.new("Frame");
    Frame.Name = "Box";
    Frame.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame.BorderSizePixel = 0;
    Frame.AnchorPoint = Vector2.new(1, 0.5);
    Frame.Position = UDim2.new(1, -p14, 0.5, 0);
    Frame.Size = UDim2.new(0, math_max_ret3, 0, math_max_ret3);
    Frame.Parent = TextButton;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret19);
    UICorner.Parent = Frame;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Thickness = u7;
    UIStroke.Color = Color3_fromRGB_ret3;
    UIStroke.Parent = Frame;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Symbol";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    TextLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
    TextLabel.Size = UDim2.new(1, 0, 1, 0);
    TextLabel.Font = Enum.Font.SourceSansBold;
    TextLabel.TextSize = math_max_ret4;
    TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255);
    TextLabel.Text = p15;
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = Frame;

    return TextButton;
end;

local u16 = (function() -- Line: 267, Name: makeProtoTaskBar
    -- upvalues: math_floor_ret7 (copy), math_floor_ret6 (copy), math_floor_ret9 (copy), math_floor_ret13 (copy), math_floor_ret14 (copy), math_floor_ret10 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "TaskBar";
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = Color3.fromRGB(244, 108, 85);
    Frame.AnchorPoint = Vector2.new(0.5, 0);
    Frame.Size = UDim2.new(1, -2 * math_floor_ret7, 0, math_floor_ret6);
    Frame.AutoLocalize = false;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret9);
    UICorner.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "FillBar";
    Frame2.BorderSizePixel = 0;
    Frame2.BackgroundColor3 = Color3.fromRGB(110, 255, 96);
    Frame2.AnchorPoint = Vector2.new(0, 0);
    Frame2.Position = UDim2.new(0, 0, 0, 0);
    Frame2.Size = UDim2.new(1, 0, 1, 0);
    Frame2.AutoLocalize = false;
    Frame2.Parent = Frame;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, math_floor_ret9);
    UICorner2.Parent = Frame2;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Description";
    TextLabel.Font = "Highway";
    TextLabel.BorderSizePixel = 0;
    TextLabel.Parent = Frame;
    TextLabel.BackgroundColor3 = Color3.new(1, 1, 1);
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Text = "Temp";
    TextLabel.TextWrapped = true;
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    TextLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
    TextLabel.Size = UDim2.new(1, -2 * math_floor_ret13, 1, -2 * math_floor_ret14);
    TextLabel.TextSize = math_floor_ret10;
    TextLabel.AutoLocalize = false;

    return Frame;
end)();
local u17 = (function() -- Line: 198, Name: makeProtoQuestBox
    -- upvalues: u2 (copy), math_floor_ret (copy), math_floor_ret3 (copy), u4 (copy), math_floor_ret2 (copy), TileScale (copy), QuestTracker (copy), makeControl (copy), u8 (copy), math_floor_ret20 (copy), math_ceil_ret (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "QuestBox";
    Frame.BackgroundColor3 = u2;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.new(1, 0, 0, math_floor_ret);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "TaskArea";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ClipsDescendants = true;
    Frame2.Position = UDim2.new(0, 0, 0, math_floor_ret);
    Frame2.Size = UDim2.new(1, 0, 1, -math_floor_ret);
    Frame2.Parent = Frame;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "TitleBarBG";
    Frame3.BorderSizePixel = 0;
    Frame3.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame3.BackgroundTransparency = 0.25;
    Frame3.Size = UDim2.new(1, 0, 0, math_floor_ret);
    Frame3.Parent = Frame;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "DragButton";
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.Selectable = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Size = UDim2.new(1, 0, 1, 0);
    TextButton.Parent = Frame3;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "TitleBar";
    TextLabel.Font = "Highway";
    TextLabel.BorderSizePixel = 0;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Text = "";
    TextLabel.TextWrapped = false;
    TextLabel.TextSize = math_floor_ret3;
    TextLabel.Position = UDim2.new(0, u4, 0, math_floor_ret2);
    TextLabel.Size = UDim2.new(1, -2 * u4, 1, -2 * math_floor_ret2);
    TextLabel.Parent = Frame3;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Name = "TitleStroke";
    UIStroke.Thickness = 2 * TileScale;
    UIStroke.Transparency = 1;
    UIStroke.Parent = TextLabel;

    if QuestTracker.Enabled then
        makeControl(Frame3, "TrackButton", u8, 0, math_floor_ret20 + math_ceil_ret, "✓");
    end;

    return Frame;
end)();
local u18 = 1;
local u19 = nil;
local u20 = nil;
local u21 = nil;
local u22 = -1;
local u23 = false;

local function fitTaskText(u24) -- Line: 345
    -- upvalues: TextService (copy), math_floor_ret10 (copy), math_max_ret (copy), math_max_ret2 (copy)
    local AbsoluteSize = u24.AbsoluteSize;

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return;
    end;

    local Text = u24.Text;
    local Vector2_new_ret = Vector2.new(AbsoluteSize.X, 100000);

    local function fits(p25) -- Line: 357
        -- upvalues: TextService (ref), Text (copy), u24 (copy), Vector2_new_ret (copy), AbsoluteSize (copy)
        return TextService:GetTextSize(Text, p25, u24.Font, Vector2_new_ret).Y <= AbsoluteSize.Y;
    end;

    local v26 = math_floor_ret10;

    while math_max_ret < v26 and TextService:GetTextSize(Text, v26, u24.Font, Vector2_new_ret).Y > AbsoluteSize.Y do
        v26 = math.max(math_max_ret, v26 - math_max_ret2);
    end;

    u24.TextSize = v26;
    u24.TextScaled = TextService:GetTextSize(Text, v26, u24.Font, Vector2_new_ret).Y > AbsoluteSize.Y;
end;

local function layoutTitle(p27) -- Line: 375
    -- upvalues: u4 (copy), u9 (copy), math_floor_ret21 (ref), TextService (copy), math_floor_ret3 (copy), math_floor_ret2 (copy)
    local TitleBarBG = p27.Obj.TitleBarBG;
    local TitleBar = TitleBarBG.TitleBar;
    local X = TitleBarBG.AbsoluteSize.X;

    if X <= 0 then
        return;
    end;

    local v28 = p27.HasIcon and u4 or u9;
    local v29 = math_floor_ret21;
    local math_max_ret5 = math.max(v28, v29);
    local v30 = TextService:GetTextSize(TitleBar.Text, math_floor_ret3, TitleBar.Font, Vector2.new(100000, 1000)).X + 2;
    local v31 = X - math_max_ret5 * 2;

    if v30 * 0.8 <= v31 then
        v28 = math_max_ret5;
    else
        v31 = X - (v28 + v29);
    end;

    TitleBar.Position = UDim2.new(0, v28, 0, math_floor_ret2);
    TitleBar.Size = UDim2.new(0, v31, 1, -2 * math_floor_ret2);
    local math_min_ret = math.min(1, v31 / v30);

    if math_min_ret < 0.6 then
        TitleBar.TextWrapped = true;
        TitleBar.TextScaled = true;

        return;
    end;

    TitleBar.TextWrapped = false;
    TitleBar.TextScaled = false;
    local math_floor_ret26 = math.floor(math_floor_ret3 * math_min_ret);
    TitleBar.TextSize = math.max(1, math_floor_ret26);
end;

local function updateAlert(p32, p33) -- Line: 432
    -- upvalues: math_floor_ret22 (copy)
    local v34 = (p32.Minimized and p32.AllComplete) == true;

    if v34 == p32.AlertShown then
        return;
    end;

    p32.AlertShown = v34;
    local Alert = p32.Alert;

    if v34 then
        local UDim2_new_ret = UDim2.new(0, math_floor_ret22, 0, math_floor_ret22);

        if p33 then
            Alert.Size = UDim2_new_ret;

            return;
        end;

        Alert:TweenSize(UDim2_new_ret, "Out", "Elastic", 0.5, true);

        return;
    end;

    local UDim2_new_ret = UDim2.new(0, 0, 0, 0);

    if p33 then
        Alert.Size = UDim2_new_ret;

        return;
    end;

    Alert:TweenSize(UDim2_new_ret, "Out", "Quad", 0.25, true);
end;

local function makeQuestBox(p35) -- Line: 469
    -- upvalues: Quests (copy), QuestMenuData (copy), ClientStatCache (copy), u17 (copy), math_floor_ret (copy), math_floor_ret8 (copy), math_floor_ret6 (copy), layoutTitle (copy), NPCIcons (copy), u5 (copy), math_floor_ret16 (copy), math_floor_ret17 (copy), math_floor_ret15 (copy), Color3_fromRGB_ret (copy), u6 (copy), TileScale (copy), math_floor_ret4 (copy), math_floor_ret22 (copy), MouseoverBox (copy), u16 (copy), fitTaskText (copy)
    local v36 = Quests:Get(p35);

    if not QuestMenuData.IsDisplayable(v36) then
        return nil;
    end;

    local v37 = ClientStatCache:Get();
    local Tasks = QuestMenuData.GetTasks(v36, v37);
    local v38 = u17:Clone();
    local TaskArea = v38.TaskArea;
    local TitleBarBG = v38.TitleBarBG;
    local TitleBar = TitleBarBG.TitleBar;
    local u39 = {
        Height = 0,
        AllComplete = false,
        HasIcon = false,
        Alert = nil,
        AlertShown = false,
        BarTransparency = 0.25,
        TargetY = nil,
        Placed = false,
        MoveTween = nil,
        SizeTween = nil,
        Quest = v36,
        Name = p35,
        Obj = v38,
        TaskBars = {},
        TaskBarProgs = {},
        FullHeight = math_floor_ret + math_floor_ret8 + #Tasks * (math_floor_ret6 + math_floor_ret8),
        Minimized = QuestMenuData.IsMinimized(p35),
        TrackButton = TitleBarBG:FindFirstChild("TrackButton")
    };
    TitleBar.Text = QuestMenuData.GetTitle(v36, p35, v37);
    TitleBarBG:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 523
        -- upvalues: layoutTitle (ref), u39 (copy)
        layoutTitle(u39);
    end);
    local v40 = NPCIcons.Make(v36.NPC);

    if v40 then
        local Frame = Instance.new("Frame");
        Frame.Name = "NpcIconBG";
        Frame.BackgroundColor3 = u5;
        Frame.BorderSizePixel = 0;
        Frame.Position = UDim2.new(0, math_floor_ret16, 0, math_floor_ret17);
        Frame.Size = UDim2.new(0, math_floor_ret15, 0, math_floor_ret15);
        Frame.Parent = TitleBarBG;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0.5, 0);
        UICorner.Parent = Frame;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Name = "Ring";
        UIStroke.Color = Color3_fromRGB_ret;
        UIStroke.Thickness = u6;
        UIStroke.Parent = Frame;
        local v41 = v40:IsA("ViewportFrame") and 1.12 or 1;
        v40.AnchorPoint = Vector2.new(0.5, 0.5);
        v40.Position = UDim2.new(0.5, 0, 0.5, 0);
        v40.Size = UDim2.new(v41, 0, v41, 0);
        v40.Parent = Frame;
        u39.HasIcon = true;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Alert";
    ImageLabel.Image = game.ReplicatedStorage.Menus:WaitForChild("AlertDecal").Texture;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Size = UDim2.new(0, 0, 0, 0);

    if u39.HasIcon then
        ImageLabel.Position = UDim2.new(0, math_floor_ret16 + math_floor_ret15 - math.floor(4 * TileScale + 0.5), 0, math_floor_ret17 + math.floor(5 * TileScale + 0.5));
    else
        ImageLabel.Position = UDim2.new(0, math_floor_ret4 + math.floor(math_floor_ret22 / 2), 0.5, 0);
    end;

    ImageLabel.Parent = TitleBarBG;
    u39.Alert = ImageLabel;

    if u39.TrackButton then
        u39.TrackButton.Box.Symbol.Visible = QuestMenuData.IsTracked(p35);
        MouseoverBox.Register(u39.TrackButton, "Show this quest on screen while the menu is closed.");
    end;

    for i, _ in ipairs(Tasks) do
        local u42 = u16:Clone();
        u42.Position = UDim2.new(0.5, 0, 0, math_floor_ret8 + (i - 1) * (math_floor_ret6 + math_floor_ret8));
        u42.Description.TextScaled = false;
        u42.Description:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 599
            -- upvalues: fitTaskText (ref), u42 (copy)
            fitTaskText(u42.Description);
        end);
        u42.Parent = TaskArea;
        table.insert(u39.TaskBars, u42);
    end;

    local Theme = QuestMenuData.GetTheme(v36);

    if Theme then
        v38.BackgroundColor3 = Theme.BackgroundColor;
        TitleBarBG.BackgroundColor3 = Theme.TitleBarColor;
        TitleBarBG.BackgroundTransparency = Theme.TitleBarTransparency or 0;

        if Theme.TextColor then
            TitleBar.TextColor3 = Theme.TextColor;
        end;

        if Theme.TextStroke then
            local TitleStroke = TitleBar.TitleStroke;
            TitleStroke.Color = Theme.TextStroke;
            TitleStroke.Transparency = 0;
        end;
    end;

    u39.BarTransparency = TitleBarBG.BackgroundTransparency;

    return u39;
end;

local function updateQuestTaskBar(p43, p44, p45, p46, p47, p48, p49, p50) -- Line: 638
    -- upvalues: u19 (ref), QuestMenuData (copy), Translate (copy), fitTaskText (copy)
    local v51 = p43.TaskBars[p44];

    if not p49 then
        local v52 = p43.TaskBarProgs[p44];

        if v52 and (p45[1] == v52[1] and (p45[2] == v52[2] and p45[3] == v52[3])) then
            return false;
        end;
    end;

    p43.TaskBarProgs[p44] = p45;
    local UDim2_new_ret = UDim2.new(p45[1], 0, 1, 0);

    if p48 or (p43.Minimized or not (u19 and (u19.IsOpen and v51.FillBar.Parent))) then
        v51.FillBar.Size = UDim2_new_ret;
    else
        v51.FillBar:TweenSize(UDim2_new_ret, "Out", "Quad", 0.4, true);
    end;

    local TaskText, v53 = QuestMenuData.GetTaskText(p46, p45, p47, p50);

    if v53 and not v51.FillBar:FindFirstChild("BarColorChange") then
        script.BarColorChange:Clone().Parent = v51.FillBar;
    end;

    local v54 = Translate(TaskText);
    v51.Description.Text = v54;
    fitTaskText(v51.Description);

    return true;
end;

local function questBoxUpdateProgress(p55, p56, p57) -- Line: 690
    -- upvalues: ClientStatCache (copy), QuestMenuData (copy), updateQuestTaskBar (copy), updateAlert (copy)
    local Quest = p55.Quest;
    local v58 = ClientStatCache:Get();
    local v59 = true;

    for i, _ in ipairs(p55.TaskBars) do
        local v60 = p56[i];

        if v60 and v60[1] < 1 then
            v59 = false;
            break;
        end;
    end;

    local CompleteMessage = QuestMenuData.GetCompleteMessage(Quest, v59);
    local v61 = p55.LastCompleteMsg ~= CompleteMessage;

    if v61 then
        p55.LastCompleteMsg = CompleteMessage;
    end;

    local Tasks = QuestMenuData.GetTasks(Quest, v58);

    for i, _ in ipairs(p55.TaskBars) do
        local v62 = p56[i];
        local v63 = Tasks[i];

        if v62 and v63 then
            updateQuestTaskBar(p55, i, v62, v63, CompleteMessage, p57, v61, v58);
        end;
    end;

    p55.AllComplete = v59;
    updateAlert(p55, p57);
end;

function u1.StartGroupQuest(p64) -- Line: 742
    -- upvalues: u1 (copy)
    u1.Alert();
    u1.UpdateGroupQuest(p64);
end;

function u1.UpdateGroupQuest(p65) -- Line: 749
    -- upvalues: u1 (copy)
    u1.Update();
end;

function u1.EndGroupQuest() -- Line: 755
    -- upvalues: u1 (copy)
    u1.Update();
end;

local function createInstance(u66, p67) -- Line: 767
    -- upvalues: ClientStatCache (copy), u18 (ref), Menus (copy), ScreenInfo (copy), TweenService (copy), TweenInfo_new_ret2 (copy), TweenInfo_new_ret (copy), math_floor_ret5 (copy), math_floor_ret (copy), updateAlert (copy), UserInputService (copy), QuestMenuData (copy), QuestTracker (copy), math_floor_ret24 (copy), math_floor_ret25 (copy), MouseoverBox (copy), RunService (copy), math_floor_ret23 (copy), Quests (copy), questBoxUpdateProgress (copy), makeQuestBox (copy), math_floor_ret22 (copy), layoutTitle (copy), u20 (ref), u21 (ref)
    ClientStatCache.WaitUntilLoad();
    u18 = u18 + 1;
    local u68 = u18;
    local u69 = p67 or u66.Frame:FindFirstChild("Content");
    local u70 = {};
    local u71 = {};
    local u72 = 0;
    local Frame = Instance.new("Frame");
    Frame.Name = "QuestList";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;

    local function updateWidth() -- Line: 792
        -- upvalues: u69 (ref), u66 (copy), Frame (copy)
        local X = u69.AbsoluteSize.X;

        if X <= 0 then
            X = u66.RowSize.X.Offset;
        end;

        local math_floor_ret26 = math.floor(X - u69.ScrollBarThickness - 2 + 0.5);
        local X2 = u69.AbsoluteWindowSize.X;

        if X2 > 0 then
            if X2 >= math_floor_ret26 then
                X2 = math_floor_ret26;
            end;
        else
            X2 = math_floor_ret26;
        end;

        Frame.Size = UDim2.new(0, X2, 0, u66.RowSize.Y.Offset);
    end;

    updateWidth();
    local u73 = u69:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(updateWidth);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "EmptyMessage";
    TextLabel.Size = UDim2.new(1, 0, 0, Menus:GetDefaultRowSize().Y.Offset);
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.TextSize = 34 * ScreenInfo.GetTileScale();
    TextLabel.Font = "Highway";
    TextLabel.TextTransparency = 0.5;
    TextLabel.Text = "(No quests)";
    TextLabel.Parent = Frame;
    local u74 = nil;

    local function setBoxY(p75, p76, p77, p78) -- Line: 838
        -- upvalues: u66 (copy), TweenService (ref), TweenInfo_new_ret2 (ref), TweenInfo_new_ret (ref)
        if p75.TargetY == p76 and not p77 then
            return;
        end;

        p75.TargetY = p76;

        if p75.MoveTween then
            p75.MoveTween:Cancel();
            p75.MoveTween = nil;
        end;

        local UDim2_new_ret = UDim2.new(0, 0, 0, p76);

        if p77 or not (u66.IsOpen and p75.Placed) then
            p75.Obj.Position = UDim2_new_ret;
        else
            p75.MoveTween = TweenService:Create(p75.Obj, p78 and TweenInfo_new_ret2 or TweenInfo_new_ret, {
                Position = UDim2_new_ret
            });
            p75.MoveTween:Play();
        end;

        p75.Placed = true;
    end;

    local function arrange(p79, p80) -- Line: 863
        -- upvalues: u74 (ref), u70 (ref), math_floor_ret5 (ref), setBoxY (copy), u72 (ref), u66 (copy), u69 (ref)
        local v81 = u74 and u74.QB;
        local v82 = v81 == nil;
        local v83 = 0;
        local v84 = 0;

        for _, v in ipairs(u70) do
            if v ~= v81 then
                v83 = v83 + 1;

                if not v82 and v83 == u74.Target then
                    v84 = v84 + (v81.Height + math_floor_ret5);
                    v82 = true;
                end;

                setBoxY(v, v84, p79, p80);
                v84 = v84 + (v.Height + math_floor_ret5);
            end;
        end;

        if not v82 then
            v84 = v84 + (v81.Height + math_floor_ret5);
        end;

        u72 = v84;
        local math_max_ret5 = math.max(u66.RowPadY + v84, u69.AbsoluteSize.Y + 1);
        u66.ForceContentCanvasSize(UDim2.new(0, 0, 0, math_max_ret5));
    end;

    local function applyMinimized(p85, p86) -- Line: 906
        -- upvalues: math_floor_ret (ref), TweenService (ref), TweenInfo_new_ret2 (ref), updateAlert (ref)
        p85.Height = p85.Minimized and math_floor_ret or p85.FullHeight;

        if p85.SizeTween then
            p85.SizeTween:Cancel();
            p85.SizeTween = nil;
        end;

        local UDim2_new_ret = UDim2.new(1, 0, 0, p85.Height);

        if p86 then
            p85.Obj.Size = UDim2_new_ret;
        else
            p85.SizeTween = TweenService:Create(p85.Obj, TweenInfo_new_ret2, {
                Size = UDim2_new_ret
            });
            p85.SizeTween:Play();
        end;

        updateAlert(p85, p86);
    end;

    local u87 = nil;
    local u88 = {};

    local function endPress() -- Line: 941
        -- upvalues: u87 (ref), u88 (ref)
        u87 = nil;

        for _, v in ipairs(u88) do
            v:Disconnect();
        end;

        u88 = {};
    end;

    local function isHeld(p89) -- Line: 952
        -- upvalues: UserInputService (ref)
        if not p89.IsTouch then
            return UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1);
        end;

        local UserInputState = p89.Input.UserInputState;
        local v90;

        if UserInputState == Enum.UserInputState.End then
            v90 = false;
        else
            v90 = UserInputState ~= Enum.UserInputState.Cancel;
        end;

        return v90;
    end;

    local function liftBox(p91, p92) -- Line: 965
        local v93 = p92 and 2 or 1;
        p91.Obj.ZIndex = v93;

        for _, descendant in ipairs(p91.Obj:GetDescendants()) do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = v93;
            end;
        end;
    end;

    local function endDrag(p94) -- Line: 980
        -- upvalues: u74 (ref), u69 (ref), liftBox (copy), u70 (ref), QuestMenuData (ref), QuestTracker (ref), Frame (copy), arrange (copy)
        if not u74 then
            return;
        end;

        local v95 = u74;
        u74 = nil;

        if v95.Connection then
            v95.Connection:Disconnect();
        end;

        if u69.Parent then
            u69.ScrollingEnabled = true;
        end;

        local QB = v95.QB;

        if QB.Obj.Parent then
            liftBox(QB, false);
        end;

        local table_find_ret = table.find(u70, QB);

        if p94 and table_find_ret then
            table.remove(u70, table_find_ret);
            local math_clamp_ret = math.clamp(v95.Target, 1, #u70 + 1);
            table.insert(u70, math_clamp_ret, QB);
            local v96 = {};

            for _, v in ipairs(u70) do
                table.insert(v96, v.Name);
            end;

            QuestMenuData.SetShownOrder(v96);
            QuestTracker.Update(true);
        end;

        QB.TargetY = nil;

        if Frame.Parent then
            arrange(false, true);
        end;
    end;

    local function dragStep(p97) -- Line: 1030
        -- upvalues: u74 (ref), Frame (copy), u66 (copy), u69 (ref), liftBox (copy), u70 (ref), arrange (copy), u87 (ref), UserInputService (ref), endDrag (copy), endPress (copy), math_floor_ret24 (ref), math_floor_ret25 (ref), u72 (ref), math_floor_ret5 (ref)
        local QB = u74.QB;

        if not (QB.Obj.Parent and (Frame.Parent and u66.IsOpen)) then
            if not u74 then
                return;
            end;

            local v98 = u74;
            u74 = nil;

            if v98.Connection then
                v98.Connection:Disconnect();
            end;

            if u69.Parent then
                u69.ScrollingEnabled = true;
            end;

            local QB2 = v98.QB;

            if QB2.Obj.Parent then
                liftBox(QB2, false);
            end;

            table.find(u70, QB2);
            QB2.TargetY = nil;

            if Frame.Parent then
                arrange(false, true);
            end;

            return;
        end;

        if u87 then
            local v99 = u87;
            local v100;

            if v99.IsTouch then
                local UserInputState = v99.Input.UserInputState;

                if UserInputState == Enum.UserInputState.End then
                    v100 = false;
                else
                    v100 = UserInputState ~= Enum.UserInputState.Cancel;
                end;
            else
                v100 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1);
            end;

            if not v100 then
                endDrag(true);
                endPress();

                return;
            end;
        end;

        local PointerY = u74.PointerY;
        local Y = u69.AbsolutePosition.Y;
        local v101 = Y + u69.AbsoluteWindowSize.Y;
        local v102 = 0;

        if PointerY < Y + math_floor_ret24 then
            v102 = -math.clamp((Y + math_floor_ret24 - PointerY) / math_floor_ret24, 0, 1.5);
        elseif v101 - math_floor_ret24 < PointerY then
            v102 = math.clamp((PointerY - (v101 - math_floor_ret24)) / math_floor_ret24, 0, 1.5);
        end;

        if v102 ~= 0 then
            local math_max_ret5 = math.max(0, u69.AbsoluteCanvasSize.Y - u69.AbsoluteWindowSize.Y);
            local math_clamp_ret = math.clamp(u69.CanvasPosition.Y + v102 * math_floor_ret25 * p97, 0, math_max_ret5);
            u69.CanvasPosition = Vector2.new(0, math_clamp_ret);
        end;

        local v103 = PointerY - Frame.AbsolutePosition.Y - u74.GrabY;
        local math_max_ret5 = math.max(0, u72 - math_floor_ret5 - QB.Height);
        local math_clamp_ret = math.clamp(v103, 0, math_max_ret5);
        QB.Obj.Position = UDim2.new(0, 0, 0, math_clamp_ret);
        local v104 = 0;
        local v105 = 1;

        for _, v in ipairs(u70) do
            if v ~= QB then
                if v104 + v.Height / 2 < math_clamp_ret then
                    v105 = v105 + 1;
                end;

                v104 = v104 + (v.Height + math_floor_ret5);
            end;
        end;

        if v105 ~= u74.Target then
            u74.Target = v105;
            arrange(false, true);
        end;
    end;

    local function beginDrag() -- Line: 1093
        -- upvalues: u87 (ref), u70 (ref), endPress (copy), u74 (ref), u69 (ref), liftBox (copy), MouseoverBox (ref), RunService (ref), dragStep (copy)
        local QB = u87.QB;
        local table_find_ret = table.find(u70, QB);

        if not (table_find_ret and QB.Obj.Parent) then
            endPress();

            return;
        end;

        u74 = {
            Connection = nil,
            QB = QB,
            GrabY = u87.GrabY,
            PointerY = u87.PointerY,
            Target = table_find_ret
        };

        if QB.MoveTween then
            QB.MoveTween:Cancel();
            QB.MoveTween = nil;
        end;

        u69.ScrollingEnabled = false;
        liftBox(QB, true);
        MouseoverBox.Hide();
        u74.Connection = RunService.RenderStepped:Connect(dragStep);
    end;

    local function toggleMinimized(p106) -- Line: 1126
        -- upvalues: QuestMenuData (ref), applyMinimized (copy), arrange (copy)
        if not p106.Obj.Parent then
            return;
        end;

        p106.Minimized = not p106.Minimized;
        QuestMenuData.SetMinimized(p106.Name, p106.Minimized);
        applyMinimized(p106, false);
        arrange(false, true);
    end;

    local function startPress(u107, u108) -- Line: 1138
        -- upvalues: u87 (ref), UserInputService (ref), endDrag (copy), endPress (copy), u74 (ref), u68 (copy), u18 (ref), u66 (copy), QuestMenuData (ref), applyMinimized (copy), arrange (copy), math_floor_ret23 (ref), beginDrag (copy), u88 (ref)
        if u87 then
            local v109 = u87;
            local v110;

            if v109.IsTouch then
                local UserInputState = v109.Input.UserInputState;

                if UserInputState == Enum.UserInputState.End then
                    v110 = false;
                else
                    v110 = UserInputState ~= Enum.UserInputState.Cancel;
                end;
            else
                v110 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1);
            end;

            if not v110 then
                endDrag(true);
                endPress();
            end;
        end;

        if u87 or u74 then
            return;
        end;

        if u68 ~= u18 or not u66.IsOpen then
            return;
        end;

        local TrackButton = u107.TrackButton;

        if TrackButton then
            local AbsolutePosition = TrackButton.AbsolutePosition;
            local AbsoluteSize = TrackButton.AbsoluteSize;
            local Position = u108.Position;

            if Position.X >= AbsolutePosition.X and (Position.X <= AbsolutePosition.X + AbsoluteSize.X and (Position.Y >= AbsolutePosition.Y and Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y)) then
                return;
            end;
        end;

        local u111 = u108.UserInputType == Enum.UserInputType.Touch;
        local u112 = {
            QB = u107,
            Input = u108,
            IsTouch = u111,
            Start = Vector2.new(u108.Position.X, u108.Position.Y),
            PointerY = u108.Position.Y,
            GrabY = u108.Position.Y - u107.Obj.AbsolutePosition.Y
        };
        local v113;

        if u112.IsTouch then
            local UserInputState = u112.Input.UserInputState;

            if UserInputState == Enum.UserInputState.End then
                v113 = false;
            else
                v113 = UserInputState ~= Enum.UserInputState.Cancel;
            end;
        else
            v113 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1);
        end;

        if v113 then
            u87 = u112;

            local function onMoved(p114) -- Line: 1180
                -- upvalues: u87 (ref), u112 (copy), u74 (ref), u111 (copy), endPress (ref), math_floor_ret23 (ref), beginDrag (ref)
                if u87 ~= u112 then
                    return;
                end;

                u87.PointerY = p114.Y;

                if u74 then
                    u74.PointerY = p114.Y;

                    return;
                end;

                local Magnitude = (Vector2.new(p114.X, p114.Y) - u87.Start).Magnitude;

                if u111 then
                    if Magnitude > 10 then
                        endPress();
                    end;
                elseif math_floor_ret23 < Magnitude then
                    beginDrag();
                end;
            end;

            table.insert(u88, UserInputService.InputChanged:Connect(function(p115) -- Line: 1203
                -- upvalues: u111 (copy), u108 (copy), onMoved (copy)
                if u111 then
                    if p115 == u108 then
                        onMoved(p115.Position);
                    end;
                elseif p115.UserInputType == Enum.UserInputType.MouseMovement then
                    onMoved(p115.Position);
                end;
            end));
            table.insert(u88, UserInputService.InputEnded:Connect(function(p116) -- Line: 1213
                -- upvalues: u111 (copy), u108 (copy), u74 (ref), endDrag (ref), endPress (ref), u87 (ref), u112 (copy), u107 (copy), QuestMenuData (ref), applyMinimized (ref), arrange (ref)
                local v117;

                if u111 then
                    v117 = p116 == u108;
                else
                    v117 = p116.UserInputType == Enum.UserInputType.MouseButton1;
                end;

                if not v117 then
                    return;
                end;

                if u74 then
                    endDrag(true);
                    endPress();

                    return;
                end;

                if u87 ~= u112 then
                    endPress();

                    return;
                end;

                endPress();
                local v118 = u107;

                if not v118.Obj.Parent then
                    return;
                end;

                v118.Minimized = not v118.Minimized;
                QuestMenuData.SetMinimized(v118.Name, v118.Minimized);
                applyMinimized(v118, false);
                arrange(false, true);
            end));

            if u111 then
                task.delay(0.3, function() -- Line: 1242
                    -- upvalues: u87 (ref), u112 (copy), u74 (ref), beginDrag (ref)
                    if u87 == u112 and not u74 then
                        beginDrag();
                    end;
                end);
            end;

            return;
        end;

        if not u107.Obj.Parent then
            return;
        end;

        u107.Minimized = not u107.Minimized;
        QuestMenuData.SetMinimized(u107.Name, u107.Minimized);
        applyMinimized(u107, false);
        arrange(false, true);
    end;

    local function cancelDrag() -- Line: 1251
        -- upvalues: u74 (ref), u69 (ref), liftBox (copy), u70 (ref), Frame (copy), arrange (copy), endPress (copy)
        if u74 then
            local v119 = u74;
            u74 = nil;

            if v119.Connection then
                v119.Connection:Disconnect();
            end;

            if u69.Parent then
                u69.ScrollingEnabled = true;
            end;

            local QB = v119.QB;

            if QB.Obj.Parent then
                liftBox(QB, false);
            end;

            table.find(u70, QB);
            QB.TargetY = nil;

            if Frame.Parent then
                arrange(false, true);
            end;
        end;

        endPress();
    end;

    local function hookQuestBox(u120) -- Line: 1259
        -- upvalues: startPress (copy), u74 (ref), QuestMenuData (ref), QuestTracker (ref)
        local TitleBarBG = u120.Obj.TitleBarBG;
        local DragButton = TitleBarBG.DragButton;
        DragButton.InputBegan:Connect(function(p121) -- Line: 1266
            -- upvalues: startPress (ref), u120 (copy)
            if p121.UserInputState ~= Enum.UserInputState.Begin then
                return;
            end;

            if p121.UserInputType ~= Enum.UserInputType.MouseButton1 and p121.UserInputType ~= Enum.UserInputType.Touch then
                return;
            end;

            startPress(u120, p121);
        end);
        DragButton.MouseEnter:Connect(function() -- Line: 1277
            -- upvalues: u74 (ref), TitleBarBG (copy), u120 (copy)
            if u74 then
                return;
            end;

            TitleBarBG.BackgroundTransparency = math.max(0, u120.BarTransparency - 0.15);
        end);
        DragButton.MouseLeave:Connect(function() -- Line: 1282
            -- upvalues: TitleBarBG (copy), u120 (copy)
            TitleBarBG.BackgroundTransparency = u120.BarTransparency;
        end);

        if u120.TrackButton then
            u120.TrackButton.MouseButton1Click:Connect(function() -- Line: 1288
                -- upvalues: QuestMenuData (ref), u120 (copy), QuestTracker (ref)
                local v122 = not QuestMenuData.IsTracked(u120.Name);
                QuestMenuData.SetTracked(u120.Name, v122);
                u120.TrackButton.Box.Symbol.Visible = v122;
                QuestTracker.Update(true);
            end);
        end;
    end;

    local function instanceUpdate(p123) -- Line: 1306
        -- upvalues: u68 (copy), u18 (ref), u66 (copy), ClientStatCache (ref), QuestMenuData (ref), Quests (ref), u71 (copy), questBoxUpdateProgress (ref), makeQuestBox (ref), Frame (copy), hookQuestBox (copy), math_floor_ret (ref), math_floor_ret22 (ref), layoutTitle (ref), u74 (ref), u87 (ref), u69 (ref), liftBox (copy), u70 (ref), arrange (copy), endPress (copy), TextLabel (copy)
        if u68 ~= u18 or not u66.IsOpen then
            return;
        end;

        local v124 = ClientStatCache:Get();
        local v125 = QuestMenuData.Sync(v124);
        local v126 = {};
        local v127 = {};

        for _, v in ipairs(v125) do
            local v128 = Quests:Progress(v, v124);

            if v128 ~= nil then
                local v129 = u71[v];

                if v129 then
                    questBoxUpdateProgress(v129, v128, p123);
                else
                    v129 = makeQuestBox(v);

                    if v129 then
                        u71[v] = v129;
                        v129.Obj.Parent = Frame;
                        hookQuestBox(v129);
                        v129.Height = v129.Minimized and math_floor_ret or v129.FullHeight;

                        if v129.SizeTween then
                            v129.SizeTween:Cancel();
                            v129.SizeTween = nil;
                        end;

                        local UDim2_new_ret = UDim2.new(1, 0, 0, v129.Height);
                        v129.Obj.Size = UDim2_new_ret;
                        local v130 = (v129.Minimized and v129.AllComplete) == true;

                        if v130 ~= v129.AlertShown then
                            v129.AlertShown = v130;
                            local Alert = v129.Alert;

                            if v130 then
                                Alert.Size = UDim2.new(0, math_floor_ret22, 0, math_floor_ret22);
                            else
                                Alert.Size = UDim2.new(0, 0, 0, 0);
                            end;
                        end;

                        layoutTitle(v129);
                        questBoxUpdateProgress(v129, v128, true);
                    end;
                end;

                if v129 then
                    v127[v] = true;
                    table.insert(v126, v129);
                end;
            end;
        end;

        for i, v in pairs(u71) do
            if not v127[i] then
                if u74 and u74.QB == v or u87 and u87.QB == v then
                    if u74 then
                        local v131 = u74;
                        u74 = nil;

                        if v131.Connection then
                            v131.Connection:Disconnect();
                        end;

                        if u69.Parent then
                            u69.ScrollingEnabled = true;
                        end;

                        local QB = v131.QB;

                        if QB.Obj.Parent then
                            liftBox(QB, false);
                        end;

                        table.find(u70, QB);
                        QB.TargetY = nil;

                        if Frame.Parent then
                            arrange(false, true);
                        end;
                    end;

                    endPress();
                end;

                v.Obj:Destroy();
                u71[i] = nil;
            end;
        end;

        u70 = v126;
        TextLabel.Visible = #u70 == 0;
        arrange(p123);
    end;

    u20 = instanceUpdate;
    u21 = cancelDrag;
    Frame.Destroying:Connect(function() -- Line: 1391
        -- upvalues: u73 (copy), u21 (ref), cancelDrag (copy), u74 (ref), u69 (ref), liftBox (copy), u70 (ref), Frame (copy), arrange (copy), endPress (copy)
        u73:Disconnect();

        if u21 == cancelDrag then
            u21 = nil;
        end;

        if u74 then
            local v132 = u74;
            u74 = nil;

            if v132.Connection then
                v132.Connection:Disconnect();
            end;

            if u69.Parent then
                u69.ScrollingEnabled = true;
            end;

            local QB = v132.QB;

            if QB.Obj.Parent then
                liftBox(QB, false);
            end;

            table.find(u70, QB);
            QB.TargetY = nil;

            if Frame.Parent then
                arrange(false, true);
            end;
        end;

        endPress();
    end);
    instanceUpdate(true);

    return Frame;
end;

function u1.Create() -- Line: 1411
    -- upvalues: Menus (copy), Value (copy), createInstance (copy), u21 (ref), ClientStatCache (copy), u1 (copy), u19 (ref), QuestTracker (copy)
    local u133 = Menus.Make("Quests", Value);
    u133.HasTab = true;
    u133.Decal = script:WaitForChild("Icon").Texture;
    u133.BackgroundTransparency = 0.2;
    u133.RowSize = UDim2.new(0, u133.RowSize.X.Offset, 0, u133.RowSize.Y.Offset * 0.5);
    u133.PreserveScrollPosition = true;
    u133.ForceVerticalScrollBarVisible = true;
    u133.AddRow(function(p134) -- Line: 1424
        -- upvalues: createInstance (ref), u133 (copy)
        return createInstance(u133, p134);
    end);
    u133.DoOnClose(function() -- Line: 1426
        -- upvalues: u21 (ref)
        if u21 then
            u21();
        end;
    end);
    ClientStatCache:OnFullReset(function() -- Line: 1433
        -- upvalues: u1 (ref)
        u1.Update(true);
    end);
    u19 = u133;
    QuestTracker.Init(u133);

    return u133;
end;

local u135 = {};
local u136 = -1;

function u1.AlertCompletions() -- Line: 1455
    -- upvalues: ClientStatCache (copy), Quests (copy), u135 (copy), u136 (ref)
    local v137 = ClientStatCache.WaitUntilLoad();

    for _, v in ipairs(v137.Quests.Active) do
        local Name = v.Name;
        local v138 = Quests:Get(Name);

        if v138 then
            local v139;

            if v138.DisplayName then
                v139 = v138.DisplayName;
            else
                v139 = Name;
            end;

            if type(v139) == "function" then
                v139 = v139(v137);
            end;

            if not (u135[Name] or (v138.Hidden or v138.Expiration and require(game.ReplicatedStorage.OsTime)() >= v138.Expiration)) then
                local v140 = Quests:Progress(Name, v137);
                local v141 = true;
                local Tasks = v138.Tasks;

                if type(Tasks) == "function" then
                    Tasks = Tasks(v137);
                end;

                for i, _ in ipairs(Tasks) do
                    if v140[i][1] < 1 then
                        v141 = false;
                        break;
                    end;
                end;

                if v141 then
                    local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
                    local v142 = require(game.ReplicatedStorage.NPCs).Get(v138.NPC);
                    local v143;

                    if v138.TurnInMessage then
                        v143 = "✅ " .. v138.TurnInMessage;
                    elseif v138.Pool or not v142 then
                        v143 = "✅ \"" .. v139 .. "\" is ready to turn in!";
                    else
                        v143 = "✅ \"" .. v139 .. "\" is ready for " .. (v142.DisplayName or v142.Name) .. "!";
                    end;

                    AlertBoxes:Push(v143, nil);

                    if tick() - u136 > 0.3 then
                        u136 = tick();
                        script.Ding:Play();
                    end;

                    u135[Name] = true;
                end;
            end;
        end;
    end;
end;

local function refresh(p144) -- Line: 1557
    -- upvalues: u22 (ref), u20 (ref), QuestTracker (copy)
    u22 = tick();

    if u20 then
        u20(p144);
    end;

    QuestTracker.Update(p144);
end;

function u1.Update(p145) -- Line: 1572
    -- upvalues: u22 (ref), u20 (ref), QuestTracker (copy), u23 (ref)
    require(game.ReplicatedStorage.Gui.RoboBearGui).UpdateInfoBox(p145);

    if p145 then
        u22 = tick();

        if u20 then
            u20(true);
        end;

        QuestTracker.Update(true);

        return;
    end;

    if u23 then
        return;
    end;

    local v146 = tick() - u22;

    if v146 >= 0.25 then
        u22 = tick();

        if u20 then
            u20(nil);
        end;

        QuestTracker.Update(nil);

        return;
    end;

    u23 = true;
    task.delay(0.25 - v146, function() -- Line: 1598
        -- upvalues: u23 (ref), u22 (ref), u20 (ref), QuestTracker (ref)
        u23 = false;
        u22 = tick();

        if u20 then
            u20(nil);
        end;

        QuestTracker.Update(nil);
    end);
end;

function u1.Alert() -- Line: 1608
    -- upvalues: u19 (ref)
    if u19 then
        u19.Alert();
    end;
end;

return u1;