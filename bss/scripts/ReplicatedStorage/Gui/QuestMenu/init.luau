-- Decompiled with Potassium's decompiler.

local u1 = {};
local Quests = require(game.ReplicatedStorage.Quests);
local Menus = require(game.ReplicatedStorage.Menus);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local Translate = require(game.ReplicatedStorage.Translate);
local MouseoverBox = require(game.ReplicatedStorage.Gui.MouseoverBox);
local MenuTitle = require(game.ReplicatedStorage.Gui.MenuTitle);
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
local u3 = Value:lerp(Color3.fromRGB(255, 255, 255), 0.55);
local TileScale = ScreenInfo.GetTileScale();

local function px(p4) -- Line: 77
    -- upvalues: TileScale (copy)
    return math.floor(p4 * TileScale + 0.5);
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
local u5 = math_floor_ret16 + math_floor_ret15 + math_floor_ret16;
local u6 = Value:lerp(Color3.new(0, 0, 0), 0.2);
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local u7 = 2 * TileScale;
local math_floor_ret18 = math.floor(15 * TileScale + 0.5);
local math_max_ret3 = math.max(11, math_floor_ret18);
local u8 = 2 * TileScale;
local math_floor_ret19 = math.floor(4 * TileScale + 0.5);
local math_floor_ret20 = math.floor(6 * TileScale + 0.5);
local Color3_fromRGB_ret2 = Color3.fromRGB(106, 119, 127);
local Color3_fromRGB_ret3 = Color3.fromRGB(164, 174, 179);
local math_max_ret4 = math.max(12, 17 * TileScale);
local math_ceil_ret = math.ceil(u8);
local u9 = math_floor_ret20 + (math_max_ret3 + math_ceil_ret * 2) + math.floor(4 * TileScale + 0.5);
local math_floor_ret21 = math.floor(8 * TileScale + 0.5);

if QuestTracker.Enabled then
    math_floor_ret21 = u9;
end;

