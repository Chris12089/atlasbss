-- Decompiled with Potassium's decompiler.

local u1 = {};
local Players = game:GetService("Players");
local Folder = Instance.new("Folder");
Folder.Name = "Planters";
Folder.Parent = workspace;
local Size = script.PlanterBulbStart.Size;
local Size2 = script.PlanterBulb.Size;
local Color = script.PlanterBulbStart.Color;
local Color2 = script.PlanterBulb.Color;
local Color3_fromRGB_ret = Color3.fromRGB(186, 51, 54);
local u2 = {};
local u3 = {};

function u1.AlignPlanterBulb(p4) -- Line: 37
    local BulbPart = p4.BulbPart;
    local v5 = p4.PotModel.Soil.BulbAttach.WorldPosition + Vector3.new(0, BulbPart.Size.Y * 0.5, 0);
    BulbPart.CFrame = CFrame.new(v5, v5 + BulbPart.CFrame.LookVector);
end;

function u1.MovePlanter(p6, p7) -- Line: 57
    -- upvalues: u1 (copy)
    if not p6.Active then
        return;
    end;

    p6.Pos = p7;
    local _, v8 = p6.PotModel:GetBoundingBox();
    local Soil = p6.PotModel:FindFirstChild("Soil");
    local v9 = p7 + Vector3.new(0, 1 + v8.Y, 0);
    p6.PotModel:SetPrimaryPartCFrame(CFrame.new(v9, v9 + Soil.CFrame.LookVector));
    u1.AlignPlanterBulb(p6);
end;

function u1.SetPlanterGrowthPercent(p10, p11, p12) -- Line: 76
    -- upvalues: Size (copy), Size2 (copy), u1 (copy)
    if not p10.Active then
        return;
    end;

    p10.GrowthPercent = math.clamp(p11, 0, 1);
    local PlanterTypes = require(game.ReplicatedStorage.PlanterTypes);
    local v13 = PlanterTypes.Get(p10.Type);
    math.pow(p11, 1.8);
    local v14 = Size:Lerp(Size2 * (v13.BulbSizeFactor or 1), p11);
    local BulbPart = p10.BulbPart;
    local v15 = p10.BulbRestSize or BulbPart.Size;
    p10.BulbRestSize = v14;

    if not p10.AnimBusy then
        BulbPart.Size = v14;
    end;

    if not p10.AnimBusy then
        u1.AlignPlanterBulb(p10);
    end;

    u1.UpdatePlanterColor(p10);

    if not p10.IsMine then
        return;
    end;

    local v16 = math.floor(p11 * 1000) * 0.1;
    local v17 = require(game.ReplicatedStorage.Utils.FloatRound)(v16, 2);
    p10.Gui.Parent.Position = p10.Gui.Parent.Position * (v14 / v15);
    local v18 = tostring(v17);

    if math.floor(v17) == v17 then
        v18 = v18 .. ".0";
    end;

    p10.Gui.Bar.TextLabel.Text = PlanterTypes.Get(p10.Type).DisplayName .. " (" .. v18 .. "%)";
    p10.Gui.Bar.FillBar.Size = UDim2.new(p11, 0, 1, 0);

    if p11 >= 1 then
        p10.Gui.Bar.FillBar.BackgroundColor3 = Color3.fromRGB(31, 231, 68);
    end;
end;

function u1.UpdatePlanterColor(p19) -- Line: 135
    -- upvalues: Color (copy), Color2 (copy), Color3_fromRGB_ret (copy)
    if not p19.Active then
        return;
    end;

    local v20 = Color:Lerp(Color2, p19.GrowthPercent);
    local FieldDeg = p19.FieldDeg;

    if FieldDeg > 0.01 then
        local math_pow_ret = math.pow(FieldDeg, 0.4);
        v20 = v20:Lerp(Color3_fromRGB_ret, (math.min(math_pow_ret, 0.8)));
    end;

    p19.BulbPart.Color = v20;
end;

