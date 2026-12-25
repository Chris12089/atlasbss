-- Decompiled with Potassium's decompiler.

local v1 = {};
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Workspace = game:GetService("Workspace");
local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local Events = require(ReplicatedStorage:WaitForChild("Events"));
local ModelScaler = require(ReplicatedStorage:WaitForChild("ModelScaler"));
local NumberTween = require(ReplicatedStorage:WaitForChild("NumberTween"));
local NumberCommas = require(ReplicatedStorage:WaitForChild("NumberCommas"));
local RadialTimer = require(ReplicatedStorage:WaitForChild("Gui"):WaitForChild("RadialTimer"));
local PetalTypes = require(ReplicatedStorage:WaitForChild("PetalTypes"));
local Models = script:WaitForChild("Models");
local u2 = {};
local Color3_fromRGB_ret = Color3.fromRGB(31, 231, 68);
local Color3_fromRGB_ret2 = Color3.fromRGB(0, 0, 0);

local function generatePetals(p3, p4) -- Line: 39
    -- upvalues: PetalTypes (copy)
    local v5 = p3:FindFirstChild("CorePart") or p3.PrimaryPart;
    local Petal = p3:FindFirstChild("Petal");

    if not (v5 and Petal) then
        return;
    end;

    local CFrame2 = v5.CFrame;
    local v6 = CFrame2:Inverse() * Petal.CFrame;
    local math_atan2_ret = math.atan2(v6.Z, v6.X);
    local v7 = Petal:Clone();

    for _, child in pairs(p3:GetChildren()) do
        if child.Name == "Petal" then
            child:Destroy();
        end;
    end;

    local v8 = #p4;

    if v8 == 0 then
        return;
    end;

    for i, v in ipairs(p4) do
        local v9 = v7:Clone();
        local v10 = PetalTypes[v];

        if v10 and v10.Color then
            v9.Color = v10.Color;
        else
            v9.Color = Color3.new(1, 1, 1);
        end;

        local v11 = math.rad(i / v8 * 360) - math_atan2_ret;
        v9.CFrame = CFrame2 * CFrame.Angles(0, -v11, 0) * v6;
        v9.Parent = p3;
    end;
end;

local function isInPlayersField(p12) -- Line: 100
    -- upvalues: Players (copy), Workspace (copy)
    local Attribute = Players.LocalPlayer:GetAttribute("CurrentZone");

    if not Attribute then
        return false;
    end;

    local FlowerZones = Workspace:FindFirstChild("FlowerZones");

    if FlowerZones then
        FlowerZones = FlowerZones:FindFirstChild(Attribute);
    end;

    if not FlowerZones then
        return true;
    end;

    local v13 = FlowerZones.CFrame:PointToObjectSpace(p12);
    local v14;

    if math.abs(v13.X) <= FlowerZones.Size.X * 0.5 + 4 and math.abs(v13.Z) <= FlowerZones.Size.Z * 0.5 + 4 then
        v14 = math.abs(v13.Y) <= 10;
    else
        v14 = false;
    end;

    return v14;
end;

local function createHealthBar(p15, p16) -- Line: 119
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy)
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "PlantHealthGui";
    BillboardGui.Size = UDim2.new(9, 0, 3, 0);
    BillboardGui.StudsOffset = Vector3.new(0, 4.5, 0);
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.MaxDistance = 100;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "NameLabel";
    TextLabel.Parent = BillboardGui;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Position = UDim2.new(0.3, 0, 0.05, 0);
    TextLabel.Size = UDim2.new(0.7, 0, 0.35, 0);
    TextLabel.Font = Enum.Font.Highway;
    TextLabel.Text = p16;
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    TextLabel.TextStrokeTransparency = 0.4;
    TextLabel.TextScaled = true;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = 32;
    UITextSizeConstraint.Parent = TextLabel;
    local Frame = Instance.new("Frame");
    Frame.Name = "BarBackground";
    Frame.Parent = BillboardGui;
    Frame.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame.BackgroundTransparency = 0.5;
    Frame.Position = UDim2.new(0.3, 0, 0.45, 0);
    Frame.Size = UDim2.new(0.7, 0, 0.5, 0);
    Frame.BorderSizePixel = 0;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.5, 0);
    UICorner.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Fill";
    Frame2.Parent = Frame;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret;
    Frame2.Size = UDim2.new(1, 0, 1, 0);
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 1;
    UICorner:Clone().Parent = Frame2;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "StatsLabel";
    TextLabel2.Parent = Frame;
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.Size = UDim2.new(1, 0, 1, 0);
    TextLabel2.Font = Enum.Font.Highway;
    TextLabel2.Text = "🌺 ...";
    TextLabel2.TextColor3 = Color3.new(1, 1, 1);
    TextLabel2.TextStrokeTransparency = 0.5;
    TextLabel2.TextScaled = true;
    TextLabel2.ZIndex = 2;
    local UITextSizeConstraint2 = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint2.MaxTextSize = 24;
    UITextSizeConstraint2.Parent = TextLabel2;

    return BillboardGui;
