-- Decompiled with Potassium's decompiler.

local u1 = {};
local HiveCombos = require(game.ReplicatedStorage.HiveCombos);
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local HiveComboTuning = require(game.ReplicatedStorage.HiveComboTuning);
local u2 = HiveComboTuning.Get("BorderStandOut");
local u3 = HiveComboTuning.Get("BorderWidth");
local u4 = HiveComboTuning.Get("BorderGlow");
local u5 = HiveComboTuning.Get("SignGaps");
local u6 = HiveComboTuning.Get("RainbowAmount");
local u7 = HiveComboTuning.Get("RainbowSpeed");
local u8 = HiveComboTuning.Get("PulseStrength");
local u9 = HiveComboTuning.Get("PulseSpeed");
local u10 = HiveComboTuning.Get("LockedSeeThrough");
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local u11 = { { 2, 0 }, { 1, 1 }, { -1, 1 }, { -2, 0 }, { -1, -1 }, { 1, -1 } };
local u12 = { { 1, 1 }, { 0, 2 }, { -1, 1 }, { -1, -1 }, { 0, -2 }, { 1, -1 } };

local function newPart() -- Line: 111
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Locked = true;
    Part.Material = Enum.Material.SmoothPlastic;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);

    return Part;
end;

local Color3_new_ret = Color3.new(1, 1, 1);
local u13 = {};
local u14 = nil;
local u15 = 0;

local function paint(p16, p17) -- Line: 139
    -- upvalues: u7 (ref), u6 (ref), Color3_new_ret (copy), u8 (ref), u9 (ref)
    local Colors = p16.Colors;
    local Shades = p16.Shades;

    for i = 1, p16.Count + 1 do
        local v18 = p16.Along[i];
        local v19 = p16.Color:Lerp(Color3.fromHSV((p16.Phase + v18 * p16.Rainbows - p17 * u7) % 1, 0.8, 1), u6):Lerp(Color3_new_ret, 0.1);
        local v20 = 1 - u8 * (math.sin(6.283185307179586 * (p16.Phase + v18 * p16.Pulses - p17 * u9)) * 0.5 + 0.5);
        Colors[i] = Color3.new(v19.R * v20, v19.G * v20, v19.B * v20);
        Shades[i] = Color3.new(v19.R * v20 * 0.4, v19.G * v20 * 0.4, v19.B * v20 * 0.4);
        local _ = i;
    end;

    for i = 1, p16.Count do
        p16.Bright[i].Color = ColorSequence.new(Colors[i], Colors[i + 1]);
        local v21;

        if p16.Outer then
            local ColorSequence_new_ret = ColorSequence.new(Shades[i], Shades[i + 1]);
            p16.Outer[i].Color = ColorSequence_new_ret;
            p16.Inner[i].Color = ColorSequence_new_ret;
            v21 = i;
        else
            v21 = i;
        end;
    end;
end;

local function colorBorders(p22) -- Line: 178
    -- upvalues: u15 (ref), u13 (copy), u14 (ref), paint (copy)
    u15 = u15 + p22;

    if u15 < 0.05 then
        return;
    end;

    u15 = 0;

    if next(u13) == nil then
        u14:Disconnect();
        u14 = nil;

        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.CFrame.Position;
    end;

    local os_clock_ret = os.clock();
    local success, result = pcall(function() -- Line: 196
        -- upvalues: u13 (ref), workspace_CurrentCamera (copy), paint (ref), os_clock_ret (copy)
        for _, v in pairs(u13) do
            for _, v2 in ipairs(v) do
                if not workspace_CurrentCamera or (v2.Middle - workspace_CurrentCamera).Magnitude <= 250 then
                    paint(v2, os_clock_ret);
                end;
            end;
        end;
    end);

    if not success then
        warn("HiveComboBorders stopped moving the borders\' colors: " .. tostring(result));
        table.clear(u13);
    end;
end;

local function startWaves() -- Line: 215
    -- upvalues: u14 (ref), RunService (copy), colorBorders (copy)
    if not u14 then
        u14 = RunService.Heartbeat:Connect(colorBorders);
    end;
end;

local function signGap(p23, p24, p25, p26) -- Line: 222
    -- upvalues: u5 (ref)
    if not u5 then
        return nil;
    end;

    local v27 = {};
    local v28 = false;

    for i = 0, 16 do
        local v29 = i / 16;
        local v30 = p23:Lerp(p24, v29);
        local v31 = 0;

        for _, v in ipairs(p26) do
            local v32 = math.abs(v30.X - v.X) - v.HalfWidth;
            local v33 = math.abs(v30.Y - v.Y) - v.HalfHeight;
            local v34 = 1 - math.max(v32, v33) / 0.15;
            local math_clamp_ret = math.clamp(v34, 0, 1);
            v31 = math.max(v31, math_clamp_ret);
        end;

        v28 = v31 > 0 and true or v28;
        v27[i + 1] = NumberSequenceKeypoint.new(v29, p25 + (1 - p25) * v31);
    end;

    if v28 then
        return NumberSequence.new(v27);
    end;

    return nil;
end;