function u1.LoadPlanter(p21, p22, p23, p24, p25, p26, p27, p28, p29) -- Line: 167
    -- upvalues: Size2 (copy), u1 (copy), Players (copy), u3 (ref), Folder (copy), u2 (copy)
    local u30 = {
        Active = true,
        Pos = nil,
        IsMine = false,
        GrowthPercent = -1,
        PotModel = nil,
        BulbPart = nil,
        Gui = nil,
        ActorID = p21,
        Owner = p22,
        Type = p24,
        FieldDeg = p26 or 0,
        Glittered = p27 or false,
        Puffshroom = p28 or false,
        PotModel = require(game.ReplicatedStorage.PlanterTypes).Get(p24).PotModel:Clone()
    };
    u30.PotModel.PrimaryPart = u30.PotModel.Soil;
    local RainbowTag = u30.PotModel:FindFirstChild("RainbowTag", true);

    if RainbowTag then
        local Parent = RainbowTag.Parent;
        require(game.ReplicatedStorage.RainbowPartAnimator).AddPart(Parent, {
            SkipParticles = true
        });
    end;

    local v31 = script.PlanterBulb:Clone();
    v31.Size = Size2;
    u30.BulbPart = v31;
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Name = "GrowthPercent";
    NumberValue.Value = p25;
    NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 238
        -- upvalues: u1 (ref), u30 (copy), NumberValue (copy)
        u1.SetPlanterGrowthPercent(u30, NumberValue.Value);
    end);
    NumberValue.Parent = u30.BulbPart;
    u30.IsMine = Players.LocalPlayer == p22;

    if u30.IsMine then
        u30.Gui = u30.BulbPart["Gui Attach"]["Planter Gui"];
        table.insert(u3, u30);
    else
        v31["Gui Attach"]:Destroy();
    end;

    u1.MovePlanter(u30, p23);
    u1.SetPlanterGrowthPercent(u30, p25);

    if p29 then
        local success, result = pcall(u1.AnimatePlacement, u30);

        if not success then
            warn("LocalPlanters: the placement animation could not start: " .. tostring(result));
        end;
    end;

    u30.PotModel.Parent = Folder;
    u30.BulbPart.Parent = Folder;

    if p27 then
        u30.BulbPart.Sparkles.Enabled = true;
    end;

    if p28 then
        u30.BulbPart.PuffshroomSpores.Enabled = true;
    end;

    u2[p21] = u30;
end;

function u1.UnloadPlanter(p32) -- Line: 293
    -- upvalues: u2 (copy), u1 (copy), u3 (ref)
    local v33 = u2[p32];

    if not v33 then
        return;
    end;

    if not v33.Active then
        return;
    end;

    v33.Active = nil;
    local success, result = pcall(u1.AnimateBurst, v33);

    if not (success and result) then
        v33.BulbPart:Destroy();
        v33.PotModel:Destroy();
    end;

    u2[v33.ActorID] = nil;
    local v34 = {};

    for _, v in ipairs(u3) do
        if v.ActorID ~= p32 then
            table.insert(v34, v);
        end;
    end;

    u3 = v34;
end;

function u1.UpdatePlanter(p35, p36, p37) -- Line: 321
    -- upvalues: u2 (copy), u1 (copy)
    local v38 = u2[p35];

    if not v38 then
        return;
    end;

    if not v38.Active then
        return;
    end;

    v38.Glittered = v38.Glittered or p37;
    u1.SetPlanterGrowthPercent(v38, p36);
end;

function u1.RegisterListeners() -- Line: 335
    -- upvalues: u1 (copy), u2 (copy)
    local Events = require(game.ReplicatedStorage.Events);
    Events.ClientListen("PlanterModelLoad", function(p39, p40, p41, p42, p43, p44, p45, p46, p47) -- Line: 341
        -- upvalues: u1 (ref)
        u1.LoadPlanter(p39, p40, p41, p42, p43, p44, p45, p46, p47);
    end);
    Events.ClientListen("PlanterModelUnload", function(p48) -- Line: 345
        -- upvalues: u1 (ref)
        u1.UnloadPlanter(p48);
    end);
    pcall(function() -- Line: 353
        -- upvalues: Events (copy), u2 (ref), u1 (ref)
        Events.ClientListen("PlanterModelCollectStart", function(p49, p50, p51) -- Line: 354
            -- upvalues: u2 (ref), u1 (ref)
            local v52 = u2[p49];

            if not (v52 and v52.Active) then
                return;
            end;

            if type(p50) == "number" and p50 > 0 then
                u1.AnimateCollection(v52, p50, p51);

                return;
            end;

            u1.CancelCollection(v52);
        end);
    end);
    pcall(function() -- Line: 367
        -- upvalues: Events (copy), u1 (ref)
        Events.ClientListen("PlanterModelCollectFinish", function(p53, p54, p55) -- Line: 368
            -- upvalues: u1 (ref)
            u1.ReceiveCollectFinish(p53, p54, p55);
        end);
    end);
    local TweenService = game:GetService("TweenService");
    local TweenInfo_new_ret = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
    Events.ClientListen("PlanterModelGrow", function(p56, p57, p58, p59, p60) -- Line: 376
        -- upvalues: u2 (ref), TweenService (copy), TweenInfo_new_ret (copy)
        local v61 = u2[p56];

        if not (v61 and v61.Active) then
            return;
        end;

        if p58 and not v61.BulbPart.Sparkles.Enabled then
            v61.BulbPart.Sparkles.Enabled = true;
        end;

        if p60 then
            v61.BulbPart.PuffshroomSpores.Enabled = true;
        end;

        if not p57 then
            return;
        end;

        v61.FieldDeg = p59;
        TweenService:Create(v61.BulbPart.GrowthPercent, TweenInfo_new_ret, {
            Value = p57
        }):Play();
    end);
end;

local RunService = game:GetService("RunService");
game:GetService("TweenService");
local Debris = game:GetService("Debris");
local u62 = { 0.08, 0.4 };
local u63 = { 3, 11 };
local u64 = { 0.1, 0.22 };
local u65 = { 1.3, 1.7 };
local u66 = { 6, 20 };
local u67 = { 0.65, 1.35 };
local u68 = { 1, 1.9 };
local u69 = { 3, 9 };
local u70 = { 1.1, 0.8 };
local u71 = { 0.6, 1.3 };