local math_floor_ret22 = math.floor(2 * TileScale + 0.5);
local math_floor_ret23 = math.floor(16 * TileScale + 0.5);
local u10 = math_floor_ret4 + math_floor_ret23 + math.floor(4 * TileScale + 0.5);
local math_floor_ret24 = math.floor(5 * TileScale + 0.5);
local math_floor_ret25 = math.floor(40 * TileScale + 0.5);
local math_floor_ret26 = math.floor(700 * TileScale + 0.5);
local TweenInfo_new_ret = TweenInfo.new(0.7, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

local function makeControl(p11, p12, p13, p14, p15, p16) -- Line: 163
    -- upvalues: Color3_fromRGB_ret2 (copy), math_max_ret3 (copy), math_floor_ret19 (copy), u8 (copy), Color3_fromRGB_ret3 (copy), math_max_ret4 (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = p12;
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.AnchorPoint = Vector2.new(1, 0);
    TextButton.Position = UDim2.new(1, -p14, 0, 0);
    TextButton.Size = UDim2.new(0, p13, 1, 0);
    TextButton.Parent = p11;
    local Frame = Instance.new("Frame");
    Frame.Name = "Box";
    Frame.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame.BorderSizePixel = 0;
    Frame.AnchorPoint = Vector2.new(1, 0.5);
    Frame.Position = UDim2.new(1, -p15, 0.5, 0);
    Frame.Size = UDim2.new(0, math_max_ret3, 0, math_max_ret3);
    Frame.Parent = TextButton;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, math_floor_ret19);
    UICorner.Parent = Frame;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Thickness = u8;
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
    TextLabel.Text = p16;
    TextLabel.AutoLocalize = false;
    TextLabel.Parent = Frame;

    return TextButton;
end;

local u17 = (function() -- Line: 285, Name: makeProtoTaskBar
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
local u18 = (function() -- Line: 216, Name: makeProtoQuestBox
    -- upvalues: u2 (copy), math_floor_ret (copy), math_floor_ret3 (copy), u5 (copy), math_floor_ret2 (copy), TileScale (copy), QuestTracker (copy), makeControl (copy), u9 (copy), math_floor_ret20 (copy), math_ceil_ret (copy)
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
    TextLabel.Position = UDim2.new(0, u5, 0, math_floor_ret2);
    TextLabel.Size = UDim2.new(1, -2 * u5, 1, -2 * math_floor_ret2);
    TextLabel.Parent = Frame3;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Name = "TitleStroke";
    UIStroke.Thickness = 2 * TileScale;
    UIStroke.Transparency = 1;
    UIStroke.Parent = TextLabel;

    if QuestTracker.Enabled then
        makeControl(Frame3, "TrackButton", u9, 0, math_floor_ret20 + math_ceil_ret, "✓");
    end;

    return Frame;
end)();
local u19 = 1;
local u20 = nil;
local u21 = nil;
local u22 = nil;
local u23 = -1;
local u24 = false;

local function fitTaskText(u25) -- Line: 363
    -- upvalues: TextService (copy), math_floor_ret10 (copy), math_max_ret (copy), math_max_ret2 (copy)
    local AbsoluteSize = u25.AbsoluteSize;

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return;
    end;

    local Text = u25.Text;
    local Vector2_new_ret = Vector2.new(AbsoluteSize.X, 100000);

    local function fits(p26) -- Line: 375
        -- upvalues: TextService (ref), Text (copy), u25 (copy), Vector2_new_ret (copy), AbsoluteSize (copy)
        return TextService:GetTextSize(Text, p26, u25.Font, Vector2_new_ret).Y <= AbsoluteSize.Y;
    end;

    local v27 = math_floor_ret10;

    while math_max_ret < v27 and TextService:GetTextSize(Text, v27, u25.Font, Vector2_new_ret).Y > AbsoluteSize.Y do
        v27 = math.max(math_max_ret, v27 - math_max_ret2);
    end;

    u25.TextSize = v27;
    u25.TextScaled = TextService:GetTextSize(Text, v27, u25.Font, Vector2_new_ret).Y > AbsoluteSize.Y;
end;

local function layoutTitle(p28) -- Line: 393
    -- upvalues: u5 (copy), u10 (copy), math_floor_ret21 (ref), TextService (copy), math_floor_ret3 (copy), math_floor_ret2 (copy)
    local TitleBarBG = p28.Obj.TitleBarBG;
    local TitleBar = TitleBarBG.TitleBar;
    local X = TitleBarBG.AbsoluteSize.X;

    if X <= 0 then
        return;
    end;

    local v29 = p28.HasIcon and u5 or u10;
    local v30 = math_floor_ret21;
    local math_max_ret5 = math.max(v29, v30);
    local v31 = TextService:GetTextSize(TitleBar.Text, math_floor_ret3, TitleBar.Font, Vector2.new(100000, 1000)).X + 2;
    local v32 = X - math_max_ret5 * 2;

    if v31 * 0.8 <= v32 then
        v29 = math_max_ret5;
    else
        v32 = X - (v29 + v30);
    end;

    TitleBar.Position = UDim2.new(0, v29, 0, math_floor_ret2);
    TitleBar.Size = UDim2.new(0, v32, 1, -2 * math_floor_ret2);
    local math_min_ret = math.min(1, v32 / v31);

    if math_min_ret < 0.6 then
        TitleBar.TextWrapped = true;
        TitleBar.TextScaled = true;

        return;
    end;

    TitleBar.TextWrapped = false;
    TitleBar.TextScaled = false;
    local math_floor_ret27 = math.floor(math_floor_ret3 * math_min_ret);
    TitleBar.TextSize = math.max(1, math_floor_ret27);
end;

local function updateAlert(p33, p34) -- Line: 450
    -- upvalues: math_floor_ret23 (copy)
    local v35 = (p33.Minimized and p33.AllComplete) == true;

    if v35 == p33.AlertShown then
        return;
    end;

    p33.AlertShown = v35;
    local Alert = p33.Alert;

    if v35 then
        local UDim2_new_ret = UDim2.new(0, math_floor_ret23, 0, math_floor_ret23);

        if p34 then
            Alert.Size = UDim2_new_ret;

            return;
        end;

        Alert:TweenSize(UDim2_new_ret, "Out", "Elastic", 0.5, true);

        return;
    end;

    local UDim2_new_ret = UDim2.new(0, 0, 0, 0);

    if p34 then
        Alert.Size = UDim2_new_ret;

        return;
    end;

    Alert:TweenSize(UDim2_new_ret, "Out", "Quad", 0.25, true);
end;

local function makeQuestBox(p36) -- Line: 487
    -- upvalues: Quests (copy), QuestMenuData (copy), ClientStatCache (copy), u18 (copy), math_floor_ret (copy), math_floor_ret8 (copy), math_floor_ret6 (copy), layoutTitle (copy), NPCIcons (copy), u6 (copy), math_floor_ret16 (copy), math_floor_ret17 (copy), math_floor_ret15 (copy), Color3_fromRGB_ret (copy), u7 (copy), TileScale (copy), math_floor_ret4 (copy), math_floor_ret23 (copy), MouseoverBox (copy), u17 (copy), fitTaskText (copy)
    local v37 = Quests:Get(p36);

    if not QuestMenuData.IsDisplayable(v37) then
        return nil;
    end;

    local v38 = ClientStatCache:Get();
    local Tasks = QuestMenuData.GetTasks(v37, v38);
    local v39 = u18:Clone();
    local TaskArea = v39.TaskArea;
    local TitleBarBG = v39.TitleBarBG;
    local TitleBar = TitleBarBG.TitleBar;
    local u40 = {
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
        Quest = v37,
        Name = p36,
        Obj = v39,
        TaskBars = {},
        TaskBarProgs = {},
        FullHeight = math_floor_ret + math_floor_ret8 + #Tasks * (math_floor_ret6 + math_floor_ret8),
        Minimized = QuestMenuData.IsMinimized(p36),
        TrackButton = TitleBarBG:FindFirstChild("TrackButton")
    };
    TitleBar.Text = QuestMenuData.GetTitle(v37, p36, v38);
    TitleBarBG:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 541
        -- upvalues: layoutTitle (ref), u40 (copy)
        layoutTitle(u40);
    end);
    local v41 = NPCIcons.Make(v37.NPC);

    if v41 then
        local Frame = Instance.new("Frame");
        Frame.Name = "NpcIconBG";
        Frame.BackgroundColor3 = u6;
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
        UIStroke.Thickness = u7;
        UIStroke.Parent = Frame;
        local v42 = v41:IsA("ViewportFrame") and 1.12 or 1;
        v41.AnchorPoint = Vector2.new(0.5, 0.5);
        v41.Position = UDim2.new(0.5, 0, 0.5, 0);
        v41.Size = UDim2.new(v42, 0, v42, 0);
        v41.Parent = Frame;
        u40.HasIcon = true;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Alert";
    ImageLabel.Image = game.ReplicatedStorage.Menus:WaitForChild("AlertDecal").Texture;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Size = UDim2.new(0, 0, 0, 0);

    if u40.HasIcon then
        ImageLabel.Position = UDim2.new(0, math_floor_ret16 + math_floor_ret15 - math.floor(4 * TileScale + 0.5), 0, math_floor_ret17 + math.floor(5 * TileScale + 0.5));
    else
        ImageLabel.Position = UDim2.new(0, math_floor_ret4 + math.floor(math_floor_ret23 / 2), 0.5, 0);
    end;

    ImageLabel.Parent = TitleBarBG;
    u40.Alert = ImageLabel;

    if u40.TrackButton then
        u40.TrackButton.Box.Symbol.Visible = QuestMenuData.IsTracked(p36);
        MouseoverBox.Register(u40.TrackButton, "Show this quest on screen while the menu is closed.");
    end;

    for i, _ in ipairs(Tasks) do
        local u43 = u17:Clone();
        u43.Position = UDim2.new(0.5, 0, 0, math_floor_ret8 + (i - 1) * (math_floor_ret6 + math_floor_ret8));
        u43.Description.TextScaled = false;
        u43.Description:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 617
            -- upvalues: fitTaskText (ref), u43 (copy)
            fitTaskText(u43.Description);
        end);
        u43.Parent = TaskArea;
        table.insert(u40.TaskBars, u43);
    end;

    local Theme = QuestMenuData.GetTheme(v37);

    if Theme then
        v39.BackgroundColor3 = Theme.BackgroundColor;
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

        if Theme.IconRingColor and u40.HasIcon then
            TitleBarBG.NpcIconBG.Ring.Color = Theme.IconRingColor;
        end;
    end;

    u40.BarTransparency = TitleBarBG.BackgroundTransparency;

    return u40;
