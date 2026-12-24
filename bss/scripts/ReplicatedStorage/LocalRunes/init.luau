-- Decompiled with Potassium's decompiler.

local u1 = {};
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Runes = require(game.ReplicatedStorage.Runes);
local RuneBuilder = require(game.ReplicatedStorage.Runes.RuneBuilder);
local HiveCombos = require(game.ReplicatedStorage.HiveCombos);
local Config = Runes.Config;
local u2 = false;
local u3 = 0;
local u4 = nil;
local u5 = false;
local u6 = {};
local u7 = {};

local function cooldownLeft(p8) -- Line: 104
    -- upvalues: Runes (copy)
    return Runes.GetCooldownLeft(p8.LastUsed, p8.Cooldown);
end;

local function wantSealed(p9) -- Line: 110
    -- upvalues: Runes (copy)
    return p9.Closed and true or Runes.GetCooldownLeft(p9.LastUsed, p9.Cooldown) > 0;
end;

local function tween(p10, p11, p12, p13, p14) -- Line: 117
    -- upvalues: TweenService (copy)
    TweenService:Create(p10, TweenInfo.new(p11, p12, p13), p14):Play();
end;

local function place(p15, p16, p17, p18) -- Line: 122
    -- upvalues: u7 (copy), Runes (copy), RuneBuilder (copy), TweenService (copy), u4 (ref)
    if p15.Model then
        u7[p15.Model] = nil;
        p15.Model:Destroy();
        p15.Model = nil;
    end;

    p15.Entry = p16;
    p15.Sealed = p17;
    p15.SealRest = {};
    p15.SealRun = (p15.SealRun or 0) + 1;
    local v19 = Runes.ShapeFromKey(p16.Shape);

    if not v19 then
        return;
    end;

    local v20 = RuneBuilder.Build(v19, {
        Name = "Rune" .. tostring(p16.ID),
        Scale = p16.Scale,
        CFrame = p16.CFrame,
        Sealed = p17
    });
    v20:SetAttribute("ID", p16.ID);

    for _, v in ipairs(RuneBuilder.GetSealParts(v20)) do
        p15.SealRest[v] = v.CFrame;
    end;

    if p18 and p18 > 0 then
        local SeenParts = RuneBuilder.GetSeenParts(v20);

        if p17 then
            for _, v in ipairs(RuneBuilder.GetSealParts(v20)) do
                table.insert(SeenParts, v);
            end;
        end;

        for _, v in ipairs(SeenParts) do
            v.Transparency = 1;
            TweenService:Create(v, TweenInfo.new(p18, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Transparency = 0
            }):Play();
        end;
    end;

    v20.Parent = u4;
    p15.Model = v20;
    u7[v20] = p15;
end;

local function remove(p21) -- Line: 178
    -- upvalues: u7 (copy), u6 (copy)
    if p21.Model then
        u7[p21.Model] = nil;
        p21.Model:Destroy();
        p21.Model = nil;
    end;

    u6[p21.ID] = nil;
end;