function u1.Build(p35, p36, u37, p38, p39, p40) -- Line: 261
    -- upvalues: u2 (ref), u3 (ref), HiveCombos (copy), u11 (copy), u12 (copy), u4 (ref), signGap (copy), u10 (ref), Color3_new_ret (copy), paint (copy), u13 (copy), u14 (ref), RunService (copy), colorBorders (copy)
    local v41 = p39 or {
        ColumnStep = 3.74,
        HalfRow = 1.76,
        CellFront = 1.185
    };
    local u42 = v41.ColumnStep / 3;
    local HalfRow = v41.HalfRow;
    local v43 = v41.CellFront + 0.15 + u2;
    local math_clamp_ret = math.clamp(1 - 0.48 / HalfRow, 0.3, 0.95);
    local u44 = u3 + 0.26;
    local SlotHeight = HiveCombos.GetSlotHeight(1, 1);
    local v45 = {};
    local v46 = {};

    for i, v in ipairs(p36) do
        local SlotHeight2 = HiveCombos.GetSlotHeight(v[1], v[2]);
        local Vector2_new_ret = Vector2.new(3 * (v[1] - 1) * u42, (SlotHeight2 - SlotHeight) * HalfRow);
        local v47 = {
            Column = v[1],
            Height = SlotHeight2,
            Middle = Vector2_new_ret,
            Signs = {}
        };
        local v48 = p40 and p40[i] or (p40 and {} or ({
            Level = true
        } or {}));

        if v48.Level then
            table.insert(v47.Signs, {
                HalfWidth = 0.85,
                HalfHeight = 0.6,
                X = Vector2_new_ret.X + -1.5,
                Y = Vector2_new_ret.Y
            });
        end;

        if v48.Status then
            table.insert(v47.Signs, {
                HalfWidth = 0.8,
                HalfHeight = 0.8,
                X = Vector2_new_ret.X + 1.3,
                Y = Vector2_new_ret.Y
            });
        end;

        v45[i] = v47;
        v46[v[1] * 1000 + SlotHeight2] = i;
    end;

    local function cornerOf(p49, p50) -- Line: 311
        -- upvalues: u11 (ref), u42 (copy), HalfRow (copy), math_clamp_ret (copy)
        local v51 = u11[p50];

        return p49.Middle + Vector2.new(v51[1] * u42, v51[2] * HalfRow) * math_clamp_ret;
    end;

    local v52 = {};
    local v53 = {};

    for i, v in ipairs(v45) do
        local v54 = i;
        local v55 = v;

        for i2 = 1, 6 do
            local v56 = u12[i2];
            local v57 = v46[(v55.Column + v56[1]) * 1000 + v55.Height + v56[2]];
            local v58 = {};
            local v59 = u11[i2];
            v58.From = v55.Middle + Vector2.new(v59[1] * u42, v59[2] * HalfRow) * math_clamp_ret;
            local v60 = { v55 };

            if v57 then
                local v61 = (i2 + 3) % 6 + 1;
                local v62 = u11[v61];
                v58.To = v45[v57].Middle + Vector2.new(v62[1] * u42, v62[2] * HalfRow) * math_clamp_ret;
                v58.End = v57 * 10 + v61;
                v58.Wall = true;
                v60[2] = v45[v57];
            else
                local v63 = i2 % 6 + 1;
                local v64 = u11[v63];
                v58.To = v55.Middle + Vector2.new(v64[1] * u42, v64[2] * HalfRow) * math_clamp_ret;
                v58.End = v54 * 10 + v63;
            end;

            local Unit = (v58.To - v58.From).Unit;
            v58.Direction = Unit;
            v58.Inward = Vector2.new(-Unit.Y, Unit.X);
            local v65 = {};

            for _, v2 in ipairs(v60) do
                for _, v3 in ipairs(v2.Signs) do
                    table.insert(v65, v3);
                end;
            end;

            if #v65 > 0 then
                v58.Signs = v65;
            end;

            table.insert(v53, v58);
            v52[v54 * 10 + i2] = v58;
        end;
    end;

    for _, v in ipairs(v53) do
        local v66 = v52[v.End];
        v.Next = v66;

        if v66 then
            v66.Previous = v;
        end;
    end;

    local function corner(p67, p68, p69, p70) -- Line: 374
        if not (p67 and p68) then
            return p69 + (p67 or p68).Inward * p70;
        end;

        local v71 = 1 + p67.Inward:Dot(p68.Inward);

        if v71 < 0.05 then
            return p69 + p67.Inward * p70;
        end;

        return p69 + (p67.Inward + p68.Inward) * (p70 / v71);
    end;

    local v72 = {};

    local function reach(p73, p74) -- Line: 391
        if not (p73 and p74) then
            return 0;
        end;

        local v75 = 1 + p73.Direction:Dot(p74.Direction);

        if v75 < 0.05 then
            return 0;
        end;

        local v76 = math.abs(p73.Direction.X * p74.Direction.Y - p73.Direction.Y * p74.Direction.X) / v75;

        return math.min(v76, 1.5) / 2;
    end;

    for _, v in ipairs(v53) do
        if not v.Looped then
            local v77 = v;
            local v78 = true;
            local v79 = {};

            while v77 and not v77.Looped do
                v77.Looped = true;
                table.insert(v79, v77);

                if not v77.Wall then
                    v78 = false;
                end;

                v77 = v77.Next;
            end;

            if not v78 then
                table.insert(v72, v79);
            end;
        end;
    end;

    local Model = Instance.new("Model");
    Model.Name = "HiveComboBorder";
    local v80 = p38 and v41.CellFront + 0.15 or v43 + 0.02;
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Locked = true;
    Part.Material = Enum.Material.SmoothPlastic;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Name = "Holder";
    Part.CFrame = p35 * CFrame.new(0, 0, v80);
    Part.Parent = Model;

    local function body(p81, p82, p83) -- Line: 448
        -- upvalues: reach (copy), u44 (copy), u2 (ref), Part (copy), Model (copy)
        for _, v in ipairs(p81) do
            local Direction = v.Direction;
            local Inward = v.Inward;
            local v84 = v.From - Direction * (reach(v.Previous, v) * u44);
            local v85 = v.To + Direction * (reach(v, v.Next) * u44);
            local v86 = (v84 + v85) / 2;
            local Part2 = Instance.new("Part");
            Part2.Anchored = true;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.CastShadow = false;
            Part2.Locked = true;
            Part2.Material = Enum.Material.SmoothPlastic;
            Part2.Transparency = 1;
            Part2.Size = Vector3.new(0.2, 0.2, 0.2);
            Part2.Name = "Body";
            Part2.Color = p82;
            Part2.Transparency = p83;
            Part2.Size = Vector3.new((v85 - v84).Magnitude, u44, u2);
            Part2.CFrame = Part.CFrame * CFrame.fromMatrix(Vector3.new(v86.X, v86.Y, -0.02 - u2 / 2), Vector3.new(Direction.X, Direction.Y, 0), (Vector3.new(Inward.X, Inward.Y, 0)));
            Part2.Parent = Model;
        end;
    end;

    local function line(p87, p88, p89, p90) -- Line: 478
        -- upvalues: Part (copy), reach (copy), u4 (ref), u37 (copy), signGap (ref)
        local v91 = {};
        local v92 = {};

        for i, v in ipairs(p87) do
            local Previous = v.Previous;
            local From = v.From;
            local v93;

            if Previous and v then
                local v94 = 1 + Previous.Inward:Dot(v.Inward);

                if v94 < 0.05 then
                    v93 = From + Previous.Inward * p88;
                else
                    v93 = From + (Previous.Inward + v.Inward) * (p88 / v94);
                end;
            else
                v93 = From + (Previous or v).Inward * p88;
            end;

            local Next = v.Next;
            local To = v.To;
            local v95;

            if v and Next then
                local v96 = 1 + v.Inward:Dot(Next.Inward);

                if v96 < 0.05 then
                    v95 = To + v.Inward * p88;
                else
                    v95 = To + (v.Inward + Next.Inward) * (p88 / v96);
                end;
            else
                v95 = To + (v or Next).Inward * p88;
            end;

            v92[i] = v93;
            v92[i + 1] = v95;
            local Direction = v.Direction;
            local Inward = v.Inward;

            local function attach(p97) -- Line: 497
                -- upvalues: Direction (copy), Inward (copy), Part (ref)
                local Attachment = Instance.new("Attachment");
                Attachment.CFrame = CFrame.fromMatrix(Vector3.new(p97.X, p97.Y, 0), Vector3.new(Direction.X, Direction.Y, 0), (Vector3.new(Inward.X, Inward.Y, 0)));
                Attachment.Parent = Part;

                return Attachment;
            end;

            local v98 = v93 - Direction * (reach(v.Previous, v) * p89);
            local v99 = v95 + Direction * (reach(v, v.Next) * p89);
            local Beam = Instance.new("Beam");
            Beam.Name = "Line";
            local Attachment = Instance.new("Attachment");
            Attachment.CFrame = CFrame.fromMatrix(Vector3.new(v98.X, v98.Y, 0), Vector3.new(Direction.X, Direction.Y, 0), (Vector3.new(Inward.X, Inward.Y, 0)));
            Attachment.Parent = Part;
            Beam.Attachment0 = Attachment;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.CFrame = CFrame.fromMatrix(Vector3.new(v99.X, v99.Y, 0), Vector3.new(Direction.X, Direction.Y, 0), (Vector3.new(Inward.X, Inward.Y, 0)));
            Attachment2.Parent = Part;
            Beam.Attachment1 = Attachment2;
            Beam.Width0 = p89;
            Beam.Width1 = p89;
            Beam.FaceCamera = false;
            Beam.Segments = 1;
            Beam.LightEmission = 0;
            Beam.LightInfluence = 0;
            Beam.Brightness = u4;
            Beam.Transparency = NumberSequence.new(p90);
            Beam.Color = ColorSequence.new(u37);
            local v100 = v.Signs and signGap(v98, v99, p90, v.Signs);

            if v100 then
                Beam.Transparency = v100;
                Beam.Segments = 16;
            end;

            Beam.Parent = Part;
            v91[i] = Beam;
        end;

        return v91, v92;
    end;

    if not p38 then
        local v101 = (u3 + 0.13 - 0.015) / 2;
        local v102 = u37:Lerp(Color3_new_ret, 0.1);
        local Color3_new_ret2 = Color3.new(v102.R * 0.7, v102.G * 0.7, v102.B * 0.7);
        local v103 = {};

        for i, v in ipairs(v72) do
            body(v, Color3_new_ret2, 0);
            local v104, v105 = line(v, 0, u3, 0);
            local v106 = {
                Color = u37,
                Count = #v,
                Along = {},
                Bright = v104,
                Colors = {},
                Shades = {},
                Phase = (p36[1][1] * 0.371 + p36[1][2] * 0.613 + i * 0.29) % 1,
                Outer = line(v, -v101, 0.14500000000000002, 0),
                Inner = line(v, v101, 0.14500000000000002, 0)
            };
            local Vector2_new_ret = Vector2.new(0, 0);
            local v107 = {};
            local v108 = 0;

            for i2 = 1, v106.Count do
                v107[i2] = (v105[i2 + 1] - v105[i2]).Magnitude;
                v108 = v108 + v107[i2];
                Vector2_new_ret = Vector2_new_ret + v105[i2];
                local _ = i2;
            end;

            local v109 = 0;

            for i2 = 1, v106.Count do
                v106.Along[i2] = v109 / math.max(v108, 0.001);
                v109 = v109 + v107[i2];
                local _ = i2;
            end;

            v106.Along[v106.Count + 1] = 1;
            local v110 = Vector2_new_ret / v106.Count;
            v106.Middle = (p35 * CFrame.new(v110.X, v110.Y, v43)).Position;
            local math_floor_ret = math.floor(v108 / 18 + 0.5);
            v106.Rainbows = math.max(1, math_floor_ret);
            local math_floor_ret2 = math.floor(v108 / 9 + 0.5);
            v106.Pulses = math.max(1, math_floor_ret2);
            paint(v106, os.clock());
            table.insert(v103, v106);
        end;

        u13[Model] = v103;

        if not u14 then
            u14 = RunService.Heartbeat:Connect(colorBorders);
        end;

        Model.Destroying:Connect(function() -- Line: 642
            -- upvalues: u13 (ref), Model (copy)
            u13[Model] = nil;
        end);

        return Model;
    end;

    for _, v in ipairs(v72) do
        line(v, 0, u3, u10);
    end;

    local Vector2_new_ret = Vector2.new(0, 0);

    for _, v in ipairs(v45) do
        Vector2_new_ret = Vector2_new_ret + v.Middle;
    end;

    local v111 = Vector2_new_ret / math.max(#v45, 1);
    local Part2 = Instance.new("Part");
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.CastShadow = false;
    Part2.Locked = true;
    Part2.Material = Enum.Material.SmoothPlastic;
    Part2.Transparency = 1;
    Part2.Size = Vector3.new(0.2, 0.2, 0.2);
    Part2.Name = "Lock";
    Part2.Size = Vector3.new(1.8, 1.8, 0.05);
    Part2.CFrame = p35 * CFrame.new(v111.X, v111.Y, v80);
    Part2.Parent = Model;
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Face = Enum.NormalId.Back;
    SurfaceGui.LightInfluence = 0;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud;
    SurfaceGui.PixelsPerStud = 60;
    SurfaceGui.Parent = Part2;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.Text = "🔒";
    TextLabel.TextScaled = true;
    TextLabel.Parent = SurfaceGui;

    return Model;
end;

local u112 = nil;
local u113 = {};
local u114 = {};
local u115 = {};
local u116 = HiveComboTuning.Get("BoxSize") / 0.6;
local u117 = HiveComboTuning.Get("BoxGrowTime");
local Color3_fromRGB_ret2 = Color3.fromRGB(52, 62, 72);
local HiveComboInfoBox = require(game.ReplicatedStorage.HiveComboInfoBox);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local u118 = nil;
local u119 = nil;
local u120 = nil;
local u121 = nil;
local u122 = nil;
local u123 = 0;
local u124 = nil;
local u125 = nil;
local u126 = nil;
local u127 = nil;

local function readTuning() -- Line: 735
    -- upvalues: u2 (ref), HiveComboTuning (copy), u3 (ref), u4 (ref), u5 (ref), u6 (ref), u7 (ref), u8 (ref), u9 (ref), u10 (ref), u116 (ref), u117 (ref)
    u2 = HiveComboTuning.Get("BorderStandOut");
    u3 = HiveComboTuning.Get("BorderWidth");
    u4 = HiveComboTuning.Get("BorderGlow");
    u5 = HiveComboTuning.Get("SignGaps");
    u6 = HiveComboTuning.Get("RainbowAmount");
    u7 = HiveComboTuning.Get("RainbowSpeed");
    u8 = HiveComboTuning.Get("PulseStrength");
    u9 = HiveComboTuning.Get("PulseSpeed");
    u10 = HiveComboTuning.Get("LockedSeeThrough");
    u116 = HiveComboTuning.Get("BoxSize") / 0.6;
    u117 = HiveComboTuning.Get("BoxGrowTime");
end;

local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;

local function px(p128) -- Line: 758
    -- upvalues: ScreenInfo (copy)
    local v129 = p128 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret = math.floor(v129);

    return math.max(1, math_floor_ret);
end;

local function getGui() -- Line: 763
    -- upvalues: u118 (ref), Players (copy)
    if u118 and u118.Parent then
        return u118;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    if not LocalPlayer then
        return nil;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "HiveComboBox";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;
    pcall(function() -- Line: 775
        -- upvalues: ScreenGui (copy)
        ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
    end);
    ScreenGui.DisplayOrder = 5;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Parent = LocalPlayer;
    u118 = ScreenGui;

    return ScreenGui;
end;

local function destroyBox() -- Line: 789
    -- upvalues: u119 (ref)
    if not u119 then
        return;
    end;

    u119.Panel:Destroy();
    u119.Line:Destroy();

    if u119.Dot then
        u119.Dot:Destroy();
    end;

    u119 = nil;
end;

local function project(p130) -- Line: 804
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v131 = {};

    for _, v in ipairs(p130) do
        local v132 = workspace_CurrentCamera:WorldToViewportPoint(v);

        if v132.Z > 0 then
            table.insert(v131, Vector2.new(v132.X, v132.Y));
        end;
    end;

    return v131;
end;

local function isCovered(u133) -- Line: 823
    -- upvalues: getGui (copy), GuiService (copy), ScreenInfo (copy)
    local v134 = getGui();
    local u135;

    if v134 then
        u135 = v134.Parent;
    else
        u135 = v134;
    end;

    if not u135 then
        return false;
    end;

    local GuiInset = GuiService:GetGuiInset();
    local success, result = pcall(function() -- Line: 834
        -- upvalues: u135 (copy), u133 (copy), GuiInset (copy)
        return u135:GetGuiObjectsAtPosition(u133.X - GuiInset.X, u133.Y - GuiInset.Y);
    end);

    if not success then
        return false;
    end;

    for _, v in ipairs(result) do
        if v.Visible and not v:IsDescendantOf(v134) then
            local AbsoluteSize = v.AbsoluteSize;
            local X = AbsoluteSize.X;
            local v136 = 150 * ScreenInfo.GetTileScale() + 0.5;
            local math_floor_ret = math.floor(v136);

            if math.max(1, math_floor_ret) <= X then
                local Y = AbsoluteSize.Y;
                local v137 = 150 * ScreenInfo.GetTileScale() + 0.5;
                local math_floor_ret2 = math.floor(v137);

                if math.max(1, math_floor_ret2) <= Y then
                    local v138 = v.BackgroundTransparency < 0.5;

                    if not v138 and (v:IsA("ImageLabel") or v:IsA("ImageButton")) then
                        if v.Image == "" then
                            v138 = false;
                        else
                            v138 = v.ImageTransparency < 0.5;
                        end;
                    end;

                    if v138 then
                        return true;
                    end;
                end;
            end;
        end;
    end;

    return false;
end;

local function getBeeBox() -- Line: 857
    -- upvalues: u127 (ref), Players (copy)
    if u127 and u127.Parent then
        return u127;
    end;

    u127 = nil;
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    if not LocalPlayer then
        return nil;
    end;

    for _, child in ipairs(LocalPlayer:GetChildren()) do
        if child:IsA("ScreenGui") then
            local BeeStats = child:FindFirstChild("BeeStats");

            if BeeStats and BeeStats:IsA("GuiObject") then
                u127 = BeeStats;
                break;
            end;
        end;
    end;

    return u127;
end;

local function getKeepOut() -- Line: 885
    -- upvalues: getBeeBox (copy), GuiService (copy), ScreenInfo (copy)
    local u139 = {};
    local v140 = getBeeBox();

    if not (v140 and (v140.Visible and v140.AbsoluteSize.X >= 2)) then
        return u139;
    end;

    local v141 = v140:FindFirstAncestorOfClass("ScreenGui");

    if not (v141 and v141.Enabled) then
        return u139;
    end;

    local Vector2_zero = Vector2.zero;

    if not v141.IgnoreGuiInset then
        Vector2_zero = GuiService:GetGuiInset();
    end;

    local v142 = 6 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret = math.floor(v142);
    local math_max_ret = math.max(1, math_floor_ret);

    local function add(p143) -- Line: 907
        -- upvalues: Vector2_zero (ref), u139 (copy), math_max_ret (copy)
        local v144 = p143.AbsolutePosition + Vector2_zero;
        local AbsoluteSize = p143.AbsoluteSize;
        table.insert(u139, {
            MinX = v144.X - math_max_ret,
            MinY = v144.Y - math_max_ret,
            MaxX = v144.X + AbsoluteSize.X + math_max_ret,
            MaxY = v144.Y + AbsoluteSize.Y + math_max_ret
        });
    end;

    add(v140);

    for _, child in ipairs(v140:GetChildren()) do
        if child:IsA("GuiObject") and child.Visible then
            add(child);
        end;
    end;

    return u139;
end;

local function rectIsClear(p145, p146, p147, p148) -- Line: 926
    local v149 = p145.X - p146 / 2;
    local v150 = p145.X + p146 / 2;
    local v151 = p145.Y - p147 / 2;
    local v152 = p145.Y + p147 / 2;

    for _, v in ipairs(p148) do
        if v149 < v.MaxX and (v.MinX < v150 and (v151 < v.MaxY and v.MinY < v152)) then
            return false;
        end;
    end;

    return true;
end;

local function cut(p153, p154, p155, p156) -- Line: 944
    if p153 == 0 then
        if p154 < 0 then
            return nil;
        end;

        return p155, p156;
    end;

    local v157 = p154 / p153;

    if p153 < 0 then
        if p156 < v157 then
            return nil;
        end;

        if p155 < v157 then
            return v157, p156;
        end;
    else
        if v157 < p155 then
            return nil;
        end;

        if v157 < p156 then
            p156 = v157;
        end;
    end;

    return p155, p156;
end;

local function lineIsClear(p158, p159, p160) -- Line: 970
    local v161 = p159.X - p158.X;
    local v162 = p159.Y - p158.Y;

    for _, v in ipairs(p160) do
        local v163 = -v161;
        local v164 = p158.X - v.MinX;
        local v165 = 0;
        local v166 = 1;
        local v167;

        if v163 == 0 then
            if v164 < 0 then
                v167 = nil;
                v166 = nil;
            else
                v167 = v165;
            end;
        else
            v167 = v164 / v163;

            if v163 < 0 then
                if v166 < v167 then
                    v167 = nil;
                    v166 = nil;
                elseif v165 >= v167 then
                    v167 = v165;
                end;
            elseif v167 < v165 then
                v167 = nil;
                v166 = nil;
            elseif v167 < v166 then
                v166 = v167;
                v167 = v165;
            else
                v167 = v165;
            end;
        end;

        local v168;

        if v167 then
            local v169 = v.MaxX - p158.X;

            if v161 == 0 then
                if v169 < 0 then
                    v168 = nil;
                    v166 = nil;
                else
                    v168 = v167;
                end;
            else
                v168 = v169 / v161;

                if v161 < 0 then
                    if v166 < v168 then
                        v168 = nil;
                        v166 = nil;
                    elseif v167 >= v168 then
                        v168 = v167;
                    end;
                elseif v168 < v167 then
                    v168 = nil;
                    v166 = nil;
                elseif v168 < v166 then
                    v166 = v168;
                    v168 = v167;
                else
                    v168 = v167;
                end;
            end;
        else
            v168 = v167;
        end;

        local v170;

        if v168 then
            local v171 = -v162;
            local v172 = p158.Y - v.MinY;

            if v171 == 0 then
                if v172 < 0 then
                    v170 = nil;
                    v166 = nil;
                else
                    v170 = v168;
                end;
            else
                v170 = v172 / v171;

                if v171 < 0 then
                    if v166 < v170 then
                        v170 = nil;
                        v166 = nil;
                    elseif v168 >= v170 then
                        v170 = v168;
                    end;
                elseif v170 < v168 then
                    v170 = nil;
                    v166 = nil;
                elseif v170 < v166 then
                    v166 = v170;
                    v170 = v168;
                else
                    v170 = v168;
                end;
            end;
        else
            v170 = v168;
        end;

        local v173;

        if v170 then
            local v174 = v.MaxY - p158.Y;

            if v162 == 0 then
                if v174 < 0 then
                    v173 = nil;
                    v166 = nil;
                else
                    v173 = v170;
                end;
            else
                v173 = v174 / v162;

                if v162 < 0 then
                    if v166 < v173 then
                        v173 = nil;
                        v166 = nil;
                    elseif v170 >= v173 then
                        v173 = v170;
                    end;
                elseif v173 < v170 then
                    v173 = nil;
                    v166 = nil;
                elseif v173 < v166 then
                    v166 = v173;
                    v173 = v170;
                else
                    v173 = v170;
                end;
            end;
        else
            v173 = v170;
        end;

        if v173 then
            return false;
        end;
    end;

    return true;
end;

local function findPlace(p175) -- Line: 992
    -- upvalues: u119 (ref), u122 (ref), project (copy), ScreenInfo (copy), u126 (ref), getKeepOut (copy), rectIsClear (copy), lineIsClear (copy), isCovered (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (workspace_CurrentCamera and (u119 and u122)) then
        return nil;
    end;

    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local v176 = project(u122.Slots);
    local v177 = project(u122.Edges);
    local u178 = project(u122.Corners);

    if #v176 == 0 or (#v177 == 0 or #u178 == 0) then
        return nil;
    end;

    local u179 = (1 / 0);
    local u180 = (-1 / 0);

    for _, v in ipairs(v177) do
        u179 = math.min(u179, v.X);
        u180 = math.max(u180, v.X);
    end;

    local Vector2_zero = Vector2.zero;

    for _, v in ipairs(v176) do
        Vector2_zero = Vector2_zero + v;
    end;

    local v181 = Vector2_zero / #v176;
    local Width = u119.Width;
    local Height = u119.Height;
    local v182 = 18 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret = math.floor(v182);
    local math_max_ret = math.max(1, math_floor_ret);
    local v183 = 8 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret2 = math.floor(v183);
    local math_max_ret2 = math.max(1, math_floor_ret2);
    local u184 = u126;
    local v185 = 6 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret3 = math.floor(v185);
    local math_max_ret3 = math.max(1, math_floor_ret3);
    local v186 = ViewportSize.Y * 0.1 + (u184 and (u184.Height + math_max_ret3 or 0) or 0) + Height / 2;
    local math_max_ret4 = math.max(v186, ViewportSize.Y - math_max_ret2 - Height / 2);
    local math_clamp_ret = math.clamp(v181.Y, v186, math_max_ret4);

    local function xFor(p187, p188) -- Line: 1042
        -- upvalues: u179 (ref), math_max_ret (copy), u180 (ref)
        if p187 < 0 then
            return u179 - math_max_ret - p188 / 2;
        end;

        return u180 + math_max_ret + p188 / 2;
    end;

    local function onScreenX(p189, p190) -- Line: 1049
        -- upvalues: math_max_ret2 (copy), ViewportSize (copy)
        local math_max_ret5 = math.max(math_max_ret2 + p190 / 2, ViewportSize.X - math_max_ret2 - p190 / 2);

        return math.clamp(p189, math_max_ret2 + p190 / 2, math_max_ret5);
    end;

    local function fits(p191) -- Line: 1053
        -- upvalues: Width (copy), u179 (ref), math_max_ret (copy), u180 (ref), math_max_ret2 (copy), ViewportSize (copy)
        local v192 = Width;
        local v193;

        if p191 < 0 then
            v193 = u179 - math_max_ret - v192 / 2;
        else
            v193 = u180 + math_max_ret + v192 / 2;
        end;

        local v194;

        if math_max_ret2 <= v193 - Width / 2 then
            v194 = v193 + Width / 2 <= ViewportSize.X - math_max_ret2;
        else
            v194 = false;
        end;

        return v194;
    end;

    local u195 = getKeepOut();
    local v196 = 8 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret4 = math.floor(v196);
    local math_max_ret5 = math.max(1, math_floor_ret4);
    local math_min_ret = math.min(math_max_ret5, Height / 2);

    local function placeOn(p197) -- Line: 1061
        -- upvalues: Width (copy), u179 (ref), math_max_ret (copy), u180 (ref), math_max_ret2 (copy), ViewportSize (copy), math_clamp_ret (copy), rectIsClear (ref), Height (copy), u195 (copy), u184 (copy), math_max_ret3 (copy), u178 (copy), math_min_ret (copy), lineIsClear (ref)
        local Vector2_new = Vector2.new;
        local v198 = Width;
        local v199;

        if p197 < 0 then
            v199 = u179 - math_max_ret - v198 / 2;
        else
            v199 = u180 + math_max_ret + v198 / 2;
        end;

        local v200 = Width;
        local math_max_ret6 = math.max(math_max_ret2 + v200 / 2, ViewportSize.X - math_max_ret2 - v200 / 2);
        local v201 = Vector2_new(math.clamp(v199, math_max_ret2 + v200 / 2, math_max_ret6), math_clamp_ret);

        if not rectIsClear(v201, Width, Height, u195) then
            return nil;
        end;

        local v202;

        if u184 then
            local Vector2_new2 = Vector2.new;
            local Width2 = u184.Width;
            local v203;

            if p197 < 0 then
                v203 = u179 - math_max_ret - Width2 / 2;
            else
                v203 = u180 + math_max_ret + Width2 / 2;
            end;

            local Width3 = u184.Width;
            local math_max_ret7 = math.max(math_max_ret2 + Width3 / 2, ViewportSize.X - math_max_ret2 - Width3 / 2);
            v202 = Vector2_new2(math.clamp(v203, math_max_ret2 + Width3 / 2, math_max_ret7), math_clamp_ret - Height / 2 - math_max_ret3 - u184.Height / 2);

            if not rectIsClear(v202, u184.Width, u184.Height, u195) then
                return nil;
            end;
        else
            v202 = nil;
        end;

        local v204 = v201.X - p197 * Width / 2;
        local v205 = (1 / 0);
        local v206 = nil;
        local v207 = nil;

        for _, v in ipairs(u178) do
            local Vector2_new_ret = Vector2.new(v204, (math.clamp(v.Y, math_clamp_ret - Height / 2 + math_min_ret, math_clamp_ret + Height / 2 - math_min_ret)));
            local Magnitude = (v - Vector2_new_ret).Magnitude;

            if Magnitude < v205 and lineIsClear(Vector2_new_ret, v, u195) then
                v207 = Vector2_new_ret;
                v206 = v;
                v205 = Magnitude;
            end;
        end;

        if v206 then
            return v201, v206, v207, v202;
        end;

        return nil;
    end;

    local Side = u122.Side;

    if p175 or not Side then
        Side = v181.X <= (u179 + u180) / 2 and -1 or 1;
        local v208;

        if -Side < 0 then
            v208 = u179 - math_max_ret - Width / 2;
        else
            v208 = u180 + math_max_ret + Width / 2;
        end;

        local v209;

        if math_max_ret2 <= v208 - Width / 2 then
            v209 = v208 + Width / 2 <= ViewportSize.X - math_max_ret2;
        else
            v209 = false;
        end;

        if v209 then
            local v210;

            if Side < 0 then
                v210 = u179 - math_max_ret - Width / 2;
            else
                v210 = u180 + math_max_ret + Width / 2;
            end;

            if isCovered(Vector2.new(v210, math_clamp_ret)) then
                local v211;

                if -Side < 0 then
                    v211 = u179 - math_max_ret - Width / 2;
                else
                    v211 = u180 + math_max_ret + Width / 2;
                end;

                if not isCovered(Vector2.new(v211, math_clamp_ret)) then
                    Side = -Side;
                end;
            end;
        end;
    end;

    local v212;

    if Side < 0 then
        v212 = u179 - math_max_ret - Width / 2;
    else
        v212 = u180 + math_max_ret + Width / 2;
    end;

    local v213;

    if math_max_ret2 <= v212 - Width / 2 then
        v213 = v212 + Width / 2 <= ViewportSize.X - math_max_ret2;
    else
        v213 = false;
    end;

    if not v213 then
        local v214;

        if -Side < 0 then
            v214 = u179 - math_max_ret - Width / 2;
        else
            v214 = u180 + math_max_ret + Width / 2;
        end;

        local v215;

        if math_max_ret2 <= v214 - Width / 2 then
            v215 = v214 + Width / 2 <= ViewportSize.X - math_max_ret2;
        else
            v215 = false;
        end;

        if v215 then
            Side = -Side;
        else
            Side = u179 - math_max_ret2 >= ViewportSize.X - math_max_ret2 - u180 and -1 or 1;
        end;
    end;

    local v216, v217, v218, v219 = placeOn(Side);

    if not v216 then
        local v220;

        if -Side < 0 then
            v220 = u179 - math_max_ret - Width / 2;
        else
            v220 = u180 + math_max_ret + Width / 2;
        end;

        local v221;

        if math_max_ret2 <= v220 - Width / 2 then
            v221 = v220 + Width / 2 <= ViewportSize.X - math_max_ret2;
        else
            v221 = false;
        end;

        if v221 then
            v216, v217, v218, v219 = placeOn(-Side);

            if v216 then
                Side = -Side;
            end;
        end;
    end;

    u122.Side = Side;

    if v216 then
        return v216, v217, Side, v218, v219;
    end;

    return nil;
end;

local function placeLine(p222, p223) -- Line: 1136
    -- upvalues: u119 (ref), ScreenInfo (copy)
    local v224 = p223 - p222;
    local Magnitude = v224.Magnitude;
    local Line = u119.Line;
    local UDim2_fromOffset = UDim2.fromOffset;
    local v225 = 3 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret = math.floor(v225);
    Line.Size = UDim2_fromOffset(Magnitude, (math.max(1, math_floor_ret)));
    u119.Line.Position = UDim2.fromOffset((p222.X + p223.X) / 2, (p222.Y + p223.Y) / 2);
    local Line2 = u119.Line;
    local math_atan2_ret = math.atan2(v224.Y, v224.X);
    Line2.Rotation = math.deg(math_atan2_ret);
    u119.Line.Visible = Magnitude > 1;

    if u119.Dot then
        u119.Dot.Position = UDim2.fromOffset(p223.X, p223.Y);
        u119.Dot.Visible = true;
    end;
end;

local function stepPlace() -- Line: 1156
    -- upvalues: u119 (ref), u122 (ref), findPlace (copy), u124 (ref), u117 (ref), placeLine (copy)
    if not (u119 and u122) then
        return;
    end;

    local v226, v227, _, v228 = findPlace(false);

    if not v226 then
        u119.Panel.Visible = false;
        u119.Line.Visible = false;

        if u119.Dot then
            u119.Dot.Visible = false;
        end;

        return;
    end;

    local v229;

    if u124 and u117 > 0 then
        local v230 = (os.clock() - u124.Start) / u117;
        v229 = math.clamp(v230, 0, 1);
    else
        v229 = 1;
    end;

    local v231 = 1 - (1 - v229) * (1 - v229);
    u119.Panel.Visible = true;

    if v229 < 1 then
        u119.Panel.Scale.Scale = v231 * 0.9 + 0.1;
        local v232 = u124.From:Lerp(v226, v231);
        u119.Panel.Position = UDim2.fromOffset(v232.X, v232.Y);
        u119.Line.Visible = false;

        if u119.Dot then
            u119.Dot.Visible = false;
        end;
    else
        u124 = nil;
        u119.Panel.Scale.Scale = 1;
        u119.Panel.Position = UDim2.fromOffset(v226.X, v226.Y);
        placeLine(v228, v227);
    end;
end;

function u1.HideBox() -- Line: 1199
    -- upvalues: u120 (ref), u121 (ref), u122 (ref), u124 (ref), u125 (ref), u119 (ref)
    u120 = nil;
    u121 = nil;
    u122 = nil;
    u124 = nil;

    if u125 then
        u125:Disconnect();
        u125 = nil;
    end;

    if not u119 then
        return;
    end;

    u119.Panel:Destroy();
    u119.Line:Destroy();

    if u119.Dot then
        u119.Dot:Destroy();
    end;

    u119 = nil;
end;

function u1.GetBoxPlace() -- Line: 1216
    -- upvalues: u119 (ref), u122 (ref), findPlace (copy)
    if not (u119 and u122) then
        return nil;
    end;

    local v233, _, v234, _, v235 = findPlace(false);

    return v233 and {
        Center = v233,
        Width = u119.Width,
        Height = u119.Height,
        Side = v234,
        Beside = v235
    } or nil;
end;

function u1.SetBoxCompanion(p236) -- Line: 1235
    -- upvalues: u126 (ref)
    if p236 and (type(p236.Width) == "number" and type(p236.Height) == "number") then
        u126 = {
            Width = p236.Width,
            Height = p236.Height
        };

        return;
    end;

    u126 = nil;
end;

function u1.BoxIsClear(p237, p238, p239) -- Line: 1251
    -- upvalues: rectIsClear (copy), getKeepOut (copy)
    return rectIsClear(p237, p238, p239, (getKeepOut()));
end;

function u1.LineIsClear(p240, p241) -- Line: 1261
    -- upvalues: lineIsClear (copy), getKeepOut (copy)
    return lineIsClear(p240, p241, (getKeepOut()));
end;

function u1.ShowBox(p242, p243, p244, p245) -- Line: 1271
    -- upvalues: u123 (ref), u115 (copy), HiveCombos (copy), u112 (ref), u1 (copy), u120 (ref), u121 (ref), u119 (ref), getGui (copy), HiveComboInfoBox (copy), u116 (ref), Color3_fromRGB_ret2 (copy), ScreenInfo (copy), u2 (ref), u11 (copy), u122 (ref), findPlace (copy), u124 (ref), u117 (ref), u125 (ref), RunService (copy), stepPlace (copy)
    if p245 then
        u123 = os.clock() + p245;
    end;

    local v246 = u115[p242];
    local v247 = p243 and p243.Name and HiveCombos.Get(p243.Name);

    if not (u112 and (v246 and v247)) then
        u1.HideBox();

        return;
    end;

    if u120 == p243 and (u121 == p242 and u119) then
        return;
    end;

    local v248 = getGui();

    if not v248 then
        u1.HideBox();

        return;
    end;

    u1.HideBox();
    local v249 = HiveComboInfoBox.Make(v247, {
        Locked = p243.Locked,
        Scale = u116
    });
    v249.Obj.ZIndex = 3;
    v249.Obj.Visible = false;
    v249.Obj.Parent = v248;
    local Color = HiveComboInfoBox.GetColor(v247);

    local function addEdge(p250) -- Line: 1314
        -- upvalues: Color3_fromRGB_ret2 (ref), ScreenInfo (ref)
        local UIStroke = Instance.new("UIStroke");
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Color = Color3_fromRGB_ret2;
        local v251 = 1 * ScreenInfo.GetTileScale() + 0.5;
        local math_floor_ret = math.floor(v251);
        UIStroke.Thickness = math.max(1, math_floor_ret);
        UIStroke.Parent = p250;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Line";
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.BackgroundColor3 = Color;
    Frame.BorderSizePixel = 0;
    Frame.Visible = false;
    Frame.ZIndex = 1;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Color = Color3_fromRGB_ret2;
    local v252 = 1 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret = math.floor(v252);
    UIStroke.Thickness = math.max(1, math_floor_ret);
    UIStroke.Parent = Frame;
    Frame.Parent = v248;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Dot";
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.BackgroundColor3 = Color;
    Frame2.BorderSizePixel = 0;
    local UDim2_fromOffset = UDim2.fromOffset;
    local v253 = 9 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret2 = math.floor(v253);
    local math_max_ret = math.max(1, math_floor_ret2);
    local v254 = 9 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret3 = math.floor(v254);
    Frame2.Size = UDim2_fromOffset(math_max_ret, (math.max(1, math_floor_ret3)));
    Frame2.Visible = false;
    Frame2.ZIndex = 2;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.5, 0);
    UICorner.Parent = Frame2;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke2.Color = Color3_fromRGB_ret2;
    local v255 = 1 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret4 = math.floor(v255);
    UIStroke2.Thickness = math.max(1, math_floor_ret4);
    UIStroke2.Parent = Frame2;
    Frame2.Parent = v248;
    u119 = {
        Panel = v249.Obj,
        Width = v249.Width,
        Height = v249.Height,
        Line = Frame,
        Dot = Frame2
    };
    local Metrics = v246.Metrics;
    local SlotHeight = HiveCombos.GetSlotHeight(1, 1);
    local v256 = Metrics.CellFront + 0.15 + u2;
    local v257 = {};

    for _, v in ipairs(p243.Slots) do
        local v258 = (HiveCombos.GetSlotHeight(v[1], v[2]) - SlotHeight) * Metrics.HalfRow;
        local Position = (v246.Origin * CFrame.new((v[1] - 1) * Metrics.ColumnStep, v258, v256)).Position;
        table.insert(v257, Position);
    end;

    local v259 = {};
    local v260 = v246.Origin.RightVector * (Metrics.ColumnStep * 0.6666666666666666);
    local Cells = p242:FindFirstChild("Cells");

    if Cells then
        for _, child in ipairs(Cells:GetChildren()) do
            if child:IsA("PVInstance") then
                local Position = child:GetPivot().Position;
                table.insert(v259, Position - v260);
                table.insert(v259, Position + v260);
            end;
        end;
    end;

    if #v259 <= 0 then
        for _, v in ipairs(v257) do
            table.insert(v259, v - v260);
            table.insert(v259, v + v260);
        end;
    end;

    local v261 = Metrics.ColumnStep / 3;
    local HalfRow = Metrics.HalfRow;
    local math_clamp_ret = math.clamp(1 - 0.48 / HalfRow, 0.3, 0.95);
    local v262 = {};

    for _, v in ipairs(p243.Slots) do
        local v263 = (v[1] - 1) * Metrics.ColumnStep;
        local v264 = (HiveCombos.GetSlotHeight(v[1], v[2]) - SlotHeight) * Metrics.HalfRow;

        for _, v2 in ipairs(u11) do
            local Position = (v246.Origin * CFrame.new(v263 + v2[1] * v261 * math_clamp_ret, v264 + v2[2] * HalfRow * math_clamp_ret, v256)).Position;
            table.insert(v262, Position);
        end;
    end;

    u122 = {
        Side = nil,
        Slots = v257,
        Edges = v259,
        Corners = v262
    };
    u120 = p243;
    u121 = p242;
    findPlace(true);
    u124 = nil;

    if p244 and u117 > 0 then
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            workspace_CurrentCamera = workspace_CurrentCamera:WorldToViewportPoint(p244);
        end;

        if workspace_CurrentCamera and workspace_CurrentCamera.Z > 0 then
            u124 = {
                Start = os.clock(),
                From = Vector2.new(workspace_CurrentCamera.X, workspace_CurrentCamera.Y)
            };
        end;
    end;

    u125 = RunService.RenderStepped:Connect(function() -- Line: 1414
        -- upvalues: stepPlace (ref), u1 (ref)
        local success, result = pcall(stepPlace);

        if not success then
            warn("HiveComboBorders could not place the box: " .. tostring(result));
            u1.HideBox();
        end;
    end);
    stepPlace();
end;

function u1.GetComboAt(p265, p266) -- Line: 1427
    -- upvalues: Players (copy), RaycastParams_new_ret (copy), u115 (copy), HiveCombos (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return nil;
    end;

    local v267 = {};
    local Bees = workspace:FindFirstChild("Bees");

    if Bees then
        table.insert(v267, Bees);
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer and LocalPlayer.Character then
        table.insert(v267, LocalPlayer.Character);
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v267;
    local v268 = workspace_CurrentCamera:ViewportPointToRay(p265, p266);
    local v269 = workspace:Raycast(v268.Origin, v268.Direction * 150, RaycastParams_new_ret);

    if not v269 then
        return nil;
    end;

    local Parent = v269.Instance.Parent;
    local v270;

    if Parent then
        v270 = Parent.Parent;
    else
        v270 = Parent;
    end;

    local v271;

    if v270 then
        v271 = v270.Parent;
    else
        v271 = v270;
    end;

    local v272;

    if v271 then
        v272 = u115[v271];
    else
        v272 = v271;
    end;

    if not v272 or v270.Name ~= "Cells" then
        return nil;
    end;

    local CellX = Parent:FindFirstChild("CellX");
    local CellY = Parent:FindFirstChild("CellY");

    if not (CellX and (CellY and (CellX:IsA("IntValue") and CellY:IsA("IntValue")))) then
        return nil;
    end;

    local v273 = HiveCombos.FindAt(v272.Active, CellX.Value, CellY.Value) or HiveCombos.FindAt(v272.Locked, CellX.Value, CellY.Value);

    if v273 then
        return v271, v273, v269.Position;
    end;

    return nil;
end;

local u274 = false;
local u275 = nil;

local function lookUnderMouse() -- Line: 1482
    -- upvalues: u123 (ref), UserInputService (copy), u115 (copy), u274 (ref), rectIsClear (copy), getKeepOut (copy), u1 (copy), u275 (ref)
    if os.clock() < u123 then
        return;
    end;

    local v276 = nil;
    local v277 = nil;
    local v278 = nil;

    if UserInputService.MouseEnabled and (next(u115) ~= nil and not (u274 or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1))) then
        local MouseLocation = UserInputService:GetMouseLocation();

        if rectIsClear(MouseLocation, 0, 0, (getKeepOut())) then
            v276, v277, v278 = u1.GetComboAt(MouseLocation.X, MouseLocation.Y);
        end;
    end;

    if v277 then
        if u275 == v277 then
            u1.ShowBox(v276, v277, v278);
        end;

        u275 = v277;

        return;
    end;

    u275 = nil;
    u1.HideBox();
end;

local function startBox() -- Line: 1518
    -- upvalues: RunService (copy), lookUnderMouse (copy), UserInputService (copy), u274 (ref), GuiService (copy), u1 (copy), u123 (ref)
    local u279 = 0;
    RunService.Heartbeat:Connect(function(p280) -- Line: 1522
        -- upvalues: u279 (ref), lookUnderMouse (ref)
        u279 = u279 + p280;

        if u279 < 0.1 then
            return;
        end;

        u279 = 0;
        local success, result = pcall(lookUnderMouse);

        if not success then
            warn("HiveComboBorders could not look under the mouse: " .. tostring(result));
        end;
    end);
    UserInputService.InputChanged:Connect(function(p281, p282) -- Line: 1535
        -- upvalues: u274 (ref)
        if p281.UserInputType == Enum.UserInputType.MouseMovement then
            u274 = p282;
        end;
    end);
    UserInputService.TouchTapInWorld:Connect(function(u283, p284) -- Line: 1542
        -- upvalues: GuiService (ref), u1 (ref), u123 (ref), UserInputService (ref)
        if p284 then
            return;
        end;

        local success, result = pcall(function() -- Line: 1546
            -- upvalues: GuiService (ref), u1 (ref), u283 (copy), u123 (ref), UserInputService (ref)
            local GuiInset = GuiService:GetGuiInset();
            local ComboAt, v285, v286 = u1.GetComboAt(u283.X + GuiInset.X, u283.Y + GuiInset.Y);

            if not v285 then
                u123 = 0;
                u1.HideBox();

                return;
            end;

            u1.ShowBox(ComboAt, v285, v286);
            local u287 = os.clock() + 3;
            u123 = u287;
            task.delay(3, function() -- Line: 1563
                -- upvalues: u123 (ref), u287 (copy), UserInputService (ref), u1 (ref)
                if u123 == u287 and not UserInputService.MouseEnabled then
                    u1.HideBox();
                end;
            end);
        end);

        if not success then
            warn("HiveComboBorders could not show a tapped combo: " .. tostring(result));
        end;
    end);
end;

local function measure(p288) -- Line: 1584
    local Cells = p288:FindFirstChild("Cells");
    local v289;

    if Cells then
        v289 = Cells:FindFirstChild("C1,1");
    else
        v289 = Cells;
    end;

    if not (v289 and v289:IsA("PVInstance")) then
        return nil;
    end;

    local Pivot = v289:GetPivot();
    local v290 = {
        ColumnStep = 3.74,
        HalfRow = 1.76,
        CellFront = 1.185
    };
    local v291 = Cells:FindFirstChild("C2,1");

    if v291 and v291:IsA("PVInstance") then
        local X = Pivot:PointToObjectSpace(v291:GetPivot().Position).X;

        if X > 0.5 then
            v290.ColumnStep = X;
        end;
    end;

    local v292 = Cells:FindFirstChild("C1,2");

    if v292 and v292:IsA("PVInstance") then
        local Y = Pivot:PointToObjectSpace(v292:GetPivot().Position).Y;

        if Y > 0.5 then
            v290.HalfRow = Y / 2;
        end;
    end;

    if v289:IsA("Model") and v289.PrimaryPart then
        v290.CellFront = v289.PrimaryPart.Size.Z / 2;
    end;

    return Pivot, v290;
end;

local u293 = nil;
local u294 = {};

local function lowerSigns(p295) -- Line: 1625
    if p295.Lowered then
        return;
    end;

    p295.Lowered = true;

    for _, v in ipairs(p295.Connections) do
        v:Disconnect();
    end;

    for i, v in pairs(p295.Guis) do
        if i.Adornee == v then
            i.Adornee = nil;
        end;
    end;
end;

local function clear(p296) -- Line: 1645
    -- upvalues: u115 (copy), u121 (ref), u1 (copy), u294 (copy), lowerSigns (copy), u113 (copy)
    u115[p296] = nil;

    if u121 == p296 then
        u1.HideBox();
    end;

    local v297 = u294[p296];

    if v297 then
        u294[p296] = nil;
        lowerSigns(v297);
    end;

    local v298 = u113[p296];

    if v298 then
        u113[p296] = nil;
        v298:Destroy();
    end;
end;

local function namesKey(p299, p300) -- Line: 1668
    local v301 = {};

    for _, v in ipairs({ p299, p300 }) do
        for _, v2 in ipairs(v) do
            table.insert(v301, v2.Name or "?");
        end;

        table.insert(v301, "|");
    end;

    return table.concat(v301, ",");
end;

local function draw(u302) -- Line: 1688
    -- upvalues: u115 (copy), u121 (ref), u1 (copy), u294 (copy), lowerSigns (copy), u113 (copy), HiveCombos (copy), measure (copy), u2 (ref), u293 (ref), Color3_fromRGB_ret (copy), u112 (ref), namesKey (copy)
    u115[u302] = nil;

    if u121 == u302 then
        u1.HideBox();
    end;

    local v303 = u294[u302];

    if v303 then
        u294[u302] = nil;
        lowerSigns(v303);
    end;

    local v304 = u113[u302];

    if v304 then
        u113[u302] = nil;
        v304:Destroy();
    end;

    if not HiveCombos.Enabled then
        return;
    end;

    if not u302.Parent then
        return;
    end;

    local v305, u306, u307 = HiveCombos.DecodeShown(u302:GetAttribute("HiveCombos"));

    if not v305 then
        return;
    end;

    if #u306 + #u307 <= 0 then
        return;
    end;

    local Owner = u302:FindFirstChild("Owner");
    local v308 = Owner and Owner:IsA("ObjectValue") and Owner.Value;

    if not (v308 and (v308:IsA("Player") and v308.UserId == v305)) then
        return;
    end;

    local u309, u310 = measure(u302);

    if not u309 then
        return;
    end;

    local Model = Instance.new("Model");
    Model.Name = u302.Name;
    local Cells = u302:FindFirstChild("Cells");
    local u311 = {
        Guis = {},
        Connections = {}
    };
    local u312 = {};
    local u313 = u310.CellFront + 0.15 + u2 + 0.05;

    local function signsIn(p314, p315) -- Line: 1719
        -- upvalues: u312 (copy), Cells (copy), u309 (copy), u293 (ref), u302 (copy), u311 (copy), u313 (copy), Model (copy)
        local v316 = p314[1] .. "," .. p314[2];
        local v317 = u312[v316];

        if not v317 then
            v317 = {
                Has = {},
                Signs = {}
            };
            u312[v316] = v317;
            local v318 = Cells and Cells:FindFirstChild("C" .. v316);

            if v318 and v318:IsA("PVInstance") then
                local v319 = u309:PointToObjectSpace(v318:GetPivot().Position);

                for _, child in ipairs(v318:GetChildren()) do
                    local v320;

                    if child.Name == "LevelPart" then
                        v320 = child:IsA("BasePart") and child:FindFirstChildWhichIsA("SurfaceGui");
                    else
                        v320 = false;
                    end;

                    if v320 then
                        local v321 = u309:PointToObjectSpace(child.Position);
                        v317.Has[v321.X < v319.X and "Level" or "Status"] = true;
                        table.insert(v317.Signs, {
                            Part = child,
                            Gui = v320,
                            At = v321
                        });
                    end;
                end;

                local function changed(p322) -- Line: 1745
                    -- upvalues: u293 (ref), u302 (ref)
                    if p322.Name == "LevelPart" then
                        u293(u302);
                    end;
                end;

                table.insert(u311.Connections, v318.ChildAdded:Connect(changed));
                table.insert(u311.Connections, v318.ChildRemoved:Connect(changed));
            end;
        end;

        if p315 and not v317.InFront then
            v317.InFront = true;

            for _, v in ipairs(v317.Signs) do
                local Part = Instance.new("Part");
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.CastShadow = false;
                Part.Locked = true;
                Part.Material = Enum.Material.SmoothPlastic;
                Part.Transparency = 1;
                Part.Size = Vector3.new(0.2, 0.2, 0.2);
                Part.Name = "Sign";
                Part.Size = v.Part.Size;
                Part.CFrame = v.Part.CFrame + u309:VectorToWorldSpace((Vector3.new(0, 0, u313 - v.At.Z)));
                Part.Parent = Model;
                v.Gui.Adornee = Part;
                u311.Guis[v.Gui] = Part;
            end;
        end;

        return v317.Has;
    end;

    local function u329(p323, p324) -- Line: 1781
        -- upvalues: HiveCombos (ref), signsIn (copy), u1 (ref), u309 (copy), Color3_fromRGB_ret (ref), u310 (copy), Model (copy)
        for _, v in ipairs(p323) do
            v.Locked = p324;
            local v325 = v.Name and HiveCombos.Get(v.Name);
            local v326 = v;
            local v327 = {};

            for i, v2 in ipairs(v.Slots) do
                v327[i] = signsIn(v2, not p324);
            end;

            local v328 = u1.Build(u309, v326.Slots, v325 and v325.Color or (v326.Color or Color3_fromRGB_ret), p324, u310, v327);
            v328.Name = v326.Name or "Combo";
            v328.Parent = Model;
        end;
    end;

    local success, result = pcall(function() -- Line: 1802
        -- upvalues: u329 (copy), u306 (copy), u307 (copy)
        u329(u306, false);
        u329(u307, true);
    end);

    if not success then
        lowerSigns(u311);
        Model:Destroy();
        error(result, 0);
    end;

    Model.Destroying:Connect(function() -- Line: 1815
        -- upvalues: lowerSigns (ref), u311 (copy)
        lowerSigns(u311);
    end);
    Model.Parent = u112;
    u113[u302] = Model;
    u294[u302] = u311;
    u115[u302] = {
        Active = u306,
        Locked = u307,
        Origin = u309,
        Metrics = u310,
        NamesKey = namesKey(u306, u307)
    };
end;

u293 = function(u330) -- Line: 1827, Name: queue
    -- upvalues: u114 (copy), draw (copy)
    if u114[u330] then
        return;
    end;

    u114[u330] = true;
    task.defer(function() -- Line: 1834
        -- upvalues: u114 (ref), u330 (copy), draw (ref)
        u114[u330] = nil;
        local success, result = pcall(draw, u330);

        if not success then
            warn("HiveComboBorders could not draw " .. tostring(u330) .. ": " .. tostring(result));
        end;
    end);
end;

local function watch(u331) -- Line: 1845
    -- upvalues: u293 (ref)
    u331:GetAttributeChangedSignal("HiveCombos"):Connect(function() -- Line: 1847
        -- upvalues: u293 (ref), u331 (copy)
        u293(u331);
    end);

    local function watchOwner(p332) -- Line: 1851
        -- upvalues: u293 (ref), u331 (copy)
        if p332.Name == "Owner" and p332:IsA("ObjectValue") then
            p332:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 1853
                -- upvalues: u293 (ref), u331 (ref)
                u293(u331);
            end);
        end;
    end;

    for _, child in ipairs(u331:GetChildren()) do
        watchOwner(child);
    end;

    u331.ChildAdded:Connect(function(p333) -- Line: 1863
        -- upvalues: watchOwner (copy), u293 (ref), u331 (copy)
        watchOwner(p333);
        u293(u331);
    end);
    u331.DescendantAdded:Connect(function(p334) -- Line: 1869
        -- upvalues: u293 (ref), u331 (copy)
        local Name = p334.Name;

        if Name == "C1,1" or (Name == "C2,1" or Name == "C1,2") then
            u293(u331);
        end;
    end);
    u293(u331);