end;

local function updateQuestTaskBar(p44, p45, p46, p47, p48, p49, p50, p51) -- Line: 660
    -- upvalues: u20 (ref), QuestMenuData (copy), Translate (copy), fitTaskText (copy)
    local v52 = p44.TaskBars[p45];

    if not p50 then
        local v53 = p44.TaskBarProgs[p45];

        if v53 and (p46[1] == v53[1] and (p46[2] == v53[2] and p46[3] == v53[3])) then
            return false;
        end;
    end;

    p44.TaskBarProgs[p45] = p46;
    local UDim2_new_ret = UDim2.new(p46[1], 0, 1, 0);

    if p49 or (p44.Minimized or not (u20 and (u20.IsOpen and v52.FillBar.Parent))) then
        v52.FillBar.Size = UDim2_new_ret;
    else
        v52.FillBar:TweenSize(UDim2_new_ret, "Out", "Quad", 0.4, true);
    end;

    local TaskText, v54 = QuestMenuData.GetTaskText(p47, p46, p48, p51);

    if v54 and not v52.FillBar:FindFirstChild("BarColorChange") then
        script.BarColorChange:Clone().Parent = v52.FillBar;
    end;

    local v55 = Translate(TaskText);
    v52.Description.Text = v55;
    fitTaskText(v52.Description);

    return true;
end;

local function questBoxUpdateProgress(p56, p57, p58) -- Line: 712
    -- upvalues: ClientStatCache (copy), QuestMenuData (copy), updateQuestTaskBar (copy), updateAlert (copy)
    local Quest = p56.Quest;
    local v59 = ClientStatCache:Get();
    local v60 = true;

    for i, _ in ipairs(p56.TaskBars) do
        local v61 = p57[i];

        if v61 and v61[1] < 1 then
            v60 = false;
            break;
        end;
    end;

    local CompleteMessage = QuestMenuData.GetCompleteMessage(Quest, v60);
    local v62 = p56.LastCompleteMsg ~= CompleteMessage;

    if v62 then
        p56.LastCompleteMsg = CompleteMessage;
    end;

    local Tasks = QuestMenuData.GetTasks(Quest, v59);

    for i, _ in ipairs(p56.TaskBars) do
        local v63 = p57[i];
        local v64 = Tasks[i];

        if v63 and v64 then
            updateQuestTaskBar(p56, i, v63, v64, CompleteMessage, p58, v62, v59);
        end;
    end;

    p56.AllComplete = v60;
    updateAlert(p56, p58);
end;

function u1.StartGroupQuest(p65) -- Line: 764
    -- upvalues: u1 (copy)
    u1.Alert();
    u1.UpdateGroupQuest(p65);
end;

function u1.UpdateGroupQuest(p66) -- Line: 771
    -- upvalues: u1 (copy)
    u1.Update();
end;

function u1.EndGroupQuest() -- Line: 777
    -- upvalues: u1 (copy)
    u1.Update();
end;