local function setSeal(u22, p23, p24) -- Line: 191
    -- upvalues: RuneBuilder (copy), Config (copy), TweenService (copy)
    u22.Sealed = p23;
    local Model = u22.Model;

    if not Model then
        return;
    end;

    u22.SealRun = (u22.SealRun or 0) + 1;
    local SealRun = u22.SealRun;
    local SealParts = RuneBuilder.GetSealParts(Model);
    local u25 = u22.SealRest or {};

    local function atRest(p26) -- Line: 210
        -- upvalues: SealParts (copy), u25 (copy), Config (ref)
        for _, v in ipairs(SealParts) do
            if u25[v] then
                v.CFrame = u25[v];
            end;

            v.Color = Config.SEAL_COLOR;
            v.Material = Config.SEAL_MATERIAL;

            if p26 then
                v.Transparency = p26;
            end;
        end;
    end;

    if p24 then
        for _, v in ipairs(SealParts) do
            TweenService:Create(v, TweenInfo.new(0, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                Transparency = p23 and 0 or 1
            }):Play();
        end;

        atRest(p23 and 0 or 1);

        return;
    end;

    if p23 then
        for _, v in ipairs(SealParts) do
            if u25[v] then
                v.CFrame = u25[v];
            end;

            v.Color = Config.SEAL_COLOR;
            v.Material = Config.SEAL_MATERIAL;
        end;

        for _, v in ipairs(SealParts) do
            TweenService:Create(v, TweenInfo.new(Config.FADE_TIME, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Transparency = 0
            }):Play();
        end;

        return;
    end;

    for _, v in ipairs(SealParts) do
        v.Material = Enum.Material.Neon;
        local v27 = {
            Color = Config.UNSEAL_GLOW_COLOR
        };
        TweenService:Create(v, TweenInfo.new(Config.UNSEAL_GLOW_TIME, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v27):Play();
    end;

    task.delay(Config.UNSEAL_GLOW_TIME, function() -- Line: 246
        -- upvalues: u22 (copy), SealRun (copy), Model (copy), Config (ref), SealParts (copy), u25 (copy), TweenService (ref), atRest (copy)
        if u22.SealRun ~= SealRun or not Model.Parent then
            return;
        end;

        local v28 = u22.Entry.CFrame.ZVector * Config.UNSEAL_LIFT;

        for _, v in ipairs(SealParts) do
            local v29 = {
                Transparency = 1,
                CFrame = (u25[v] or v.CFrame) + v28
            };
            TweenService:Create(v, TweenInfo.new(Config.UNSEAL_TIME, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v29):Play();
        end;

        task.delay(Config.UNSEAL_TIME + 0.05, function() -- Line: 261
            -- upvalues: u22 (ref), SealRun (ref), Model (ref), atRest (ref)
            if u22.SealRun ~= SealRun or not Model.Parent then
                return;
            end;

            atRest(1);
        end);
    end);
end;

local function refreshSeal(p30, p31) -- Line: 271
    -- upvalues: Runes (copy), setSeal (copy)
    if p30.Hold or not p30.Model then
        return;
    end;

    if p30.Entry.Busy then
        return;
    end;

    local Entry = p30.Entry;
    local v32 = Entry.Closed and true or Runes.GetCooldownLeft(Entry.LastUsed, Entry.Cooldown) > 0;

    if p30.Sealed ~= v32 then
        setSeal(p30, v32, p31);
    end;
end;

local function isEntry(p33) -- Line: 289
    -- upvalues: Runes (copy)
    local v34;

    if type(p33) == "table" and (type(p33.ID) == "number" and (typeof(p33.CFrame) == "CFrame" and type(p33.Shape) == "string")) then
        v34 = Runes.ShapeFromKey(p33.Shape) ~= nil;
    else
        v34 = false;
    end;

    return v34;
end;

local function applyEntry(p35) -- Line: 295
    -- upvalues: u6 (copy), place (copy), Runes (copy), setSeal (copy)
    local v36 = u6[p35.ID];

    if not v36 then
        local v37 = {
            ID = p35.ID
        };
        u6[p35.ID] = v37;
        local v38 = not p35.Busy and (p35.Closed and true or Runes.GetCooldownLeft(p35.LastUsed, p35.Cooldown) > 0);
        place(v37, p35, v38);

        return;
    end;

    v36.Gone = nil;

    if v36.Hold then
        v36.Waiting = p35;

        return;
    end;

    local Entry = v36.Entry;

    if v36.Model and (Entry.Shape == p35.Shape and (Entry.Scale == p35.Scale and Entry.CFrame == p35.CFrame)) then
        v36.Entry = p35;

        if not v36.Hold then
            if not v36.Model then
                return;
            end;

            if v36.Entry.Busy then
                return;
            end;

            local Entry2 = v36.Entry;
            local v39 = Entry2.Closed and true or Runes.GetCooldownLeft(Entry2.LastUsed, Entry2.Cooldown) > 0;

            if v36.Sealed ~= v39 then
                setSeal(v36, v39, false);
            end;
        end;

        return;
    end;

    local v40 = not p35.Busy and (p35.Closed and true or Runes.GetCooldownLeft(p35.LastUsed, p35.Cooldown) > 0);
    place(v36, p35, v40);
end;

local function endHold(p41) -- Line: 329
    -- upvalues: u7 (copy), u6 (copy), applyEntry (copy), Runes (copy), setSeal (copy)
    p41.Hold = nil;
    local Waiting = p41.Waiting;
    p41.Waiting = nil;

    if p41.Gone then
        if p41.Model then
            u7[p41.Model] = nil;
            p41.Model:Destroy();
            p41.Model = nil;
        end;

        u6[p41.ID] = nil;

        return;
    end;

    if Waiting then
        applyEntry(Waiting);

        return;
    end;

    if not p41.Hold then
        if not p41.Model then
            return;
        end;

        if p41.Entry.Busy then
            return;
        end;

        local Entry = p41.Entry;
        local v42 = Entry.Closed and true or Runes.GetCooldownLeft(Entry.LastUsed, Entry.Cooldown) > 0;

        if p41.Sealed ~= v42 then
            setSeal(p41, v42, false);
        end;
    end;
end;

local function onList(p43) -- Line: 349
    -- upvalues: u5 (ref), Runes (copy), applyEntry (copy), u6 (copy), u7 (copy)
    if type(p43) ~= "table" then
        return;
    end;

    u5 = true;
    local v44 = {};

    for _, v in ipairs(p43) do
        local v45;

        if type(v) == "table" and (type(v.ID) == "number" and (typeof(v.CFrame) == "CFrame" and type(v.Shape) == "string")) then
            v45 = Runes.ShapeFromKey(v.Shape) ~= nil;
        else
            v45 = false;
        end;

        if v45 then
            v44[v.ID] = true;
            applyEntry(v);
        end;
    end;

    for i, v in pairs(u6) do
        if not v44[i] then
            if v.Hold then
                v.Gone = true;
            else
                if v.Model then
                    u7[v.Model] = nil;
                    v.Model:Destroy();
                    v.Model = nil;
                end;

                u6[v.ID] = nil;
            end;
        end;
    end;
end;

function u1.FindCombo(p46, p47) -- Line: 381
    -- upvalues: u7 (copy), Runes (copy), HiveCombos (copy)
    local v48 = u7[p47];

    if not v48 then
        return nil;
    end;

    local Hive = Runes.GetHive(p46);

    if not Hive then
        return nil;
    end;

    if type(HiveCombos.DecodeShown) ~= "function" then
        return nil;
    end;

    local v49, v50 = HiveCombos.DecodeShown(Hive:GetAttribute("HiveCombos"));

    if v49 == p46.UserId then
        return Runes.FindCombo(v50, v48.Entry.Shape);
    end;

    return nil;
end;

function u1.FindRune(p51) -- Line: 402
    -- upvalues: u2 (ref), Runes (copy), u6 (copy), Config (copy), u1 (copy)
    if not (u2 and Runes.Enabled) then
        return nil;
    end;

    local Character = p51.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    if not Character then
        return nil;
    end;

    local Position = Character.Position;
    local v52 = (1 / 0);
    local v53 = nil;

    for _, v in pairs(u6) do
        local Entry = v.Entry;

        if v.Model and not (v.Hold or (Entry.Busy or Entry.Closed and Runes.GetCooldownLeft(Entry.LastUsed, Entry.Cooldown) <= 0)) and Runes.IsInReach(Entry.CFrame.Position, Position) then
            local Magnitude = (Entry.CFrame.Position - Position).Magnitude;

            if Magnitude < v52 then
                v53 = v;
                v52 = Magnitude;
            end;
        end;
    end;

    if not v53 then
        return nil;
    end;

    if Config.BUTTON_SHOWN_WITHOUT_COMBO or u1.FindCombo(p51, v53.Model) then
        return v53.Model;
    end;

    return nil;
end;

local function changeLeftOf(p54, p55, p56) -- Line: 445
    -- upvalues: Runes (copy)
    if p56 then
        return nil;
    end;

    if Runes.GetHive(p54) then
        return Runes.GetChangeLeft(p55.Entry.SilentSince);
    end;

    return nil;
end;

function u1.GetButtonText(p57, p58) -- Line: 460
    -- upvalues: u7 (copy), u1 (copy), Runes (copy), Config (copy)
    local v59 = u7[p58];

    if not v59 then
        return "";
    end;

    local v60 = u1.FindCombo(p57, p58);
    local v61;

    if v60 or not Runes.GetHive(p57) then
        v61 = nil;
    else
        v61 = Runes.GetChangeLeft(v59.Entry.SilentSince);
    end;

    if v61 == 0 then
        return Config.TEXT_BUTTON_CHANGE;
    end;

    local TimeString = require(game.ReplicatedStorage.TimeString);
    local v62 = not v61 and "" or string.format(Config.TEXT_BUTTON_CHANGE_IN, TimeString((math.ceil(v61))));
    local Entry = v59.Entry;
    local CooldownLeft = Runes.GetCooldownLeft(Entry.LastUsed, Entry.Cooldown);

    if CooldownLeft > 0 then
        return string.format(Config.TEXT_BUTTON_COOLDOWN, TimeString((math.ceil(CooldownLeft)))) .. v62, "Red", true;
    end;

    if v60 then
        return Config.TEXT_BUTTON;
    end;

    return Config.TEXT_BUTTON_NO_COMBO .. v62, "Red", true;
end;

function u1.Press(p63, p64) -- Line: 501
    -- upvalues: u2 (ref), Runes (copy), u3 (ref), Config (copy), u7 (copy), u1 (copy)
    if not (u2 and Runes.Enabled) then
        return;
    end;

    if os.clock() - u3 < Config.PRESS_WAIT then
        return;
    end;

    local v65 = u7[p64];

    if not v65 then
        return;
    end;

    if v65.Hold or v65.Entry.Busy then
        return;
    end;

    local v66 = u1.FindCombo(p63, p64);
    local v67;

    if v66 or not Runes.GetHive(p63) then
        v67 = nil;
    else
        v67 = Runes.GetChangeLeft(v65.Entry.SilentSince);
    end;

    if v67 == 0 then
        u3 = os.clock();
        require(game.ReplicatedStorage.Events).ClientCall("RuneEvent", "Change", v65.ID);

        return;
    end;

    local Entry = v65.Entry;

    if Entry.Closed and true or Runes.GetCooldownLeft(Entry.LastUsed, Entry.Cooldown) > 0 then
        return;
    end;

    if not v66 then
        return;
    end;

    u3 = os.clock();
    require(game.ReplicatedStorage.Events).ClientCall("RuneEvent", "Press", v65.ID);
end;

local function viewOf(p68, p69, p70, p71) -- Line: 540
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v72 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
    local math_tan_ret = math.tan(v72);
    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local v73 = math_tan_ret * (ViewportSize.X / math.max(ViewportSize.Y, 1));
    local v74 = math.max(p69.Y / 2 / math_tan_ret, p69.X / 2 / v73) * p70;
    local math_max_ret = math.max(v74, p71 or 0);

    return CFrame.lookAt((p68 * CFrame.new(0, 0, math_max_ret)).Position, p68.Position);
end;

local function viewFrom(p75, p76, p77) -- Line: 562
    local math_rad_ret = math.rad(p77);
    local Position = (p75 * CFrame.new(0, math.sin(math_rad_ret) * p76, math.cos(math_rad_ret) * p76)).Position;

    return CFrame.lookAt(Position, p75.Position);
end;

local function playCamera(p78, p79, p80) -- Line: 575
    -- upvalues: viewOf (copy), Config (copy), Runes (copy)
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    local CFrame2 = workspace.CurrentCamera.CFrame;
    local Magnitude = (viewOf(p79, p80, Config.COMBO_VIEW_MARGIN, Config.COMBO_VIEW_MIN).Position - p79.Position).Magnitude;
    local v81 = Magnitude * Config.HIVE_VIEW_FURTHER;
    local _, v82 = Runes.GetSlotsPlace(p78, Runes.GetHiveSlots(p78));

    if v82 then
        local Magnitude2 = (viewOf(p79, v82, Config.HIVE_VIEW_MARGIN).Position - p79.Position).Magnitude;
        v81 = math.max(v81, Magnitude2);
    end;

    local math_rad_ret = math.rad(Config.HIVE_VIEW_ANGLE);
    local Position = (p79 * CFrame.new(0, math.sin(math_rad_ret) * v81, math.cos(math_rad_ret) * v81)).Position;
    local CFrame_lookAt_ret = CFrame.lookAt(Position, p79.Position);
    local math_rad_ret2 = math.rad(Config.COMBO_VIEW_ANGLE);
    local Position2 = (p79 * CFrame.new(0, math.sin(math_rad_ret2) * Magnitude, math.cos(math_rad_ret2) * Magnitude)).Position;
    local CFrame_lookAt_ret2 = CFrame.lookAt(Position2, p79.Position);
    local u83 = CameraTools.Cutscenes.ZoomDisplay(CFrame_lookAt_ret, CFrame_lookAt_ret, 0, Config.HIVE_HOLD + 0.5, false);
    task.delay(Config.HIVE_HOLD, function() -- Line: 607
        -- upvalues: u83 (copy), CameraTools (copy), CFrame_lookAt_ret (copy), CFrame_lookAt_ret2 (copy), Config (ref), CFrame2 (copy)
        u83:Destroy();
        CameraTools.Cutscenes.ZoomDisplay(CFrame_lookAt_ret, CFrame_lookAt_ret2, Config.ZOOM_TIME, Config.LAUNCH_AFTER_ZOOM + Config.CAMERA_AFTER_LAUNCH, false):DoOnComplete(function() -- Line: 615
            -- upvalues: CameraTools (ref), CFrame2 (ref)
            CameraTools.GetActiveCamera().CFrame = CFrame2;
        end);
    end);
end;

local function microCamera(p84, p85, p86, p87) -- Line: 624
    -- upvalues: Config (copy), viewOf (copy)
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    local CFrame2 = workspace.CurrentCamera.CFrame;
    local v88 = viewOf(p84, Vector2.new(math.max(p85.X, Config.MICRO_VIEW_WIDTH), (math.max(p85.Y, Config.MICRO_VIEW_HEIGHT))), p87 or Config.MICRO_VIEW_MARGIN);
    CameraTools.Cutscenes.ZoomDisplay(v88, v88, 0, p86, false):DoOnComplete(function() -- Line: 640
        -- upvalues: CameraTools (copy), CFrame2 (copy)
        CameraTools.GetActiveCamera().CFrame = CFrame2;
    end);
end;

local u89 = { 0, 1, 2 };
local u90 = { 0, -1, 1, -2, 2 };
local u91 = { 1, -1 };

local function firstInTheWay(p92, p93, p94) -- Line: 674
    local table_clone_ret = table.clone(p94);

    for i = 1, 8 do
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = table_clone_ret;
        local v95 = workspace:Raycast(p92, (p93 - p92) * 0.97, RaycastParams_new_ret);

        if not v95 then
            return nil;
        end;

        if v95.Instance.Transparency < 0.9 then
            return (v95.Position - p92).Magnitude;
        end;

        table.insert(table_clone_ret, v95.Instance);
        local _ = i;
    end;

    return nil;
end;

local function fieldView(p96, p97) -- Line: 703
    -- upvalues: u4 (ref), Players (copy), u89 (copy), u90 (copy), u91 (copy), Config (copy), firstInTheWay (copy)
    local FlowerZones = workspace:FindFirstChild("FlowerZones");

    if FlowerZones then
        if type(p96.Field) == "string" then
            FlowerZones = FlowerZones:FindFirstChild(p96.Field);
        else
            FlowerZones = false;
        end;
    end;

    if not (FlowerZones and FlowerZones:IsA("BasePart")) then
        return nil;
    end;

    local CFrame2 = p96.CFrame;
    local Vector3_new_ret = Vector3.new(CFrame2.ZVector.X, 0, CFrame2.ZVector.Z);

    if Vector3_new_ret.Magnitude < 0.05 then
        return nil;
    end;

    local Unit = Vector3_new_ret.Unit;
    local v98 = (Vector3.new(0, 1, 0)):Cross(Unit);
    local v99 = FlowerZones.CFrame * CFrame.new(0, FlowerZones.Size.Y / 2, 0);
    local Position = v99.Position;
    local v100 = {};

    for _, v in ipairs({ -1, 1 }) do
        local v101 = v;

        for _, v2 in ipairs({ -1, 1 }) do
            local Position2 = (v99 * CFrame.new(v101 * FlowerZones.Size.X / 2, 0, v2 * FlowerZones.Size.Z / 2)).Position;
            table.insert(v100, Position2);
        end;
    end;

    local v102 = {};

    for i = 1, 5 do
        local v103 = i;

        for i2 = 1, 5 do
            local Position2 = (v99 * CFrame.new(((v103 - 1) / 4 - 0.5) * FlowerZones.Size.X, 3, ((i2 - 1) / 4 - 0.5) * FlowerZones.Size.Z)).Position;
            table.insert(v102, Position2);
            local _ = i2;
        end;
    end;

    local v104 = (CFrame2.Position - Position):Dot(v98) >= 0 and 1 or -1;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v105 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
    local math_tan_ret = math.tan(v105);
    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local v106 = math_tan_ret * (ViewportSize.X / math.max(ViewportSize.Y, 1));
    local v107 = {};

    for _, v in ipairs({
        u4,
        workspace:FindFirstChild("Flowers"),
        workspace:FindFirstChild("Particles"),
        Players.LocalPlayer.Character
    }) do
        table.insert(v107, v);
    end;

    local Position2 = (CFrame2 * CFrame.new(0, 0, 1.5)).Position;
    local v108 = (1 / 0);
    local v109 = nil;

    for _, v in ipairs(u89) do
        local v110 = v;

        for _, v2 in ipairs(u90) do
            local v111 = v2;

            for _, v3 in ipairs(u91) do
                local v112 = Config.REVEAL_FIELD_TURN + Config.REVEAL_FIELD_TURN_STEP * v111;
                local v113 = Config.REVEAL_FIELD_PITCH + Config.REVEAL_FIELD_PITCH_STEP * v110;
                local v114;

                if v112 >= 0 and (v112 <= 85 and v113 <= 85) then
                    v114 = v112 > 0 and true or v3 == 1;
                else
                    v114 = false;
                end;

                if v114 and v108 > 0 then
                    local math_rad_ret = math.rad(v112);
                    local math_rad_ret2 = math.rad(v113);
                    local v115 = (Unit * math.cos(math_rad_ret) - v98 * (v104 * v3 * math.sin(math_rad_ret))) * math.cos(math_rad_ret2) + Vector3.new(0, 1, 0) * math.sin(math_rad_ret2);
                    local CFrame_lookAt_ret = CFrame.lookAt(Position + v115, Position);
                    local v116 = 0;

                    for _, v4 in ipairs({
                        CFrame2.Position,
                        v100[1],
                        v100[2],
                        v100[3],
                        v100[4]
                    }) do
                        local v117 = CFrame_lookAt_ret:VectorToObjectSpace(v4 - Position);
                        local v118 = math.abs(v117.X) / v106 + v117.Z;
                        local v119 = math.abs(v117.Y) / math_tan_ret + v117.Z;
                        v116 = math.max(v116, v118, v119);
                    end;

                    local v120 = v116 * Config.REVEAL_FIELD_MARGIN;
                    local CFrame_lookAt_ret2 = CFrame.lookAt(Position + v115 * v120, Position);
                    local Position3 = CFrame_lookAt_ret2.Position;
                    local v121 = 2 * v110 + math.abs(v111) * 1;

                    if firstInTheWay(Position3, Position2, v107) then
                        v121 = v121 + 10;
                    end;

                    if firstInTheWay(Position3, p97.Position, v107) then
                        v121 = v121 + 3;
                    end;

                    for _, v4 in ipairs(v102) do
                        if firstInTheWay(Position3, v4, v107) then
                            v121 = v121 + 1;
                        end;
                    end;

                    local v122 = v120 * Config.REVEAL_FIELD_NEAR;

                    for i = 1, 7 do
                        local v123 = i;

                        for i2 = 1, 7 do
                            local v124;

                            if firstInTheWay(Position3, Position3 + CFrame_lookAt_ret2:VectorToWorldSpace((Vector3.new(((v123 - 1) / 6 - 0.5) * 2 * v106, ((i2 - 1) / 6 - 0.5) * 2 * math_tan_ret, -1))).Unit * v122, v107) then
                                v121 = v121 + 1;
                                v124 = i2;
                            else
                                v124 = i2;
                            end;
                        end;
                    end;

                    if v121 < v108 then
                        v109 = CFrame_lookAt_ret2;
                        v108 = v121;
                    end;
                end;
            end;
        end;
    end;

    return v109;
end;

local function revealCamera(u125, u126, u127) -- Line: 850
    -- upvalues: Config (copy)
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    local CFrame2 = workspace.CurrentCamera.CFrame;
    local math_max_ret = math.max(Config.REVEAL_FIELD_HOLD, 0);

    local function moveIn() -- Line: 864
        -- upvalues: CameraTools (copy), u125 (copy), u126 (copy), Config (ref), u127 (copy), math_max_ret (copy), CFrame2 (copy)
        CameraTools.Cutscenes.ZoomDisplay(u125, u126, Config.REVEAL_ZOOM_TIME, math.max(u127 - math_max_ret - Config.REVEAL_ZOOM_TIME, 0), false):DoOnComplete(function() -- Line: 868
            -- upvalues: CameraTools (ref), CFrame2 (ref)
            CameraTools.GetActiveCamera().CFrame = CFrame2;
        end);
    end;

    if math_max_ret <= 0 then
        moveIn();

        return;
    end;

    local u128 = CameraTools.Cutscenes.ZoomDisplay(u125, u125, 0, math_max_ret + 0.5, false);
    task.delay(math_max_ret, function() -- Line: 883
        -- upvalues: u128 (copy), moveIn (copy)
        u128:Destroy();
        moveIn();
    end);
end;

local u129 = {};
local u130 = false;

local function runMicro(p131) -- Line: 897
    -- upvalues: u129 (copy), u130 (ref)
    table.insert(u129, p131);

    if u130 then
        return;
    end;

    u130 = true;
    task.spawn(function() -- Line: 904
        -- upvalues: u129 (ref), u130 (ref)
        while #u129 > 0 do
            local table_remove_ret = table.remove(u129, 1);
            local success, result = pcall(table_remove_ret);

            if not success then
                warn("Runes: a micro cutscene failed: " .. tostring(result));
            end;
        end;

        u130 = false;
    end);
end;

local function sizeOf(p132) -- Line: 921
    -- upvalues: Runes (copy), RuneBuilder (copy)
    local v133 = Runes.ShapeFromKey(p132.Shape);

    if v133 then
        return RuneBuilder.Outline(v133, p132.Scale).Size;
    end;

    return Vector2.new(0, 0);
end;

local function flash(p134) -- Line: 929
    -- upvalues: Config (copy)
    require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
        Pos = (p134.CFrame * CFrame.new(0, 0, 0.5)).Position,
        Dur = Config.MICRO_CHANGE,
        Radius = Config.MICRO_FLASH_RADIUS,
        Color = Config.MICRO_FLASH_COLOR
    });