local function bySize(p72, p73) -- Line: 520
    return p72[1] + (p72[2] - p72[1]) * p73;
end;

local function getEffectsFolder() -- Line: 525
    -- upvalues: Folder (copy)
    return workspace:FindFirstChild("Particles") or Folder;
end;

local function playAnimSound(p74, p75, p76, p77) -- Line: 529
    local AnimationSounds = script:FindFirstChild("AnimationSounds");

    if AnimationSounds then
        AnimationSounds = AnimationSounds:FindFirstChild(p74);
    end;

    if not AnimationSounds then
        return;
    end;

    local v78 = AnimationSounds:Clone();
    v78.PlaybackSpeed = AnimationSounds.PlaybackSpeed * (p76 or 1);
    v78.Volume = AnimationSounds.Volume * (p77 or 1);
    require(game.ReplicatedStorage.SoundTools).Play(v78, p75, 4);
end;

local function makeDust(p79) -- Line: 544
    -- upvalues: Folder (copy), Debris (copy)
    local ParticleTools = game.ReplicatedStorage:FindFirstChild("ParticleTools");

    if ParticleTools then
        ParticleTools = ParticleTools:FindFirstChild("Smoke Puff");
    end;

    if ParticleTools then
        ParticleTools = ParticleTools:FindFirstChild("Smoke");
    end;

    if not ParticleTools then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "PlanterDust";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(3, 0.2, 3);
    Part.Position = p79;
    local v80 = ParticleTools:Clone();
    v80.Enabled = false;
    local v81 = {};

    for i, v in ipairs(v80.Size.Keypoints) do
        v81[i] = NumberSequenceKeypoint.new(v.Time, v.Value * 1.6, v.Envelope * 1.6);
    end;

    v80.Size = NumberSequence.new(v81);
    v80.Parent = Part;
    Part.Parent = workspace:FindFirstChild("Particles") or Folder;
    v80:Emit(8);
    Debris:AddItem(Part, 4);
end;

local function findFieldPart(p82) -- Line: 576
    local FlowerZones = workspace:FindFirstChild("FlowerZones");

    if not FlowerZones then
        return nil;
    end;

    local v83 = 30;
    local v84 = nil;

    for _, child in ipairs(FlowerZones:GetChildren()) do
        if child:IsA("BasePart") then
            local v85 = child.CFrame:PointToObjectSpace(p82);

            if math.abs(v85.X) <= child.Size.X * 0.5 and (math.abs(v85.Z) <= child.Size.Z * 0.5 and math.abs(v85.Y) < v83) then
                v83 = math.abs(v85.Y);
                v84 = child;
            end;
        end;
    end;

    return v84;
end;

