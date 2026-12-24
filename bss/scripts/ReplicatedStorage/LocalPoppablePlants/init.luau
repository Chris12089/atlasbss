-- Decompiled with Potassium's decompiler.

local v1 = {};
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Workspace = game:GetService("Workspace");
local RunService = game:GetService("RunService");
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

local function generatePetals(p3, p4) -- Line: 32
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

local function createHealthBar(p12, p13) -- Line: 93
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
    TextLabel.Text = p13;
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

local function updateGui(p14, p15) -- Line: 154
    -- upvalues: NumberCommas (copy)
    local Gui = p14.Gui;
    local StatsLabel = Gui.BarBackground.StatsLabel;
    local Fill = Gui.BarBackground.Fill;
    local MaxHP = p14.MaxHP;
    local math_clamp_ret = math.clamp(p15, 0, MaxHP);
    StatsLabel.Text = "🌺 " .. NumberCommas(math_clamp_ret) .. " / " .. NumberCommas(MaxHP);
    local math_clamp_ret2 = math.clamp(math_clamp_ret / MaxHP, 0, 1);
    Fill.Size = UDim2.new(math_clamp_ret2, 0, 1, 0);
end;

local function spawnPlant(p16, p17) -- Line: 170
    -- upvalues: u2 (copy), Models (copy), generatePetals (copy), Workspace (copy), ModelScaler (copy), createHealthBar (copy), RadialTimer (copy), NumberTween (copy), updateGui (copy)
    if u2[p16.ID] then
        return;
    end;

    local v18 = Models:FindFirstChild(p16.Type);

    if not v18 then
        return;
    end;

    local u19 = v18:Clone();

    if p16.Petals and #p16.Petals > 0 then
        generatePetals(u19, p16.Petals);
    end;

    if p16.Params.Shaker then
        u19:FindFirstChild("CorePart"):FindFirstChild("ShakerSound"):Play();
    end;

    local SpawnSound = u19:FindFirstChild("CorePart"):FindFirstChild("SpawnSound");

    if SpawnSound then
        if p17 then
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

    u19.Parent = PoppablePlants;
    local u20 = ModelScaler.New(u19);
    local CFrame_new_ret = CFrame.new(p16.Pos);
    local v21 = u19.PrimaryPart or u19:WaitForChild("CorePart");
    local v22 = u19:FindFirstChild("GuiAttach", true) or v21;
    local v23 = createHealthBar(u19, p16.Type .. " (Lvl " .. p16.Level .. ")");
    v23.Parent = v22;
    local v24 = RadialTimer.new(v23, UDim2.new(0.02, 0, 0.14, 0), UDim2.new(0.72, 0, 0.72, 0), {
        Transparency = 0.25,
        FillColor = Color3.fromRGB(240, 188, 105),
        BackgroundColor = Color3.fromRGB(85, 37, 28)
    });
    local v25 = not p17 and (SpawnSound or script:FindFirstChild("SpawnSound"));

    if v25 then
        local u26 = v25 == SpawnSound and v25 and v25 or v25:Clone();

        if u26 ~= SpawnSound then
            u26.Parent = v21;
        end;

        u26.PlaybackSpeed = u26.PlaybackSpeed * 0.95 + u26.PlaybackSpeed * 0.1 * math.random();
        u26:Play();

        if u26 ~= SpawnSound then
            task.delay(u26.TimeLength + 1, function() -- Line: 240
                -- upvalues: u26 (copy)
                if u26 then
                    u26:Destroy();
                end;
            end);
        end;
    end;

    local ServerTimeNow = Workspace:GetServerTimeNow();
    local math_max_ret = math.max(0, (p16.ExpirationTime or ServerTimeNow) - ServerTimeNow);
    local v27 = p16.LifeTime or 300;
    local u28 = {
        ID = p16.ID,
        Model = u19,
        Scaler = u20,
        AnchorCF = CFrame_new_ret,
        Gui = v23,
        Timer = v24,
        MaxHP = p16.HP,
        TargetScale = p16.Scale,
        ExpirationTime = p16.ExpirationTime or ServerTimeNow + v27,
        TotalDuration = v27,
        Petals = p16.Petals
    };
    u2[p16.ID] = u28;

    if p17 then
        u20:Transform(u28.TargetScale, CFrame_new_ret);
    else
        NumberTween.new({
            Dur = 2,
            Start = 0.1,
            Goal = 1,
            EasingStyle = Enum.EasingStyle.Elastic,
            EasingDir = Enum.EasingDirection.Out,

            OnUpdate = function(p29) -- Line: 269, Name: OnUpdate
                -- upvalues: u19 (copy), u20 (copy), u28 (copy), CFrame_new_ret (copy)
                if not u19.Parent then
                    return;
                end;

                local CFrame_Angles_ret = CFrame.Angles(0, 6.283185307179586 * (1 - p29), 0);
                u20:Transform(p29 * u28.TargetScale, CFrame_new_ret * CFrame_Angles_ret);
            end
        }):Play();
    end;

    updateGui(u28, p16.CurrentPollen or 0);
    v24:Update(math.clamp(math_max_ret / v27, 0, 1), math_max_ret);
end;

local function updatePlant(p30, p31) -- Line: 286
    -- upvalues: u2 (copy), updateGui (copy)
    local v32 = u2[p30];

    if v32 then
        updateGui(v32, p31);
    end;
end;

local function removePlant(p33) -- Line: 291
    -- upvalues: u2 (copy), NumberTween (copy)
    local u34 = u2[p33];

    if u34 then
        u2[p33] = nil;

        if u34.Gui then
            u34.Gui.Enabled = false;
        end;

        NumberTween.new({
            Dur = 0.15,
            Start = 1,
            Goal = 0,
            EasingStyle = Enum.EasingStyle.Back,
            EasingDir = Enum.EasingDirection.In,

            OnUpdate = function(p35) -- Line: 300, Name: OnUpdate
                -- upvalues: u34 (copy)
                if not u34.Model.Parent then
                    return;
                end;

                u34.Scaler:Transform(p35 * u34.TargetScale, u34.AnchorCF);
            end
        }):Play();
        task.delay(0.2, function() -- Line: 306
            -- upvalues: u34 (copy)
            if u34.Model then
                u34.Model:Destroy();
            end;

            if u34.Timer then
                u34.Timer:Destroy();
            end;
        end);
    end;
end;

function v1.Init() -- Line: 313
    -- upvalues: Events (copy), spawnPlant (copy), u2 (copy), updateGui (copy), removePlant (copy), RunService (copy), Workspace (copy)
    Events.ClientListen("PoppablePlant_Spawn", function(p36) -- Line: 314
        -- upvalues: spawnPlant (ref)
        spawnPlant(p36, false);
    end);
    Events.ClientListen("PoppablePlant_Update", function(p37, p38) -- Line: 315
        -- upvalues: u2 (ref), updateGui (ref)
        local v39 = u2[p37];

        if v39 then
            updateGui(v39, p38);
        end;
    end);
    Events.ClientListen("PoppablePlant_Remove", function(p40) -- Line: 316
        -- upvalues: removePlant (ref)
        removePlant(p40);
    end);
    Events.ClientListen("PoppablePlant_InitPlants", function(p41) -- Line: 317
        -- upvalues: spawnPlant (ref)
        for _, v in pairs(p41) do
            spawnPlant(v, true);
        end;
    end);
    RunService.Heartbeat:Connect(function() -- Line: 321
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
    task.spawn(function() -- Line: 332
        -- upvalues: Events (ref)
        task.wait(1);
        Events.ClientCall("PoppablePlant_RequestInit");
    end);
end;

return v1;