end;

local function hideInterface() -- Line: 940
    -- upvalues: Config (copy), Players (copy)
    local StarterGui = game:GetService("StarterGui");
    local v135 = {};

    for _, v in ipairs(Config.REVEAL_UI_KEPT or {}) do
        v135[v] = true;
    end;

    local u136 = {};
    local v137 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v137 then
        for _, child in ipairs(v137:GetChildren()) do
            if child:IsA("ScreenGui") and (child.Enabled and not v135[child.Name]) then
                child.Enabled = false;
                table.insert(u136, child);
            end;
        end;
    end;

    local u138 = {};

    for _, v in ipairs(Enum.CoreGuiType:GetEnumItems()) do
        if v ~= Enum.CoreGuiType.All then
            local success, result = pcall(function() -- Line: 976
                -- upvalues: StarterGui (copy), v (copy)
                return StarterGui:GetCoreGuiEnabled(v);
            end);

            if success and (result and pcall(function() -- Line: 981
                -- upvalues: StarterGui (copy), v (copy)
                StarterGui:SetCoreGuiEnabled(v, false);
            end)) then
                table.insert(u138, v);
            end;
        end;
    end;

    local u139 = false;
    pcall(function() -- Line: 994
        -- upvalues: StarterGui (copy), u139 (ref)
        if StarterGui:GetCore("TopbarEnabled") == true then
            StarterGui:SetCore("TopbarEnabled", false);
            u139 = true;
        end;
    end);
    local u140 = false;

    return function() -- Line: 1003
        -- upvalues: u140 (ref), u136 (copy), u138 (copy), StarterGui (copy), u139 (ref)
        if u140 then
            return;
        end;

        u140 = true;

        for _, v in ipairs(u136) do
            if v.Parent then
                v.Enabled = true;
            end;
        end;

        for _, v in ipairs(u138) do
            pcall(function() -- Line: 1015
                -- upvalues: StarterGui (ref), v (copy)
                StarterGui:SetCoreGuiEnabled(v, true);
            end);
        end;

        if u139 then
            pcall(function() -- Line: 1021
                -- upvalues: StarterGui (ref)
                StarterGui:SetCore("TopbarEnabled", true);
            end);
        end;
    end;