local function makeLeaves(u86, p87, p88) -- Line: 592
    -- upvalues: u66 (copy), findFieldPart (copy), Folder (copy), u67 (copy), u68 (copy), u69 (copy), Debris (copy), RunService (copy)
    local LocalFX = game.ReplicatedStorage:FindFirstChild("LocalFX");

    if LocalFX then
        LocalFX = LocalFX:FindFirstChild("PluckedPetal");
    end;

    if LocalFX then
        LocalFX = LocalFX:FindFirstChild("PetalPart");
    end;

    if not (LocalFX and LocalFX:IsA("BasePart")) then
        return;
    end;

    local v89;

    if type(p87) == "number" then
        v89 = 5 + p87 * 1.1;
    else
        local v90 = u66;
        v89 = v90[1] + (v90[2] - v90[1]) * u86.SizeAlpha;
    end;

    local math_floor_ret = math.floor(v89 + 0.5);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, 45);
    local u91 = findFieldPart(u86.Ground);
    local u92 = (type(p88) ~= "number" or p88 <= 0) and (u91 and 26 or 8) or p88;
    local math_max_ret = math.max(LocalFX.Size.X, LocalFX.Size.Y, LocalFX.Size.Z);
    local v93 = workspace:FindFirstChild("Particles") or Folder;
    local v94 = 0;
    local u95 = nil;
    local u96 = nil;
    local Flowers = workspace:FindFirstChild("Flowers");

    if u91 and Flowers then
        u95 = RaycastParams.new();
        u95.FilterType = Enum.RaycastFilterType.Include;
        u95.FilterDescendantsInstances = { Flowers };
    else
        local v97 = { v93 };

        for _, v in ipairs(game.Players:GetPlayers()) do
            if v.Character then
                table.insert(v97, v.Character);
            end;
        end;

        u96 = RaycastParams.new();
        u96.FilterType = Enum.RaycastFilterType.Exclude;
        u96.FilterDescendantsInstances = v97;
        u96.RespectCanCollide = true;
    end;

    local function pickLandingSpot() -- Line: 653
        -- upvalues: u92 (ref), u86 (copy), u91 (copy), u95 (ref), u96 (ref)
        for i = 1, 10 do
            local v98 = math.random() * 3.141592653589793 * 2;
            local math_random_ret = math.random();
            local v99 = u92 * math.sqrt(math_random_ret);
            local Ground = u86.Ground;
            local v100 = math.cos(v98) * v99;
            local v101 = math.sin(v98) * v99;
            local v102 = Ground + Vector3.new(v100, 0, v101);
            local v103;

            if u91 then
                local v104 = u91.CFrame:PointToObjectSpace(v102);

                if math.abs(v104.X) <= u91.Size.X * 0.5 then
                    v103 = math.abs(v104.Z) <= u91.Size.Z * 0.5;
                else
                    v103 = false;
                end;
            else
                v103 = true;
            end;

            if v103 then
                v103 = workspace:Raycast(v102 + Vector3.new(0, 8, 0), Vector3.new(0, -16, 0), u95 or u96);
            end;

            if v103 then
                return Vector3.new(v102.X, v103.Position.Y, v102.Z);
            end;

            local _ = i;
        end;

        return u86.Ground;
    end;

    local u105 = {};

    for i = 1, math_clamp_ret do
        local v106 = pickLandingSpot();
        local Vector3_new_ret = Vector3.new(v106.X - u86.Pos.X, 0, v106.Z - u86.Pos.Z);
        local math_clamp_ret2 = math.clamp(Vector3_new_ret.Magnitude / u92, 0, 1);
        local v107 = Vector3_new_ret.Magnitude <= 0.1 and Vector3.new(1, 0, 0) or Vector3_new_ret.Unit;
        local v108 = math.max(u86.BulbWidth * 0.22, 0.8) * (u67[1] + (u67[2] - u67[1]) * math.random());

        if math.random() < 0.2 then
            v108 = v108 * 1.6;
        end;

        local v109 = LocalFX:Clone();
        local _ = i;

        for _, child in ipairs(v109:GetChildren()) do
            child:Destroy();
        end;

        v109.Name = "PlanterLeaf";
        v109.Anchored = true;
        v109.CanCollide = false;
        v109.CanQuery = false;
        v109.CanTouch = false;
        v109.CastShadow = false;
        local math_random_ret = math.random();

        if math_random_ret < 0.5 then
            v109.Color = u86.Color:Lerp(Color3.new(0, 0, 0), math_random_ret * 0.5);
        else
            v109.Color = u86.Color:Lerp(Color3.new(1, 1, 1), (math_random_ret - 0.5) * 0.4);
        end;

        local v110 = LocalFX.Size * (v108 / math_max_ret);
        local Pos = u86.Pos;
        local math_random_ret2 = math.random();
        local v111 = Pos + (v107 + Vector3.new(0, math_random_ret2, 0)).Unit * u86.BulbWidth * 0.25;
        v109.Size = v110 * 0.3;
        v109.CFrame = CFrame.new(v111);
        v109.Parent = v93;
        local v112 = (u68[1] + (u68[2] - u68[1]) * math_clamp_ret2) * (0.85 + math.random() * 0.3);
        v94 = math.max(v94, v112);
        local v113 = {
            Part = v109,
            Size = v110,
            Start = v111,
            Land = v106,
            Side = Vector3.new(-v107.Z, 0, v107.X),
            ThrowRot = CFrame.lookAt(Vector3.new(0, 0, 0), (v107 + Vector3.new(0, 0.8, 0)).Unit),
            Transparency = v109.Transparency,
            FlyTime = v112,
            Rise = u69[1] + (u69[2] - u69[1]) * math.random(),
            Phase = math.random() * 3.141592653589793 * 2,
            Turn = math.random() < 0.5 and -1 or 1
        };
        table.insert(u105, v113);
    end;

    for _, v in ipairs(u105) do
        Debris:AddItem(v.Part, v94 + 2);
    end;

    local u114 = 0;
    local u115 = nil;
    u115 = RunService.RenderStepped:Connect(function(p116) -- Line: 736
        -- upvalues: u114 (ref), u105 (copy), u115 (ref)
        u114 = u114 + p116;
        local v117 = false;

        for _, v in ipairs(u105) do
            local Part = v.Part;

            if Part then
                local v118 = u114 / v.FlyTime;

                if v118 >= 1 or not Part.Parent then
                    Part:Destroy();
                    v.Part = nil;
                else
                    v117 = true;
                    local v119 = v.Start:Lerp(v.Land, 1 - (1 - v118) * (1 - v118));
                    local v120 = v118 / 0.8;
                    local v121 = v.Land.Y - v.Start.Y;
                    local v122;

                    if v120 < 1 then
                        v122 = v.Start.Y + v121 * math.pow(v120, 1.6) + v.Rise * 4 * v120 * (1 - v120);
                    else
                        v122 = v.Land.Y + (v121 * 1.6 - v.Rise * 4) * (v120 - 1);
                    end;

                    local v123 = math.sin(u114 * 5 * 0.6 + v.Phase) * 1.5 * math.sin(3.141592653589793 * v118);
                    local v124 = Vector3.new(v119.X, v122, v119.Z) + v.Side * v123;
                    local v125 = math.sin(u114 * 5 + v.Phase) * 0.5;
                    local CFrame_Angles_ret = CFrame.Angles(v125, u114 * 2 * v.Turn + v.Phase, v125 * 0.5);
                    local v126 = v.ThrowRot:Lerp(CFrame_Angles_ret, (math.clamp(v118 * 4, 0, 1)));
                    Part.Size = v.Size * (math.min(v118 * 5, 1) * 0.7 + 0.3);
                    Part.CFrame = CFrame.new(v124) * v126;
                    local math_clamp_ret2 = math.clamp((v118 - 0.7) / 0.3, 0, 1);
                    Part.Transparency = v.Transparency + (1 - v.Transparency) * math_clamp_ret2;
                end;
            end;
        end;

        if not v117 then
            u115:Disconnect();
        end;
    end);