end;

local function updateGui(p17, p18) -- Line: 180
    -- upvalues: NumberCommas (copy)
    local Gui = p17.Gui;
    local StatsLabel = Gui.BarBackground.StatsLabel;
    local Fill = Gui.BarBackground.Fill;
    local MaxHP = p17.MaxHP;
    local math_clamp_ret = math.clamp(p18, 0, MaxHP);
    StatsLabel.Text = "🌺 " .. NumberCommas(math_clamp_ret) .. " / " .. NumberCommas(MaxHP);
    local math_clamp_ret2 = math.clamp(math_clamp_ret / MaxHP, 0, 1);
    Fill.Size = UDim2.new(math_clamp_ret2, 0, 1, 0);
end;

local function spawnPlant(p19, p20) -- Line: 196
    -- upvalues: u2 (copy), Models (copy), generatePetals (copy), Workspace (copy), ModelScaler (copy), createHealthBar (copy), RadialTimer (copy), isInPlayersField (copy), NumberTween (copy), updateGui (copy)
    if u2[p19.ID] then
        return;
    end;

    local v21 = Models:FindFirstChild(p19.Type);

    if not v21 then
        return;
    end;

    local u22 = v21:Clone();

    if p19.Petals and #p19.Petals > 0 then
        generatePetals(u22, p19.Petals);
    end;

    if p19.Params.Shaker then
        u22:FindFirstChild("CorePart"):FindFirstChild("ShakerSound"):Play();
    end;

    local SpawnSound = u22:FindFirstChild("CorePart"):FindFirstChild("SpawnSound");

    if SpawnSound then
        if p20 then
            SpawnSound:Destroy();
            SpawnSound = nil;
        else
            if SpawnSound.Playing then
                SpawnSound:Stop();
            end;

            SpawnSound.Playing = false;
        end;
    end;

    local Happenings = Workspace:WaitForChild("Happenings");
    local PoppablePlants = Happenings:FindFirstChild("PoppablePlants");

    if not PoppablePlants then
        PoppablePlants = Instance.new("Folder");
        PoppablePlants.Name = "PoppablePlants";
        PoppablePlants.Parent = Happenings;
    end;

    u22.Parent = PoppablePlants;
    local u23 = ModelScaler.New(u22);
    local CFrame_new_ret = CFrame.new(p19.Pos);
    local v24 = u22.PrimaryPart or u22:WaitForChild("CorePart");
    local v25 = u22:FindFirstChild("GuiAttach", true) or v24;
    local v26 = createHealthBar(u22, p19.Type .. " (Lvl " .. p19.Level .. ")");
    v26.Parent = v25;
    local v27 = RadialTimer.new(v26, UDim2.new(0.02, 0, 0.14, 0), UDim2.new(0.72, 0, 0.72, 0), {
        Transparency = 0.25,
        FillColor = Color3.fromRGB(240, 188, 105),
        BackgroundColor = Color3.fromRGB(85, 37, 28)
    });
    local v28 = not p20 and (SpawnSound or script:FindFirstChild("SpawnSound"));

    if v28 then
        local u29 = v28 == SpawnSound and v28 and v28 or v28:Clone();

        if u29 ~= SpawnSound then
            u29.Parent = v24;
        end;

        u29.PlaybackSpeed = u29.PlaybackSpeed * 0.95 + u29.PlaybackSpeed * 0.1 * math.random();

        if not isInPlayersField(p19.Pos) then
            u29.Volume = u29.Volume * 0.6;
        end;

        u29:Play();

        if u29 ~= SpawnSound then
            task.delay(u29.TimeLength + 1, function() -- Line: 271
                -- upvalues: u29 (copy)
                if u29 then
                    u29:Destroy();
                end;
            end);
        end;
    end;

    local ServerTimeNow = Workspace:GetServerTimeNow();
    local math_max_ret = math.max(0, (p19.ExpirationTime or ServerTimeNow) - ServerTimeNow);
    local v30 = p19.LifeTime or 300;
    local u31 = {
        ID = p19.ID,
        Model = u22,
        Scaler = u23,
        AnchorCF = CFrame_new_ret,
        Gui = v26,
        Timer = v27,
        MaxHP = p19.HP,
        TargetScale = p19.Scale,
        ExpirationTime = p19.ExpirationTime or ServerTimeNow + v30,
        TotalDuration = v30,
        Petals = p19.Petals
    };
    u2[p19.ID] = u31;

    if p20 then
        u23:Transform(u31.TargetScale, CFrame_new_ret);
    else
        NumberTween.new({
            Dur = 2,
            Start = 0.1,
            Goal = 1,
            EasingStyle = Enum.EasingStyle.Elastic,
            EasingDir = Enum.EasingDirection.Out,

            OnUpdate = function(p32) -- Line: 300, Name: OnUpdate
                -- upvalues: u22 (copy), u23 (copy), u31 (copy), CFrame_new_ret (copy)
                if not u22.Parent then
                    return;
                end;

                local CFrame_Angles_ret = CFrame.Angles(0, 6.283185307179586 * (1 - p32), 0);
                u23:Transform(p32 * u31.TargetScale, CFrame_new_ret * CFrame_Angles_ret);
            end
        }):Play();
    end;

    updateGui(u31, p19.CurrentPollen or 0);
    v27:Update(math.clamp(math_max_ret / v30, 0, 1), math_max_ret);