end;

function u1.Init(p335, p336) -- Line: 1881
    -- upvalues: u112 (ref), startBox (copy), watch (copy), HiveCombos (copy), u115 (copy), namesKey (copy), u293 (ref), HiveComboTuning (copy), readTuning (copy), u1 (copy), u121 (ref), u294 (copy), lowerSigns (copy), u113 (copy), u114 (copy)
    if u112 then
        return;
    end;

    u112 = Instance.new("Folder");
    u112.Name = "HiveComboBorders";
    u112.Parent = p336 or workspace;
    local u337 = p335 or workspace:WaitForChild("Honeycombs");
    startBox();

    for _, child in ipairs(u337:GetChildren()) do
        watch(child);
    end;

    u337.ChildAdded:Connect(watch);

    if HiveCombos.Changed then
        HiveCombos.Changed:Connect(function(p338) -- Line: 1909
            -- upvalues: u337 (ref), u115 (ref), HiveCombos (ref), namesKey (ref), u293 (ref)
            if not (p338 and (p338.Names or p338.Defs)) then
                return;
            end;

            for _, child in ipairs(u337:GetChildren()) do
                local v339 = u115[child];
                local v340, v341, v342 = HiveCombos.DecodeShown(child:GetAttribute("HiveCombos"));

                if v340 and (v339 and namesKey(v341, v342) ~= v339.NamesKey) then
                    u293(child);
                end;
            end;
        end);
    end;

    HiveComboTuning.Changed:Connect(function() -- Line: 1925
        -- upvalues: readTuning (ref), u1 (ref), u337 (ref), u293 (ref)
        readTuning();
        u1.HideBox();

        for _, child in ipairs(u337:GetChildren()) do
            u293(child);
        end;
    end);
    u337.ChildRemoved:Connect(function(p343) -- Line: 1933
        -- upvalues: u115 (ref), u121 (ref), u1 (ref), u294 (ref), lowerSigns (ref), u113 (ref), u114 (ref)
        u115[p343] = nil;

        if u121 == p343 then
            u1.HideBox();
        end;

        local v344 = u294[p343];

        if v344 then
            u294[p343] = nil;
            lowerSigns(v344);
        end;

        local v345 = u113[p343];

        if v345 then
            u113[p343] = nil;
            v345:Destroy();
        end;

        u114[p343] = nil;
    end);
end;

return u1;