end;

local u127 = {};
local u128 = {};

local function getRig(p129) -- Line: 791
    if p129.Rig then
        return p129.Rig;
    end;

    local PotModel = p129.PotModel;
    local BoundingBox, v130 = PotModel:GetBoundingBox();
    local Position = PotModel.Soil.Position;
    local CFrame_new_ret = CFrame.new(Position.X, BoundingBox.Position.Y - v130.Y * 0.5, Position.Z);
    local v131 = CFrame_new_ret:Inverse();
    local v132 = {
        Anchor = CFrame_new_ret,
        Parts = {},
        Attachments = {},
        BulbRot = p129.BulbPart.CFrame.Rotation
    };

    for _, descendant in ipairs(PotModel:GetDescendants()) do
        if descendant:IsA("BasePart") then
            v132.Parts[descendant] = {
                Size = descendant.Size,
                CF = descendant.CFrame,
                Rel = v131 * descendant.CFrame
            };
        end;
    end;

    for _, descendant in ipairs(PotModel:GetDescendants()) do
        if descendant:IsA("Attachment") and v132.Parts[descendant.Parent] then
            v132.Attachments[descendant] = descendant.Position;
        end;
    end;

    p129.Rig = v132;

    return v132;
end;

local function posePlanter(p133, p134, p135, p136, p137) -- Line: 826
    local Rig = p133.Rig;

    for i, v in pairs(Rig.Parts) do
        local Rel = v.Rel;
        i.Size = Vector3.new(v.Size.X * (Rel.XVector * p135).Magnitude, v.Size.Y * (Rel.YVector * p135).Magnitude, v.Size.Z * (Rel.ZVector * p135).Magnitude);
        i.CFrame = p134 * CFrame.new(Rel.Position * p135) * Rel.Rotation;
    end;

    for i, v in pairs(Rig.Attachments) do
        local Rel = Rig.Parts[i.Parent].Rel;
        i.Position = Vector3.new(v.X * (Rel.XVector * p135).Magnitude, v.Y * (Rel.YVector * p135).Magnitude, v.Z * (Rel.ZVector * p135).Magnitude);
    end;

    local BulbPart = p133.BulbPart;
    local v138 = (p133.BulbRestSize or BulbPart.Size) * p136;
    BulbPart.Size = v138;
    local Rotation = p134.Rotation;

    if p137 then
        Rotation = Rotation * p137;
    end;

    BulbPart.CFrame = CFrame.new(p133.PotModel.Soil.BulbAttach.WorldPosition) * Rotation * CFrame.new(0, v138.Y * 0.5, 0) * Rig.BulbRot;
end;

local function restPlanter(p139) -- Line: 868
    -- upvalues: u1 (copy)
    local Rig = p139.Rig;

    if not Rig then
        return;
    end;

    for i, v in pairs(Rig.Parts) do
        i.Size = v.Size;
        i.CFrame = v.CF;
    end;

    for i, v in pairs(Rig.Attachments) do
        i.Position = v;
    end;

    local BulbPart = p139.BulbPart;

    if p139.BulbRestSize then
        BulbPart.Size = p139.BulbRestSize;
    end;

    BulbPart.CFrame = CFrame.new(BulbPart.Position) * Rig.BulbRot;
    u1.AlignPlanterBulb(p139);
end;