end;

local function updatePlant(p33, p34) -- Line: 317
    -- upvalues: u2 (copy), updateGui (copy)
    local v35 = u2[p33];

    if v35 then
        updateGui(v35, p34);
    end;
end;

local function removePlant(p36) -- Line: 322
    -- upvalues: u2 (copy), NumberTween (copy)
    local u37 = u2[p36];

    if u37 then
        u2[p36] = nil;

        if u37.Gui then
            u37.Gui.Enabled = false;
        end;

        NumberTween.new({
            Dur = 0.15,
            Start = 1,
            Goal = 0,
            EasingStyle = Enum.EasingStyle.Back,
            EasingDir = Enum.EasingDirection.In,

            OnUpdate = function(p38) -- Line: 331, Name: OnUpdate
                -- upvalues: u37 (copy)
                if not u37.Model.Parent then
                    return;
                end;

                u37.Scaler:Transform(p38 * u37.TargetScale, u37.AnchorCF);
            end
        }):Play();
        task.delay(0.2, function() -- Line: 337
            -- upvalues: u37 (copy)
            if u37.Model then
                u37.Model:Destroy();
            end;

            if u37.Timer then
                u37.Timer:Destroy();
            end;
        end);
    end;
end;

function v1.Init() -- Line: 344
    -- upvalues: Events (copy), spawnPlant (copy), u2 (copy), updateGui (copy), removePlant (copy), RunService (copy), Workspace (copy)
    Events.ClientListen("PoppablePlant_Spawn", function(p39) -- Line: 345
        -- upvalues: spawnPlant (ref)
        spawnPlant(p39, false);
    end);
    Events.ClientListen("PoppablePlant_Update", function(p40, p41) -- Line: 346
        -- upvalues: u2 (ref), updateGui (ref)
        local v42 = u2[p40];

        if v42 then
            updateGui(v42, p41);
        end;
    end);
    Events.ClientListen("PoppablePlant_Remove", function(p43) -- Line: 347
        -- upvalues: removePlant (ref)
        removePlant(p43);
    end);
    Events.ClientListen("PoppablePlant_InitPlants", function(p44) -- Line: 348
        -- upvalues: spawnPlant (ref)
        for _, v in pairs(p44) do
            spawnPlant(v, true);
        end;
    end);
    RunService.Heartbeat:Connect(function() -- Line: 352
        -- upvalues: Workspace (ref), u2 (ref)
        local ServerTimeNow = Workspace:GetServerTimeNow();

        for _, v in pairs(u2) do
            if v.Timer then
                local math_max_ret = math.max(0, v.ExpirationTime - ServerTimeNow);
                local math_clamp_ret = math.clamp(math_max_ret / v.TotalDuration, 0, 1);
                v.Timer:Update(math_clamp_ret, math_max_ret);
            end;
        end;
    end);
    task.spawn(function() -- Line: 363
        -- upvalues: Events (ref)
        task.wait(1);
        Events.ClientCall("PoppablePlant_RequestInit");
    end);
end;

return v1;