end;

local function reveal(u141, p142) -- Line: 1031
    -- upvalues: Runes (copy), u6 (copy), u7 (copy), RuneBuilder (copy), Config (copy), viewOf (copy), fieldView (copy), hideInterface (copy), revealCamera (copy), microCamera (copy), place (copy), flash (copy), applyEntry (copy), setSeal (copy), u129 (copy), u130 (ref)
    local v143;

    if type(u141) == "table" and (type(u141.ID) == "number" and (typeof(u141.CFrame) == "CFrame" and type(u141.Shape) == "string")) then
        v143 = Runes.ShapeFromKey(u141.Shape) ~= nil;
    else
        v143 = false;
    end;

    if not v143 then
        return;
    end;

    local u144;

    if type(p142) == "table" then
        u144 = p142.Cut == true;
    else
        u144 = false;
    end;

    local u145 = u6[u141.ID];

    if not u145 then
        u145 = {
            ID = u141.ID,
            Entry = u141
        };
        u6[u141.ID] = u145;
    end;

    if u145.Model then
        u7[u145.Model] = nil;
        u145.Model:Destroy();
        u145.Model = nil;
    end;

    u145.Entry = u141;
    u145.Hold = true;
    u145.Gone = nil;
    table.insert(u129, function() -- Line: 1063
        -- upvalues: u141 (copy), Runes (ref), RuneBuilder (ref), Config (ref), viewOf (ref), u144 (copy), fieldView (ref), hideInterface (ref), revealCamera (ref), microCamera (ref), u145 (ref), place (ref), flash (ref), u7 (ref), u6 (ref), applyEntry (ref), setSeal (ref)
        local v146 = u141;
        local v147 = Runes.ShapeFromKey(v146.Shape);
        local v148;

        if v147 then
            v148 = RuneBuilder.Outline(v147, v146.Scale).Size;
        else
            v148 = Vector2.new(0, 0);
        end;

        local Vector2_new_ret = Vector2.new(math.max(v148.X, Config.MICRO_VIEW_WIDTH), (math.max(v148.Y, Config.MICRO_VIEW_HEIGHT)));
        local v149 = viewOf(u141.CFrame, Vector2_new_ret, Config.MICRO_VIEW_MARGIN);
        local v150 = nil;

        if Config.REVEAL_FIELD_VIEW and not u144 then
            local success, result = pcall(fieldView, u141, v149);

            if success then
                v150 = result;
            else
                warn("Runes: the view over the field could not be worked out: " .. tostring(result));
            end;
        end;

        local v151;

        if v150 then
            v151 = math.max(Config.REVEAL_FIELD_HOLD, 0) + Config.REVEAL_ZOOM_TIME + Config.REVEAL_BEFORE;
        else
            v151 = Config.MICRO_BEFORE;
        end;

        local v152 = v151 + Config.MICRO_CHANGE + Config.MICRO_AFTER;

        if Config.REVEAL_HIDES_UI then
            task.delay(v152, (hideInterface()));
        end;

        if v150 then
            revealCamera(v150, v149, v152);
        else
            microCamera(u141.CFrame, v148, v152);
        end;

        task.wait(v151);
        local v153 = u145.Waiting or u141;
        u145.Waiting = nil;
        place(u145, v153, v153.Closed and true or Runes.GetCooldownLeft(v153.LastUsed, v153.Cooldown) > 0, Config.MICRO_CHANGE);
        flash(v153);
        task.wait(Config.MICRO_CHANGE + Config.MICRO_AFTER);
        local v154 = u145;
        v154.Hold = nil;
        local Waiting = v154.Waiting;
        v154.Waiting = nil;

        if v154.Gone then
            if v154.Model then
                u7[v154.Model] = nil;
                v154.Model:Destroy();
                v154.Model = nil;
            end;

            u6[v154.ID] = nil;

            return;
        end;

        if Waiting then
            applyEntry(Waiting);

            return;
        end;

        if not v154.Hold then
            if not v154.Model then
                return;
            end;

            if v154.Entry.Busy then
                return;
            end;

            local Entry = v154.Entry;
            local v155 = Entry.Closed and true or Runes.GetCooldownLeft(Entry.LastUsed, Entry.Cooldown) > 0;

            if v154.Sealed ~= v155 then
                setSeal(v154, v155, false);
            end;
        end;
    end);

    if not u130 then
        u130 = true;
        task.spawn(function() -- Line: 904
            -- upvalues: u129 (ref), u130 (ref)
            while #u129 > 0 do
                local table_remove_ret = table.remove(u129, 1);
                local success, result = pcall(table_remove_ret);

                if not success then
                    warn("Runes: a micro cutscene failed: " .. tostring(result));
                end;
            end;

            u130 = false;
        end);
    end;
end;