local function runAnimation(u140, u141, u142) -- Line: 892
    -- upvalues: restPlanter (copy), RunService (copy)
    u140.AnimID = (u140.AnimID or 0) + 1;
    local AnimID = u140.AnimID;
    u140.AnimBusy = true;
    local os_clock_ret = os.clock();
    local u143 = nil;
    local u144 = false;

    local function finish(p145) -- Line: 909
        -- upvalues: u144 (ref), u143 (ref), u140 (copy), AnimID (copy), restPlanter (ref), u142 (copy)
        if u144 then
            return;
        end;

        u144 = true;

        if u143 then
            u143:Disconnect();
        end;

        if u140.AnimID == AnimID then
            u140.AnimBusy = nil;
        end;

        if p145 then
            pcall(restPlanter, u140);
        end;

        if u142 then
            pcall(u142);
        end;
    end;

    local function frame() -- Line: 926
        -- upvalues: u144 (ref), u140 (copy), AnimID (copy), u143 (ref), u142 (copy), u141 (copy), os_clock_ret (copy), restPlanter (ref)
        if u144 then
            return;
        end;

        if u140.AnimID == AnimID then
            local v146 = os.clock() - os_clock_ret;
            local success, result = pcall(u141, v146);

            if success then
                if result then
                    if u144 then
                        return;
                    end;

                    u144 = true;

                    if u143 then
                        u143:Disconnect();
                    end;

                    if u140.AnimID == AnimID then
                        u140.AnimBusy = nil;
                    end;

                    if u142 then
                        pcall(u142);
                    end;
                end;
            else
                warn("LocalPlanters: a planter animation stopped on an error: " .. tostring(result));

                if u144 then
                    return;
                end;

                u144 = true;

                if u143 then
                    u143:Disconnect();
                end;

                if u140.AnimID == AnimID then
                    u140.AnimBusy = nil;
                end;

                pcall(restPlanter, u140);

                if u142 then
                    pcall(u142);

                    return;
                end;
            end;

            return;
        end;

        if u144 then
            return;
        end;

        u144 = true;

        if u143 then
            u143:Disconnect();
        end;

        if u140.AnimID == AnimID then
            u140.AnimBusy = nil;
        end;

        if u142 then
            pcall(u142);
        end;
    end;

    frame();

    if not u144 then
        u143 = RunService.RenderStepped:Connect(function() -- Line: 945
            -- upvalues: u140 (copy), u144 (ref), u143 (ref), AnimID (copy), u142 (copy), frame (copy)
            if u140.PotModel.Parent then
                frame();

                return;
            end;

            if u144 then
                return;
            end;

            u144 = true;

            if u143 then
                u143:Disconnect();
            end;

            if u140.AnimID == AnimID then
                u140.AnimBusy = nil;
            end;

            if u142 then
                pcall(u142);
            end;
        end);
    end;
end;

function u1.AnimatePlacement(u147) -- Line: 958
    -- upvalues: getRig (copy), playAnimSound (copy), posePlanter (copy), makeDust (copy), restPlanter (copy), runAnimation (copy)
    local Owner = u147.Owner;

    if Owner then
        Owner = Owner.Character;
    end;

    if Owner then
        Owner = Owner.PrimaryPart or Owner:FindFirstChild("HumanoidRootPart");
    end;

    if not Owner then
        return false;
    end;

    local u148 = getRig(u147);
    local Position = u148.Anchor.Position;
    local Position2 = Owner.Position;

    if (Position2 - Position).Magnitude > 80 then
        return false;
    end;

    local Vector3_new_ret = Vector3.new(Position.X - Position2.X, 0, Position.Z - Position2.Z);
    local u149 = Vector3_new_ret.Magnitude <= 0.5 and Vector3.new(1, 0, 0) or (Vector3.new(0, 1, 0)):Cross(Vector3_new_ret.Unit);

    if u147.Gui then
        u147.Gui.Enabled = false;
    end;

    playAnimSound("Toss", Position2);
    local u150 = false;
    runAnimation(u147, function(p151) -- Line: 993, Name: step
        -- upvalues: Position2 (copy), Position (copy), u149 (ref), posePlanter (ref), u147 (copy), u150 (ref), playAnimSound (ref), makeDust (ref), restPlanter (ref), u148 (copy)
        if p151 < 0.6 then
            local v152 = p151 / 0.6;
            local v153 = Position2:Lerp(Position, v152) + Vector3.new(0, 32 * v152 * (1 - v152), 0);
            local v154 = math.sin(v152 * 3.141592653589793 * 0.5) * 0.9 + 0.1;
            local CFrame_fromAxisAngle_ret = CFrame.fromAxisAngle(u149, math.sin(v152 * 3.141592653589793) * 0.5235987755982988);
            local CFrame_Angles_ret = CFrame.Angles(0, v152 * 1 * 3.141592653589793 * 2, 0);
            posePlanter(u147, CFrame.new(v153) * CFrame_fromAxisAngle_ret * CFrame_Angles_ret, Vector3.new(1, 1, 1) * v154, Vector3.new(1, 1, 1) * v154);

            return false;
        end;

        if not u150 then
            u150 = true;
            playAnimSound("Land", Position);
            pcall(makeDust, Position + Vector3.new(0, 0.5, 0));
        end;

        local v155 = (p151 - 0.6) / 0.5;

        if v155 >= 1 then
            restPlanter(u147);

            if u147.Gui then
                u147.Gui.Enabled = true;
            end;

            return true;
        end;

        local v156 = math.sin(v155 * 1.5 * 3.141592653589793 * 2) * (1 - v155) * (1 - v155);
        local v157 = 1 + 0.225 * v156;
        local Vector3_new_ret2 = Vector3.new(v157, 1 - 0.45 * v156, v157);
        posePlanter(u147, u148.Anchor, Vector3_new_ret2, Vector3_new_ret2);

        return false;
    end);

    return true;
end;

