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

local function newPart() -- Line: 138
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

local function paint(p16, p17) -- Line: 166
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

local function colorBorders(p22) -- Line: 205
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
    local success, result = pcall(function() -- Line: 223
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

local function startWaves() -- Line: 242
    -- upvalues: u14 (ref), RunService (copy), colorBorders (copy)
    if not u14 then
        u14 = RunService.Heartbeat:Connect(colorBorders);
    end;
end;

local function signGap(p23, p24, p25, p26, p27) -- Line: 249
    -- upvalues: u5 (ref)
    local v28 = p27 or p25;

    if not u5 then
        return nil;
    end;

    local v29 = {};
    local v30 = false;

    for i = 0, 16 do
        local v31 = i / 16;
        local v32 = p23:Lerp(p24, v31);
        local v33 = 0;

        for _, v in ipairs(p26) do
            local v34 = math.abs(v32.X - v.X) - v.HalfWidth;
            local v35 = math.abs(v32.Y - v.Y) - v.HalfHeight;
            local v36 = 1 - math.max(v34, v35) / 0.15;
            local math_clamp_ret = math.clamp(v36, 0, 1);
            v33 = math.max(v33, math_clamp_ret);
        end;

        v30 = v33 > 0 and true or v30;
        local v37 = p25 + (v28 - p25) * v31;
        v29[i + 1] = NumberSequenceKeypoint.new(v31, v37 + (1 - v37) * v33);
    end;

    if v30 then
        return NumberSequence.new(v29);
    end;

    return nil;
end;

function u1.Build(p38, p39, u40, p41, p42, p43, p44) -- Line: 293
    -- upvalues: u2 (ref), u3 (ref), HiveCombos (copy), u11 (copy), u12 (copy), u4 (ref), Color3_new_ret (copy), signGap (copy), u10 (ref), paint (copy), u13 (copy), u14 (ref), RunService (copy), colorBorders (copy)
    local v45 = p42 or {
        ColumnStep = 3.74,
        HalfRow = 1.76,
        CellFront = 1.185
    };
    local u46 = v45.ColumnStep / 3;
    local HalfRow = v45.HalfRow;
    local v47 = v45.CellFront + 0.15 + u2;
    local math_clamp_ret = math.clamp(1 - 0.48 / HalfRow, 0.3, 0.95);
    local u48 = u3 + 0.26;
    local SlotHeight = HiveCombos.GetSlotHeight(1, 1);
    local u49 = nil;

    if p44 and not p41 then
        for i = 1, #p39 do
            if not p44[i] then
                u49 = p44;
                break;
            end;

            local _ = i;
        end;
    end;

    local function seeThroughAt(p50) -- Line: 334
        -- upvalues: u49 (ref)
        return u49[p50] and 0.3 or 0.6;
    end;

    local function brightnessAt(p51) -- Line: 339
        -- upvalues: u49 (ref)
        return u49[p51] and 1 or 0.8;
    end;

    local v52 = {};
    local v53 = {};

    for i, v in ipairs(p39) do
        local SlotHeight2 = HiveCombos.GetSlotHeight(v[1], v[2]);
        local Vector2_new_ret = Vector2.new(3 * (v[1] - 1) * u46, (SlotHeight2 - SlotHeight) * HalfRow);
        local v54 = {
            Column = v[1],
            Height = SlotHeight2,
            Middle = Vector2_new_ret,
            Signs = {}
        };
        local v55 = p43 and p43[i] or (p43 and {} or ({
            Level = true
        } or {}));

        if v55.Level then
            table.insert(v54.Signs, {
                HalfWidth = 0.85,
                HalfHeight = 0.6,
                X = Vector2_new_ret.X + -1.5,
                Y = Vector2_new_ret.Y
            });
        end;

        if v55.Status then
            table.insert(v54.Signs, {
                HalfWidth = 0.8,
                HalfHeight = 0.8,
                X = Vector2_new_ret.X + 1.3,
                Y = Vector2_new_ret.Y
            });
        end;

        v53[i] = v54;
        v52[v[1] * 1000 + SlotHeight2] = i;
    end;

    local function cornerOf(p56, p57) -- Line: 368
        -- upvalues: u11 (ref), u46 (copy), HalfRow (copy), math_clamp_ret (copy)
        local v58 = u11[p57];

        return p56.Middle + Vector2.new(v58[1] * u46, v58[2] * HalfRow) * math_clamp_ret;
    end;

    local v59 = {};
    local v60 = {};

    for i, v in ipairs(v53) do
        local v61 = v;
        local v62 = i;

        for i2 = 1, 6 do
            local v63 = u12[i2];
            local v64 = v52[(v61.Column + v63[1]) * 1000 + v61.Height + v63[2]];
            local v65 = {};
            local v66 = u11[i2];
            v65.From = v61.Middle + Vector2.new(v66[1] * u46, v66[2] * HalfRow) * math_clamp_ret;
            v65.FromSlot = v62;
            v65.ToSlot = v62;
            local v67 = { v61 };

            if v64 then
                local v68 = (i2 + 3) % 6 + 1;
                local v69 = u11[v68];
                v65.To = v53[v64].Middle + Vector2.new(v69[1] * u46, v69[2] * HalfRow) * math_clamp_ret;
                v65.End = v64 * 10 + v68;
                v65.Wall = true;
                v65.ToSlot = v64;
                v67[2] = v53[v64];
            else
                local v70 = i2 % 6 + 1;
                local v71 = u11[v70];
                v65.To = v61.Middle + Vector2.new(v71[1] * u46, v71[2] * HalfRow) * math_clamp_ret;
                v65.End = v62 * 10 + v70;
            end;

            local Unit = (v65.To - v65.From).Unit;
            v65.Direction = Unit;
            v65.Inward = Vector2.new(-Unit.Y, Unit.X);
            local v72 = {};

            for _, v2 in ipairs(v67) do
                for _, v3 in ipairs(v2.Signs) do
                    table.insert(v72, v3);
                end;
            end;

            if #v72 > 0 then
                v65.Signs = v72;
            end;

            table.insert(v60, v65);
            v59[v62 * 10 + i2] = v65;
        end;
    end;

    for _, v in ipairs(v60) do
        local v73 = v59[v.End];
        v.Next = v73;

        if v73 then
            v73.Previous = v;
        end;
    end;

    local function corner(p74, p75, p76, p77) -- Line: 432
        if not (p74 and p75) then
            return p76 + (p74 or p75).Inward * p77;
        end;

        local v78 = 1 + p74.Inward:Dot(p75.Inward);

        if v78 < 0.05 then
            return p76 + p74.Inward * p77;
        end;

        return p76 + (p74.Inward + p75.Inward) * (p77 / v78);
    end;

    local v79 = {};

    local function reach(p80, p81) -- Line: 449
        if not (p80 and p81) then
            return 0;
        end;

        local v82 = 1 + p80.Direction:Dot(p81.Direction);

        if v82 < 0.05 then
            return 0;
        end;

        local v83 = math.abs(p80.Direction.X * p81.Direction.Y - p80.Direction.Y * p81.Direction.X) / v82;

        return math.min(v83, 1.5) / 2;
    end;

    for _, v in ipairs(v60) do
        if not v.Looped then
            local v84 = v;
            local v85 = true;
            local v86 = {};

            while v84 and not v84.Looped do
                v84.Looped = true;
                table.insert(v86, v84);

                if not v84.Wall then
                    v85 = false;
                end;

                v84 = v84.Next;
            end;

            if not v85 then
                table.insert(v79, v86);
            end;
        end;
    end;

    local Model = Instance.new("Model");
    Model.Name = "HiveComboBorder";
    local v87 = p41 and v45.CellFront + 0.15 or v47 + 0.02;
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
    Part.CFrame = p38 * CFrame.new(0, 0, v87);
    Part.Parent = Model;

    local function body(p88, p89, p90) -- Line: 506
        -- upvalues: reach (copy), u48 (copy), u49 (ref), u2 (ref), Part (copy), Model (copy)
        for _, v in ipairs(p88) do
            local Direction = v.Direction;
            local Inward = v.Inward;
            local v91 = v.From - Direction * (reach(v.Previous, v) * u48);
            local v92 = v.To + Direction * (reach(v, v.Next) * u48);
            local v93 = (v91 + v92) / 2;
            local v94, v95;

            if u49 then
                local math_min_ret = math.min(u49[v.FromSlot] and 1 or 0.8, u49[v.ToSlot] and 1 or 0.8, 1);
                v94 = Color3.new(p89.R * math_min_ret, p89.G * math_min_ret, p89.B * math_min_ret);
                v95 = math.max(u49[v.FromSlot] and 0.3 or 0.6, u49[v.ToSlot] and 0.3 or 0.6);
            else
                v95 = p90;
                v94 = p89;
            end;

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
            Part2.Color = v94;
            Part2.Transparency = v95;
            Part2.Size = Vector3.new((v92 - v91).Magnitude, u48, u2);
            Part2.CFrame = Part.CFrame * CFrame.fromMatrix(Vector3.new(v93.X, v93.Y, -0.02 - u2 / 2), Vector3.new(Direction.X, Direction.Y, 0), (Vector3.new(Inward.X, Inward.Y, 0)));
            Part2.Parent = Model;
        end;
    end;

    local function line(p96, p97, p98, p99, u100) -- Line: 546
        -- upvalues: Part (copy), reach (copy), u4 (ref), u40 (copy), u49 (ref), Color3_new_ret (ref), signGap (ref)
        local v101 = {};
        local v102 = {};

        for i, v in ipairs(p96) do
            local Previous = v.Previous;
            local From = v.From;
            local v103;

            if Previous and v then
                local v104 = 1 + Previous.Inward:Dot(v.Inward);

                if v104 < 0.05 then
                    v103 = From + Previous.Inward * p97;
                else
                    v103 = From + (Previous.Inward + v.Inward) * (p97 / v104);
                end;
            else
                v103 = From + (Previous or v).Inward * p97;
            end;

            local Next = v.Next;
            local To = v.To;
            local v105;

            if v and Next then
                local v106 = 1 + v.Inward:Dot(Next.Inward);

                if v106 < 0.05 then
                    v105 = To + v.Inward * p97;
                else
                    v105 = To + (v.Inward + Next.Inward) * (p97 / v106);
                end;
            else
                v105 = To + (v or Next).Inward * p97;
            end;

            v102[i] = v103;
            v102[i + 1] = v105;
            local Direction = v.Direction;
            local Inward = v.Inward;

            local function attach(p107) -- Line: 567
                -- upvalues: Direction (copy), Inward (copy), Part (ref)
                local Attachment = Instance.new("Attachment");
                Attachment.CFrame = CFrame.fromMatrix(Vector3.new(p107.X, p107.Y, 0), Vector3.new(Direction.X, Direction.Y, 0), (Vector3.new(Inward.X, Inward.Y, 0)));
                Attachment.Parent = Part;

                return Attachment;
            end;

            local v108 = v103 - Direction * (reach(v.Previous, v) * p98);
            local v109 = v105 + Direction * (reach(v, v.Next) * p98);
            local Beam = Instance.new("Beam");
            Beam.Name = "Line";
            local Attachment = Instance.new("Attachment");
            Attachment.CFrame = CFrame.fromMatrix(Vector3.new(v108.X, v108.Y, 0), Vector3.new(Direction.X, Direction.Y, 0), (Vector3.new(Inward.X, Inward.Y, 0)));
            Attachment.Parent = Part;
            Beam.Attachment0 = Attachment;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.CFrame = CFrame.fromMatrix(Vector3.new(v109.X, v109.Y, 0), Vector3.new(Direction.X, Direction.Y, 0), (Vector3.new(Inward.X, Inward.Y, 0)));
            Attachment2.Parent = Part;
            Beam.Attachment1 = Attachment2;
            Beam.Width0 = p98;
            Beam.Width1 = p98;
            Beam.FaceCamera = false;
            Beam.Segments = 1;
            Beam.LightEmission = 0;
            Beam.LightInfluence = 0;
            Beam.Brightness = u4;
            Beam.Transparency = NumberSequence.new(p99);
            Beam.Color = ColorSequence.new(u40);
            local v110;

            if u49 then
                local u111 = u40:Lerp(Color3_new_ret, 0.1);

                local function colorAt(p112) -- Line: 604
                    -- upvalues: u49 (ref), u100 (copy), u111 (copy)
                    local v113 = math.min(u49[p112] and 1 or 0.8, 1) * (u100 or 1);

                    return Color3.new(u111.R * v113, u111.G * v113, u111.B * v113);
                end;

                p99 = u49[v.FromSlot] and 0.3 or 0.6;
                v110 = u49[v.ToSlot] and 0.3 or 0.6;
                local math_min_ret = math.min(u49[v.FromSlot] and 1 or 0.8, u49[v.ToSlot] and 1 or 0.8);
                Beam.Brightness = math.max(1, math_min_ret);
                Beam.Transparency = NumberSequence.new(p99, v110);
                local ColorSequence_new = ColorSequence.new;
                local v114 = math.min(u49[v.FromSlot] and 1 or 0.8, 1) * (u100 or 1);
                Beam.Color = ColorSequence_new(Color3.new(u111.R * v114, u111.G * v114, u111.B * v114), colorAt(v.ToSlot));
            else
                v110 = p99;
            end;

            local v115 = v.Signs and signGap(v108, v109, p99, v.Signs, v110);

            if v115 then
                Beam.Transparency = v115;
                Beam.Segments = 16;
            end;

            Beam.Parent = Part;
            v101[i] = Beam;
        end;

        return v101, v102;
    end;

    if p41 then
        for _, v in ipairs(v79) do
            line(v, 0, u3, u10);
        end;

        local Vector2_new_ret = Vector2.new(0, 0);

        for _, v in ipairs(v53) do
            Vector2_new_ret = Vector2_new_ret + v.Middle;
        end;

        local v116 = Vector2_new_ret / math.max(#v53, 1);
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
        Part2.CFrame = p38 * CFrame.new(v116.X, v116.Y, v87);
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
    else
        local v117 = (u3 + 0.13 - 0.015) / 2;
        local v118 = u40:Lerp(Color3_new_ret, 0.1);
        local Color3_new_ret2 = Color3.new(v118.R * 0.7, v118.G * 0.7, v118.B * 0.7);
        local v119 = {};

        for i, v in ipairs(v79) do
            body(v, Color3_new_ret2, 0);

            if u49 then
                line(v, 0, u3, 0, 1);
                line(v, -v117, 0.14500000000000002, 0, 0.4);
                line(v, v117, 0.14500000000000002, 0, 0.4);
            else
                local v120, v121 = line(v, 0, u3, 0);
                local v122 = {
                    Color = u40,
                    Count = #v,
                    Along = {},
                    Bright = v120,
                    Colors = {},
                    Shades = {},
                    Phase = (p39[1][1] * 0.371 + p39[1][2] * 0.613 + i * 0.29) % 1,
                    Outer = line(v, -v117, 0.14500000000000002, 0),
                    Inner = line(v, v117, 0.14500000000000002, 0)
                };
                local Vector2_new_ret = Vector2.new(0, 0);
                local v123 = {};
                local v124 = 0;

                for i2 = 1, v122.Count do
                    v123[i2] = (v121[i2 + 1] - v121[i2]).Magnitude;
                    v124 = v124 + v123[i2];
                    Vector2_new_ret = Vector2_new_ret + v121[i2];
                    local _ = i2;
                end;

                local v125 = 0;

                for i2 = 1, v122.Count do
                    v122.Along[i2] = v125 / math.max(v124, 0.001);
                    v125 = v125 + v123[i2];
                    local _ = i2;
                end;

                v122.Along[v122.Count + 1] = 1;
                local v126 = Vector2_new_ret / v122.Count;
                v122.Middle = (p38 * CFrame.new(v126.X, v126.Y, v47)).Position;
                local math_floor_ret = math.floor(v124 / 18 + 0.5);
                v122.Rainbows = math.max(1, math_floor_ret);
                local math_floor_ret2 = math.floor(v124 / 9 + 0.5);
                v122.Pulses = math.max(1, math_floor_ret2);
                paint(v122, os.clock());
                table.insert(v119, v122);
            end;
        end;

        if #v119 > 0 then
            u13[Model] = v119;

            if not u14 then
                u14 = RunService.Heartbeat:Connect(colorBorders);
            end;

            Model.Destroying:Connect(function() -- Line: 748
                -- upvalues: u13 (ref), Model (copy)
                u13[Model] = nil;
            end);
        end;
    end;

    return Model;
end;

local u127 = nil;
local u128 = {};
local u129 = {};
local u130 = {};
local u131 = HiveComboTuning.Get("BoxSize") / 0.6;
local u132 = HiveComboTuning.Get("BoxGrowTime");
local Color3_fromRGB_ret2 = Color3.fromRGB(52, 62, 72);
local HiveComboInfoBox = require(game.ReplicatedStorage.HiveComboInfoBox);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local u133 = nil;
local u134 = nil;
local u135 = nil;
local u136 = nil;
local u137 = nil;
local u138 = 0;
local u139 = nil;
local u140 = nil;
local u141 = nil;
local u142 = nil;

local function readTuning() -- Line: 843
    -- upvalues: u2 (ref), HiveComboTuning (copy), u3 (ref), u4 (ref), u5 (ref), u6 (ref), u7 (ref), u8 (ref), u9 (ref), u10 (ref), u131 (ref), u132 (ref)
    u2 = HiveComboTuning.Get("BorderStandOut");
    u3 = HiveComboTuning.Get("BorderWidth");
    u4 = HiveComboTuning.Get("BorderGlow");
    u5 = HiveComboTuning.Get("SignGaps");
    u6 = HiveComboTuning.Get("RainbowAmount");
    u7 = HiveComboTuning.Get("RainbowSpeed");
    u8 = HiveComboTuning.Get("PulseStrength");
    u9 = HiveComboTuning.Get("PulseSpeed");
    u10 = HiveComboTuning.Get("LockedSeeThrough");
    u131 = HiveComboTuning.Get("BoxSize") / 0.6;
    u132 = HiveComboTuning.Get("BoxGrowTime");
end;

local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;

local function px(p143) -- Line: 866
    -- upvalues: ScreenInfo (copy)
    local v144 = p143 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret = math.floor(v144);

    return math.max(1, math_floor_ret);
end;

local function getGui() -- Line: 871
    -- upvalues: u133 (ref), Players (copy)
    if u133 and u133.Parent then
        return u133;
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
    pcall(function() -- Line: 883
        -- upvalues: ScreenGui (copy)
        ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
    end);
    ScreenGui.DisplayOrder = 5;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Parent = LocalPlayer;
    u133 = ScreenGui;

    return ScreenGui;
end;

local function destroyBox() -- Line: 897
    -- upvalues: u134 (ref)
    if not u134 then
        return;
    end;

    u134.Panel:Destroy();
    u134.Line:Destroy();

    if u134.Dot then
        u134.Dot:Destroy();
    end;

    u134 = nil;
end;

local function project(p145) -- Line: 912
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v146 = {};

    for _, v in ipairs(p145) do
        local v147 = workspace_CurrentCamera:WorldToViewportPoint(v);

        if v147.Z > 0 then
            table.insert(v146, Vector2.new(v147.X, v147.Y));
        end;
    end;

    return v146;
end;

local function isCovered(u148) -- Line: 931
    -- upvalues: getGui (copy), GuiService (copy), ScreenInfo (copy)
    local v149 = getGui();
    local u150;

    if v149 then
        u150 = v149.Parent;
    else
        u150 = v149;
    end;

    if not u150 then
        return false;
    end;

    local GuiInset = GuiService:GetGuiInset();
    local success, result = pcall(function() -- Line: 942
        -- upvalues: u150 (copy), u148 (copy), GuiInset (copy)
        return u150:GetGuiObjectsAtPosition(u148.X - GuiInset.X, u148.Y - GuiInset.Y);
    end);

    if not success then
        return false;
    end;

    for _, v in ipairs(result) do
        if v.Visible and not v:IsDescendantOf(v149) then
            local AbsoluteSize = v.AbsoluteSize;
            local X = AbsoluteSize.X;
            local v151 = 150 * ScreenInfo.GetTileScale() + 0.5;
            local math_floor_ret = math.floor(v151);

            if math.max(1, math_floor_ret) <= X then
                local Y = AbsoluteSize.Y;
                local v152 = 150 * ScreenInfo.GetTileScale() + 0.5;
                local math_floor_ret2 = math.floor(v152);

                if math.max(1, math_floor_ret2) <= Y then
                    local v153 = v.BackgroundTransparency < 0.5;

                    if not v153 and (v:IsA("ImageLabel") or v:IsA("ImageButton")) then
                        if v.Image == "" then
                            v153 = false;
                        else
                            v153 = v.ImageTransparency < 0.5;
                        end;
                    end;

                    if v153 then
                        return true;
                    end;
                end;
            end;
        end;
    end;

    return false;
end;

local function getBeeBox() -- Line: 965
    -- upvalues: u142 (ref), Players (copy)
    if u142 and u142.Parent then
        return u142;
    end;

    u142 = nil;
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
                u142 = BeeStats;
                break;
            end;
        end;
    end;

    return u142;
end;

local function getKeepOut() -- Line: 993
    -- upvalues: getBeeBox (copy), GuiService (copy), ScreenInfo (copy)
    local u154 = {};
    local v155 = getBeeBox();

    if not (v155 and (v155.Visible and v155.AbsoluteSize.X >= 2)) then
        return u154;
    end;

    local v156 = v155:FindFirstAncestorOfClass("ScreenGui");

    if not (v156 and v156.Enabled) then
        return u154;
    end;

    local Vector2_zero = Vector2.zero;

    if not v156.IgnoreGuiInset then
        Vector2_zero = GuiService:GetGuiInset();
    end;

    local v157 = 6 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret = math.floor(v157);
    local math_max_ret = math.max(1, math_floor_ret);

    local function add(p158) -- Line: 1015
        -- upvalues: Vector2_zero (ref), u154 (copy), math_max_ret (copy)
        local v159 = p158.AbsolutePosition + Vector2_zero;
        local AbsoluteSize = p158.AbsoluteSize;
        table.insert(u154, {
            MinX = v159.X - math_max_ret,
            MinY = v159.Y - math_max_ret,
            MaxX = v159.X + AbsoluteSize.X + math_max_ret,
            MaxY = v159.Y + AbsoluteSize.Y + math_max_ret
        });
    end;

    add(v155);

    for _, child in ipairs(v155:GetChildren()) do
        if child:IsA("GuiObject") and child.Visible then
            add(child);
        end;
    end;

    return u154;
end;

local function rectIsClear(p160, p161, p162, p163) -- Line: 1034
    local v164 = p160.X - p161 / 2;
    local v165 = p160.X + p161 / 2;
    local v166 = p160.Y - p162 / 2;
    local v167 = p160.Y + p162 / 2;

    for _, v in ipairs(p163) do
        if v164 < v.MaxX and (v.MinX < v165 and (v166 < v.MaxY and v.MinY < v167)) then
            return false;
        end;
    end;

    return true;
end;

local function cut(p168, p169, p170, p171) -- Line: 1052
    if p168 == 0 then
        if p169 < 0 then
            return nil;
        end;

        return p170, p171;
    end;

    local v172 = p169 / p168;

    if p168 < 0 then
        if p171 < v172 then
            return nil;
        end;

        if p170 < v172 then
            return v172, p171;
        end;
    else
        if v172 < p170 then
            return nil;
        end;

        if v172 < p171 then
            p171 = v172;
        end;
    end;

    return p170, p171;
end;

local function lineIsClear(p173, p174, p175) -- Line: 1078
    local v176 = p174.X - p173.X;
    local v177 = p174.Y - p173.Y;

    for _, v in ipairs(p175) do
        local v178 = -v176;
        local v179 = p173.X - v.MinX;
        local v180 = 0;
        local v181 = 1;
        local v182;

        if v178 == 0 then
            if v179 < 0 then
                v182 = nil;
                v181 = nil;
            else
                v182 = v180;
            end;
        else
            v182 = v179 / v178;

            if v178 < 0 then
                if v181 < v182 then
                    v182 = nil;
                    v181 = nil;
                elseif v180 >= v182 then
                    v182 = v180;
                end;
            elseif v182 < v180 then
                v182 = nil;
                v181 = nil;
            elseif v182 < v181 then
                v181 = v182;
                v182 = v180;
            else
                v182 = v180;
            end;
        end;

        local v183;

        if v182 then
            local v184 = v.MaxX - p173.X;

            if v176 == 0 then
                if v184 < 0 then
                    v183 = nil;
                    v181 = nil;
                else
                    v183 = v182;
                end;
            else
                v183 = v184 / v176;

                if v176 < 0 then
                    if v181 < v183 then
                        v183 = nil;
                        v181 = nil;
                    elseif v182 >= v183 then
                        v183 = v182;
                    end;
                elseif v183 < v182 then
                    v183 = nil;
                    v181 = nil;
                elseif v183 < v181 then
                    v181 = v183;
                    v183 = v182;
                else
                    v183 = v182;
                end;
            end;
        else
            v183 = v182;
        end;

        local v185;

        if v183 then
            local v186 = -v177;
            local v187 = p173.Y - v.MinY;

            if v186 == 0 then
                if v187 < 0 then
                    v185 = nil;
                    v181 = nil;
                else
                    v185 = v183;
                end;
            else
                v185 = v187 / v186;

                if v186 < 0 then
                    if v181 < v185 then
                        v185 = nil;
                        v181 = nil;
                    elseif v183 >= v185 then
                        v185 = v183;
                    end;
                elseif v185 < v183 then
                    v185 = nil;
                    v181 = nil;
                elseif v185 < v181 then
                    v181 = v185;
                    v185 = v183;
                else
                    v185 = v183;
                end;
            end;
        else
            v185 = v183;
        end;

        local v188;

        if v185 then
            local v189 = v.MaxY - p173.Y;

            if v177 == 0 then
                if v189 < 0 then
                    v188 = nil;
                    v181 = nil;
                else
                    v188 = v185;
                end;
            else
                v188 = v189 / v177;

                if v177 < 0 then
                    if v181 < v188 then
                        v188 = nil;
                        v181 = nil;
                    elseif v185 >= v188 then
                        v188 = v185;
                    end;
                elseif v188 < v185 then
                    v188 = nil;
                    v181 = nil;
                elseif v188 < v181 then
                    v181 = v188;
                    v188 = v185;
                else
                    v188 = v185;
                end;
            end;
        else
            v188 = v185;
        end;

        if v188 then
            return false;
        end;
    end;

    return true;
end;

local function findPlace(p190) -- Line: 1100
    -- upvalues: u134 (ref), u137 (ref), project (copy), ScreenInfo (copy), u141 (ref), getKeepOut (copy), rectIsClear (copy), lineIsClear (copy), isCovered (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (workspace_CurrentCamera and (u134 and u137)) then
        return nil;
    end;

    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local v191 = project(u137.Slots);
    local v192 = project(u137.Edges);
    local u193 = project(u137.Corners);

    if #v191 == 0 or (#v192 == 0 or #u193 == 0) then
        return nil;
    end;

    local u194 = (1 / 0);
    local u195 = (-1 / 0);

    for _, v in ipairs(v192) do
        u194 = math.min(u194, v.X);
        u195 = math.max(u195, v.X);
    end;

    local Vector2_zero = Vector2.zero;

    for _, v in ipairs(v191) do
        Vector2_zero = Vector2_zero + v;
    end;

    local v196 = Vector2_zero / #v191;
    local Width = u134.Width;
    local Height = u134.Height;
    local v197 = 18 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret = math.floor(v197);
    local math_max_ret = math.max(1, math_floor_ret);
    local v198 = 8 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret2 = math.floor(v198);
    local math_max_ret2 = math.max(1, math_floor_ret2);
    local u199 = u141;
    local v200 = 6 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret3 = math.floor(v200);
    local math_max_ret3 = math.max(1, math_floor_ret3);
    local v201 = ViewportSize.Y * 0.1 + (u199 and (u199.Height + math_max_ret3 or 0) or 0) + Height / 2;
    local math_max_ret4 = math.max(v201, ViewportSize.Y - math_max_ret2 - Height / 2);
    local math_clamp_ret = math.clamp(v196.Y, v201, math_max_ret4);

    local function xFor(p202, p203) -- Line: 1150
        -- upvalues: u194 (ref), math_max_ret (copy), u195 (ref)
        if p202 < 0 then
            return u194 - math_max_ret - p203 / 2;
        end;

        return u195 + math_max_ret + p203 / 2;
    end;

    local function onScreenX(p204, p205) -- Line: 1157
        -- upvalues: math_max_ret2 (copy), ViewportSize (copy)
        local math_max_ret5 = math.max(math_max_ret2 + p205 / 2, ViewportSize.X - math_max_ret2 - p205 / 2);

        return math.clamp(p204, math_max_ret2 + p205 / 2, math_max_ret5);
    end;

    local function fits(p206) -- Line: 1161
        -- upvalues: Width (copy), u194 (ref), math_max_ret (copy), u195 (ref), math_max_ret2 (copy), ViewportSize (copy)
        local v207 = Width;
        local v208;

        if p206 < 0 then
            v208 = u194 - math_max_ret - v207 / 2;
        else
            v208 = u195 + math_max_ret + v207 / 2;
        end;

        local v209;

        if math_max_ret2 <= v208 - Width / 2 then
            v209 = v208 + Width / 2 <= ViewportSize.X - math_max_ret2;
        else
            v209 = false;
        end;

        return v209;
    end;

    local u210 = getKeepOut();
    local v211 = 8 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret4 = math.floor(v211);
    local math_max_ret5 = math.max(1, math_floor_ret4);
    local math_min_ret = math.min(math_max_ret5, Height / 2);

    local function placeOn(p212) -- Line: 1169
        -- upvalues: Width (copy), u194 (ref), math_max_ret (copy), u195 (ref), math_max_ret2 (copy), ViewportSize (copy), math_clamp_ret (copy), rectIsClear (ref), Height (copy), u210 (copy), u199 (copy), math_max_ret3 (copy), u193 (copy), math_min_ret (copy), lineIsClear (ref)
        local Vector2_new = Vector2.new;
        local v213 = Width;
        local v214;

        if p212 < 0 then
            v214 = u194 - math_max_ret - v213 / 2;
        else
            v214 = u195 + math_max_ret + v213 / 2;
        end;

        local v215 = Width;
        local math_max_ret6 = math.max(math_max_ret2 + v215 / 2, ViewportSize.X - math_max_ret2 - v215 / 2);
        local v216 = Vector2_new(math.clamp(v214, math_max_ret2 + v215 / 2, math_max_ret6), math_clamp_ret);

        if not rectIsClear(v216, Width, Height, u210) then
            return nil;
        end;

        local v217;

        if u199 then
            local Vector2_new2 = Vector2.new;
            local Width2 = u199.Width;
            local v218;

            if p212 < 0 then
                v218 = u194 - math_max_ret - Width2 / 2;
            else
                v218 = u195 + math_max_ret + Width2 / 2;
            end;

            local Width3 = u199.Width;
            local math_max_ret7 = math.max(math_max_ret2 + Width3 / 2, ViewportSize.X - math_max_ret2 - Width3 / 2);
            v217 = Vector2_new2(math.clamp(v218, math_max_ret2 + Width3 / 2, math_max_ret7), math_clamp_ret - Height / 2 - math_max_ret3 - u199.Height / 2);

            if not rectIsClear(v217, u199.Width, u199.Height, u210) then
                return nil;
            end;
        else
            v217 = nil;
        end;

        local v219 = v216.X - p212 * Width / 2;
        local v220 = (1 / 0);
        local v221 = nil;
        local v222 = nil;

        for _, v in ipairs(u193) do
            local Vector2_new_ret = Vector2.new(v219, (math.clamp(v.Y, math_clamp_ret - Height / 2 + math_min_ret, math_clamp_ret + Height / 2 - math_min_ret)));
            local Magnitude = (v - Vector2_new_ret).Magnitude;

            if Magnitude < v220 and lineIsClear(Vector2_new_ret, v, u210) then
                v222 = Vector2_new_ret;
                v221 = v;
                v220 = Magnitude;
            end;
        end;

        if v221 then
            return v216, v221, v222, v217;
        end;

        return nil;
    end;

    local Side = u137.Side;

    if p190 or not Side then
        Side = v196.X <= (u194 + u195) / 2 and -1 or 1;
        local v223;

        if -Side < 0 then
            v223 = u194 - math_max_ret - Width / 2;
        else
            v223 = u195 + math_max_ret + Width / 2;
        end;

        local v224;

        if math_max_ret2 <= v223 - Width / 2 then
            v224 = v223 + Width / 2 <= ViewportSize.X - math_max_ret2;
        else
            v224 = false;
        end;

        if v224 then
            local v225;

            if Side < 0 then
                v225 = u194 - math_max_ret - Width / 2;
            else
                v225 = u195 + math_max_ret + Width / 2;
            end;

            if isCovered(Vector2.new(v225, math_clamp_ret)) then
                local v226;

                if -Side < 0 then
                    v226 = u194 - math_max_ret - Width / 2;
                else
                    v226 = u195 + math_max_ret + Width / 2;
                end;

                if not isCovered(Vector2.new(v226, math_clamp_ret)) then
                    Side = -Side;
                end;
            end;
        end;
    end;

    local v227;

    if Side < 0 then
        v227 = u194 - math_max_ret - Width / 2;
    else
        v227 = u195 + math_max_ret + Width / 2;
    end;

    local v228;

    if math_max_ret2 <= v227 - Width / 2 then
        v228 = v227 + Width / 2 <= ViewportSize.X - math_max_ret2;
    else
        v228 = false;
    end;

    if not v228 then
        local v229;

        if -Side < 0 then
            v229 = u194 - math_max_ret - Width / 2;
        else
            v229 = u195 + math_max_ret + Width / 2;
        end;

        local v230;

        if math_max_ret2 <= v229 - Width / 2 then
            v230 = v229 + Width / 2 <= ViewportSize.X - math_max_ret2;
        else
            v230 = false;
        end;

        if v230 then
            Side = -Side;
        else
            Side = u194 - math_max_ret2 >= ViewportSize.X - math_max_ret2 - u195 and -1 or 1;
        end;
    end;

    local v231, v232, v233, v234 = placeOn(Side);

    if not v231 then
        local v235;

        if -Side < 0 then
            v235 = u194 - math_max_ret - Width / 2;
        else
            v235 = u195 + math_max_ret + Width / 2;
        end;

        local v236;

        if math_max_ret2 <= v235 - Width / 2 then
            v236 = v235 + Width / 2 <= ViewportSize.X - math_max_ret2;
        else
            v236 = false;
        end;

        if v236 then
            v231, v232, v233, v234 = placeOn(-Side);

            if v231 then
                Side = -Side;
            end;
        end;
    end;

    u137.Side = Side;

    if v231 then
        return v231, v232, Side, v233, v234;
    end;

    return nil;
end;

local function placeLine(p237, p238) -- Line: 1244
    -- upvalues: u134 (ref), ScreenInfo (copy)
    local v239 = p238 - p237;
    local Magnitude = v239.Magnitude;
    local Line = u134.Line;
    local UDim2_fromOffset = UDim2.fromOffset;
    local v240 = 3 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret = math.floor(v240);
    Line.Size = UDim2_fromOffset(Magnitude, (math.max(1, math_floor_ret)));
    u134.Line.Position = UDim2.fromOffset((p237.X + p238.X) / 2, (p237.Y + p238.Y) / 2);
    local Line2 = u134.Line;
    local math_atan2_ret = math.atan2(v239.Y, v239.X);
    Line2.Rotation = math.deg(math_atan2_ret);
    u134.Line.Visible = Magnitude > 1;

    if u134.Dot then
        u134.Dot.Position = UDim2.fromOffset(p238.X, p238.Y);
        u134.Dot.Visible = true;
    end;
end;

local function stepPlace() -- Line: 1264
    -- upvalues: u134 (ref), u137 (ref), findPlace (copy), u139 (ref), u132 (ref), placeLine (copy)
    if not (u134 and u137) then
        return;
    end;

    local v241, v242, _, v243 = findPlace(false);

    if not v241 then
        u134.Panel.Visible = false;
        u134.Line.Visible = false;

        if u134.Dot then
            u134.Dot.Visible = false;
        end;

        return;
    end;

    local v244;

    if u139 and u132 > 0 then
        local v245 = (os.clock() - u139.Start) / u132;
        v244 = math.clamp(v245, 0, 1);
    else
        v244 = 1;
    end;

    local v246 = 1 - (1 - v244) * (1 - v244);
    u134.Panel.Visible = true;

    if v244 < 1 then
        u134.Panel.Scale.Scale = v246 * 0.9 + 0.1;
        local v247 = u139.From:Lerp(v241, v246);
        u134.Panel.Position = UDim2.fromOffset(v247.X, v247.Y);
        u134.Line.Visible = false;

        if u134.Dot then
            u134.Dot.Visible = false;
        end;
    else
        u139 = nil;
        u134.Panel.Scale.Scale = 1;
        u134.Panel.Position = UDim2.fromOffset(v241.X, v241.Y);
        placeLine(v243, v242);
    end;
end;

function u1.HideBox() -- Line: 1307
    -- upvalues: u135 (ref), u136 (ref), u137 (ref), u139 (ref), u140 (ref), u134 (ref)
    u135 = nil;
    u136 = nil;
    u137 = nil;
    u139 = nil;

    if u140 then
        u140:Disconnect();
        u140 = nil;
    end;

    if not u134 then
        return;
    end;

    u134.Panel:Destroy();
    u134.Line:Destroy();

    if u134.Dot then
        u134.Dot:Destroy();
    end;

    u134 = nil;
end;

function u1.GetBoxPlace() -- Line: 1324
    -- upvalues: u134 (ref), u137 (ref), findPlace (copy)
    if not (u134 and u137) then
        return nil;
    end;

    local v248, _, v249, _, v250 = findPlace(false);

    return v248 and {
        Center = v248,
        Width = u134.Width,
        Height = u134.Height,
        Side = v249,
        Beside = v250
    } or nil;
end;

function u1.SetBoxCompanion(p251) -- Line: 1343
    -- upvalues: u141 (ref)
    if p251 and (type(p251.Width) == "number" and type(p251.Height) == "number") then
        u141 = {
            Width = p251.Width,
            Height = p251.Height
        };

        return;
    end;

    u141 = nil;
end;

function u1.BoxIsClear(p252, p253, p254) -- Line: 1359
    -- upvalues: rectIsClear (copy), getKeepOut (copy)
    return rectIsClear(p252, p253, p254, (getKeepOut()));
end;

function u1.LineIsClear(p255, p256) -- Line: 1369
    -- upvalues: lineIsClear (copy), getKeepOut (copy)
    return lineIsClear(p255, p256, (getKeepOut()));
end;

function u1.ShowBox(p257, p258, p259, p260) -- Line: 1379
    -- upvalues: u138 (ref), u130 (copy), HiveCombos (copy), u127 (ref), u1 (copy), u135 (ref), u136 (ref), u134 (ref), getGui (copy), HiveComboInfoBox (copy), u131 (ref), Color3_fromRGB_ret2 (copy), ScreenInfo (copy), u2 (ref), u11 (copy), u137 (ref), findPlace (copy), u139 (ref), u132 (ref), u140 (ref), RunService (copy), stepPlace (copy)
    if p260 then
        u138 = os.clock() + p260;
    end;

    local v261 = u130[p257];
    local v262 = p258 and p258.Name and HiveCombos.Get(p258.Name);

    if not (u127 and (v261 and v262)) then
        u1.HideBox();

        return;
    end;

    if u135 == p258 and (u136 == p257 and u134) then
        return;
    end;

    local v263 = getGui();

    if not v263 then
        u1.HideBox();

        return;
    end;

    u1.HideBox();
    local v264 = HiveComboInfoBox.Make(v262, {
        Locked = p258.Locked,
        Scale = u131
    });
    v264.Obj.ZIndex = 3;
    v264.Obj.Visible = false;
    v264.Obj.Parent = v263;
    local Color = HiveComboInfoBox.GetColor(v262);

    local function addEdge(p265) -- Line: 1422
        -- upvalues: Color3_fromRGB_ret2 (ref), ScreenInfo (ref)
        local UIStroke = Instance.new("UIStroke");
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Color = Color3_fromRGB_ret2;
        local v266 = 1 * ScreenInfo.GetTileScale() + 0.5;
        local math_floor_ret = math.floor(v266);
        UIStroke.Thickness = math.max(1, math_floor_ret);
        UIStroke.Parent = p265;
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
    local v267 = 1 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret = math.floor(v267);
    UIStroke.Thickness = math.max(1, math_floor_ret);
    UIStroke.Parent = Frame;
    Frame.Parent = v263;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Dot";
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.BackgroundColor3 = Color;
    Frame2.BorderSizePixel = 0;
    local UDim2_fromOffset = UDim2.fromOffset;
    local v268 = 9 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret2 = math.floor(v268);
    local math_max_ret = math.max(1, math_floor_ret2);
    local v269 = 9 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret3 = math.floor(v269);
    Frame2.Size = UDim2_fromOffset(math_max_ret, (math.max(1, math_floor_ret3)));
    Frame2.Visible = false;
    Frame2.ZIndex = 2;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.5, 0);
    UICorner.Parent = Frame2;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke2.Color = Color3_fromRGB_ret2;
    local v270 = 1 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret4 = math.floor(v270);
    UIStroke2.Thickness = math.max(1, math_floor_ret4);
    UIStroke2.Parent = Frame2;
    Frame2.Parent = v263;
    u134 = {
        Panel = v264.Obj,
        Width = v264.Width,
        Height = v264.Height,
        Line = Frame,
        Dot = Frame2
    };
    local Metrics = v261.Metrics;
    local SlotHeight = HiveCombos.GetSlotHeight(1, 1);
    local v271 = Metrics.CellFront + 0.15 + u2;
    local v272 = {};

    for _, v in ipairs(p258.Slots) do
        local v273 = (HiveCombos.GetSlotHeight(v[1], v[2]) - SlotHeight) * Metrics.HalfRow;
        local Position = (v261.Origin * CFrame.new((v[1] - 1) * Metrics.ColumnStep, v273, v271)).Position;
        table.insert(v272, Position);
    end;

    local v274 = {};
    local v275 = v261.Origin.RightVector * (Metrics.ColumnStep * 0.6666666666666666);
    local Cells = p257:FindFirstChild("Cells");

    if Cells then
        for _, child in ipairs(Cells:GetChildren()) do
            if child:IsA("PVInstance") then
                local Position = child:GetPivot().Position;
                table.insert(v274, Position - v275);
                table.insert(v274, Position + v275);
            end;
        end;
    end;

    if #v274 <= 0 then
        for _, v in ipairs(v272) do
            table.insert(v274, v - v275);
            table.insert(v274, v + v275);
        end;
    end;

    local v276 = Metrics.ColumnStep / 3;
    local HalfRow = Metrics.HalfRow;
    local math_clamp_ret = math.clamp(1 - 0.48 / HalfRow, 0.3, 0.95);
    local v277 = {};

    for _, v in ipairs(p258.Slots) do
        local v278 = (v[1] - 1) * Metrics.ColumnStep;
        local v279 = (HiveCombos.GetSlotHeight(v[1], v[2]) - SlotHeight) * Metrics.HalfRow;

        for _, v2 in ipairs(u11) do
            local Position = (v261.Origin * CFrame.new(v278 + v2[1] * v276 * math_clamp_ret, v279 + v2[2] * HalfRow * math_clamp_ret, v271)).Position;
            table.insert(v277, Position);
        end;
    end;

    u137 = {
        Side = nil,
        Slots = v272,
        Edges = v274,
        Corners = v277
    };
    u135 = p258;
    u136 = p257;
    findPlace(true);
    u139 = nil;

    if p259 and u132 > 0 then
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            workspace_CurrentCamera = workspace_CurrentCamera:WorldToViewportPoint(p259);
        end;

        if workspace_CurrentCamera and workspace_CurrentCamera.Z > 0 then
            u139 = {
                Start = os.clock(),
                From = Vector2.new(workspace_CurrentCamera.X, workspace_CurrentCamera.Y)
            };
        end;
    end;

    u140 = RunService.RenderStepped:Connect(function() -- Line: 1522
        -- upvalues: stepPlace (ref), u1 (ref)
        local success, result = pcall(stepPlace);

        if not success then
            warn("HiveComboBorders could not place the box: " .. tostring(result));
            u1.HideBox();
        end;
    end);
    stepPlace();
end;

function u1.GetComboAt(p280, p281) -- Line: 1535
    -- upvalues: Players (copy), RaycastParams_new_ret (copy), u130 (copy), HiveCombos (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return nil;
    end;

    local v282 = {};
    local Bees = workspace:FindFirstChild("Bees");

    if Bees then
        table.insert(v282, Bees);
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer and LocalPlayer.Character then
        table.insert(v282, LocalPlayer.Character);
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v282;
    local v283 = workspace_CurrentCamera:ViewportPointToRay(p280, p281);
    local v284 = workspace:Raycast(v283.Origin, v283.Direction * 150, RaycastParams_new_ret);

    if not v284 then
        return nil;
    end;

    local Parent = v284.Instance.Parent;
    local v285;

    if Parent then
        v285 = Parent.Parent;
    else
        v285 = Parent;
    end;

    local v286;

    if v285 then
        v286 = v285.Parent;
    else
        v286 = v285;
    end;

    local v287;

    if v286 then
        v287 = u130[v286];
    else
        v287 = v286;
    end;

    if not v287 or v285.Name ~= "Cells" then
        return nil;
    end;

    local CellX = Parent:FindFirstChild("CellX");
    local CellY = Parent:FindFirstChild("CellY");

    if not (CellX and (CellY and (CellX:IsA("IntValue") and CellY:IsA("IntValue")))) then
        return nil;
    end;

    local v288 = HiveCombos.FindAt(v287.Active, CellX.Value, CellY.Value) or HiveCombos.FindAt(v287.Locked, CellX.Value, CellY.Value);

    if v288 then
        return v286, v288, v284.Position;
    end;

    return nil;
end;

local u289 = false;
local u290 = nil;

local function lookUnderMouse() -- Line: 1590
    -- upvalues: u138 (ref), UserInputService (copy), u130 (copy), u289 (ref), rectIsClear (copy), getKeepOut (copy), u1 (copy), u290 (ref)
    if os.clock() < u138 then
        return;
    end;

    local v291 = nil;
    local v292 = nil;
    local v293 = nil;

    if UserInputService.MouseEnabled and (next(u130) ~= nil and not (u289 or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1))) then
        local MouseLocation = UserInputService:GetMouseLocation();

        if rectIsClear(MouseLocation, 0, 0, (getKeepOut())) then
            v291, v292, v293 = u1.GetComboAt(MouseLocation.X, MouseLocation.Y);
        end;
    end;

    if v292 then
        if u290 == v292 then
            u1.ShowBox(v291, v292, v293);
        end;

        u290 = v292;

        return;
    end;

    u290 = nil;
    u1.HideBox();
end;

local function startBox() -- Line: 1626
    -- upvalues: RunService (copy), lookUnderMouse (copy), UserInputService (copy), u289 (ref), GuiService (copy), u1 (copy), u138 (ref)
    local u294 = 0;
    RunService.Heartbeat:Connect(function(p295) -- Line: 1630
        -- upvalues: u294 (ref), lookUnderMouse (ref)
        u294 = u294 + p295;

        if u294 < 0.1 then
            return;
        end;

        u294 = 0;
        local success, result = pcall(lookUnderMouse);

        if not success then
            warn("HiveComboBorders could not look under the mouse: " .. tostring(result));
        end;
    end);
    UserInputService.InputChanged:Connect(function(p296, p297) -- Line: 1643
        -- upvalues: u289 (ref)
        if p296.UserInputType == Enum.UserInputType.MouseMovement then
            u289 = p297;
        end;
    end);
    UserInputService.TouchTapInWorld:Connect(function(u298, p299) -- Line: 1650
        -- upvalues: GuiService (ref), u1 (ref), u138 (ref), UserInputService (ref)
        if p299 then
            return;
        end;

        local success, result = pcall(function() -- Line: 1654
            -- upvalues: GuiService (ref), u1 (ref), u298 (copy), u138 (ref), UserInputService (ref)
            local GuiInset = GuiService:GetGuiInset();
            local ComboAt, v300, v301 = u1.GetComboAt(u298.X + GuiInset.X, u298.Y + GuiInset.Y);

            if not v300 then
                u138 = 0;
                u1.HideBox();

                return;
            end;

            u1.ShowBox(ComboAt, v300, v301);
            local u302 = os.clock() + 3;
            u138 = u302;
            task.delay(3, function() -- Line: 1671
                -- upvalues: u138 (ref), u302 (copy), UserInputService (ref), u1 (ref)
                if u138 == u302 and not UserInputService.MouseEnabled then
                    u1.HideBox();
                end;
            end);
        end);

        if not success then
            warn("HiveComboBorders could not show a tapped combo: " .. tostring(result));
        end;
    end);
end;

local function measure(p303) -- Line: 1692
    local Cells = p303:FindFirstChild("Cells");
    local v304;

    if Cells then
        v304 = Cells:FindFirstChild("C1,1");
    else
        v304 = Cells;
    end;

    if not (v304 and v304:IsA("PVInstance")) then
        return nil;
    end;

    local Pivot = v304:GetPivot();
    local v305 = {
        ColumnStep = 3.74,
        HalfRow = 1.76,
        CellFront = 1.185
    };
    local v306 = Cells:FindFirstChild("C2,1");

    if v306 and v306:IsA("PVInstance") then
        local X = Pivot:PointToObjectSpace(v306:GetPivot().Position).X;

        if X > 0.5 then
            v305.ColumnStep = X;
        end;
    end;

    local v307 = Cells:FindFirstChild("C1,2");

    if v307 and v307:IsA("PVInstance") then
        local Y = Pivot:PointToObjectSpace(v307:GetPivot().Position).Y;

        if Y > 0.5 then
            v305.HalfRow = Y / 2;
        end;
    end;

    if v304:IsA("Model") and v304.PrimaryPart then
        v305.CellFront = v304.PrimaryPart.Size.Z / 2;
    end;

    return Pivot, v305;
end;

local u308 = nil;
local u309 = {};

local function lowerSigns(p310) -- Line: 1733
    if p310.Lowered then
        return;
    end;

    p310.Lowered = true;

    for _, v in ipairs(p310.Connections) do
        v:Disconnect();
    end;

    for i, v in pairs(p310.Guis) do
        if i.Adornee == v then
            i.Adornee = nil;
        end;
    end;
end;

local function clear(p311) -- Line: 1753
    -- upvalues: u130 (copy), u136 (ref), u1 (copy), u309 (copy), lowerSigns (copy), u128 (copy)
    u130[p311] = nil;

    if u136 == p311 then
        u1.HideBox();
    end;

    local v312 = u309[p311];

    if v312 then
        u309[p311] = nil;
        lowerSigns(v312);
    end;

    local v313 = u128[p311];

    if v313 then
        u128[p311] = nil;
        v313:Destroy();
    end;
end;

local function namesKey(p314, p315) -- Line: 1776
    local v316 = {};

    for _, v in ipairs({ p314, p315 }) do
        for _, v2 in ipairs(v) do
            table.insert(v316, v2.Name or "?");
        end;

        table.insert(v316, "|");
    end;

    return table.concat(v316, ",");
end;

local function activeSlotsOf(p317, p318) -- Line: 1796
    local Attribute = p317:GetAttribute("HiveComboActiveSlots");

    if type(Attribute) ~= "string" then
        return nil;
    end;

    local string_match_ret, v319 = string.match(Attribute, "^(%-?%d+)|(.*)$");

    if not string_match_ret or tonumber(string_match_ret) ~= p318 then
        return nil;
    end;

    local v320 = {};

    for i, v in string.gmatch(v319, "(%d+)%.(%d+)") do
        v320[i .. "," .. v] = true;
    end;

    return v320;
end;

local function draw(u321) -- Line: 1819
    -- upvalues: u130 (copy), u136 (ref), u1 (copy), u309 (copy), lowerSigns (copy), u128 (copy), HiveCombos (copy), measure (copy), activeSlotsOf (copy), u2 (ref), u308 (ref), Color3_fromRGB_ret (copy), u127 (ref), namesKey (copy)
    u130[u321] = nil;

    if u136 == u321 then
        u1.HideBox();
    end;

    local v322 = u309[u321];

    if v322 then
        u309[u321] = nil;
        lowerSigns(v322);
    end;

    local v323 = u128[u321];

    if v323 then
        u128[u321] = nil;
        v323:Destroy();
    end;

    if not HiveCombos.Enabled then
        return;
    end;

    if not u321.Parent then
        return;
    end;

    local v324, u325, u326 = HiveCombos.DecodeShown(u321:GetAttribute("HiveCombos"));

    if not v324 then
        return;
    end;

    if #u325 + #u326 <= 0 then
        return;
    end;

    local Owner = u321:FindFirstChild("Owner");
    local v327 = Owner and Owner:IsA("ObjectValue") and Owner.Value;

    if not (v327 and (v327:IsA("Player") and v327.UserId == v324)) then
        return;
    end;

    local u328, u329 = measure(u321);

    if not u328 then
        return;
    end;

    local u330 = activeSlotsOf(u321, v324);
    local Model = Instance.new("Model");
    Model.Name = u321.Name;
    local Cells = u321:FindFirstChild("Cells");
    local u331 = {
        Guis = {},
        Connections = {}
    };
    local u332 = {};
    local u333 = u329.CellFront + 0.15 + u2 + 0.05;

    local function signsIn(p334, p335) -- Line: 1852
        -- upvalues: u332 (copy), Cells (copy), u328 (copy), u308 (ref), u321 (copy), u331 (copy), u333 (copy), Model (copy)
        local v336 = p334[1] .. "," .. p334[2];
        local v337 = u332[v336];

        if not v337 then
            v337 = {
                Has = {},
                Signs = {}
            };
            u332[v336] = v337;
            local v338 = Cells and Cells:FindFirstChild("C" .. v336);

            if v338 and v338:IsA("PVInstance") then
                local v339 = u328:PointToObjectSpace(v338:GetPivot().Position);

                for _, child in ipairs(v338:GetChildren()) do
                    local v340;

                    if child.Name == "LevelPart" then
                        v340 = child:IsA("BasePart") and child:FindFirstChildWhichIsA("SurfaceGui");
                    else
                        v340 = false;
                    end;

                    if v340 then
                        local v341 = u328:PointToObjectSpace(child.Position);
                        v337.Has[v341.X < v339.X and "Level" or "Status"] = true;
                        table.insert(v337.Signs, {
                            Part = child,
                            Gui = v340,
                            At = v341
                        });
                    end;
                end;

                local function changed(p342) -- Line: 1878
                    -- upvalues: u308 (ref), u321 (ref)
                    if p342.Name == "LevelPart" then
                        u308(u321);
                    end;
                end;

                table.insert(u331.Connections, v338.ChildAdded:Connect(changed));
                table.insert(u331.Connections, v338.ChildRemoved:Connect(changed));
            end;
        end;

        if p335 and not v337.InFront then
            v337.InFront = true;

            for _, v in ipairs(v337.Signs) do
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
                Part.CFrame = v.Part.CFrame + u328:VectorToWorldSpace((Vector3.new(0, 0, u333 - v.At.Z)));
                Part.Parent = Model;
                v.Gui.Adornee = Part;
                u331.Guis[v.Gui] = Part;
            end;
        end;

        return v337.Has;
    end;

    local function u350(p343, p344) -- Line: 1914
        -- upvalues: HiveCombos (ref), signsIn (copy), u330 (copy), u1 (ref), u328 (copy), Color3_fromRGB_ret (ref), u329 (copy), Model (copy)
        for _, v in ipairs(p343) do
            v.Locked = p344;
            local v345 = v.Name and HiveCombos.Get(v.Name);
            local v346 = v;
            local v347 = {};

            for i, v2 in ipairs(v.Slots) do
                v347[i] = signsIn(v2, not p344);
            end;

            local v348;

            if u330 and not p344 then
                v348 = {};

                for i, v2 in ipairs(v346.Slots) do
                    v348[i] = u330[v2[1] .. "," .. v2[2]] == true;
                end;
            else
                v348 = nil;
            end;

            local v349 = u1.Build(u328, v346.Slots, v345 and v345.Color or (v346.Color or Color3_fromRGB_ret), p344, u329, v347, v348);
            v349.Name = v346.Name or "Combo";
            v349.Parent = Model;
        end;
    end;

    local success, result = pcall(function() -- Line: 1945
        -- upvalues: u350 (copy), u325 (copy), u326 (copy)
        u350(u325, false);
        u350(u326, true);
    end);

    if not success then
        lowerSigns(u331);
        Model:Destroy();
        error(result, 0);
    end;

    Model.Destroying:Connect(function() -- Line: 1958
        -- upvalues: lowerSigns (ref), u331 (copy)
        lowerSigns(u331);
    end);
    Model.Parent = u127;
    u128[u321] = Model;
    u309[u321] = u331;
    u130[u321] = {
        Active = u325,
        Locked = u326,
        Origin = u328,
        Metrics = u329,
        NamesKey = namesKey(u325, u326)
    };
end;

u308 = function(u351) -- Line: 1970, Name: queue
    -- upvalues: u129 (copy), draw (copy)
    if u129[u351] then
        return;
    end;

    u129[u351] = true;
    task.defer(function() -- Line: 1977
        -- upvalues: u129 (ref), u351 (copy), draw (ref)
        u129[u351] = nil;
        local success, result = pcall(draw, u351);

        if not success then
            warn("HiveComboBorders could not draw " .. tostring(u351) .. ": " .. tostring(result));
        end;
    end);
end;

local function watch(u352) -- Line: 1988
    -- upvalues: u308 (ref)
    u352:GetAttributeChangedSignal("HiveCombos"):Connect(function() -- Line: 1990
        -- upvalues: u308 (ref), u352 (copy)
        u308(u352);
    end);
    u352:GetAttributeChangedSignal("HiveComboActiveSlots"):Connect(function() -- Line: 1995
        -- upvalues: u308 (ref), u352 (copy)
        u308(u352);
    end);

    local function watchOwner(p353) -- Line: 1999
        -- upvalues: u308 (ref), u352 (copy)
        if p353.Name == "Owner" and p353:IsA("ObjectValue") then
            p353:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 2001
                -- upvalues: u308 (ref), u352 (ref)
                u308(u352);
            end);
        end;
    end;

    for _, child in ipairs(u352:GetChildren()) do
        watchOwner(child);
    end;

    u352.ChildAdded:Connect(function(p354) -- Line: 2011
        -- upvalues: watchOwner (copy), u308 (ref), u352 (copy)
        watchOwner(p354);
        u308(u352);
    end);
    u352.DescendantAdded:Connect(function(p355) -- Line: 2017
        -- upvalues: u308 (ref), u352 (copy)
        local Name = p355.Name;

        if Name == "C1,1" or (Name == "C2,1" or Name == "C1,2") then
            u308(u352);
        end;
    end);
    u308(u352);
end;

function u1.Init(p356, p357) -- Line: 2029
    -- upvalues: u127 (ref), startBox (copy), watch (copy), HiveCombos (copy), u130 (copy), namesKey (copy), u308 (ref), HiveComboTuning (copy), readTuning (copy), u1 (copy), u136 (ref), u309 (copy), lowerSigns (copy), u128 (copy), u129 (copy)
    if u127 then
        return;
    end;

    u127 = Instance.new("Folder");
    u127.Name = "HiveComboBorders";
    u127.Parent = p357 or workspace;
    local u358 = p356 or workspace:WaitForChild("Honeycombs");
    startBox();

    for _, child in ipairs(u358:GetChildren()) do
        watch(child);
    end;

    u358.ChildAdded:Connect(watch);

    if HiveCombos.Changed then
        HiveCombos.Changed:Connect(function(p359) -- Line: 2057
            -- upvalues: u358 (ref), u130 (ref), HiveCombos (ref), namesKey (ref), u308 (ref)
            if not (p359 and (p359.Names or p359.Defs)) then
                return;
            end;

            for _, child in ipairs(u358:GetChildren()) do
                local v360 = u130[child];
                local v361, v362, v363 = HiveCombos.DecodeShown(child:GetAttribute("HiveCombos"));

                if v361 and (v360 and namesKey(v362, v363) ~= v360.NamesKey) then
                    u308(child);
                end;
            end;
        end);
    end;

    HiveComboTuning.Changed:Connect(function() -- Line: 2073
        -- upvalues: readTuning (ref), u1 (ref), u358 (ref), u308 (ref)
        readTuning();
        u1.HideBox();

        for _, child in ipairs(u358:GetChildren()) do
            u308(child);
        end;
    end);
    u358.ChildRemoved:Connect(function(p364) -- Line: 2081
        -- upvalues: u130 (ref), u136 (ref), u1 (ref), u309 (ref), lowerSigns (ref), u128 (ref), u129 (ref)
        u130[p364] = nil;

        if u136 == p364 then
            u1.HideBox();
        end;

        local v365 = u309[p364];

        if v365 then
            u309[p364] = nil;
            lowerSigns(v365);
        end;

        local v366 = u128[p364];

        if v366 then
            u128[p364] = nil;
            v366:Destroy();
        end;

        u129[p364] = nil;
    end);
end;

return u1;