local function transform(p156, u157) -- Line: 1115
    -- upvalues: u6 (copy), Runes (copy), RuneBuilder (copy), microCamera (copy), Config (copy), u7 (copy), TweenService (copy), place (copy), flash (copy), applyEntry (copy), setSeal (copy), u129 (copy), u130 (ref)
    local u158 = u6[p156];

    if not (u158 and (u158.Model and not u158.Hold)) then
        return;
    end;

    if type(u157) ~= "string" or not Runes.ShapeFromKey(u157) then
        return;
    end;

    u158.Hold = true;
    table.insert(u129, function() -- Line: 1130
        -- upvalues: u158 (copy), Runes (ref), RuneBuilder (ref), u157 (copy), microCamera (ref), Config (ref), u7 (ref), TweenService (ref), place (ref), flash (ref), u6 (ref), applyEntry (ref), setSeal (ref)
        local Entry = u158.Entry;
        local v159 = Runes.ShapeFromKey(Entry.Shape);
        local v160;

        if v159 then
            v160 = RuneBuilder.Outline(v159, Entry.Scale).Size;
        else
            v160 = Vector2.new(0, 0);
        end;

        local table_clone_ret = table.clone(u158.Entry);
        table_clone_ret.Shape = u157;
        local v161 = Runes.ShapeFromKey(table_clone_ret.Shape);
        local v162;

        if v161 then
            v162 = RuneBuilder.Outline(v161, table_clone_ret.Scale).Size;
        else
            v162 = Vector2.new(0, 0);
        end;

        microCamera(table_clone_ret.CFrame, Vector2.new(math.max(v160.X, v162.X), (math.max(v160.Y, v162.Y))), Runes.GetMicroTime());
        task.wait(Config.MICRO_BEFORE);

        if u158.Waiting then
            table_clone_ret = table.clone(u158.Waiting);
            table_clone_ret.Shape = u157;
        end;

        local Model = u158.Model;

        if Model then
            u7[Model] = nil;
            u158.Model = nil;

            for _, descendant in ipairs(Model:GetDescendants()) do
                if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                    TweenService:Create(descendant, TweenInfo.new(Config.MICRO_CHANGE, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play();
                end;
            end;

            task.delay(Config.MICRO_CHANGE + 0.05, function() -- Line: 1163
                -- upvalues: Model (copy)
                Model:Destroy();
            end);
        end;

        local v163 = not table_clone_ret.Busy and (table_clone_ret.Closed and true or Runes.GetCooldownLeft(table_clone_ret.LastUsed, table_clone_ret.Cooldown) > 0);
        place(u158, table_clone_ret, v163, Config.MICRO_CHANGE);
        flash(table_clone_ret);
        task.wait(Config.MICRO_CHANGE + Config.MICRO_AFTER);
        local v164 = u158;
        v164.Hold = nil;
        local Waiting = v164.Waiting;
        v164.Waiting = nil;

        if v164.Gone then
            if v164.Model then
                u7[v164.Model] = nil;
                v164.Model:Destroy();
                v164.Model = nil;
            end;

            u6[v164.ID] = nil;

            return;
        end;

        if Waiting then
            applyEntry(Waiting);

            return;
        end;

        if not v164.Hold then
            if not v164.Model then
                return;
            end;

            if v164.Entry.Busy then
                return;
            end;

            local Entry2 = v164.Entry;
            local v165 = Entry2.Closed and true or Runes.GetCooldownLeft(Entry2.LastUsed, Entry2.Cooldown) > 0;

            if v164.Sealed ~= v165 then
                setSeal(v164, v165, false);
            end;
        end;
    end);

    if u130 then
        return;
    end;

    u130 = true;
    task.spawn(function() -- Line: 904
        -- upvalues: u129 (ref), u130 (ref)
        while #u129 > 0 do
            local table_remove_ret = table.remove(u129, 1);
            local success, result = pcall(table_remove_ret);

            if not success then
                warn("Runes: a micro cutscene failed: " .. tostring(result));
            end;
        end;

        u130 = false;
    end);
end;

local function glowColor(p166, p167) -- Line: 1192
    -- upvalues: Config (copy)
    local v168 = Config.GLOW_COLOR:Lerp(Color3.fromHSV((p166 * Config.GLOW_RAINBOWS - p167 * Config.GLOW_RAINBOW_SPEED) % 1, Config.GLOW_RAINBOW_SATURATION, 1), Config.GLOW_RAINBOW);
    local v169 = 1 - Config.GLOW_PULSE * (math.sin(6.283185307179586 * (p166 * Config.GLOW_PULSES - p167 * Config.GLOW_PULSE_SPEED)) * 0.5 + 0.5);

    return Color3.new(v168.R * v169, v168.G * v169, v168.B * v169);
end;

local function newLine(p170, p171, p172, p173) -- Line: 1210
    -- upvalues: Config (copy)
    local Beam = Instance.new("Beam");
    Beam.Name = "GlowLine";
    Beam.Attachment0 = p170;
    Beam.Attachment1 = p171;
    Beam.Width0 = p172;
    Beam.Width1 = p172;
    Beam.FaceCamera = false;
    Beam.Segments = 1;
    Beam.LightEmission = Config.GLOW_EMISSION;
    Beam.LightInfluence = 0;
    Beam.Brightness = Config.GLOW_BRIGHTNESS;
    Beam.Transparency = NumberSequence.new(1);
    Beam.Parent = p173;

    return Beam;
end;

local function glow(u174, u175, u176, u177) -- Line: 1233
    -- upvalues: Config (copy), RunService (copy), glowColor (copy)
    local os_clock_ret = os.clock();
    local math_max_ret = math.max(Config.GLOW_IN, 0.01);
    local math_max_ret2 = math.max(Config.GLOW_OUT, 0.01);
    local u178 = nil;

    local function finish() -- Line: 1248
        -- upvalues: u178 (ref), u175 (copy)
        if u178 then
            u178:Disconnect();
        end;

        for _, v in ipairs(u175) do
            v:Destroy();
        end;
    end;

    if #u174 > 0 then
        u178 = RunService.RenderStepped:Connect(function() -- Line: 1262
            -- upvalues: os_clock_ret (copy), u177 (copy), u176 (copy), u178 (ref), u175 (copy), math_max_ret (copy), math_max_ret2 (copy), Config (ref), u174 (copy), glowColor (ref)
            local u179 = os.clock() - os_clock_ret;
            local u180 = u179 / math.max(u177, 0.05);

            if u180 >= 1 or not u176() then
                if u178 then
                    u178:Disconnect();
                end;

                for _, v in ipairs(u175) do
                    v:Destroy();
                end;

                return;
            end;

            local success, result = pcall(function() -- Line: 1272
                -- upvalues: u180 (copy), math_max_ret (ref), math_max_ret2 (ref), Config (ref), u174 (ref), glowColor (ref), u179 (copy)
                local math_min_ret = math.min(u180 / math_max_ret, (1 - u180) / math_max_ret2);
                local math_clamp_ret = math.clamp(math_min_ret, 0, 1);
                local NumberSequence_new_ret = NumberSequence.new(1 - math_clamp_ret);
                local math_sin_ret = math.sin(3.141592653589793 * Config.GLOW_BEATS * u180);
                local v181 = 1 + Config.GLOW_SWELL * math_sin_ret * math_sin_ret;

                for _, v in ipairs(u174) do
                    local Beam = v.Beam;
                    Beam.Color = ColorSequence.new(glowColor(v.From, u179), glowColor(v.To, u179));
                    Beam.Width0 = v.Width * v181;
                    Beam.Width1 = v.Width * v181;

                    if v.Gaps then
                        local v182 = {};

                        for _, v2 in ipairs(v.Gaps.Keypoints) do
                            table.insert(v182, NumberSequenceKeypoint.new(v2.Time, 1 - (1 - v2.Value) * math_clamp_ret));
                        end;

                        Beam.Transparency = NumberSequence.new(v182);
                    else
                        Beam.Transparency = NumberSequence_new_ret;
                    end;
                end;
            end);

            if not success then
                if u178 then
                    u178:Disconnect();
                end;

                for _, v in ipairs(u175) do
                    v:Destroy();
                end;

                warn("Runes: a border\'s glow stopped: " .. tostring(result));
            end;
        end);

        return;
    end;

    if u178 then
        u178:Disconnect();
    end;

    for _, v in ipairs(u175) do
        v:Destroy();
    end;
end;

local function findBorder(p183, p184) -- Line: 1316
    local HiveComboBorders = workspace:FindFirstChild("HiveComboBorders");

    if HiveComboBorders then
        HiveComboBorders = HiveComboBorders:FindFirstChild(p183.Name);
    end;

    if not HiveComboBorders then
        return nil;
    end;

    local v185 = (1 / 0);
    local v186 = nil;

    for _, child in ipairs(HiveComboBorders:GetChildren()) do
        if child:IsA("Model") then
            local Magnitude = (child:GetBoundingBox().Position - p184).Magnitude;

            if Magnitude < v185 and Magnitude <= 2 then
                v186 = child;
                v185 = Magnitude;
            end;
        end;
    end;

    return v186;
end;

local function shine(p187, u188, p189) -- Line: 1342
    -- upvalues: findBorder (copy), Config (copy), glow (copy)
    local v190 = findBorder(p187, u188.Position);

    if v190 then
        local Part = Instance.new("Part");
        Part.Name = "RuneShineGlow";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.CFrame = u188;
        Part.Parent = workspace:FindFirstChild("Particles") or workspace;

        local function attach(p191) -- Line: 1371
            -- upvalues: u188 (copy), Config (ref), Part (copy)
            local v192 = u188:ToObjectSpace(p191.WorldCFrame);
            local Attachment = Instance.new("Attachment");
            Attachment.CFrame = v192 + Vector3.new(0, 0, Config.GLOW_LINE_ABOVE);
            Attachment.Parent = Part;

            return Attachment, math.atan2(v192.Y, v192.X) / 6.283185307179586 % 1;
        end;

        local v193 = {};
        local v194 = { Part };

        for _, descendant in ipairs(v190:GetDescendants()) do
            if descendant:IsA("Beam") and (descendant.Name == "Line" and (descendant.Attachment0 and descendant.Attachment1)) then
                local v195 = u188:ToObjectSpace(descendant.Attachment0.WorldCFrame);
                local Attachment = Instance.new("Attachment");
                Attachment.CFrame = v195 + Vector3.new(0, 0, Config.GLOW_LINE_ABOVE);
                Attachment.Parent = Part;
                local v196 = math.atan2(v195.Y, v195.X) / 6.283185307179586 % 1;
                local v197 = u188:ToObjectSpace(descendant.Attachment1.WorldCFrame);
                local Attachment2 = Instance.new("Attachment");
                Attachment2.CFrame = v197 + Vector3.new(0, 0, Config.GLOW_LINE_ABOVE);
                Attachment2.Parent = Part;
                local v198 = math.atan2(v197.Y, v197.X) / 6.283185307179586 % 1;
                local v199 = math.max(descendant.Width0, descendant.Width1) * Config.SHINE_LINE_WIDTH;
                local v200 = {};
                local Beam = Instance.new("Beam");
                Beam.Name = "GlowLine";
                Beam.Attachment0 = Attachment;
                Beam.Attachment1 = Attachment2;
                Beam.Width0 = v199;
                Beam.Width1 = v199;
                Beam.FaceCamera = false;
                Beam.Segments = 1;
                Beam.LightEmission = Config.GLOW_EMISSION;
                Beam.LightInfluence = 0;
                Beam.Brightness = Config.GLOW_BRIGHTNESS;
                Beam.Transparency = NumberSequence.new(1);
                Beam.Parent = Part;
                v200.Beam = Beam;
                v200.From = v196;
                v200.To = v198;
                v200.Width = v199;
                v200.Gaps = descendant.Transparency;
                table.insert(v193, v200);
            end;
        end;

        glow(v193, v194, function() -- Line: 1399
            -- upvalues: Part (copy)
            return Part.Parent ~= nil;
        end, Config.SHINE_TIME);
    end;

    if Config.SHINE_FLASH then
        require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
            Pos = u188.Position,
            Dur = Config.SHINE_TIME,
            Radius = math.max(p189.X, p189.Y) / 2 * Config.SHINE_FLASH_SIZE,
            Color = Config.SHINE_FLASH_COLOR
        });
    end;
end;

local function addTrail(p201) -- Line: 1418
    -- upvalues: Config (copy)
    if Config.PROJECTILE_TRAIL_TIME <= 0 or Config.PROJECTILE_TRAIL_WIDTH <= 0 then
        return nil;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, Config.PROJECTILE_TRAIL_WIDTH / 2, 0);
    Attachment.Parent = p201;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, -Config.PROJECTILE_TRAIL_WIDTH / 2, 0);
    Attachment2.Parent = p201;
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.Lifetime = Config.PROJECTILE_TRAIL_TIME;
    Trail.Color = ColorSequence.new(Config.PROJECTILE_COLOR);
    Trail.Transparency = NumberSequence.new(0.4, 1);
    Trail.WidthScale = NumberSequence.new(1, 0);
    Trail.LightEmission = 0.5;
    Trail.FaceCamera = true;
    Trail.Enabled = false;
    Trail.Parent = p201;

    return Trail;
end;

local function burst(p202, p203, p204) -- Line: 1449
    -- upvalues: Config (copy)
    require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
        Pos = p202,
        Dur = p204,
        Radius = p203,
        Color = Config.PROJECTILE_COLOR
    });
end;