function u1.AnimateCollection(u158, p159, p160) -- Line: 1043
    -- upvalues: getRig (copy), u70 (copy), u71 (copy), u62 (copy), u63 (copy), u64 (copy), u1 (copy), posePlanter (copy), runAnimation (copy)
    if u158.Collecting then
        return false;
    end;

    local v161 = tonumber(p160) or 0;
    local math_clamp_ret = math.clamp(v161, 0, 1);
    local v162 = tonumber(p159) or 0;
    local math_max_ret = math.max(v162, 0.05);
    local u163 = getRig(u158);
    local u164 = {
        Contract = 0,
        Rattle = nil,
        SizeAlpha = math_clamp_ret
    };
    u158.Collecting = u164;

    if u158.Gui then
        u158.Gui.Enabled = false;
    end;

    local v165 = u70;
    local u166 = v165[1] + (v165[2] - v165[1]) * math_clamp_ret;
    local AnimationSounds = script:FindFirstChild("AnimationSounds");

    if AnimationSounds then
        AnimationSounds = AnimationSounds:FindFirstChild("Shake");
    end;

    local u167;

    if AnimationSounds then
        u167 = AnimationSounds:Clone();
        u167.Looped = true;
        local v168 = u71;
        u167.Volume = AnimationSounds.Volume * (v168[1] + (v168[2] - v168[1]) * math_clamp_ret);
        u167.PlaybackSpeed = AnimationSounds.PlaybackSpeed * u166;
        u167.Parent = u158.BulbPart;
        u167:Play();
        u164.Rattle = u167;
    else
        u167 = nil;
    end;

    local v169 = u62;
    local u170 = v169[1] + (v169[2] - v169[1]) * math_clamp_ret;
    local v171 = u63;
    local math_rad_ret = math.rad(v171[1] + (v171[2] - v171[1]) * math_clamp_ret);
    local v172 = u64;
    local u173 = v172[1] + (v172[2] - v172[1]) * math_clamp_ret;
    local u174 = math.random() * 100;
    runAnimation(u158, function(p175) -- Line: 1090, Name: step
        -- upvalues: math_max_ret (ref), u1 (ref), u158 (copy), u174 (copy), u170 (copy), math_rad_ret (copy), u173 (copy), u164 (copy), posePlanter (ref), u163 (copy), u167 (ref), AnimationSounds (copy), u166 (copy)
        if math_max_ret + 3 < p175 then
            u1.CancelCollection(u158);

            return true;
        end;

        local math_min_ret = math.min(p175 / math_max_ret, 1);
        local v176 = math_min_ret * 0.8 * math_min_ret + 0.2;
        local v177 = p175 * 1 + u174;
        local v178 = math.sin(v177 * 53) * math.cos(v177 * 17);
        local v179 = math.sin(v177 * 47 + 1.7) * math.cos(v177 * 13 + 0.6);
        local v180 = Vector3.new(v178, 0, v179) * (u170 * v176);
        local v181 = math_rad_ret * v176;
        local CFrame_Angles_ret = CFrame.Angles(v179 * v181, 0, -v178 * v181);
        local v182 = v181 * 0.8;
        local CFrame_Angles_ret2 = CFrame.Angles(v179 * v182, 0, -v178 * v182);
        local v183;

        if math_min_ret > 0.65 then
            local v184 = (math_min_ret - 0.65) / 0.35;
            v183 = u173 * (v184 * v184 * (3 - v184 * 2));
        else
            v183 = 0;
        end;

        u164.Contract = v183;
        local Vector3_new_ret = Vector3.new(1 - v183, 1 - v183 * 0.6, 1 - v183);
        posePlanter(u158, u163.Anchor * CFrame.new(v180) * CFrame_Angles_ret, Vector3.new(1, 1, 1), Vector3_new_ret, CFrame_Angles_ret2);

        if u167 then
            u167.PlaybackSpeed = AnimationSounds.PlaybackSpeed * u166 * (math_min_ret * 0.5 + 0.9);
        end;

        return false;
    end);

    return true;
end;

function u1.CancelCollection(p185) -- Line: 1137
    -- upvalues: restPlanter (copy)
    local Collecting = p185.Collecting;

    if not Collecting then
        return;
    end;

    p185.Collecting = nil;

    if Collecting.Rattle then
        Collecting.Rattle:Destroy();
    end;

    p185.AnimID = (p185.AnimID or 0) + 1;
    p185.AnimBusy = nil;

    if p185.Active then
        restPlanter(p185);

        if p185.Gui then
            p185.Gui.Enabled = true;
        end;

        p185.Collected = nil;
    end;
end;

function u1.ReceiveCollectFinish(u186, p187, p188) -- Line: 1164
    -- upvalues: u127 (copy), makeLeaves (copy), u128 (copy)
    local v189 = u127[u186];

    if v189 then
        u127[u186] = nil;
        pcall(makeLeaves, v189, p187, p188);

        return;
    end;

    local u190 = {
        Tokens = p187,
        Radius = p188
    };
    u128[u186] = u190;
    task.delay(5, function() -- Line: 1179
        -- upvalues: u128 (ref), u186 (copy), u190 (copy)
        if u128[u186] == u190 then
            u128[u186] = nil;
        end;
    end);
end;