local function createInstance(u67, p68) -- Line: 789
    -- upvalues: ClientStatCache (copy), u19 (ref), Menus (copy), ScreenInfo (copy), TweenService (copy), TweenInfo_new_ret2 (copy), TweenInfo_new_ret (copy), math_floor_ret5 (copy), math_floor_ret (copy), updateAlert (copy), UserInputService (copy), QuestMenuData (copy), QuestTracker (copy), math_floor_ret25 (copy), math_floor_ret26 (copy), MouseoverBox (copy), RunService (copy), math_floor_ret24 (copy), Quests (copy), questBoxUpdateProgress (copy), makeQuestBox (copy), math_floor_ret23 (copy), layoutTitle (copy), u21 (ref), u22 (ref)
    ClientStatCache.WaitUntilLoad();
    u19 = u19 + 1;
    local u69 = u19;
    local u70 = p68 or u67.Frame:FindFirstChild("Content");
    local u71 = {};
    local u72 = {};
    local u73 = 0;
    local Frame = Instance.new("Frame");
    Frame.Name = "QuestList";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;

    local function updateWidth() -- Line: 814
        -- upvalues: u70 (ref), u67 (copy), Frame (copy)
        local X = u70.AbsoluteSize.X;

        if X <= 0 then
            X = u67.RowSize.X.Offset;
        end;

        local math_floor_ret27 = math.floor(X - u70.ScrollBarThickness - 2 + 0.5);
        local X2 = u70.AbsoluteWindowSize.X;

        if X2 > 0 then
            if X2 >= math_floor_ret27 then
                X2 = math_floor_ret27;
            end;
        else
            X2 = math_floor_ret27;
        end;

        Frame.Size = UDim2.new(0, X2, 0, u67.RowSize.Y.Offset);
    end;

    updateWidth();
    local u74 = u70:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(updateWidth);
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
    local u75 = nil;

    local function setBoxY(p76, p77, p78, p79) -- Line: 860
        -- upvalues: u67 (copy), TweenService (ref), TweenInfo_new_ret2 (ref), TweenInfo_new_ret (ref)
        if p76.TargetY == p77 and not p78 then
            return;
        end;

        p76.TargetY = p77;

        if p76.MoveTween then
            p76.MoveTween:Cancel();
            p76.MoveTween = nil;
        end;

        local UDim2_new_ret = UDim2.new(0, 0, 0, p77);

        if p78 or not (u67.IsOpen and p76.Placed) then
            p76.Obj.Position = UDim2_new_ret;
        else
            p76.MoveTween = TweenService:Create(p76.Obj, p79 and TweenInfo_new_ret2 or TweenInfo_new_ret, {
                Position = UDim2_new_ret
            });
            p76.MoveTween:Play();
        end;

        p76.Placed = true;
    end;

    local function arrange(p80, p81) -- Line: 885
        -- upvalues: u75 (ref), u71 (ref), math_floor_ret5 (ref), setBoxY (copy), u73 (ref), u67 (copy), u70 (ref)
        local v82 = u75 and u75.QB;
        local v83 = v82 == nil;
        local v84 = 0;
        local v85 = 0;

        for _, v in ipairs(u71) do
            if v ~= v82 then
                v84 = v84 + 1;

                if not v83 and v84 == u75.Target then
                    v85 = v85 + (v82.Height + math_floor_ret5);
                    v83 = true;
                end;

                setBoxY(v, v85, p80, p81);
                v85 = v85 + (v.Height + math_floor_ret5);
            end;
        end;

        if not v83 then
            v85 = v85 + (v82.Height + math_floor_ret5);
        end;

        u73 = v85;
        local RowPadY = u67.RowPadY;

        if u67.TitleRow and u67.TitleRow.Parent then
            RowPadY = RowPadY + (u67.TitleRow.Size.Y.Offset + u67.RowPadY);
        end;

        if u67.OptionsRow and u67.OptionsRow.Parent then
            RowPadY = RowPadY + (u67.OptionsRow.Size.Y.Offset + u67.RowPadY);
        end;

        local math_max_ret5 = math.max(RowPadY + v85, u70.AbsoluteSize.Y + 1);
        u67.ForceContentCanvasSize(UDim2.new(0, 0, 0, math_max_ret5));
    end;

    local function applyMinimized(p86, p87) -- Line: 938
        -- upvalues: math_floor_ret (ref), TweenService (ref), TweenInfo_new_ret2 (ref), updateAlert (ref)
        p86.Height = p86.Minimized and math_floor_ret or p86.FullHeight;

        if p86.SizeTween then
            p86.SizeTween:Cancel();
            p86.SizeTween = nil;
        end;

        local UDim2_new_ret = UDim2.new(1, 0, 0, p86.Height);

        if p87 then
            p86.Obj.Size = UDim2_new_ret;
        else
            p86.SizeTween = TweenService:Create(p86.Obj, TweenInfo_new_ret2, {
                Size = UDim2_new_ret
            });
            p86.SizeTween:Play();
        end;

        updateAlert(p86, p87);
    end;

    local u88 = nil;
    local u89 = {};

    local function endPress() -- Line: 973
        -- upvalues: u88 (ref), u89 (ref)
        u88 = nil;

        for _, v in ipairs(u89) do
            v:Disconnect();
        end;

        u89 = {};
    end;

    local function isHeld(p90) -- Line: 984
        -- upvalues: UserInputService (ref)
        if not p90.IsTouch then
            return UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1);
        end;

        local UserInputState = p90.Input.UserInputState;
        local v91;

        if UserInputState == Enum.UserInputState.End then
            v91 = false;
        else
            v91 = UserInputState ~= Enum.UserInputState.Cancel;
        end;

        return v91;
    end;

    local function liftBox(p92, p93) -- Line: 997
        local v94 = p93 and 2 or 1;
        p92.Obj.ZIndex = v94;

        for _, descendant in ipairs(p92.Obj:GetDescendants()) do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = v94;
            end;
        end;
    end;

    local function endDrag(p95) -- Line: 1012
        -- upvalues: u75 (ref), u70 (ref), liftBox (copy), u71 (ref), QuestMenuData (ref), QuestTracker (ref), Frame (copy), arrange (copy)
        if not u75 then
            return;
        end;

        local v96 = u75;
        u75 = nil;

        if v96.Connection then
            v96.Connection:Disconnect();
        end;

        if u70.Parent then
            u70.ScrollingEnabled = true;
        end;

        local QB = v96.QB;

        if QB.Obj.Parent then
            liftBox(QB, false);
        end;

        local table_find_ret = table.find(u71, QB);

        if p95 and table_find_ret then
            table.remove(u71, table_find_ret);
            local math_clamp_ret = math.clamp(v96.Target, 1, #u71 + 1);
            table.insert(u71, math_clamp_ret, QB);
            local v97 = {};

            for _, v in ipairs(u71) do
                table.insert(v97, v.Name);
            end;

            QuestMenuData.SetShownOrder(v97);
            QuestTracker.Update(true);
        end;

        QB.TargetY = nil;

        if Frame.Parent then
            arrange(false, true);
        end;
    end;

    local function dragStep(p98) -- Line: 1062
        -- upvalues: u75 (ref), Frame (copy), u67 (copy), u70 (ref), liftBox (copy), u71 (ref), arrange (copy), u88 (ref), UserInputService (ref), endDrag (copy), endPress (copy), math_floor_ret25 (ref), math_floor_ret26 (ref), u73 (ref), math_floor_ret5 (ref)
        local QB = u75.QB;

        if not (QB.Obj.Parent and (Frame.Parent and u67.IsOpen)) then
            if not u75 then
                return;
            end;

            local v99 = u75;
            u75 = nil;

            if v99.Connection then
                v99.Connection:Disconnect();
            end;

            if u70.Parent then
                u70.ScrollingEnabled = true;
            end;

            local QB2 = v99.QB;

            if QB2.Obj.Parent then
                liftBox(QB2, false);
            end;

            table.find(u71, QB2);
            QB2.TargetY = nil;

            if Frame.Parent then
                arrange(false, true);
            end;

            return;
        end;

        if u88 then
            local v100 = u88;
            local v101;

            if v100.IsTouch then
                local UserInputState = v100.Input.UserInputState;

                if UserInputState == Enum.UserInputState.End then
                    v101 = false;
                else
                    v101 = UserInputState ~= Enum.UserInputState.Cancel;
                end;
            else
                v101 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1);
            end;

            if not v101 then
                endDrag(true);
                endPress();

                return;
            end;
        end;

        local PointerY = u75.PointerY;
        local Y = u70.AbsolutePosition.Y;
        local v102 = Y + u70.AbsoluteWindowSize.Y;
        local v103 = 0;

        if PointerY < Y + math_floor_ret25 then
            v103 = -math.clamp((Y + math_floor_ret25 - PointerY) / math_floor_ret25, 0, 1.5);
        elseif v102 - math_floor_ret25 < PointerY then
            v103 = math.clamp((PointerY - (v102 - math_floor_ret25)) / math_floor_ret25, 0, 1.5);
        end;

        if v103 ~= 0 then
            local math_max_ret5 = math.max(0, u70.AbsoluteCanvasSize.Y - u70.AbsoluteWindowSize.Y);
            local math_clamp_ret = math.clamp(u70.CanvasPosition.Y + v103 * math_floor_ret26 * p98, 0, math_max_ret5);
            u70.CanvasPosition = Vector2.new(0, math_clamp_ret);
        end;

        local v104 = PointerY - Frame.AbsolutePosition.Y - u75.GrabY;
        local math_max_ret5 = math.max(0, u73 - math_floor_ret5 - QB.Height);
        local math_clamp_ret = math.clamp(v104, 0, math_max_ret5);
        QB.Obj.Position = UDim2.new(0, 0, 0, math_clamp_ret);
        local v105 = 0;
        local v106 = 1;

        for _, v in ipairs(u71) do
            if v ~= QB then
                if v105 + v.Height / 2 < math_clamp_ret then
                    v106 = v106 + 1;
                end;

                v105 = v105 + (v.Height + math_floor_ret5);
            end;
        end;

        if v106 ~= u75.Target then
            u75.Target = v106;
            arrange(false, true);
        end;
    end;

    local function beginDrag() -- Line: 1125
        -- upvalues: u88 (ref), u71 (ref), endPress (copy), u75 (ref), u70 (ref), liftBox (copy), MouseoverBox (ref), RunService (ref), dragStep (copy)
        local QB = u88.QB;
        local table_find_ret = table.find(u71, QB);

        if not (table_find_ret and QB.Obj.Parent) then
            endPress();

            return;
        end;

        u75 = {
            Connection = nil,
            QB = QB,
            GrabY = u88.GrabY,
            PointerY = u88.PointerY,
            Target = table_find_ret
        };

        if QB.MoveTween then
            QB.MoveTween:Cancel();
            QB.MoveTween = nil;
        end;

        u70.ScrollingEnabled = false;
        liftBox(QB, true);
        MouseoverBox.Hide();
        u75.Connection = RunService.RenderStepped:Connect(dragStep);
    end;

    local function toggleMinimized(p107) -- Line: 1158
        -- upvalues: QuestMenuData (ref), applyMinimized (copy), arrange (copy)
        if not p107.Obj.Parent then
            return;
        end;

        p107.Minimized = not p107.Minimized;
        QuestMenuData.SetMinimized(p107.Name, p107.Minimized);
        applyMinimized(p107, false);
        arrange(false, true);
    end;

    local function startPress(u108, u109) -- Line: 1170
        -- upvalues: u88 (ref), UserInputService (ref), endDrag (copy), endPress (copy), u75 (ref), u69 (copy), u19 (ref), u67 (copy), QuestMenuData (ref), applyMinimized (copy), arrange (copy), math_floor_ret24 (ref), beginDrag (copy), u89 (ref)
        if u88 then
            local v110 = u88;
            local v111;

            if v110.IsTouch then
                local UserInputState = v110.Input.UserInputState;

                if UserInputState == Enum.UserInputState.End then
                    v111 = false;
                else
                    v111 = UserInputState ~= Enum.UserInputState.Cancel;
                end;
            else
                v111 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1);
            end;

            if not v111 then
                endDrag(true);
                endPress();
            end;
        end;

        if u88 or u75 then
            return;
        end;

        if u69 ~= u19 or not u67.IsOpen then
            return;
        end;

        local TrackButton = u108.TrackButton;

        if TrackButton then
            local AbsolutePosition = TrackButton.AbsolutePosition;
            local AbsoluteSize = TrackButton.AbsoluteSize;
            local Position = u109.Position;

            if Position.X >= AbsolutePosition.X and (Position.X <= AbsolutePosition.X + AbsoluteSize.X and (Position.Y >= AbsolutePosition.Y and Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y)) then
                return;
            end;
        end;

        local u112 = u109.UserInputType == Enum.UserInputType.Touch;
        local u113 = {
            QB = u108,
            Input = u109,
            IsTouch = u112,
            Start = Vector2.new(u109.Position.X, u109.Position.Y),
            PointerY = u109.Position.Y,
            GrabY = u109.Position.Y - u108.Obj.AbsolutePosition.Y
        };
        local v114;

        if u113.IsTouch then
            local UserInputState = u113.Input.UserInputState;

            if UserInputState == Enum.UserInputState.End then
                v114 = false;
            else
                v114 = UserInputState ~= Enum.UserInputState.Cancel;
            end;
        else
            v114 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1);
        end;

        if v114 then
            u88 = u113;

            local function onMoved(p115) -- Line: 1212
                -- upvalues: u88 (ref), u113 (copy), u75 (ref), u112 (copy), endPress (ref), math_floor_ret24 (ref), beginDrag (ref)
                if u88 ~= u113 then
                    return;
                end;

                u88.PointerY = p115.Y;

                if u75 then
                    u75.PointerY = p115.Y;

                    return;
                end;

                local Magnitude = (Vector2.new(p115.X, p115.Y) - u88.Start).Magnitude;

                if u112 then
                    if Magnitude > 10 then
                        endPress();
                    end;
                elseif math_floor_ret24 < Magnitude then
                    beginDrag();
                end;
            end;

            table.insert(u89, UserInputService.InputChanged:Connect(function(p116) -- Line: 1235
                -- upvalues: u112 (copy), u109 (copy), onMoved (copy)
                if u112 then
                    if p116 == u109 then
                        onMoved(p116.Position);
                    end;
                elseif p116.UserInputType == Enum.UserInputType.MouseMovement then
                    onMoved(p116.Position);
                end;
            end));
            table.insert(u89, UserInputService.InputEnded:Connect(function(p117) -- Line: 1245
                -- upvalues: u112 (copy), u109 (copy), u75 (ref), endDrag (ref), endPress (ref), u88 (ref), u113 (copy), u108 (copy), QuestMenuData (ref), applyMinimized (ref), arrange (ref)
                local v118;

                if u112 then
                    v118 = p117 == u109;
                else
                    v118 = p117.UserInputType == Enum.UserInputType.MouseButton1;
                end;

                if not v118 then
                    return;
                end;

                if u75 then
                    endDrag(true);
                    endPress();

                    return;
                end;

                if u88 ~= u113 then
                    endPress();

                    return;
                end;

                endPress();
                local v119 = u108;

                if not v119.Obj.Parent then
                    return;
                end;

                v119.Minimized = not v119.Minimized;
                QuestMenuData.SetMinimized(v119.Name, v119.Minimized);
                applyMinimized(v119, false);
                arrange(false, true);
            end));

            if u112 then
                task.delay(0.3, function() -- Line: 1274
                    -- upvalues: u88 (ref), u113 (copy), u75 (ref), beginDrag (ref)
                    if u88 == u113 and not u75 then
                        beginDrag();
                    end;
                end);
            end;

            return;
        end;

        if not u108.Obj.Parent then
            return;
        end;

        u108.Minimized = not u108.Minimized;
        QuestMenuData.SetMinimized(u108.Name, u108.Minimized);
        applyMinimized(u108, false);
        arrange(false, true);
    end;

    local function cancelDrag() -- Line: 1283
        -- upvalues: u75 (ref), u70 (ref), liftBox (copy), u71 (ref), Frame (copy), arrange (copy), endPress (copy)
        if u75 then
            local v120 = u75;
            u75 = nil;

            if v120.Connection then
                v120.Connection:Disconnect();
            end;

            if u70.Parent then
                u70.ScrollingEnabled = true;
            end;

            local QB = v120.QB;

            if QB.Obj.Parent then
                liftBox(QB, false);
            end;

            table.find(u71, QB);
            QB.TargetY = nil;

            if Frame.Parent then
                arrange(false, true);
            end;
        end;

        endPress();
    end;

    local function hookQuestBox(u121) -- Line: 1291
        -- upvalues: startPress (copy), u75 (ref), QuestMenuData (ref), QuestTracker (ref)
        local TitleBarBG = u121.Obj.TitleBarBG;
        local DragButton = TitleBarBG.DragButton;
        DragButton.InputBegan:Connect(function(p122) -- Line: 1298
            -- upvalues: startPress (ref), u121 (copy)
            if p122.UserInputState ~= Enum.UserInputState.Begin then
                return;
            end;

            if p122.UserInputType ~= Enum.UserInputType.MouseButton1 and p122.UserInputType ~= Enum.UserInputType.Touch then
                return;
            end;

            startPress(u121, p122);
        end);
        DragButton.MouseEnter:Connect(function() -- Line: 1309
            -- upvalues: u75 (ref), TitleBarBG (copy), u121 (copy)
            if u75 then
                return;
            end;

            TitleBarBG.BackgroundTransparency = math.max(0, u121.BarTransparency - 0.15);
        end);
        DragButton.MouseLeave:Connect(function() -- Line: 1314
            -- upvalues: TitleBarBG (copy), u121 (copy)
            TitleBarBG.BackgroundTransparency = u121.BarTransparency;
        end);

        if u121.TrackButton then
            u121.TrackButton.MouseButton1Click:Connect(function() -- Line: 1320
                -- upvalues: QuestMenuData (ref), u121 (copy), QuestTracker (ref)
                local v123 = not QuestMenuData.IsTracked(u121.Name);
                QuestMenuData.SetTracked(u121.Name, v123);
                u121.TrackButton.Box.Symbol.Visible = v123;
                QuestTracker.Update(true);
            end);
        end;
    end;

    local function instanceUpdate(p124) -- Line: 1338
        -- upvalues: u69 (copy), u19 (ref), u67 (copy), ClientStatCache (ref), QuestMenuData (ref), Quests (ref), u72 (copy), questBoxUpdateProgress (ref), makeQuestBox (ref), Frame (copy), hookQuestBox (copy), math_floor_ret (ref), math_floor_ret23 (ref), layoutTitle (ref), u75 (ref), u88 (ref), u70 (ref), liftBox (copy), u71 (ref), arrange (copy), endPress (copy), TextLabel (copy)
        if u69 ~= u19 or not u67.IsOpen then
            return;
        end;

        local v125 = ClientStatCache:Get();
        local v126 = QuestMenuData.Sync(v125);
        local v127 = {};
        local v128 = {};

        for _, v in ipairs(v126) do
            local v129 = Quests:Progress(v, v125);

            if v129 ~= nil then
                local v130 = u72[v];

                if v130 then
                    questBoxUpdateProgress(v130, v129, p124);
                else
                    v130 = makeQuestBox(v);

                    if v130 then
                        u72[v] = v130;
                        v130.Obj.Parent = Frame;
                        hookQuestBox(v130);
                        v130.Height = v130.Minimized and math_floor_ret or v130.FullHeight;

                        if v130.SizeTween then
                            v130.SizeTween:Cancel();
                            v130.SizeTween = nil;
                        end;

                        local UDim2_new_ret = UDim2.new(1, 0, 0, v130.Height);
                        v130.Obj.Size = UDim2_new_ret;
                        local v131 = (v130.Minimized and v130.AllComplete) == true;

                        if v131 ~= v130.AlertShown then
                            v130.AlertShown = v131;
                            local Alert = v130.Alert;

                            if v131 then
                                Alert.Size = UDim2.new(0, math_floor_ret23, 0, math_floor_ret23);
                            else
                                Alert.Size = UDim2.new(0, 0, 0, 0);
                            end;
                        end;

                        layoutTitle(v130);
                        questBoxUpdateProgress(v130, v129, true);
                    end;
                end;

                if v130 then
                    v128[v] = true;
                    table.insert(v127, v130);
                end;
            end;
        end;

        for i, v in pairs(u72) do
            if not v128[i] then
                if u75 and u75.QB == v or u88 and u88.QB == v then
                    if u75 then
                        local v132 = u75;
                        u75 = nil;

                        if v132.Connection then
                            v132.Connection:Disconnect();
                        end;

                        if u70.Parent then
                            u70.ScrollingEnabled = true;
                        end;

                        local QB = v132.QB;

                        if QB.Obj.Parent then
                            liftBox(QB, false);
                        end;

                        table.find(u71, QB);
                        QB.TargetY = nil;

                        if Frame.Parent then
                            arrange(false, true);
                        end;
                    end;

                    endPress();
                end;

                v.Obj:Destroy();
                u72[i] = nil;
            end;
        end;

        u71 = v127;
        TextLabel.Visible = #u71 == 0;
        arrange(p124);
    end;

    u21 = instanceUpdate;
    u22 = cancelDrag;
    Frame.Destroying:Connect(function() -- Line: 1423
        -- upvalues: u74 (copy), u22 (ref), cancelDrag (copy), u75 (ref), u70 (ref), liftBox (copy), u71 (ref), Frame (copy), arrange (copy), endPress (copy)
        u74:Disconnect();

        if u22 == cancelDrag then
            u22 = nil;
        end;

        if u75 then
            local v133 = u75;
            u75 = nil;

            if v133.Connection then
                v133.Connection:Disconnect();
            end;

            if u70.Parent then
                u70.ScrollingEnabled = true;
            end;

            local QB = v133.QB;

            if QB.Obj.Parent then
                liftBox(QB, false);
            end;

            table.find(u71, QB);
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

function u1.Create() -- Line: 1443
    -- upvalues: Menus (copy), Value (copy), MenuTitle (copy), u3 (copy), QuestTracker (copy), QuestMenuData (copy), ScreenInfo (copy), math_floor_ret22 (copy), MouseoverBox (copy), createInstance (copy), u22 (ref), ClientStatCache (copy), u1 (copy), u20 (ref)
    local u134 = Menus.Make("Quests", Value);
    u134.HasTab = true;
    u134.DisplayName = "Quest Menu";
    u134.Decal = script:WaitForChild("Icon").Texture;
    u134.BackgroundTransparency = 0.2;
    u134.RowSize = UDim2.new(0, u134.RowSize.X.Offset, 0, u134.RowSize.Y.Offset * 0.5);
    u134.PreserveScrollPosition = true;
    u134.ForceVerticalScrollBarVisible = true;
    u134.OptionsRow = nil;
    MenuTitle.AddTo(u134, "Quest Menu", u3);

    if QuestTracker.Enabled and QuestMenuData.AlwaysPinEnabled then
        u134.AddRow(function() -- Line: 1465
            -- upvalues: ScreenInfo (ref), u134 (copy), math_floor_ret22 (ref), QuestMenuData (ref), MouseoverBox (ref)
            local v135 = script.OptionsRow:Clone();
            ScreenInfo.ResizeGui(v135);
            local v136 = math.floor(u134.RowSize.X.Offset - u134.ScrollBarThickness - 2 + 0.5) - 2 * math_floor_ret22;
            v135.Size = UDim2.new(0, v136, 0, v135.Size.Y.Offset);
            u134.OptionsRow = v135;
            local AlwaysPinButton = v135.AlwaysPinButton;
            AlwaysPinButton.CheckBox.CheckMark.Visible = QuestMenuData.IsAlwaysPin();
            MouseoverBox.Register(AlwaysPinButton, "Show every new quest on screen while the menu is closed, without ticking its box.");
            local u137 = false;
            AlwaysPinButton.MouseButton1Click:Connect(function() -- Line: 1482
                -- upvalues: u137 (ref), QuestMenuData (ref), AlwaysPinButton (copy)
                if u137 then
                    return;
                end;

                u137 = true;
                local v138 = not QuestMenuData.IsAlwaysPin();
                QuestMenuData.SetAlwaysPin(v138);
                AlwaysPinButton.CheckBox.CheckMark.Visible = v138;
                task.wait(0.1);
                u137 = false;
            end);

            return v135;
        end, {
            Center = true
        });
    end;

    u134.AddRow(function(p139) -- Line: 1501
        -- upvalues: createInstance (ref), u134 (copy)
        return createInstance(u134, p139);
    end);
    u134.DoOnClose(function() -- Line: 1503
        -- upvalues: u22 (ref)
        if u22 then
            u22();
        end;
    end);
    ClientStatCache:OnFullReset(function() -- Line: 1510
        -- upvalues: u1 (ref)
        u1.Update(true);
    end);
    u20 = u134;
    QuestTracker.Init(u134);

    return u134;
end;

local u140 = {};
local u141 = -1;

function u1.AlertCompletions() -- Line: 1532
    -- upvalues: ClientStatCache (copy), Quests (copy), u140 (copy), u141 (ref)
    local v142 = ClientStatCache.WaitUntilLoad();

    for _, v in ipairs(v142.Quests.Active) do
        local Name = v.Name;
        local v143 = Quests:Get(Name);

        if v143 then
            local v144;

            if v143.DisplayName then
                v144 = v143.DisplayName;
            else
                v144 = Name;
            end;

            if type(v144) == "function" then
                v144 = v144(v142);
            end;

            if not (u140[Name] or (v143.Hidden or v143.Expiration and require(game.ReplicatedStorage.OsTime)() >= v143.Expiration)) then
                local v145 = Quests:Progress(Name, v142);
                local v146 = true;
                local Tasks = v143.Tasks;

                if type(Tasks) == "function" then
                    Tasks = Tasks(v142);
                end;

                for i, _ in ipairs(Tasks) do
                    if v145[i][1] < 1 then
                        v146 = false;
                        break;
                    end;
                end;

                if v146 then
                    local AlertBoxes = require(game.ReplicatedStorage.AlertBoxes);
                    local v147 = require(game.ReplicatedStorage.NPCs).Get(v143.NPC);
                    local v148;

                    if v143.TurnInMessage then
                        v148 = "✅ " .. v143.TurnInMessage;
                    elseif v143.Pool or not v147 then
                        v148 = "✅ \"" .. v144 .. "\" is ready to turn in!";
                    else
                        v148 = "✅ \"" .. v144 .. "\" is ready for " .. (v147.DisplayName or v147.Name) .. "!";
                    end;

                    AlertBoxes:Push(v148, nil);

                    if tick() - u141 > 0.3 then
                        u141 = tick();
                        script.Ding:Play();
                    end;

                    u140[Name] = true;
                end;
            end;
        end;
    end;
end;

local function refresh(p149) -- Line: 1634
    -- upvalues: u23 (ref), u21 (ref), QuestTracker (copy)
    u23 = tick();

    if u21 then
        u21(p149);
    end;

    QuestTracker.Update(p149);
end;

function u1.Update(p150) -- Line: 1649
    -- upvalues: u23 (ref), u21 (ref), QuestTracker (copy), u24 (ref)
    require(game.ReplicatedStorage.Gui.RoboBearGui).UpdateInfoBox(p150);

    if p150 then
        u23 = tick();

        if u21 then
            u21(true);
        end;

        QuestTracker.Update(true);

        return;
    end;

    if u24 then
        return;
    end;

    local v151 = tick() - u23;

    if v151 >= 0.25 then
        u23 = tick();

        if u21 then
            u21(nil);
        end;

        QuestTracker.Update(nil);

        return;
    end;

    u24 = true;
    task.delay(0.25 - v151, function() -- Line: 1675
        -- upvalues: u24 (ref), u23 (ref), u21 (ref), QuestTracker (ref)
        u24 = false;
        u23 = tick();

        if u21 then
            u21(nil);
        end;

        QuestTracker.Update(nil);
    end);
end;

function u1.Alert() -- Line: 1685
    -- upvalues: u20 (ref)
    if u20 then
        u20.Alert();
    end;
end;

return u1;