local function launchBall(u205, u206, u207, u208, u209) -- Line: 1461
    -- upvalues: Config (copy), addTrail (copy), RunService (copy)
    local PROJECTILE_SIZE = Config.PROJECTILE_SIZE;
    local Part = Instance.new("Part");
    Part.Name = "RuneProjectile";
    Part.Shape = Enum.PartType.Ball;
    Part.Size = Vector3.new(PROJECTILE_SIZE, PROJECTILE_SIZE, PROJECTILE_SIZE);
    Part.Material = Enum.Material.Neon;
    Part.Color = Config.PROJECTILE_COLOR;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.CFrame = CFrame.new(u205);
    local v210 = addTrail(Part);

    if v210 then
        v210.Enabled = true;
    end;

    Part.Parent = workspace:FindFirstChild("Particles") or workspace;
    local math_min_ret = math.min((u206 - u205).Magnitude * Config.PROJECTILE_ARC, Config.PROJECTILE_ARC_MAX);
    local u211 = 0;
    local u212 = nil;
    u212 = RunService.RenderStepped:Connect(function(p213) -- Line: 1494
        -- upvalues: u211 (ref), u207 (copy), u212 (ref), Part (copy), u206 (copy), u208 (copy), Config (ref), u209 (copy), u205 (copy), math_min_ret (copy)
        u211 = u211 + p213;
        local v214 = u211 / math.max(u207, 0.05);

        if v214 < 1 then
            local CFrame_new = CFrame.new;
            local v215 = u205:Lerp(u206, v214);
            local v216 = math.sin(3.141592653589793 * v214) * math_min_ret;
            Part.CFrame = CFrame_new(v215 + Vector3.new(0, v216, 0));

            return;
        end;

        u212:Disconnect();
        Part:Destroy();
        local v217 = u208 or Config.HIT_FLASH_RADIUS;
        local v218 = u209 or Config.HIT_FLASH_TIME;
        require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
            Pos = u206,
            Dur = v218,
            Radius = v217,
            Color = Config.PROJECTILE_COLOR
        });
    end);
end;

local function curve(p219, p220, p221, p222, p223) -- Line: 1513
    local v224 = 1 - p223;

    return p219 * (v224 * v224 * v224) + p220 * (3 * v224 * v224 * p223) + p221 * (3 * v224 * p223 * p223) + p222 * (p223 * p223 * p223);
end;

local function flyPiece(p225, p226, u227) -- Line: 1520
    -- upvalues: RuneBuilder (copy), addTrail (copy), RunService (copy), Config (copy)
    local u228 = RuneBuilder.BuildPiece(p225, p226);
    local PieceParts = RuneBuilder.GetPieceParts(u228);

    if #PieceParts <= 0 then
        u228:Destroy();

        return false;
    end;

    local From = u227.From;
    local To = u227.To;
    local u229 = u227.StartScale or 1;
    local u230 = u227.EndScale or 1;
    local u231 = math.abs(u229 - 1) > 0.01 and true or math.abs(u230 - 1) > 0.01;
    local math_max_ret = math.max(u227.Appear or 0, 0);

    for _, v in ipairs(PieceParts) do
        v.Transparency = math_max_ret > 0 and 1 or 0;
    end;

    if u231 then
        u228:ScaleTo(u229);
    end;

    u228:PivotTo(From);
    local u232 = addTrail(u228.PrimaryPart);
    u228.Parent = workspace:FindFirstChild("Particles") or workspace;
    local u233 = 0;
    local u234 = false;
    local u235 = nil;
    u235 = RunService.RenderStepped:Connect(function(p236) -- Line: 1565
        -- upvalues: u228 (copy), u235 (ref), u233 (ref), math_max_ret (copy), PieceParts (copy), u234 (ref), u232 (copy), u227 (copy), u231 (copy), u230 (copy), To (copy), Config (ref), u229 (copy), From (copy)
        if not u228.Parent then
            u235:Disconnect();

            return;
        end;

        u233 = u233 + p236;

        if u233 < math_max_ret then
            local v237 = 1 - u233 / math_max_ret;

            for _, v in ipairs(PieceParts) do
                v.Transparency = v237;
            end;

            return;
        end;

        if not u234 then
            u234 = true;

            for _, v in ipairs(PieceParts) do
                v.Transparency = 0;
            end;

            if u232 then
                u232.Enabled = true;
            end;
        end;

        local v238 = (u233 - math_max_ret) / math.max(u227.Seconds, 0.05);

        if v238 >= 1 then
            u235:Disconnect();

            if u231 then
                u228:ScaleTo(u230);
            end;

            u228:PivotTo(To);

            if u232 then
                u232.Enabled = false;
            end;

            u227.OnArrive(u228, PieceParts);

            return;
        end;

        local v239 = v238 / math.max(Config.PIECE_TURN_BY, 0.05);
        local math_clamp_ret = math.clamp(v239, 0, 1);

        if u231 then
            u228:ScaleTo(u229 + (u230 - u229) * v238);
        end;

        local v240 = 1 - v238;
        u228:PivotTo(CFrame.new(From.Position * (v240 * v240 * v240) + u227.P1 * (3 * v240 * v240 * v238) + u227.P2 * (3 * v240 * v238 * v238) + To.Position * (v238 * v238 * v238)) * From.Rotation:Lerp(To.Rotation, math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2)));
    end);

    return true;
end;

local function fadeAway(u241, u242, p243, u244) -- Line: 1632
    -- upvalues: TweenService (copy)
    task.delay(p243, function() -- Line: 1636
        -- upvalues: u242 (copy), u244 (copy), TweenService (ref), u241 (copy)
        for _, v in ipairs(u242) do
            if v.Parent then
                TweenService:Create(v, TweenInfo.new(u244, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Transparency = 1
                }):Play();
            end;
        end;

        task.delay(u244 + 0.05, function() -- Line: 1644
            -- upvalues: u241 (ref)
            u241:Destroy();
        end);
    end);
end;

local function holeFront(p245) -- Line: 1653
    -- upvalues: Config (copy)
    return p245 * CFrame.new(0, 0, (not Config.PLATE_ENABLED and 0 or Config.PLATE_DEPTH) + Config.HOLE_OFF_WALL + Config.HOLE_DEPTH + Config.PIECE_DEPTH / 2 + 0.005);
end;

local function launchToHole(p246, p247, p248, p249, p250, p251, u252, u253) -- Line: 1660
    -- upvalues: Config (copy), flyPiece (copy), TweenService (copy)
    local v254 = p249 * CFrame.new(0, 0, Config.PIECE_OFF_HIVE);
    local u255 = p248 * CFrame.new(0, 0, (not Config.PLATE_ENABLED and 0 or Config.PLATE_DEPTH) + Config.HOLE_OFF_WALL + Config.HOLE_DEPTH + Config.PIECE_DEPTH / 2 + 0.005);
    local Magnitude = (u255.Position - v254.Position).Magnitude;
    local math_min_ret = math.min(Magnitude * Config.PIECE_LEAD, Config.PIECE_LEAD_MAX);
    local math_min_ret2 = math.min(Magnitude * Config.PROJECTILE_ARC, Config.PROJECTILE_ARC_MAX);

    return flyPiece(p246, p247, {
        EndScale = 1,
        From = v254,
        To = u255,
        P1 = v254.Position + v254.ZVector * math_min_ret + Vector3.new(0, math_min_ret2 * 2, 0),
        P2 = u255.Position + u255.ZVector * math_min_ret,
        Seconds = p250,
        Appear = p251,
        StartScale = 1 / p247,

        OnArrive = function(u256, u257) -- Line: 1689, Name: OnArrive
            -- upvalues: u255 (copy), Config (ref), u252 (copy), TweenService (ref), u253 (copy)
            local Position = u255.Position;
            local HIT_FLASH_RADIUS = Config.HIT_FLASH_RADIUS;
            local HIT_FLASH_TIME = Config.HIT_FLASH_TIME;
            require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
                Pos = Position,
                Dur = HIT_FLASH_TIME,
                Radius = HIT_FLASH_RADIUS,
                Color = Config.PROJECTILE_COLOR
            });

            if u252 then
                local FILL_FADE = Config.FILL_FADE;
                task.delay(Config.FILL_HOLD, function() -- Line: 1636
                    -- upvalues: u257 (copy), FILL_FADE (copy), TweenService (ref), u256 (copy)
                    for _, v in ipairs(u257) do
                        if v.Parent then
                            TweenService:Create(v, TweenInfo.new(FILL_FADE, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Transparency = 1
                            }):Play();
                        end;
                    end;

                    task.delay(FILL_FADE + 0.05, function() -- Line: 1644
                        -- upvalues: u256 (ref)
                        u256:Destroy();
                    end);
                end);
            else
                u256:Destroy();
            end;

            u253();
        end
    });
end;