function u1.AnimateBurst(u191) -- Line: 1187
    -- upvalues: u65 (copy), playAnimSound (copy), u70 (copy), u71 (copy), u128 (copy), makeLeaves (copy), u127 (copy), posePlanter (copy), runAnimation (copy), Debris (copy)
    local Collecting = u191.Collecting;

    if not Collecting then
        return false;
    end;

    u191.Collecting = nil;

    if Collecting.Rattle then
        Collecting.Rattle:Destroy();
    end;

    local Rig = u191.Rig;

    if not Rig then
        return false;
    end;

    local SizeAlpha = Collecting.SizeAlpha;
    local BulbPart = u191.BulbPart;
    local PotModel = u191.PotModel;
    local Position = BulbPart.Position;
    local u192 = u191.BulbRestSize or BulbPart.Size;
    local Color4 = BulbPart.Color;
    local Transparency = BulbPart.Transparency;
    local v193 = u65;
    local u194 = v193[1] + (v193[2] - v193[1]) * SizeAlpha;
    local u195 = 1 - Collecting.Contract;
    local v196 = u70;
    local v197 = u71;
    playAnimSound("BurstSwish", Position, v196[1] + (v196[2] - v196[1]) * SizeAlpha, v197[1] + (v197[2] - v197[1]) * SizeAlpha);
    local v198 = u70;
    local v199 = u71;
    playAnimSound("BurstPop", Position, v198[1] + (v198[2] - v198[1]) * SizeAlpha, v199[1] + (v199[2] - v199[1]) * SizeAlpha);
    pcall(function() -- Line: 1221
        -- upvalues: Position (copy), u192 (copy), u194 (copy), Color4 (copy)
        require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
            Dur = 0.5,
            Pos = Position,
            Radius = math.max(u192.X, u192.Y) * 0.6 * u194,
            Color = Color4
        });
    end);
    local u200 = {
        Pos = Position,
        Ground = Rig.Anchor.Position,
        BulbWidth = math.max(u192.X, u192.Z),
        Color = Color4,
        SizeAlpha = SizeAlpha
    };
    local ActorID = u191.ActorID;
    local v201 = u128[ActorID];

    if v201 then
        u128[ActorID] = nil;
        pcall(makeLeaves, u200, v201.Tokens, v201.Radius);
    else
        u127[ActorID] = u200;
        task.delay(0.25, function() -- Line: 1247
            -- upvalues: u127 (ref), ActorID (copy), u200 (copy), makeLeaves (ref)
            if u127[ActorID] == u200 then
                u127[ActorID] = nil;
                pcall(makeLeaves, u200, nil, nil);
            end;
        end);
    end;

    runAnimation(u191, function(p202) -- Line: 1257, Name: step
        -- upvalues: u195 (copy), u194 (copy), posePlanter (ref), u191 (copy), Rig (copy), BulbPart (copy), Position (copy), Transparency (copy)
        if p202 >= 0.2 then
            return true;
        end;

        local math_min_ret = math.min(p202 / 0.16, 1);
        local v203 = 1 - (1 - math_min_ret) * (1 - math_min_ret);
        local math_min_ret2 = math.min(p202 / 0.2, 1);
        local math_max_ret = math.max(1 - math_min_ret2 * math_min_ret2 * (math_min_ret2 * 2.70158 - 1.70158), 0.02);
        posePlanter(u191, Rig.Anchor, Vector3.new(1, 1, 1) * math_max_ret, Vector3.new(1, 1, 1) * (u195 + (u194 - u195) * v203));
        BulbPart.CFrame = CFrame.new(Position) * Rig.BulbRot;
        BulbPart.Transparency = Transparency + (1 - Transparency) * v203;

        return false;
    end, function() -- Line: 1281
        -- upvalues: BulbPart (copy), PotModel (copy)
        BulbPart:Destroy();
        PotModel:Destroy();
    end);
    Debris:AddItem(BulbPart, 2.2);
    Debris:AddItem(PotModel, 2.2);

    return true;
end;

function u1.CheckForNearbyHarvestablePlanters(p204, p205) -- Line: 1296
    -- upvalues: u3 (ref)
    local v206 = not p205 and 144 or p205 * p205;

    for _, v in ipairs(u3) do
        if v.Active and (not v.Collected and v.GrowthPercent >= 0.00005) then
            local v207 = p204 - v.Pos;

            if v207:Dot(v207) <= v206 then
                return v;
            end;
        end;
    end;

    return nil;
end;

function u1.PromptCollect(p208) -- Line: 1319
    -- upvalues: u2 (copy)
    local v209 = u2[p208];

    if not (v209 and v209.Active) then
        return false;
    end;

    if v209.Collected then
        return false;
    end;

    if require(game.ReplicatedStorage.ClientStatTools).CheckIfRoboBearChallengeRoundIsRunning() then
        return;
    end;

    if v209.GrowthPercent < 1 and not require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Harvest the Planter before it\'s done growing?") then
        return;
    end;

    v209.Collected = true;
    require(game.ReplicatedStorage.Events).ClientCall("PlanterModelCollect", p208);
end;

return u1;