local function launchToField(p258, p259, p260, u261, p262) -- Line: 1707
    -- upvalues: Config (copy), flyPiece (copy), TweenService (copy), launchBall (copy)
    local v263 = p260 * CFrame.new(0, 0, (not Config.PLATE_ENABLED and 0 or Config.PLATE_DEPTH) + Config.HOLE_OFF_WALL + Config.HOLE_DEPTH + Config.PIECE_DEPTH / 2 + 0.005);
    local v264 = (u261 - v263.Position) * Vector3.new(1, 0, 1);
    local v265 = v264.Magnitude <= 0.01 and Vector3.new(0, 0, -1) or v264.Unit;
    local CFrame_fromMatrix_ret = CFrame.fromMatrix(u261, v265:Cross(Vector3.new(0, 1, 0)), v265, Vector3.new(0, 1, 0));
    local Magnitude = (u261 - v263.Position).Magnitude;
    local math_min_ret = math.min(Magnitude * Config.PIECE_LEAD, Config.PIECE_LEAD_MAX);
    local math_min_ret2 = math.min(Magnitude * Config.FIELD_ARC, Config.PROJECTILE_ARC_MAX);

    if p258 then
        p258 = flyPiece(p258, p259, {
            Appear = 0,
            StartScale = 1,
            From = v263,
            To = CFrame_fromMatrix_ret,
            P1 = v263.Position + v263.ZVector * math_min_ret + Vector3.new(0, math_min_ret2 * 2, 0),
            P2 = u261 + Vector3.new(0, math_min_ret2 * 2, 0),
            Seconds = p262,
            EndScale = Config.FIELD_GROW,

            OnArrive = function(u266, u267) -- Line: 1735, Name: OnArrive
                -- upvalues: u261 (copy), Config (ref), TweenService (ref)
                local FIELD_FLASH_RADIUS = Config.FIELD_FLASH_RADIUS;
                local FIELD_FLASH_TIME = Config.FIELD_FLASH_TIME;
                require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
                    Pos = u261,
                    Dur = FIELD_FLASH_TIME,
                    Radius = FIELD_FLASH_RADIUS,
                    Color = Config.PROJECTILE_COLOR
                });
                local FIELD_FADE = Config.FIELD_FADE;
                task.delay(0, function() -- Line: 1636
                    -- upvalues: u267 (copy), FIELD_FADE (copy), TweenService (ref), u266 (copy)
                    for _, v in ipairs(u267) do
                        if v.Parent then
                            TweenService:Create(v, TweenInfo.new(FIELD_FADE, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Transparency = 1
                            }):Play();
                        end;
                    end;

                    task.delay(FIELD_FADE + 0.05, function() -- Line: 1644
                        -- upvalues: u266 (ref)
                        u266:Destroy();
                    end);
                end);
            end
        });
    end;

    if not p258 then
        launchBall(v263.Position, u261, p262, Config.FIELD_FLASH_RADIUS, Config.FIELD_FLASH_TIME);
    end;
end;

local function onActivated(p268) -- Line: 1748
    -- upvalues: Runes (copy), Players (copy), Config (copy), u6 (copy), playCamera (copy), shine (copy), setSeal (copy), launchToField (copy), launchToHole (copy), launchBall (copy)
    if not Runes.Enabled then
        return;
    end;

    if type(p268) ~= "table" then
        return;
    end;

    local u269;

    if type(p268.UserId) == "number" then
        u269 = Players:GetPlayerByUserId(p268.UserId);
    else
        u269 = false;
    end;

    local v270 = u269 == Players.LocalPlayer;

    if u269 then
        u269 = Runes.GetHive(u269);
    end;

    local v271;

    if type(p268.Combo) == "table" then
        v271 = p268.Combo.Slots;
    else
        v271 = false;
    end;

    local u272, u273;

    if u269 and type(v271) == "table" then
        u272, u273 = Runes.GetSlotsPlace(u269, v271);
    else
        u272 = nil;
        u273 = nil;
    end;

    local v274;

    if typeof(p268.Base) == "CFrame" then
        v274 = p268.Base;
    else
        v274 = nil;
    end;

    local u275 = Runes.ShapeFromKey(p268.Shape);
    local u276;

    if type(p268.Scale) == "number" and p268.Scale > 0 then
        u276 = p268.Scale;
    else
        u276 = Config.SCALE;
    end;

    local u277;

    if typeof(p268.From) == "Vector3" then
        u277 = p268.From;
    else
        u277 = u272 and u272.Position;
    end;

    local u278;

    if typeof(p268.To) == "Vector3" then
        u278 = p268.To;
    elseif v274 then
        u278 = v274.Position;
    end;

    if not (u277 and u278) then
        return;
    end;

    local u279 = v274 or CFrame.new(u278);
    local u280;

    if type(p268.Flight) == "number" then
        u280 = p268.Flight;
    else
        u280 = Runes.GetFlightTime((u278 - u277).Magnitude);
    end;

    local u281;

    if typeof(p268.Target) == "Vector3" then
        u281 = p268.Target;
    else
        u281 = nil;
    end;

    local u282;

    if type(p268.FieldFlight) == "number" then
        u282 = p268.FieldFlight;
    elseif u281 then
        u282 = Runes.GetFlightTime((u281 - u278).Magnitude);
    else
        u282 = u281;
    end;

    local u283;

    if v270 then
        u283 = u6[p268.ID];
    else
        u283 = nil;
    end;

    if v270 and (u269 and u272) then
        local success, result = pcall(playCamera, u269, u272, u273);

        if not success then
            warn("Runes: the cutscene\'s camera failed: " .. tostring(result));
        end;
    end;

    if u269 and u272 then
        task.delay(Config.HIVE_HOLD + Config.ZOOM_TIME + Config.SHINE_AFTER_ZOOM, function() -- Line: 1801
            -- upvalues: shine (ref), u269 (copy), u272 (ref), u273 (ref)
            local success, result = pcall(shine, u269, u272, u273);

            if not success then
                warn("Runes: the combo\'s shine failed: " .. tostring(result));
            end;
        end);
    end;

    local function landed() -- Line: 1809
        -- upvalues: u283 (copy), setSeal (ref), u281 (copy), Config (ref), launchToField (ref), u275 (copy), u276 (copy), u279 (ref), u282 (copy)
        if u283 and (u283.Model and not u283.Hold) then
            setSeal(u283, true, true);
        end;

        if u281 then
            task.delay(Config.FIELD_PAUSE, function() -- Line: 1819
                -- upvalues: launchToField (ref), u275 (ref), u276 (ref), u279 (ref), u281 (ref), u282 (ref)
                local success, result = pcall(launchToField, u275, u276, u279, u281, u282);

                if not success then
                    warn("Runes: the piece that flies into the field failed: " .. tostring(result));
                end;
            end);
        end;
    end;

    local LaunchDelay = Runes.GetLaunchDelay();
    local u284 = not Config.PIECE_ENABLED and 0 or math.clamp(Config.PIECE_APPEAR_TIME, 0, LaunchDelay);
    task.delay(LaunchDelay - u284, function() -- Line: 1834
        -- upvalues: Config (ref), u275 (copy), u272 (ref), launchToHole (ref), u276 (copy), u279 (ref), u280 (copy), u284 (copy), u283 (copy), landed (copy), launchBall (ref), u277 (copy), u278 (copy)
        local v285;

        if Config.PIECE_ENABLED and (u275 and u272) then
            local success, result = pcall(launchToHole, u275, u276, u279, u272, u280, u284, u283 ~= nil, landed);

            if success then
                v285 = result == true;
            else
                v285 = success;
            end;

            if not success then
                warn("Runes: the piece that flies to the hole failed: " .. tostring(result));
            end;
        else
            v285 = false;
        end;

        if not v285 then
            task.delay(u284, function() -- Line: 1847
                -- upvalues: launchBall (ref), u277 (ref), u278 (ref), u280 (ref), landed (ref)
                local success, result = pcall(launchBall, u277, u278, u280);

                if not success then
                    warn("Runes: the projectile failed: " .. tostring(result));
                end;

                task.delay(u280, landed);
            end);
        end;
    end);
end;

local u286 = {};
local u287 = {};
local u288 = {};

local function glowRune(p289) -- Line: 1887
    -- upvalues: Runes (copy), Config (copy), RuneBuilder (copy), TweenService (copy), glow (copy)
    local Model = p289.Model;
    local Entry = p289.Entry;
    local u290;

    if Model then
        u290 = Model.PrimaryPart;
    else
        u290 = Model;
    end;

    local v291 = Runes.ShapeFromKey(Entry.Shape);

    if not (u290 and v291) then
        return;
    end;

    local v292 = Entry.Scale or Config.SCALE;
    local v293 = Config.WAKE_LINE_WIDTH * v292;
    local BorderParts = RuneBuilder.GetBorderParts(Model);

    for _, v in ipairs(BorderParts) do
        v.Material = Enum.Material.Neon;
        v.Color = Config.WAKE_FLASH_COLOR;
        local v294 = {
            Color = Config.BORDER_COLOR
        };
        TweenService:Create(v, TweenInfo.new(Config.WAKE_FLASH_TIME, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v294):Play();
    end;

    task.delay(Config.WAKE_FLASH_TIME + 0.02, function() -- Line: 1912
        -- upvalues: BorderParts (copy), Config (ref)
        for _, v in ipairs(BorderParts) do
            if v.Parent then
                v.Material = Config.BORDER_MATERIAL;
                v.Color = Config.BORDER_COLOR;
            end;
        end;
    end);
    local BorderLines, v295 = RuneBuilder.GetBorderLines(v291, v292, v293 * (1 + Config.GLOW_SWELL / 2));
    local u296 = v295 + Config.GLOW_LINE_ABOVE;
    local u297 = {};
    local v298 = {};

    for _, v in ipairs(BorderLines) do
        local v299 = v;

        for i, v2 in ipairs(v) do
            local Direction = v2.Direction;
            local Inward = v2.Inward;

            local function _(p300) -- Line: 1934
                -- upvalues: u296 (copy), Direction (copy), Inward (copy), u290 (copy), u297 (copy)
                local Attachment = Instance.new("Attachment");
                Attachment.CFrame = CFrame.fromMatrix(Vector3.new(p300.X, p300.Y, u296), Vector3.new(Direction.X, Direction.Y, 0), (Vector3.new(Inward.X, Inward.Y, 0)));
                Attachment.Parent = u290;
                table.insert(u297, Attachment);

                return Attachment;
            end;

            local From = v2.From;
            local Attachment = Instance.new("Attachment");
            Attachment.CFrame = CFrame.fromMatrix(Vector3.new(From.X, From.Y, u296), Vector3.new(Direction.X, Direction.Y, 0), (Vector3.new(Inward.X, Inward.Y, 0)));
            Attachment.Parent = u290;
            table.insert(u297, Attachment);
            local To = v2.To;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.CFrame = CFrame.fromMatrix(Vector3.new(To.X, To.Y, u296), Vector3.new(Direction.X, Direction.Y, 0), (Vector3.new(Inward.X, Inward.Y, 0)));
            Attachment2.Parent = u290;
            table.insert(u297, Attachment2);
            local Beam = Instance.new("Beam");
            Beam.Name = "GlowLine";
            Beam.Attachment0 = Attachment;
            Beam.Attachment1 = Attachment2;
            Beam.Width0 = v293;
            Beam.Width1 = v293;
            Beam.FaceCamera = false;
            Beam.Segments = 1;
            Beam.LightEmission = Config.GLOW_EMISSION;
            Beam.LightInfluence = 0;
            Beam.Brightness = Config.GLOW_BRIGHTNESS;
            Beam.Transparency = NumberSequence.new(1);
            Beam.Parent = u290;
            table.insert(u297, Beam);
            table.insert(v298, {
                Beam = Beam,
                From = v2.Along,
                To = not v299[i + 1] and 1 or v299[i + 1].Along,
                Width = v293
            });
        end;
    end;

    glow(v298, u297, function() -- Line: 1955
        -- upvalues: u290 (copy)
        return u290.Parent ~= nil;
    end, Config.WAKE_TIME);
end;

local function wakeSound(p301) -- Line: 1962
    -- upvalues: Config (copy), TweenService (copy)
    if not Config.WAKE_SOUND then
        return;
    end;

    local Sounds = script:FindFirstChild("Sounds");

    if Sounds then
        Sounds = Sounds:FindFirstChild("Wake");
    end;

    if not (Sounds and Sounds:IsA("Sound")) then
        return;
    end;

    local SoundTools = require(game.ReplicatedStorage.SoundTools);
    local u302 = Sounds:Clone();
    u302.Name = "RuneWakeSound";
    local WAKE_SOUND_LENGTH = Config.WAKE_SOUND_LENGTH;
    local v303 = WAKE_SOUND_LENGTH <= 0;
    local v304 = v303 and 30 or WAKE_SOUND_LENGTH;

    if Config.WAKE_SOUND_AT_RUNE then
        u302.RollOffMode = Enum.RollOffMode.Linear;
        u302.RollOffMinDistance = Config.WAKE_SOUND_FULL;
        u302.RollOffMaxDistance = Config.WAKE_SOUND_REACH;
        SoundTools.Play(u302, p301.Entry.CFrame.Position, v304 + 0.2);
    else
        SoundTools.Play(u302, nil, v304 + 0.2, false, game:GetService("SoundService"));
    end;

    if not v303 then
        local math_clamp_ret = math.clamp(Config.WAKE_SOUND_FADE, 0.01, v304);
        task.delay(v304 - math_clamp_ret, function() -- Line: 2000
            -- upvalues: u302 (copy), math_clamp_ret (copy), TweenService (ref)
            if u302.Parent then
                TweenService:Create(u302, TweenInfo.new(math_clamp_ret, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Volume = 0
                }):Play();
            end;
        end);
    end;
end;

local function wake(p305) -- Line: 2010
    -- upvalues: Config (copy), u6 (copy), Runes (copy), wakeSound (copy), u287 (copy), u286 (copy)
    if not Config.WAKE_ENABLED then
        return;
    end;

    local v306 = u6[p305];

    if not (v306 and (v306.Model and not v306.Hold)) then
        return;
    end;

    if not (v306.Sealed or v306.Entry.Busy) then
        local Entry = v306.Entry;

        if not Entry.Closed and Runes.GetCooldownLeft(Entry.LastUsed, Entry.Cooldown) <= 0 then
            local success, result = pcall(wakeSound, v306);

            if not success then
                warn("Runes: a Rune\'s waking sound was not played: " .. tostring(result));
            end;

            u287[p305] = nil;
            u286[p305] = v306.Entry.Shape;
        end;
    end;
end;

local function lookForGlow() -- Line: 2035
    -- upvalues: Config (copy), Players (copy), u6 (copy), u287 (copy), u286 (copy), Runes (copy), u1 (copy), u288 (copy), glowRune (copy)
    if not Config.WAKE_ENABLED then
        return;
    end;

    local LocalPlayer = Players.LocalPlayer;
    local v307;

    if LocalPlayer then
        v307 = LocalPlayer.Character;
    else
        v307 = LocalPlayer;
    end;

    if v307 then
        v307 = v307.PrimaryPart;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    for i, v in pairs(u6) do
        local Shape = v.Entry.Shape;

        if v.Entry.GlowOwed and u287[i] ~= Shape then
            u286[i] = Shape;
        end;

        if u286[i] and u286[i] ~= Shape then
            u286[i] = nil;
        end;

        local v308 = false;

        if u286[i] and (v307 and (workspace_CurrentCamera and (v.Model and not (v.Hold or (v.Sealed or v.Entry.Busy))))) then
            local Entry = v.Entry;

            if not Entry.Closed and Runes.GetCooldownLeft(Entry.LastUsed, Entry.Cooldown) <= 0 and u1.FindCombo(LocalPlayer, v.Model) then
                local CFrame2 = v.Entry.CFrame;
                local v309 = CFrame2:PointToObjectSpace(v307.Position);

                if v309.Magnitude <= Config.WAKE_NEAR then
                    if Config.WAKE_IN_VIEW then
                        local v310;
                        v310, v308 = workspace_CurrentCamera:WorldToViewportPoint(CFrame2.Position);

                        if v308 then
                            v308 = v309.Z > 0;
                        end;
                    else
                        v308 = true;
                    end;
                end;
            end;
        end;

        if v308 then
            u288[i] = u288[i] or os.clock();

            if os.clock() - u288[i] >= Config.WAKE_NEAR_WAIT then
                u288[i] = nil;
                u286[i] = nil;
                u287[i] = Shape;
                glowRune(v);
            end;
        else
            u288[i] = nil;
        end;
    end;
end;

local function onOwn(p311, p312, p313) -- Line: 2105
    -- upvalues: onList (copy), Runes (copy), reveal (copy), transform (copy), wake (copy)
    if p311 == "List" then
        onList(p312);

        return;
    end;

    if not Runes.Enabled then
        return;
    end;

    if p311 == "Reveal" then
        reveal(p312, p313);

        return;
    end;

    if p311 == "Transform" then
        transform(p312, p313);

        return;
    end;

    if p311 == "Wake" then
        wake(p312);
    end;
end;

function u1.Init() -- Line: 2125
    -- upvalues: u2 (ref), u4 (ref), Config (copy), onOwn (copy), onActivated (copy), u5 (ref), lookForGlow (copy), u6 (copy), refreshSeal (copy)
    if u2 then
        return;
    end;

    u2 = true;
    u4 = workspace:FindFirstChild(Config.LOCAL_FOLDER_NAME);

    if not u4 then
        u4 = Instance.new("Folder");
        u4.Name = Config.LOCAL_FOLDER_NAME;
        u4.Parent = workspace;
    end;

    local Events = require(game.ReplicatedStorage.Events);

    local function listen(u314, u315, u316) -- Line: 2146
        -- upvalues: Events (copy)
        local function safe(...) -- Line: 2148
            -- upvalues: u316 (copy), u315 (copy)
            local success, result = pcall(u316, ...);

            if not success then
                warn("Runes: " .. u315 .. ": " .. tostring(result));
            end;
        end;

        if pcall(Events.ClientListen, u314, safe) then
            return;
        end;

        task.spawn(function() -- Line: 2157
            -- upvalues: u314 (copy), safe (copy)
            local v317 = game.ReplicatedStorage:WaitForChild("Events"):WaitForChild(u314, 60);

            if v317 and v317:IsA("RemoteEvent") then
                v317.OnClientEvent:Connect(safe);
            end;
        end);
    end;

    listen("RuneOwnEvent", "this player\'s Runes could not be shown", onOwn);
    listen("RuneActivatedEvent", "an activation could not be shown", onActivated);
    task.spawn(function() -- Line: 2171
        -- upvalues: u5 (ref), Events (copy)
        for i = 1, 40 do
            if u5 then
                break;
            end;

            pcall(function() -- Line: 2174
                -- upvalues: Events (ref)
                Events.ClientCall("RuneEvent", "List");
            end);
            task.wait(3);
            local _ = i;
        end;
    end);
    task.spawn(function() -- Line: 2182
        -- upvalues: Config (ref), lookForGlow (ref)
        while true do
            local v318, v319;

            repeat
                task.wait(Config.WAKE_LOOK_EVERY);
                v318, v319 = pcall(lookForGlow);
            until not v318;

            warn("Runes: a Rune\'s glow was not looked for: " .. tostring(v319));
            task.wait(10);
        end;
    end);
    task.spawn(function() -- Line: 2195
        -- upvalues: u6 (ref), refreshSeal (ref)
        while true do
            task.wait(1);

            for _, v in pairs(u6) do
                local success, result = pcall(refreshSeal, v, false);

                if not success then
                    warn("Runes: a Rune\'s seal was not looked at: " .. tostring(result));
                end;
            end;
        end;
    end);
end;

u1._Shine = shine;
u1._LaunchToHole = launchToHole;
u1._LaunchToField = launchToField;
u1._PlayCamera = playCamera;
u1._OnActivated = onActivated;
u1._OnOwn = onOwn;
u1._HideInterface = hideInterface;

return u1;