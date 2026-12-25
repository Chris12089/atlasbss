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
local u8 = {};

function u8.Update() -- Line: 126
    -- upvalues: u8 (copy), u6 (copy)
    if not u8.Module then
        local NaturalTimer = script:FindFirstChild("NaturalTimer");

        if not NaturalTimer then
            return;
        end;

        local success, result = pcall(require, NaturalTimer);

        if not (success and (type(result) == "table" and result.Update)) then
            if not u8.Warned then
                u8.Warned = true;
                warn("Runes: the countdown over a Natural Rune could not be started: " .. tostring(result));
            end;

            return;
        end;

        u8.Module = result;
    end;

    local success, result = pcall(u8.Module.Update, u6);

    if not (success or u8.Warned) then
        u8.Warned = true;
        warn("Runes: the countdown over a Natural Rune: " .. tostring(result));
    end;
end;

local function cooldownLeft(p9) -- Line: 150
    -- upvalues: Runes (copy)
    return Runes.GetCooldownLeft(p9.LastUsed, p9.Cooldown);
end;

local function wantSealed(p10) -- Line: 156
    -- upvalues: Runes (copy)
    return p10.Closed and true or Runes.GetCooldownLeft(p10.LastUsed, p10.Cooldown) > 0;
end;

local function tween(p11, p12, p13, p14, p15) -- Line: 163
    -- upvalues: TweenService (copy)
    TweenService:Create(p11, TweenInfo.new(p12, p13, p14), p15):Play();
end;

local function playOwnSound(p16, p17, p18, p19, p20, p21) -- Line: 170
    local Sounds = script:FindFirstChild("Sounds");

    if Sounds then
        Sounds = Sounds:FindFirstChild(p16);
    end;

    if not (Sounds and (Sounds:IsA("Sound") and Sounds.SoundId ~= "")) then
        return nil;
    end;

    local SoundTools = require(game.ReplicatedStorage.SoundTools);
    local v22 = Sounds:Clone();
    v22.Name = p17;

    if not p19 then
        SoundTools.Play(v22, nil, p18, false, game:GetService("SoundService"));

        return v22;
    end;

    v22.RollOffMode = Enum.RollOffMode.Linear;
    v22.RollOffMinDistance = p20;
    v22.RollOffMaxDistance = p21;
    SoundTools.Play(v22, p19, p18);

    return v22;
end;

local function place(p23, p24, p25, p26) -- Line: 207
    -- upvalues: u7 (copy), Runes (copy), RuneBuilder (copy), TweenService (copy), u4 (ref)
    if p23.Model then
        u7[p23.Model] = nil;
        p23.Model:Destroy();
        p23.Model = nil;
    end;

    p23.Entry = p24;
    p23.Sealed = p25;
    p23.SealRest = {};
    p23.SealRun = (p23.SealRun or 0) + 1;
    p23.Rest = {};
    p23.Sunk = false;
    p23.SinkRun = (p23.SinkRun or 0) + 1;
    local v27 = Runes.ShapeFromKey(p24.Shape);

    if not v27 then
        return;
    end;

    local v28 = RuneBuilder.Build(v27, {
        Name = "Rune" .. tostring(p24.ID),
        Scale = p24.Scale,
        CFrame = p24.CFrame,
        Sealed = p25
    });
    v28:SetAttribute("ID", p24.ID);

    for _, v in ipairs(RuneBuilder.GetSealParts(v28)) do
        p23.SealRest[v] = v.CFrame;
    end;

    for _, descendant in ipairs(v28:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Name ~= "Base" then
            p23.Rest[descendant] = descendant.CFrame;
        end;
    end;

    if p26 and p26 > 0 then
        local SeenParts = RuneBuilder.GetSeenParts(v28);

        if p25 then
            for _, v in ipairs(RuneBuilder.GetSealParts(v28)) do
                table.insert(SeenParts, v);
            end;
        end;

        for _, v in ipairs(SeenParts) do
            v.Transparency = 1;
            TweenService:Create(v, TweenInfo.new(p26, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Transparency = 0
            }):Play();
        end;
    end;

    v28.Parent = u4;
    p23.Model = v28;
    u7[v28] = p23;
end;

local function remove(p29) -- Line: 272
    -- upvalues: u7 (copy), u6 (copy)
    if p29.Model then
        u7[p29.Model] = nil;
        p29.Model:Destroy();
        p29.Model = nil;
    end;

    u6[p29.ID] = nil;
end;

local function setSeal(u30, p31, p32) -- Line: 285
    -- upvalues: RuneBuilder (copy), Config (copy), TweenService (copy), playOwnSound (copy)
    u30.Sealed = p31;
    local Model = u30.Model;

    if not Model then
        return;
    end;

    u30.SealRun = (u30.SealRun or 0) + 1;
    local SealRun = u30.SealRun;
    local SealParts = RuneBuilder.GetSealParts(Model);
    local u33 = u30.SealRest or {};

    local function atRest(p34) -- Line: 304
        -- upvalues: SealParts (copy), u33 (copy), Config (ref)
        for _, v in ipairs(SealParts) do
            if u33[v] then
                v.CFrame = u33[v];
            end;

            v.Color = Config.SEAL_COLOR;
            v.Material = Config.SEAL_MATERIAL;

            if p34 then
                v.Transparency = p34;
            end;
        end;
    end;

    if p32 then
        for _, v in ipairs(SealParts) do
            TweenService:Create(v, TweenInfo.new(0, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                Transparency = p31 and 0 or 1
            }):Play();
        end;

        atRest(p31 and 0 or 1);

        return;
    end;

    if p31 then
        for _, v in ipairs(SealParts) do
            if u33[v] then
                v.CFrame = u33[v];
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

    if Config.UNLOCK_SOUND then
        pcall(playOwnSound, "Unlock", "RuneUnlockSound", 8, u30.Entry.CFrame.Position, Config.UNLOCK_SOUND_FULL, Config.UNLOCK_SOUND_REACH);
    end;

    for _, v in ipairs(SealParts) do
        v.Material = Enum.Material.Neon;
        local v35 = {
            Color = Config.UNSEAL_GLOW_COLOR
        };
        TweenService:Create(v, TweenInfo.new(Config.UNSEAL_GLOW_TIME, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v35):Play();
    end;

    task.delay(Config.UNSEAL_GLOW_TIME, function() -- Line: 347
        -- upvalues: u30 (copy), SealRun (copy), Model (copy), Config (ref), SealParts (copy), u33 (copy), TweenService (ref), atRest (copy)
        if u30.SealRun ~= SealRun or not Model.Parent then
            return;
        end;

        local v36 = u30.Entry.CFrame.ZVector * Config.UNSEAL_LIFT;

        for _, v in ipairs(SealParts) do
            local v37 = {
                Transparency = 1,
                CFrame = (u33[v] or v.CFrame) + v36
            };
            TweenService:Create(v, TweenInfo.new(Config.UNSEAL_TIME, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v37):Play();
        end;

        task.delay(Config.UNSEAL_TIME + 0.05, function() -- Line: 362
            -- upvalues: u30 (ref), SealRun (ref), Model (ref), atRest (ref)
            if u30.SealRun ~= SealRun or not Model.Parent then
                return;
            end;

            atRest(1);
        end);
    end);
end;

local function wantSunk(p38) -- Line: 390
    -- upvalues: Config (copy)
    local v39;

    if Config.SINK_ENABLED == true then
        v39 = p38.Sunk == true;
    else
        v39 = false;
    end;

    return v39;
end;

local function sinkDepth() -- Line: 396
    -- upvalues: Config (copy)
    return (Config.PLATE_ENABLED and Config.PLATE_DEPTH or 0) + math.max(Config.BORDER_DEPTH, Config.HOLE_OFF_WALL + Config.HOLE_DEPTH + Config.SEAL_OFF_HOLE + Config.SEAL_DEPTH) + math.max(Config.SINK_BEHIND, 0);
end;

local function slotsOf(p40) -- Line: 405
    -- upvalues: Runes (copy), RuneBuilder (copy)
    local Entry = p40.Entry;
    local v41 = p40.Rest or {};
    local v42 = {};
    local v43 = Runes.ShapeFromKey(Entry.Shape);

    if v43 then
        for i, v in ipairs(RuneBuilder.Outline(v43, Entry.Scale).Hexagons) do
            v42[i] = v.Middle;
        end;
    end;

    local v44 = {};

    for i, v in pairs(v41) do
        local v45 = Entry.CFrame:PointToObjectSpace(v.Position);
        local Vector2_new_ret = Vector2.new(v45.X, v45.Y);
        local v46 = (1 / 0);
        local v47 = 1;

        for i2, v2 in ipairs(v42) do
            local Magnitude = (Vector2_new_ret - v2).Magnitude;

            if Magnitude < v46 then
                v47 = i2;
                v46 = Magnitude;
            end;
        end;

        v44[v47] = v44[v47] or {};
        table.insert(v44[v47], i);
    end;

    local v48 = {};

    for _, v in pairs(v44) do
        table.insert(v48, v);
    end;

    return v48;
end;

local function setSunk(u49, u50, p51) -- Line: 452
    -- upvalues: Config (copy), setSeal (copy), Runes (copy), u4 (ref), TweenService (copy), slotsOf (copy)
    u49.Sunk = u50;
    local Model = u49.Model;

    if not Model then
        return 0;
    end;

    u49.SinkRun = (u49.SinkRun or 0) + 1;
    local SinkRun = u49.SinkRun;
    local u52 = u49.Rest or {};
    local u53 = u49.Entry.CFrame.ZVector * -((Config.PLATE_ENABLED and Config.PLATE_DEPTH or 0) + math.max(Config.BORDER_DEPTH, Config.HOLE_OFF_WALL + Config.HOLE_DEPTH + Config.SEAL_OFF_HOLE + Config.SEAL_DEPTH) + math.max(Config.SINK_BEHIND, 0));
    local v54;

    if u50 then
        v54 = u49.Sealed == true;
    else
        v54 = not u49.Entry.Busy;

        if v54 then
            local Entry = u49.Entry;
            v54 = Entry.Closed and true or Runes.GetCooldownLeft(Entry.LastUsed, Entry.Cooldown) > 0;
        end;
    end;

    setSeal(u49, v54, true);

    if not u50 then
        for i, v in pairs(u52) do
            i.CFrame = v + u53;
        end;

        Model.Parent = u4;
    end;

    local u55;

    if u50 then
        u55 = Config.SINK_TIME;
    else
        u55 = Config.RISE_TIME;
    end;

    if p51 or u55 <= 0 then
        for i, v in pairs(u52) do
            local Linear = Enum.EasingStyle.Linear;
            local Out = Enum.EasingDirection.Out;
            local v56 = {};
            local v57;

            if u50 then
                v57 = v + u53;
            else
                v57 = v;
            end;

            v56.CFrame = v57;
            TweenService:Create(i, TweenInfo.new(0, Linear, Out), v56):Play();
            local v58;

            if u50 then
                v58 = v + u53;
            else
                v58 = v;
            end;

            i.CFrame = v58;
        end;

        if u50 then
            Model.Parent = nil;
        end;

        return 0;
    end;

    local v59 = 0;

    for _, v in ipairs((slotsOf(u49))) do
        local v60 = math.random() * math.max(Config.SINK_STAGGER, 0);
        v59 = math.max(v59, v60);
        task.delay(v60, function() -- Line: 501
            -- upvalues: u49 (copy), SinkRun (copy), Model (copy), v (copy), u50 (copy), u55 (copy), u52 (copy), u53 (copy), TweenService (ref)
            if u49.SinkRun ~= SinkRun or u49.Model ~= Model then
                return;
            end;

            for _, v2 in ipairs(v) do
                if u50 then
                    local v61 = {
                        CFrame = u52[v2] + u53
                    };
                    TweenService:Create(v2, TweenInfo.new(u55, Enum.EasingStyle.Quad, Enum.EasingDirection.In), v61):Play();
                else
                    local v62 = {
                        CFrame = u52[v2]
                    };
                    TweenService:Create(v2, TweenInfo.new(u55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v62):Play();
                end;
            end;
        end);
    end;

    if u50 then
        task.delay(v59 + u55 + 0.05, function() -- Line: 521
            -- upvalues: u49 (copy), SinkRun (copy), Model (copy)
            if u49.SinkRun ~= SinkRun or u49.Model ~= Model then
                return;
            end;

            Model.Parent = nil;
        end);
    end;

    return v59 + u55;
end;

local u63 = nil;

local function refreshSink(p64, p65) -- Line: 535
    -- upvalues: Config (copy), setSunk (copy)
    if p64.Hold or not p64.Model then
        return;
    end;

    local Entry = p64.Entry;
    local v66;

    if Config.SINK_ENABLED == true then
        v66 = Entry.Sunk == true;
    else
        v66 = false;
    end;

    if p64.Sunk == true ~= v66 then
        setSunk(p64, v66, p65);
    end;
end;

local function refreshSeal(p67, p68) -- Line: 551
    -- upvalues: Runes (copy), setSeal (copy)
    if p67.Hold or not p67.Model then
        return;
    end;

    if p67.Entry.Busy then
        return;
    end;

    if p67.Sunk then
        return;
    end;

    local Entry = p67.Entry;
    local v69 = Entry.Closed and true or Runes.GetCooldownLeft(Entry.LastUsed, Entry.Cooldown) > 0;

    if p67.Sealed ~= v69 then
        setSeal(p67, v69, p68);
    end;
end;

local function isEntry(p70) -- Line: 570
    -- upvalues: Runes (copy)
    local v71;

    if type(p70) == "table" and (type(p70.ID) == "number" and (typeof(p70.CFrame) == "CFrame" and type(p70.Shape) == "string")) then
        v71 = Runes.ShapeFromKey(p70.Shape) ~= nil;
    else
        v71 = false;
    end;

    return v71;
end;

local function applyEntry(p72) -- Line: 576
    -- upvalues: u6 (copy), place (copy), Runes (copy), Config (copy), setSunk (copy), u63 (ref), setSeal (copy)
    local v73 = u6[p72.ID];

    if not v73 then
        local v74 = {
            ID = p72.ID
        };
        u6[p72.ID] = v74;
        local v75 = not p72.Busy and (p72.Closed and true or Runes.GetCooldownLeft(p72.LastUsed, p72.Cooldown) > 0);
        place(v74, p72, v75);

        if not v74.Hold and v74.Model then
            local Entry = v74.Entry;
            local v76;

            if Config.SINK_ENABLED == true then
                v76 = Entry.Sunk == true;
            else
                v76 = false;
            end;

            if v74.Sunk == true ~= v76 then
                setSunk(v74, v76, true);
            end;
        end;

        u63(v74);

        return;
    end;

    v73.Gone = nil;

    if v73.Hold then
        v73.Waiting = p72;

        return;
    end;

    local Entry = v73.Entry;

    if v73.Model and (Entry.Shape == p72.Shape and (Entry.Scale == p72.Scale and Entry.CFrame == p72.CFrame)) then
        v73.Entry = p72;

        if not v73.Hold and v73.Model then
            local Entry2 = v73.Entry;
            local v77;

            if Config.SINK_ENABLED == true then
                v77 = Entry2.Sunk == true;
            else
                v77 = false;
            end;

            if v73.Sunk == true ~= v77 then
                setSunk(v73, v77, false);
            end;
        end;

        u63(v73);

        if not v73.Hold then
            if not v73.Model then
                return;
            end;

            if v73.Entry.Busy then
                return;
            end;

            if v73.Sunk then
                return;
            end;

            local Entry2 = v73.Entry;
            local v78 = Entry2.Closed and true or Runes.GetCooldownLeft(Entry2.LastUsed, Entry2.Cooldown) > 0;

            if v73.Sealed ~= v78 then
                setSeal(v73, v78, false);
            end;
        end;

        return;
    end;

    local v79 = not p72.Busy and (p72.Closed and true or Runes.GetCooldownLeft(p72.LastUsed, p72.Cooldown) > 0);
    place(v73, p72, v79);

    if not v73.Hold and v73.Model then
        local Entry2 = v73.Entry;
        local v80;

        if Config.SINK_ENABLED == true then
            v80 = Entry2.Sunk == true;
        else
            v80 = false;
        end;

        if v73.Sunk == true ~= v80 then
            setSunk(v73, v80, true);
        end;
    end;

    u63(v73);
end;

local function endHold(p81) -- Line: 616
    -- upvalues: u7 (copy), u6 (copy), applyEntry (copy), Config (copy), setSunk (copy), u63 (ref), Runes (copy), setSeal (copy)
    p81.Hold = nil;
    local Waiting = p81.Waiting;
    p81.Waiting = nil;

    if p81.Gone then
        if p81.Model then
            u7[p81.Model] = nil;
            p81.Model:Destroy();
            p81.Model = nil;
        end;

        u6[p81.ID] = nil;

        return;
    end;

    if Waiting then
        applyEntry(Waiting);

        return;
    end;

    if not p81.Hold and p81.Model then
        local Entry = p81.Entry;
        local v82;

        if Config.SINK_ENABLED == true then
            v82 = Entry.Sunk == true;
        else
            v82 = false;
        end;

        if p81.Sunk == true ~= v82 then
            setSunk(p81, v82, false);
        end;
    end;

    u63(p81);

    if not p81.Hold then
        if not p81.Model then
            return;
        end;

        if p81.Entry.Busy then
            return;
        end;

        if p81.Sunk then
            return;
        end;

        local Entry = p81.Entry;
        local v83 = Entry.Closed and true or Runes.GetCooldownLeft(Entry.LastUsed, Entry.Cooldown) > 0;

        if p81.Sealed ~= v83 then
            setSeal(p81, v83, false);
        end;
    end;
end;

local function onList(p84) -- Line: 638
    -- upvalues: u5 (ref), Runes (copy), applyEntry (copy), u6 (copy), u7 (copy)
    if type(p84) ~= "table" then
        return;
    end;

    u5 = true;
    local v85 = {};

    for _, v in ipairs(p84) do
        local v86;

        if type(v) == "table" and (type(v.ID) == "number" and (typeof(v.CFrame) == "CFrame" and type(v.Shape) == "string")) then
            v86 = Runes.ShapeFromKey(v.Shape) ~= nil;
        else
            v86 = false;
        end;

        if v86 then
            v85[v.ID] = true;
            applyEntry(v);
        end;
    end;

    for i, v in pairs(u6) do
        if not v85[i] then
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

function u1.FindCombo(p87, p88) -- Line: 670
    -- upvalues: u7 (copy), Runes (copy), HiveCombos (copy)
    local v89 = u7[p88];

    if not v89 then
        return nil;
    end;

    local Hive = Runes.GetHive(p87);

    if not Hive then
        return nil;
    end;

    if type(HiveCombos.DecodeShown) ~= "function" then
        return nil;
    end;

    local v90, v91 = HiveCombos.DecodeShown(Hive:GetAttribute("HiveCombos"));

    if v90 == p87.UserId then
        return Runes.FindCombo(v91, v89.Entry.Shape);
    end;

    return nil;
end;

function u1.FindRune(p92) -- Line: 691
    -- upvalues: u2 (ref), Runes (copy), u6 (copy), Config (copy), u1 (copy)
    if not (u2 and Runes.Enabled) then
        return nil;
    end;

    local Character = p92.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    if not Character then
        return nil;
    end;

    local Position = Character.Position;
    local v93 = (1 / 0);
    local v94 = nil;

    for _, v in pairs(u6) do
        local Entry = v.Entry;

        if v.Model and not (v.Hold or (v.Sunk or (Entry.Busy or Entry.Closed and Runes.GetCooldownLeft(Entry.LastUsed, Entry.Cooldown) <= 0))) and Runes.IsInReach(Entry.CFrame.Position, Position) then
            local Magnitude = (Entry.CFrame.Position - Position).Magnitude;

            if Magnitude < v93 then
                v94 = v;
                v93 = Magnitude;
            end;
        end;
    end;

    if not v94 then
        return nil;
    end;

    if Config.BUTTON_SHOWN_WITHOUT_COMBO or u1.FindCombo(p92, v94.Model) then
        return v94.Model;
    end;

    return nil;
end;

local function changeLeftOf(p95, p96, p97) -- Line: 735
    -- upvalues: Runes (copy)
    if p97 then
        return nil;
    end;

    if Runes.GetHive(p95) then
        return Runes.GetChangeLeft(p96.Entry.SilentSince);
    end;

    return nil;
end;

local function inRBCRound() -- Line: 755
    -- upvalues: Config (copy)
    if not Config.RBC_CLOSES_RUNES_ENABLED then
        return false;
    end;

    local success, result = pcall(function() -- Line: 757
        return require(game.ReplicatedStorage.ClientStatTools).CheckIfRoboBearChallengeRoundIsRunning();
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

function u1.GetButtonText(p98, p99) -- Line: 764
    -- upvalues: u7 (copy), u1 (copy), Runes (copy), Config (copy)
    local v100 = u7[p99];

    if not v100 then
        return "";
    end;

    local v101 = u1.FindCombo(p98, p99);
    local v102;

    if v101 or not Runes.GetHive(p98) then
        v102 = nil;
    else
        v102 = Runes.GetChangeLeft(v100.Entry.SilentSince);
    end;

    if v102 == 0 then
        return Config.TEXT_BUTTON_CHANGE;
    end;

    local TimeString = require(game.ReplicatedStorage.TimeString);
    local v103 = not v102 and "" or string.format(Config.TEXT_BUTTON_CHANGE_IN, TimeString((math.ceil(v102))));
    local Entry = v100.Entry;
    local CooldownLeft = Runes.GetCooldownLeft(Entry.LastUsed, Entry.Cooldown);

    if CooldownLeft > 0 then
        return Runes.GetButtonCooldownText(TimeString((math.ceil(CooldownLeft)))) .. v103, "Red", true;
    end;

    if not v101 then
        return Config.TEXT_BUTTON_NO_COMBO .. v103, "Red", true;
    end;

    local v104;

    if Config.RBC_CLOSES_RUNES_ENABLED then
        local v105;
        v104, v105 = pcall(function() -- Line: 757
            return require(game.ReplicatedStorage.ClientStatTools).CheckIfRoboBearChallengeRoundIsRunning();
        end);

        if v104 then
            v104 = v105 == true;
        end;
    else
        v104 = false;
    end;

    if v104 then
        return Config.TEXT_BUTTON_RBC, "Red", true;
    end;

    return Config.TEXT_BUTTON;
end;

function u1.Press(p106, p107) -- Line: 810
    -- upvalues: u2 (ref), Runes (copy), u3 (ref), Config (copy), u7 (copy), u1 (copy)
    if not (u2 and Runes.Enabled) then
        return;
    end;

    if os.clock() - u3 < Config.PRESS_WAIT then
        return;
    end;

    local v108 = u7[p107];

    if not v108 then
        return;
    end;

    if v108.Hold or v108.Entry.Busy then
        return;
    end;

    local v109 = u1.FindCombo(p106, p107);
    local v110;

    if v109 or not Runes.GetHive(p106) then
        v110 = nil;
    else
        v110 = Runes.GetChangeLeft(v108.Entry.SilentSince);
    end;

    if v110 == 0 then
        u3 = os.clock();
        require(game.ReplicatedStorage.Events).ClientCall("RuneEvent", "Change", v108.ID);

        return;
    end;

    local Entry = v108.Entry;

    if Entry.Closed and true or Runes.GetCooldownLeft(Entry.LastUsed, Entry.Cooldown) > 0 then
        return;
    end;

    if not v109 then
        return;
    end;

    local v111;

    if Config.RBC_CLOSES_RUNES_ENABLED then
        local v112;
        v111, v112 = pcall(function() -- Line: 757
            return require(game.ReplicatedStorage.ClientStatTools).CheckIfRoboBearChallengeRoundIsRunning();
        end);

        if v111 then
            v111 = v112 == true;
        end;
    else
        v111 = false;
    end;

    if v111 then
        return;
    end;

    u3 = os.clock();
    require(game.ReplicatedStorage.Events).ClientCall("RuneEvent", "Press", v108.ID);
end;

local function viewOf(p113, p114, p115, p116) -- Line: 850
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v117 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
    local math_tan_ret = math.tan(v117);
    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local v118 = math_tan_ret * (ViewportSize.X / math.max(ViewportSize.Y, 1));
    local v119 = math.max(p114.Y / 2 / math_tan_ret, p114.X / 2 / v118) * p115;
    local math_max_ret = math.max(v119, p116 or 0);

    return CFrame.lookAt((p113 * CFrame.new(0, 0, math_max_ret)).Position, p113.Position);
end;

local function viewFrom(p120, p121, p122) -- Line: 872
    local math_rad_ret = math.rad(p122);
    local Position = (p120 * CFrame.new(0, math.sin(math_rad_ret) * p121, math.cos(math_rad_ret) * p121)).Position;

    return CFrame.lookAt(Position, p120.Position);
end;

local function playCamera(p123, p124, p125, u126) -- Line: 885
    -- upvalues: viewOf (copy), Config (copy), Runes (copy)
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    local CFrame2 = workspace.CurrentCamera.CFrame;
    local Magnitude = (viewOf(p124, p125, Config.COMBO_VIEW_MARGIN, Config.COMBO_VIEW_MIN).Position - p124.Position).Magnitude;
    local v127 = Magnitude * Config.HIVE_VIEW_FURTHER;
    local _, v128 = Runes.GetSlotsPlace(p123, Runes.GetHiveSlots(p123));

    if v128 then
        local Magnitude2 = (viewOf(p124, v128, Config.HIVE_VIEW_MARGIN).Position - p124.Position).Magnitude;
        v127 = math.max(v127, Magnitude2);
    end;

    local math_rad_ret = math.rad(Config.HIVE_VIEW_ANGLE);
    local Position = (p124 * CFrame.new(0, math.sin(math_rad_ret) * v127, math.cos(math_rad_ret) * v127)).Position;
    local CFrame_lookAt_ret = CFrame.lookAt(Position, p124.Position);
    local math_rad_ret2 = math.rad(Config.COMBO_VIEW_ANGLE);
    local Position2 = (p124 * CFrame.new(0, math.sin(math_rad_ret2) * Magnitude, math.cos(math_rad_ret2) * Magnitude)).Position;
    local CFrame_lookAt_ret2 = CFrame.lookAt(Position2, p124.Position);
    local u129 = CameraTools.Cutscenes.ZoomDisplay(CFrame_lookAt_ret, CFrame_lookAt_ret, 0, Config.HIVE_HOLD + 0.5, false);
    task.delay(Config.HIVE_HOLD, function() -- Line: 919
        -- upvalues: u129 (copy), u126 (copy), Runes (ref), Config (ref), CameraTools (copy), CFrame_lookAt_ret (copy), CFrame_lookAt_ret2 (copy), CFrame2 (copy)
        u129:Destroy();
        local v130 = u126 or Runes.GetLaunchDelay();
        local v131 = math.max(v130 - Config.HIVE_HOLD - Config.ZOOM_TIME, 0) + Config.CAMERA_AFTER_LAUNCH;
        CameraTools.Cutscenes.ZoomDisplay(CFrame_lookAt_ret, CFrame_lookAt_ret2, Config.ZOOM_TIME, v131, false):DoOnComplete(function() -- Line: 928
            -- upvalues: CameraTools (ref), CFrame2 (ref)
            CameraTools.GetActiveCamera().CFrame = CFrame2;
        end);
    end);
end;

local function microCamera(p132, p133, p134, p135) -- Line: 937
    -- upvalues: Config (copy), viewOf (copy)
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    local CFrame2 = workspace.CurrentCamera.CFrame;
    local v136 = viewOf(p132, Vector2.new(math.max(p133.X, Config.MICRO_VIEW_WIDTH), (math.max(p133.Y, Config.MICRO_VIEW_HEIGHT))), p135 or Config.MICRO_VIEW_MARGIN);
    CameraTools.Cutscenes.ZoomDisplay(v136, v136, 0, p134, false):DoOnComplete(function() -- Line: 953
        -- upvalues: CameraTools (copy), CFrame2 (copy)
        CameraTools.GetActiveCamera().CFrame = CFrame2;
    end);
end;

local u137 = { 0, 1, 2 };
local u138 = { 0, -1, 1, -2, 2 };
local u139 = { 1, -1 };

local function firstInTheWay(p140, p141, p142) -- Line: 987
    local table_clone_ret = table.clone(p142);

    for i = 1, 8 do
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = table_clone_ret;
        local v143 = workspace:Raycast(p140, (p141 - p140) * 0.97, RaycastParams_new_ret);

        if not v143 then
            return nil;
        end;

        if v143.Instance.Transparency < 0.9 then
            return (v143.Position - p140).Magnitude;
        end;

        table.insert(table_clone_ret, v143.Instance);
        local _ = i;
    end;

    return nil;
end;

local function fieldView(p144, p145) -- Line: 1016
    -- upvalues: u4 (ref), Players (copy), u137 (copy), u138 (copy), u139 (copy), Config (copy), firstInTheWay (copy)
    local FlowerZones = workspace:FindFirstChild("FlowerZones");

    if FlowerZones then
        if type(p144.Field) == "string" then
            FlowerZones = FlowerZones:FindFirstChild(p144.Field);
        else
            FlowerZones = false;
        end;
    end;

    if not (FlowerZones and FlowerZones:IsA("BasePart")) then
        return nil;
    end;

    local CFrame2 = p144.CFrame;
    local Vector3_new_ret = Vector3.new(CFrame2.ZVector.X, 0, CFrame2.ZVector.Z);

    if Vector3_new_ret.Magnitude < 0.05 then
        return nil;
    end;

    local Unit = Vector3_new_ret.Unit;
    local v146 = (Vector3.new(0, 1, 0)):Cross(Unit);
    local v147 = FlowerZones.CFrame * CFrame.new(0, FlowerZones.Size.Y / 2, 0);
    local Position = v147.Position;
    local v148 = {};

    for _, v in ipairs({ -1, 1 }) do
        local v149 = v;

        for _, v2 in ipairs({ -1, 1 }) do
            local Position2 = (v147 * CFrame.new(v149 * FlowerZones.Size.X / 2, 0, v2 * FlowerZones.Size.Z / 2)).Position;
            table.insert(v148, Position2);
        end;
    end;

    local v150 = {};

    for i = 1, 5 do
        local v151 = i;

        for i2 = 1, 5 do
            local Position2 = (v147 * CFrame.new(((v151 - 1) / 4 - 0.5) * FlowerZones.Size.X, 3, ((i2 - 1) / 4 - 0.5) * FlowerZones.Size.Z)).Position;
            table.insert(v150, Position2);
            local _ = i2;
        end;
    end;

    local v152 = (CFrame2.Position - Position):Dot(v146) >= 0 and 1 or -1;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v153 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
    local math_tan_ret = math.tan(v153);
    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local v154 = math_tan_ret * (ViewportSize.X / math.max(ViewportSize.Y, 1));
    local v155 = {};

    for _, v in ipairs({
        u4,
        workspace:FindFirstChild("Flowers"),
        workspace:FindFirstChild("Particles"),
        Players.LocalPlayer.Character
    }) do
        table.insert(v155, v);
    end;

    local Position2 = (CFrame2 * CFrame.new(0, 0, 1.5)).Position;
    local v156 = (1 / 0);
    local v157 = nil;

    for _, v in ipairs(u137) do
        local v158 = v;

        for _, v2 in ipairs(u138) do
            local v159 = v2;

            for _, v3 in ipairs(u139) do
                local v160 = Config.REVEAL_FIELD_TURN + Config.REVEAL_FIELD_TURN_STEP * v159;
                local v161 = Config.REVEAL_FIELD_PITCH + Config.REVEAL_FIELD_PITCH_STEP * v158;
                local v162;

                if v160 >= 0 and (v160 <= 85 and v161 <= 85) then
                    v162 = v160 > 0 and true or v3 == 1;
                else
                    v162 = false;
                end;

                if v162 and v156 > 0 then
                    local math_rad_ret = math.rad(v160);
                    local math_rad_ret2 = math.rad(v161);
                    local v163 = (Unit * math.cos(math_rad_ret) - v146 * (v152 * v3 * math.sin(math_rad_ret))) * math.cos(math_rad_ret2) + Vector3.new(0, 1, 0) * math.sin(math_rad_ret2);
                    local CFrame_lookAt_ret = CFrame.lookAt(Position + v163, Position);
                    local v164 = 0;

                    for _, v4 in ipairs({
                        CFrame2.Position,
                        v148[1],
                        v148[2],
                        v148[3],
                        v148[4]
                    }) do
                        local v165 = CFrame_lookAt_ret:VectorToObjectSpace(v4 - Position);
                        local v166 = math.abs(v165.X) / v154 + v165.Z;
                        local v167 = math.abs(v165.Y) / math_tan_ret + v165.Z;
                        v164 = math.max(v164, v166, v167);
                    end;

                    local v168 = v164 * Config.REVEAL_FIELD_MARGIN;
                    local CFrame_lookAt_ret2 = CFrame.lookAt(Position + v163 * v168, Position);
                    local Position3 = CFrame_lookAt_ret2.Position;
                    local v169 = 2 * v158 + math.abs(v159) * 1;

                    if firstInTheWay(Position3, Position2, v155) then
                        v169 = v169 + 10;
                    end;

                    if firstInTheWay(Position3, p145.Position, v155) then
                        v169 = v169 + 3;
                    end;

                    for _, v4 in ipairs(v150) do
                        if firstInTheWay(Position3, v4, v155) then
                            v169 = v169 + 1;
                        end;
                    end;

                    local v170 = v168 * Config.REVEAL_FIELD_NEAR;

                    for i = 1, 7 do
                        local v171 = i;

                        for i2 = 1, 7 do
                            local v172;

                            if firstInTheWay(Position3, Position3 + CFrame_lookAt_ret2:VectorToWorldSpace((Vector3.new(((v171 - 1) / 6 - 0.5) * 2 * v154, ((i2 - 1) / 6 - 0.5) * 2 * math_tan_ret, -1))).Unit * v170, v155) then
                                v169 = v169 + 1;
                                v172 = i2;
                            else
                                v172 = i2;
                            end;
                        end;
                    end;

                    if v169 < v156 then
                        v157 = CFrame_lookAt_ret2;
                        v156 = v169;
                    end;
                end;
            end;
        end;
    end;

    return v157;
end;

local function revealCamera(u173, u174, u175) -- Line: 1163
    -- upvalues: Config (copy)
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    local CFrame2 = workspace.CurrentCamera.CFrame;
    local math_max_ret = math.max(Config.REVEAL_FIELD_HOLD, 0);

    local function moveIn() -- Line: 1177
        -- upvalues: CameraTools (copy), u173 (copy), u174 (copy), Config (ref), u175 (copy), math_max_ret (copy), CFrame2 (copy)
        CameraTools.Cutscenes.ZoomDisplay(u173, u174, Config.REVEAL_ZOOM_TIME, math.max(u175 - math_max_ret - Config.REVEAL_ZOOM_TIME, 0), false):DoOnComplete(function() -- Line: 1181
            -- upvalues: CameraTools (ref), CFrame2 (ref)
            CameraTools.GetActiveCamera().CFrame = CFrame2;
        end);
    end;

    if math_max_ret <= 0 then
        moveIn();

        return;
    end;

    local u176 = CameraTools.Cutscenes.ZoomDisplay(u173, u173, 0, math_max_ret + 0.5, false);
    task.delay(math_max_ret, function() -- Line: 1196
        -- upvalues: u176 (copy), moveIn (copy)
        u176:Destroy();
        moveIn();
    end);
end;

local u177 = {};
local u178 = false;

local function runMicro(p179) -- Line: 1210
    -- upvalues: u177 (copy), u178 (ref)
    table.insert(u177, p179);

    if u178 then
        return;
    end;

    u178 = true;
    task.spawn(function() -- Line: 1217
        -- upvalues: u177 (ref), u178 (ref)
        while #u177 > 0 do
            local table_remove_ret = table.remove(u177, 1);
            local success, result = pcall(table_remove_ret);

            if not success then
                warn("Runes: a micro cutscene failed: " .. tostring(result));
            end;
        end;

        u178 = false;
    end);
end;

local function sizeOf(p180) -- Line: 1234
    -- upvalues: Runes (copy), RuneBuilder (copy)
    local v181 = Runes.ShapeFromKey(p180.Shape);

    if v181 then
        return RuneBuilder.Outline(v181, p180.Scale).Size;
    end;

    return Vector2.new(0, 0);
end;

local function flash(p182) -- Line: 1242
    -- upvalues: Config (copy)
    require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
        Pos = (p182.CFrame * CFrame.new(0, 0, 0.5)).Position,
        Dur = Config.MICRO_CHANGE,
        Radius = Config.MICRO_FLASH_RADIUS,
        Color = Config.MICRO_FLASH_COLOR
    });
end;

local function hideInterface() -- Line: 1253
    -- upvalues: Config (copy), Players (copy)
    local StarterGui = game:GetService("StarterGui");
    local v183 = {};

    for _, v in ipairs(Config.REVEAL_UI_KEPT or {}) do
        v183[v] = true;
    end;

    local u184 = {};
    local v185 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v185 then
        for _, child in ipairs(v185:GetChildren()) do
            if child:IsA("ScreenGui") and (child.Enabled and not v183[child.Name]) then
                child.Enabled = false;
                table.insert(u184, child);
            end;
        end;
    end;

    local u186 = {};

    for _, v in ipairs(Enum.CoreGuiType:GetEnumItems()) do
        if v ~= Enum.CoreGuiType.All then
            local success, result = pcall(function() -- Line: 1289
                -- upvalues: StarterGui (copy), v (copy)
                return StarterGui:GetCoreGuiEnabled(v);
            end);

            if success and (result and pcall(function() -- Line: 1294
                -- upvalues: StarterGui (copy), v (copy)
                StarterGui:SetCoreGuiEnabled(v, false);
            end)) then
                table.insert(u186, v);
            end;
        end;
    end;

    local u187 = false;
    pcall(function() -- Line: 1307
        -- upvalues: StarterGui (copy), u187 (ref)
        if StarterGui:GetCore("TopbarEnabled") == true then
            StarterGui:SetCore("TopbarEnabled", false);
            u187 = true;
        end;
    end);
    local u188 = false;

    return function() -- Line: 1316
        -- upvalues: u188 (ref), u184 (copy), u186 (copy), StarterGui (copy), u187 (ref)
        if u188 then
            return;
        end;

        u188 = true;

        for _, v in ipairs(u184) do
            if v.Parent then
                v.Enabled = true;
            end;
        end;

        for _, v in ipairs(u186) do
            pcall(function() -- Line: 1328
                -- upvalues: StarterGui (ref), v (copy)
                StarterGui:SetCoreGuiEnabled(v, true);
            end);
        end;

        if u187 then
            pcall(function() -- Line: 1334
                -- upvalues: StarterGui (ref)
                StarterGui:SetCore("TopbarEnabled", true);
            end);
        end;
    end;
end;

local function appearSound(p189, p190) -- Line: 1363
    -- upvalues: Config (copy)
    if not Config.APPEAR_SOUND then
        return;
    end;

    local Sounds = script:FindFirstChild("Sounds");

    if Sounds then
        Sounds = Sounds:FindFirstChild(p190 and "Appear" or "AppearNoCombo");
    end;

    if not (Sounds and Sounds:IsA("Sound")) then
        return;
    end;

    local SoundTools = require(game.ReplicatedStorage.SoundTools);
    local v191 = Sounds:Clone();
    v191.Name = "RuneAppearSound";
    v191.RollOffMode = Enum.RollOffMode.Linear;
    v191.RollOffMinDistance = Config.APPEAR_SOUND_FULL;
    v191.RollOffMaxDistance = Config.APPEAR_SOUND_REACH;
    SoundTools.Play(v191, p189.CFrame.Position, 20);
end;

local function reveal(u192, p193) -- Line: 1391
    -- upvalues: Runes (copy), u6 (copy), u7 (copy), RuneBuilder (copy), Config (copy), viewOf (copy), fieldView (copy), hideInterface (copy), revealCamera (copy), microCamera (copy), appearSound (copy), place (copy), flash (copy), endHold (copy), u177 (copy), u178 (ref)
    local v194;

    if type(u192) == "table" and (type(u192.ID) == "number" and (typeof(u192.CFrame) == "CFrame" and type(u192.Shape) == "string")) then
        v194 = Runes.ShapeFromKey(u192.Shape) ~= nil;
    else
        v194 = false;
    end;

    if not v194 then
        return;
    end;

    local u195;

    if type(p193) == "table" then
        u195 = p193.Cut == true;
    else
        u195 = false;
    end;

    local u196;

    if type(p193) == "table" then
        u196 = p193.Match == true;
    else
        u196 = false;
    end;

    local u197 = u6[u192.ID];

    if not u197 then
        u197 = {
            ID = u192.ID,
            Entry = u192
        };
        u6[u192.ID] = u197;
    end;

    if u197.Model then
        u7[u197.Model] = nil;
        u197.Model:Destroy();
        u197.Model = nil;
    end;

    u197.Entry = u192;
    u197.Hold = true;
    u197.Gone = nil;
    table.insert(u177, function() -- Line: 1426
        -- upvalues: u192 (copy), Runes (ref), RuneBuilder (ref), Config (ref), viewOf (ref), u195 (copy), fieldView (ref), hideInterface (ref), revealCamera (ref), microCamera (ref), appearSound (ref), u196 (copy), u197 (ref), place (ref), flash (ref), endHold (ref)
        local v198 = u192;
        local v199 = Runes.ShapeFromKey(v198.Shape);
        local v200;

        if v199 then
            v200 = RuneBuilder.Outline(v199, v198.Scale).Size;
        else
            v200 = Vector2.new(0, 0);
        end;

        local Vector2_new_ret = Vector2.new(math.max(v200.X, Config.MICRO_VIEW_WIDTH), (math.max(v200.Y, Config.MICRO_VIEW_HEIGHT)));
        local v201 = viewOf(u192.CFrame, Vector2_new_ret, Config.MICRO_VIEW_MARGIN);
        local v202 = nil;

        if Config.REVEAL_FIELD_VIEW and not u195 then
            local success, result = pcall(fieldView, u192, v201);

            if success then
                v202 = result;
            else
                warn("Runes: the view over the field could not be worked out: " .. tostring(result));
            end;
        end;

        local v203;

        if v202 then
            v203 = math.max(Config.REVEAL_FIELD_HOLD, 0) + Config.REVEAL_ZOOM_TIME + Config.REVEAL_BEFORE;
        else
            v203 = Config.MICRO_BEFORE;
        end;

        local v204 = v203 + Config.MICRO_CHANGE + Config.MICRO_AFTER;

        if Config.REVEAL_HIDES_UI then
            task.delay(v204, (hideInterface()));
        end;

        if v202 then
            revealCamera(v202, v201, v204);
        else
            microCamera(u192.CFrame, v200, v204);
        end;

        task.delay(math.max(v203 - Config.APPEAR_SOUND_LEAD, 0), function() -- Line: 1462
            -- upvalues: appearSound (ref), u192 (ref), u196 (ref)
            local success, result = pcall(appearSound, u192, u196);

            if not success then
                warn("Runes: the sound of a Rune appearing was not played: " .. tostring(result));
            end;
        end);
        task.wait(v203);
        local v205 = u197.Waiting or u192;
        u197.Waiting = nil;
        place(u197, v205, v205.Closed and true or Runes.GetCooldownLeft(v205.LastUsed, v205.Cooldown) > 0, Config.MICRO_CHANGE);
        flash(v205);
        task.wait(Config.MICRO_CHANGE + Config.MICRO_AFTER);
        endHold(u197);
    end);

    if not u178 then
        u178 = true;
        task.spawn(function() -- Line: 1217
            -- upvalues: u177 (ref), u178 (ref)
            while #u177 > 0 do
                local table_remove_ret = table.remove(u177, 1);
                local success, result = pcall(table_remove_ret);

                if not success then
                    warn("Runes: a micro cutscene failed: " .. tostring(result));
                end;
            end;

            u178 = false;
        end);
    end;
end;

local function swap(u206, u207) -- Line: 1486
    -- upvalues: u63 (ref), setSunk (copy), Config (copy), place (copy), Runes (copy), flash (copy), endHold (copy)
    u206.Hold = true;
    task.spawn(function() -- Line: 1494
        -- upvalues: u63 (ref), u206 (copy), setSunk (ref), Config (ref), u207 (copy), place (ref), Runes (ref), flash (ref), endHold (ref)
        local success, result = pcall(function() -- Line: 1496
            -- upvalues: u63 (ref), u206 (ref), setSunk (ref), Config (ref), u207 (ref), place (ref), Runes (ref), flash (ref)
            u63(u206);
            local v208 = (not u206.Model or u206.Sunk) and 0 or setSunk(u206, true, false);
            task.wait(v208 + math.max(Config.SWAP_PAUSE, 0));
            local table_clone_ret = table.clone(u206.Waiting or u206.Entry);
            table_clone_ret.Shape = u207;
            local v209 = not table_clone_ret.Busy and (table_clone_ret.Closed and true or Runes.GetCooldownLeft(table_clone_ret.LastUsed, table_clone_ret.Cooldown) > 0);
            place(u206, table_clone_ret, v209);
            setSunk(u206, true, true);
            local v210 = setSunk(u206, false, false);

            if Config.SWAP_FLASH then
                flash(table_clone_ret);
            end;

            task.wait(v210);
        end);

        if not success then
            warn("Runes: a Rune\'s change of shape was not shown: " .. tostring(result));
        end;

        endHold(u206);
    end);
end;

local function transform(p211, u212, u213) -- Line: 1537
    -- upvalues: u6 (copy), Runes (copy), Config (copy), u63 (ref), setSunk (copy), place (copy), flash (copy), endHold (copy), RuneBuilder (copy), microCamera (copy), playOwnSound (copy), u7 (copy), TweenService (copy), u177 (copy), u178 (ref)
    local u214 = u6[p211];

    if not (u214 and (u214.Model and not u214.Hold)) then
        return;
    end;

    if type(u212) ~= "string" or not Runes.ShapeFromKey(u212) then
        return;
    end;

    if not (u213 or Config.SWAP_USES_CAMERA) then
        u214.Hold = true;
        task.spawn(function() -- Line: 1494
            -- upvalues: u63 (ref), u214 (copy), setSunk (ref), Config (ref), u212 (copy), place (ref), Runes (ref), flash (ref), endHold (ref)
            local success, result = pcall(function() -- Line: 1496
                -- upvalues: u63 (ref), u214 (ref), setSunk (ref), Config (ref), u212 (ref), place (ref), Runes (ref), flash (ref)
                u63(u214);
                local v215 = (not u214.Model or u214.Sunk) and 0 or setSunk(u214, true, false);
                task.wait(v215 + math.max(Config.SWAP_PAUSE, 0));
                local table_clone_ret = table.clone(u214.Waiting or u214.Entry);
                table_clone_ret.Shape = u212;
                local v216 = not table_clone_ret.Busy and (table_clone_ret.Closed and true or Runes.GetCooldownLeft(table_clone_ret.LastUsed, table_clone_ret.Cooldown) > 0);
                place(u214, table_clone_ret, v216);
                setSunk(u214, true, true);
                local v217 = setSunk(u214, false, false);

                if Config.SWAP_FLASH then
                    flash(table_clone_ret);
                end;

                task.wait(v217);
            end);

            if not success then
                warn("Runes: a Rune\'s change of shape was not shown: " .. tostring(result));
            end;

            endHold(u214);
        end);

        return;
    end;

    u214.Hold = true;
    table.insert(u177, function() -- Line: 1566
        -- upvalues: u214 (copy), Runes (ref), RuneBuilder (ref), u212 (copy), microCamera (ref), u213 (copy), Config (ref), playOwnSound (ref), u7 (ref), TweenService (ref), place (ref), flash (ref), endHold (ref)
        local Entry = u214.Entry;
        local v218 = Runes.ShapeFromKey(Entry.Shape);
        local v219;

        if v218 then
            v219 = RuneBuilder.Outline(v218, Entry.Scale).Size;
        else
            v219 = Vector2.new(0, 0);
        end;

        local table_clone_ret = table.clone(u214.Entry);
        table_clone_ret.Shape = u212;
        local v220 = Runes.ShapeFromKey(table_clone_ret.Shape);
        local v221;

        if v220 then
            v221 = RuneBuilder.Outline(v220, table_clone_ret.Scale).Size;
        else
            v221 = Vector2.new(0, 0);
        end;

        microCamera(table_clone_ret.CFrame, Vector2.new(math.max(v219.X, v221.X), (math.max(v219.Y, v221.Y))), Runes.GetMicroTime());

        if u213 and Config.CHANGE_SOUND then
            local Position = table_clone_ret.CFrame.Position;
            task.delay(math.max(Config.MICRO_BEFORE - Config.CHANGE_SOUND_LEAD, 0), function() -- Line: 1582
                -- upvalues: playOwnSound (ref), Position (copy), Config (ref)
                pcall(playOwnSound, "Unlock", "RuneChangeSound", 8, Position, Config.UNLOCK_SOUND_FULL, Config.UNLOCK_SOUND_REACH);
            end);
        end;

        task.wait(Config.MICRO_BEFORE);

        if u214.Waiting then
            table_clone_ret = table.clone(u214.Waiting);
            table_clone_ret.Shape = u212;
        end;

        local Model = u214.Model;

        if Model then
            u7[Model] = nil;
            u214.Model = nil;

            for _, descendant in ipairs(Model:GetDescendants()) do
                if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                    TweenService:Create(descendant, TweenInfo.new(Config.MICRO_CHANGE, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play();
                end;
            end;

            task.delay(Config.MICRO_CHANGE + 0.05, function() -- Line: 1609
                -- upvalues: Model (copy)
                Model:Destroy();
            end);
        end;

        local v222 = not table_clone_ret.Busy and (table_clone_ret.Closed and true or Runes.GetCooldownLeft(table_clone_ret.LastUsed, table_clone_ret.Cooldown) > 0);
        place(u214, table_clone_ret, v222, Config.MICRO_CHANGE);
        flash(table_clone_ret);
        task.wait(Config.MICRO_CHANGE + Config.MICRO_AFTER);
        endHold(u214);
    end);

    if u178 then
        return;
    end;

    u178 = true;
    task.spawn(function() -- Line: 1217
        -- upvalues: u177 (ref), u178 (ref)
        while #u177 > 0 do
            local table_remove_ret = table.remove(u177, 1);
            local success, result = pcall(table_remove_ret);

            if not success then
                warn("Runes: a micro cutscene failed: " .. tostring(result));
            end;
        end;

        u178 = false;
    end);
end;

local function glowColor(p223, p224) -- Line: 1638
    -- upvalues: Config (copy)
    local v225 = Config.GLOW_COLOR:Lerp(Color3.fromHSV((p223 * Config.GLOW_RAINBOWS - p224 * Config.GLOW_RAINBOW_SPEED) % 1, Config.GLOW_RAINBOW_SATURATION, 1), Config.GLOW_RAINBOW);
    local v226 = 1 - Config.GLOW_PULSE * (math.sin(6.283185307179586 * (p223 * Config.GLOW_PULSES - p224 * Config.GLOW_PULSE_SPEED)) * 0.5 + 0.5);

    return Color3.new(v225.R * v226, v225.G * v226, v225.B * v226);
end;

local function newLine(p227, p228, p229, p230) -- Line: 1656
    -- upvalues: Config (copy)
    local Beam = Instance.new("Beam");
    Beam.Name = "GlowLine";
    Beam.Attachment0 = p227;
    Beam.Attachment1 = p228;
    Beam.Width0 = p229;
    Beam.Width1 = p229;
    Beam.FaceCamera = false;
    Beam.Segments = 1;
    Beam.LightEmission = Config.GLOW_EMISSION;
    Beam.LightInfluence = 0;
    Beam.Brightness = Config.GLOW_BRIGHTNESS;
    Beam.Transparency = NumberSequence.new(1);
    Beam.Parent = p230;

    return Beam;
end;

local function glow(u231, u232, u233, u234) -- Line: 1679
    -- upvalues: Config (copy), RunService (copy), glowColor (copy)
    local os_clock_ret = os.clock();
    local math_max_ret = math.max(Config.GLOW_IN, 0.01);
    local math_max_ret2 = math.max(Config.GLOW_OUT, 0.01);
    local u235 = nil;

    local function finish() -- Line: 1694
        -- upvalues: u235 (ref), u232 (copy)
        if u235 then
            u235:Disconnect();
        end;

        for _, v in ipairs(u232) do
            v:Destroy();
        end;
    end;

    if #u231 > 0 then
        u235 = RunService.RenderStepped:Connect(function() -- Line: 1708
            -- upvalues: os_clock_ret (copy), u234 (copy), u233 (copy), u235 (ref), u232 (copy), math_max_ret (copy), math_max_ret2 (copy), Config (ref), u231 (copy), glowColor (ref)
            local u236 = os.clock() - os_clock_ret;
            local u237 = u236 / math.max(u234, 0.05);

            if u237 >= 1 or not u233() then
                if u235 then
                    u235:Disconnect();
                end;

                for _, v in ipairs(u232) do
                    v:Destroy();
                end;

                return;
            end;

            local success, result = pcall(function() -- Line: 1718
                -- upvalues: u237 (copy), math_max_ret (ref), math_max_ret2 (ref), Config (ref), u231 (ref), glowColor (ref), u236 (copy)
                local math_min_ret = math.min(u237 / math_max_ret, (1 - u237) / math_max_ret2);
                local math_clamp_ret = math.clamp(math_min_ret, 0, 1);
                local NumberSequence_new_ret = NumberSequence.new(1 - math_clamp_ret);
                local math_sin_ret = math.sin(3.141592653589793 * Config.GLOW_BEATS * u237);
                local v238 = 1 + Config.GLOW_SWELL * math_sin_ret * math_sin_ret;

                for _, v in ipairs(u231) do
                    local Beam = v.Beam;
                    Beam.Color = ColorSequence.new(glowColor(v.From, u236), glowColor(v.To, u236));
                    Beam.Width0 = v.Width * v238;
                    Beam.Width1 = v.Width * v238;

                    if v.Gaps then
                        local v239 = {};

                        for _, v2 in ipairs(v.Gaps.Keypoints) do
                            table.insert(v239, NumberSequenceKeypoint.new(v2.Time, 1 - (1 - v2.Value) * math_clamp_ret));
                        end;

                        Beam.Transparency = NumberSequence.new(v239);
                    else
                        Beam.Transparency = NumberSequence_new_ret;
                    end;
                end;
            end);

            if not success then
                if u235 then
                    u235:Disconnect();
                end;

                for _, v in ipairs(u232) do
                    v:Destroy();
                end;

                warn("Runes: a border\'s glow stopped: " .. tostring(result));
            end;
        end);

        return;
    end;

    if u235 then
        u235:Disconnect();
    end;

    for _, v in ipairs(u232) do
        v:Destroy();
    end;
end;

local function activeColor(p240, p241) -- Line: 1772
    -- upvalues: Config (copy)
    local v242 = Config.ACTIVE_COLOR:Lerp(Color3.fromHSV((p240 * Config.ACTIVE_RAINBOWS - p241 * Config.ACTIVE_RAINBOW_SPEED) % 1, Config.ACTIVE_RAINBOW_SATURATION, 1), Config.ACTIVE_RAINBOW);
    local v243 = 1 - Config.ACTIVE_PULSE * (math.sin(6.283185307179586 * (p240 * Config.ACTIVE_PULSES - p241 * Config.ACTIVE_PULSE_SPEED)) * 0.5 + 0.5);

    return Color3.new(v242.R * v243, v242.G * v243, v242.B * v243);
end;

local function activeWidth(p244, p245, p246) -- Line: 1787
    -- upvalues: Config (copy)
    return p244 * (1 + Config.ACTIVE_WAVE * (math.sin(6.283185307179586 * (p245 * Config.ACTIVE_WAVES + p246 * Config.ACTIVE_WAVE_SPEED)) * 0.5 + 0.5));
end;

local function startActive(u247) -- Line: 1798
    -- upvalues: Runes (copy), Config (copy), RuneBuilder (copy), RunService (copy), activeColor (copy)
    local Model = u247.Model;
    local Entry = u247.Entry;
    local u248;

    if Model then
        u248 = Model.PrimaryPart;
    else
        u248 = Model;
    end;

    local v249 = Runes.ShapeFromKey(Entry.Shape);

    if not (u248 and v249) then
        return;
    end;

    local v250 = Entry.Scale or Config.SCALE;
    local v251 = Config.ACTIVE_LINE_WIDTH * v250;
    local BorderLines, v252 = RuneBuilder.GetBorderLines(v249, v250, v251 * (1 + Config.ACTIVE_WAVE / 2));
    local u253 = v252 + Config.GLOW_LINE_ABOVE;
    local u254 = {};
    local u255 = {};

    for _, v in ipairs(BorderLines) do
        local v256 = v;

        for i, v2 in ipairs(v) do
            local Direction = v2.Direction;
            local Inward = v2.Inward;

            local function attach(p257) -- Line: 1825
                -- upvalues: u253 (copy), Direction (copy), Inward (copy), u248 (copy), u254 (copy)
                local Attachment = Instance.new("Attachment");
                Attachment.CFrame = CFrame.fromMatrix(Vector3.new(p257.X, p257.Y, u253), Vector3.new(Direction.X, Direction.Y, 0), (Vector3.new(Inward.X, Inward.Y, 0)));
                Attachment.Parent = u248;
                table.insert(u254, Attachment);

                return Attachment;
            end;

            local From = v2.From;
            local Attachment = Instance.new("Attachment");
            Attachment.CFrame = CFrame.fromMatrix(Vector3.new(From.X, From.Y, u253), Vector3.new(Direction.X, Direction.Y, 0), (Vector3.new(Inward.X, Inward.Y, 0)));
            Attachment.Parent = u248;
            table.insert(u254, Attachment);
            local To = v2.To;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.CFrame = CFrame.fromMatrix(Vector3.new(To.X, To.Y, u253), Vector3.new(Direction.X, Direction.Y, 0), (Vector3.new(Inward.X, Inward.Y, 0)));
            Attachment2.Parent = u248;
            table.insert(u254, Attachment2);
            local Beam = Instance.new("Beam");
            Beam.Name = "GlowLine";
            Beam.Attachment0 = Attachment;
            Beam.Attachment1 = Attachment2;
            Beam.Width0 = v251;
            Beam.Width1 = v251;
            Beam.FaceCamera = false;
            Beam.Segments = 1;
            Beam.LightEmission = Config.GLOW_EMISSION;
            Beam.LightInfluence = 0;
            Beam.Brightness = Config.GLOW_BRIGHTNESS;
            Beam.Transparency = NumberSequence.new(1);
            Beam.Parent = u248;
            Beam.Name = "ActiveLine";
            Beam.Brightness = Config.ACTIVE_BRIGHTNESS;
            table.insert(u254, Beam);
            table.insert(u255, {
                Beam = Beam,
                From = v2.Along,
                To = not v256[i + 1] and 1 or v256[i + 1].Along,
                Width = v251
            });
        end;
    end;

    local u258 = {
        EndAt = nil,
        Model = Model,
        Began = os.clock()
    };
    local u259 = nil;

    local function u260() -- Line: 1851
        -- upvalues: u259 (ref), u254 (copy), u247 (copy), u258 (copy)
        if u259 then
            u259:Disconnect();
            u259 = nil;
        end;

        for _, v in ipairs(u254) do
            v:Destroy();
        end;

        if u247.ActiveGlow == u258 then
            u247.ActiveGlow = nil;
        end;
    end;

    u258.Finish = u260;
    u247.ActiveGlow = u258;

    if #u255 <= 0 then
        u260();

        return;
    end;

    u259 = RunService.RenderStepped:Connect(function() -- Line: 1872
        -- upvalues: u247 (copy), Model (copy), u248 (copy), u260 (copy), u258 (copy), Config (ref), u255 (copy), activeColor (ref)
        if u247.Model ~= Model or (Model.Parent == nil or u248.Parent == nil) then
            u260();

            return;
        end;

        local os_clock_ret = os.clock();
        local u261 = os_clock_ret - u258.Began;
        local v262 = u261 / math.max(Config.ACTIVE_IN, 0.01);
        local math_clamp_ret = math.clamp(v262, 0, 1);

        if u258.EndAt then
            local v263 = 1 - (os_clock_ret - u258.EndAt) / math.max(Config.ACTIVE_OUT, 0.01);

            if v263 <= 0 then
                u260();

                return;
            end;

            math_clamp_ret = math.min(math_clamp_ret, v263);
        end;

        local success, result = pcall(function() -- Line: 1894
            -- upvalues: math_clamp_ret (ref), u255 (ref), activeColor (ref), u261 (copy), Config (ref)
            local NumberSequence_new_ret = NumberSequence.new(1 - math_clamp_ret);

            for _, v in ipairs(u255) do
                local Beam = v.Beam;
                Beam.Color = ColorSequence.new(activeColor(v.From, u261), activeColor(v.To, u261));
                Beam.Width0 = v.Width * (1 + Config.ACTIVE_WAVE * (math.sin(6.283185307179586 * (v.From * Config.ACTIVE_WAVES + u261 * Config.ACTIVE_WAVE_SPEED)) * 0.5 + 0.5));
                Beam.Width1 = v.Width * (1 + Config.ACTIVE_WAVE * (math.sin(6.283185307179586 * (v.To * Config.ACTIVE_WAVES + u261 * Config.ACTIVE_WAVE_SPEED)) * 0.5 + 0.5));
                Beam.Transparency = NumberSequence_new_ret;
            end;
        end);

        if not success then
            u260();
            warn("Runes: the active Rune\'s glow stopped: " .. tostring(result));
        end;
    end);
end;

u63 = function(p264) -- Line: 1918
    -- upvalues: Config (copy), startActive (copy)
    if not p264.Model then
        return;
    end;

    local v265;

    if Config.ACTIVE_GLOW == true and p264.Entry.Active == true then
        v265 = not p264.Hold and not p264.Sunk;
    else
        v265 = false;
    end;

    local ActiveGlow = p264.ActiveGlow;

    if ActiveGlow and ActiveGlow.Model ~= p264.Model then
        ActiveGlow.Finish();
        ActiveGlow = nil;
    end;

    if v265 and not ActiveGlow then
        startActive(p264);

        return;
    end;

    if v265 and (ActiveGlow and ActiveGlow.EndAt) then
        ActiveGlow.EndAt = nil;

        return;
    end;

    if not (v265 or (not ActiveGlow or ActiveGlow.EndAt)) then
        ActiveGlow.EndAt = os.clock();
    end;
end;

local function findBorder(p266, p267) -- Line: 1949
    local HiveComboBorders = workspace:FindFirstChild("HiveComboBorders");

    if HiveComboBorders then
        HiveComboBorders = HiveComboBorders:FindFirstChild(p266.Name);
    end;

    if not HiveComboBorders then
        return nil;
    end;

    local v268 = (1 / 0);
    local v269 = nil;

    for _, child in ipairs(HiveComboBorders:GetChildren()) do
        if child:IsA("Model") then
            local Magnitude = (child:GetBoundingBox().Position - p267).Magnitude;

            if Magnitude < v268 and Magnitude <= 2 then
                v269 = child;
                v268 = Magnitude;
            end;
        end;
    end;

    return v269;
end;

local function shine(p270, u271, p272) -- Line: 1975
    -- upvalues: findBorder (copy), Config (copy), glow (copy)
    local v273 = findBorder(p270, u271.Position);

    if v273 then
        local Part = Instance.new("Part");
        Part.Name = "RuneShineGlow";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.CFrame = u271;
        Part.Parent = workspace:FindFirstChild("Particles") or workspace;

        local function _(p274) -- Line: 2004
            -- upvalues: u271 (copy), Config (ref), Part (copy)
            local v275 = u271:ToObjectSpace(p274.WorldCFrame);
            local Attachment = Instance.new("Attachment");
            Attachment.CFrame = v275 + Vector3.new(0, 0, Config.GLOW_LINE_ABOVE);
            Attachment.Parent = Part;

            return Attachment, math.atan2(v275.Y, v275.X) / 6.283185307179586 % 1;
        end;

        local v276 = {};
        local v277 = { Part };

        for _, descendant in ipairs(v273:GetDescendants()) do
            if descendant:IsA("Beam") and (descendant.Name == "Line" and (descendant.Attachment0 and descendant.Attachment1)) then
                local v278 = u271:ToObjectSpace(descendant.Attachment0.WorldCFrame);
                local Attachment = Instance.new("Attachment");
                Attachment.CFrame = v278 + Vector3.new(0, 0, Config.GLOW_LINE_ABOVE);
                Attachment.Parent = Part;
                local v279 = math.atan2(v278.Y, v278.X) / 6.283185307179586 % 1;
                local v280 = u271:ToObjectSpace(descendant.Attachment1.WorldCFrame);
                local Attachment2 = Instance.new("Attachment");
                Attachment2.CFrame = v280 + Vector3.new(0, 0, Config.GLOW_LINE_ABOVE);
                Attachment2.Parent = Part;
                local v281 = math.atan2(v280.Y, v280.X) / 6.283185307179586 % 1;
                local v282 = math.max(descendant.Width0, descendant.Width1) * Config.SHINE_LINE_WIDTH;
                local v283 = {};
                local Beam = Instance.new("Beam");
                Beam.Name = "GlowLine";
                Beam.Attachment0 = Attachment;
                Beam.Attachment1 = Attachment2;
                Beam.Width0 = v282;
                Beam.Width1 = v282;
                Beam.FaceCamera = false;
                Beam.Segments = 1;
                Beam.LightEmission = Config.GLOW_EMISSION;
                Beam.LightInfluence = 0;
                Beam.Brightness = Config.GLOW_BRIGHTNESS;
                Beam.Transparency = NumberSequence.new(1);
                Beam.Parent = Part;
                v283.Beam = Beam;
                v283.From = v279;
                v283.To = v281;
                v283.Width = v282;
                v283.Gaps = descendant.Transparency;
                table.insert(v276, v283);
            end;
        end;

        glow(v276, v277, function() -- Line: 2032
            -- upvalues: Part (copy)
            return Part.Parent ~= nil;
        end, Config.SHINE_TIME);
    end;

    if Config.SHINE_FLASH then
        require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
            Pos = u271.Position,
            Dur = Config.SHINE_TIME,
            Radius = math.max(p272.X, p272.Y) / 2 * Config.SHINE_FLASH_SIZE,
            Color = Config.SHINE_FLASH_COLOR
        });
    end;
end;

local function addTrail(p284) -- Line: 2051
    -- upvalues: Config (copy)
    if Config.PROJECTILE_TRAIL_TIME <= 0 or Config.PROJECTILE_TRAIL_WIDTH <= 0 then
        return nil;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, Config.PROJECTILE_TRAIL_WIDTH / 2, 0);
    Attachment.Parent = p284;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, -Config.PROJECTILE_TRAIL_WIDTH / 2, 0);
    Attachment2.Parent = p284;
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
    Trail.Parent = p284;

    return Trail;
end;

local function burst(p285, p286, p287) -- Line: 2082
    -- upvalues: Config (copy)
    require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
        Pos = p285,
        Dur = p287,
        Radius = p286,
        Color = Config.PROJECTILE_COLOR
    });
end;

local function launchBall(u288, u289, u290, u291, u292) -- Line: 2094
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
    Part.CFrame = CFrame.new(u288);
    local v293 = addTrail(Part);

    if v293 then
        v293.Enabled = true;
    end;

    Part.Parent = workspace:FindFirstChild("Particles") or workspace;
    local math_min_ret = math.min((u289 - u288).Magnitude * Config.PROJECTILE_ARC, Config.PROJECTILE_ARC_MAX);
    local u294 = 0;
    local u295 = nil;
    u295 = RunService.RenderStepped:Connect(function(p296) -- Line: 2127
        -- upvalues: u294 (ref), u290 (copy), u295 (ref), Part (copy), u289 (copy), u291 (copy), Config (ref), u292 (copy), u288 (copy), math_min_ret (copy)
        u294 = u294 + p296;
        local v297 = u294 / math.max(u290, 0.05);

        if v297 < 1 then
            local CFrame_new = CFrame.new;
            local v298 = u288:Lerp(u289, v297);
            local v299 = math.sin(3.141592653589793 * v297) * math_min_ret;
            Part.CFrame = CFrame_new(v298 + Vector3.new(0, v299, 0));

            return;
        end;

        u295:Disconnect();
        Part:Destroy();
        local v300 = u291 or Config.HIT_FLASH_RADIUS;
        local v301 = u292 or Config.HIT_FLASH_TIME;
        require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
            Pos = u289,
            Dur = v301,
            Radius = v300,
            Color = Config.PROJECTILE_COLOR
        });
    end);
end;

local function curve(p302, p303, p304, p305, p306) -- Line: 2146
    local v307 = 1 - p306;

    return p302 * (v307 * v307 * v307) + p303 * (3 * v307 * v307 * p306) + p304 * (3 * v307 * p306 * p306) + p305 * (p306 * p306 * p306);
end;

local function flyPiece(p308, p309, u310) -- Line: 2153
    -- upvalues: RuneBuilder (copy), addTrail (copy), RunService (copy), Config (copy)
    local u311 = RuneBuilder.BuildPiece(p308, p309);
    local PieceParts = RuneBuilder.GetPieceParts(u311);

    if #PieceParts <= 0 then
        u311:Destroy();

        return false;
    end;

    local From = u310.From;
    local To = u310.To;
    local u312 = u310.StartScale or 1;
    local u313 = u310.EndScale or 1;
    local u314 = math.abs(u312 - 1) > 0.01 and true or math.abs(u313 - 1) > 0.01;
    local math_max_ret = math.max(u310.Appear or 0, 0);

    for _, v in ipairs(PieceParts) do
        v.Transparency = math_max_ret > 0 and 1 or 0;
    end;

    if u314 then
        u311:ScaleTo(u312);
    end;

    u311:PivotTo(From);
    local u315 = addTrail(u311.PrimaryPart);
    u311.Parent = workspace:FindFirstChild("Particles") or workspace;
    local u316 = 0;
    local u317 = false;
    local u318 = nil;
    u318 = RunService.RenderStepped:Connect(function(p319) -- Line: 2198
        -- upvalues: u311 (copy), u318 (ref), u316 (ref), math_max_ret (copy), PieceParts (copy), u317 (ref), u315 (copy), u310 (copy), u314 (copy), u313 (copy), To (copy), Config (ref), u312 (copy), From (copy)
        if not u311.Parent then
            u318:Disconnect();

            return;
        end;

        u316 = u316 + p319;

        if u316 < math_max_ret then
            local v320 = 1 - u316 / math_max_ret;

            for _, v in ipairs(PieceParts) do
                v.Transparency = v320;
            end;

            return;
        end;

        if not u317 then
            u317 = true;

            for _, v in ipairs(PieceParts) do
                v.Transparency = 0;
            end;

            if u315 then
                u315.Enabled = true;
            end;
        end;

        local v321 = (u316 - math_max_ret) / math.max(u310.Seconds, 0.05);

        if v321 >= 1 then
            u318:Disconnect();

            if u314 then
                u311:ScaleTo(u313);
            end;

            u311:PivotTo(To);

            if u315 then
                u315.Enabled = false;
            end;

            u310.OnArrive(u311, PieceParts);

            return;
        end;

        local v322 = v321 / math.max(Config.PIECE_TURN_BY, 0.05);
        local math_clamp_ret = math.clamp(v322, 0, 1);

        if u314 then
            u311:ScaleTo(u312 + (u313 - u312) * v321);
        end;

        local v323 = 1 - v321;
        u311:PivotTo(CFrame.new(From.Position * (v323 * v323 * v323) + u310.P1 * (3 * v323 * v323 * v321) + u310.P2 * (3 * v323 * v321 * v321) + To.Position * (v321 * v321 * v321)) * From.Rotation:Lerp(To.Rotation, math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2)));
    end);

    return true;
end;

local function fadeAway(u324, u325, p326, u327) -- Line: 2265
    -- upvalues: TweenService (copy)
    task.delay(p326, function() -- Line: 2269
        -- upvalues: u325 (copy), u327 (copy), TweenService (ref), u324 (copy)
        for _, v in ipairs(u325) do
            if v.Parent then
                TweenService:Create(v, TweenInfo.new(u327, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Transparency = 1
                }):Play();
            end;
        end;

        task.delay(u327 + 0.05, function() -- Line: 2277
            -- upvalues: u324 (ref)
            u324:Destroy();
        end);
    end);
end;

local function holeFront(p328) -- Line: 2286
    -- upvalues: Config (copy)
    return p328 * CFrame.new(0, 0, (not Config.PLATE_ENABLED and 0 or Config.PLATE_DEPTH) + Config.HOLE_OFF_WALL + Config.HOLE_DEPTH + Config.PIECE_DEPTH / 2 + 0.005);
end;

local function launchToHole(p329, p330, p331, p332, p333, p334, u335, u336) -- Line: 2293
    -- upvalues: Config (copy), flyPiece (copy), TweenService (copy)
    local v337 = p332 * CFrame.new(0, 0, Config.PIECE_OFF_HIVE);
    local u338 = p331 * CFrame.new(0, 0, (not Config.PLATE_ENABLED and 0 or Config.PLATE_DEPTH) + Config.HOLE_OFF_WALL + Config.HOLE_DEPTH + Config.PIECE_DEPTH / 2 + 0.005);
    local Magnitude = (u338.Position - v337.Position).Magnitude;
    local math_min_ret = math.min(Magnitude * Config.PIECE_LEAD, Config.PIECE_LEAD_MAX);
    local math_min_ret2 = math.min(Magnitude * Config.PROJECTILE_ARC, Config.PROJECTILE_ARC_MAX);

    return flyPiece(p329, p330, {
        EndScale = 1,
        From = v337,
        To = u338,
        P1 = v337.Position + v337.ZVector * math_min_ret + Vector3.new(0, math_min_ret2 * 2, 0),
        P2 = u338.Position + u338.ZVector * math_min_ret,
        Seconds = p333,
        Appear = p334,
        StartScale = 1 / p330,

        OnArrive = function(u339, u340) -- Line: 2322, Name: OnArrive
            -- upvalues: u338 (copy), Config (ref), u335 (copy), TweenService (ref), u336 (copy)
            local Position = u338.Position;
            local HIT_FLASH_RADIUS = Config.HIT_FLASH_RADIUS;
            local HIT_FLASH_TIME = Config.HIT_FLASH_TIME;
            require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
                Pos = Position,
                Dur = HIT_FLASH_TIME,
                Radius = HIT_FLASH_RADIUS,
                Color = Config.PROJECTILE_COLOR
            });

            if u335 then
                local FILL_FADE = Config.FILL_FADE;
                task.delay(Config.FILL_HOLD, function() -- Line: 2269
                    -- upvalues: u340 (copy), FILL_FADE (copy), TweenService (ref), u339 (copy)
                    for _, v in ipairs(u340) do
                        if v.Parent then
                            TweenService:Create(v, TweenInfo.new(FILL_FADE, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Transparency = 1
                            }):Play();
                        end;
                    end;

                    task.delay(FILL_FADE + 0.05, function() -- Line: 2277
                        -- upvalues: u339 (ref)
                        u339:Destroy();
                    end);
                end);
            else
                u339:Destroy();
            end;

            u336();
        end
    });
end;

local function launchToField(p341, p342, p343, u344, p345) -- Line: 2340
    -- upvalues: Config (copy), flyPiece (copy), TweenService (copy), launchBall (copy)
    local v346 = p343 * CFrame.new(0, 0, (not Config.PLATE_ENABLED and 0 or Config.PLATE_DEPTH) + Config.HOLE_OFF_WALL + Config.HOLE_DEPTH + Config.PIECE_DEPTH / 2 + 0.005);
    local v347 = (u344 - v346.Position) * Vector3.new(1, 0, 1);
    local v348 = v347.Magnitude <= 0.01 and Vector3.new(0, 0, -1) or v347.Unit;
    local CFrame_fromMatrix_ret = CFrame.fromMatrix(u344, v348:Cross(Vector3.new(0, 1, 0)), v348, Vector3.new(0, 1, 0));
    local Magnitude = (u344 - v346.Position).Magnitude;
    local math_min_ret = math.min(Magnitude * Config.PIECE_LEAD, Config.PIECE_LEAD_MAX);
    local math_min_ret2 = math.min(Magnitude * Config.FIELD_ARC, Config.PROJECTILE_ARC_MAX);

    if p341 then
        p341 = flyPiece(p341, p342, {
            Appear = 0,
            StartScale = 1,
            From = v346,
            To = CFrame_fromMatrix_ret,
            P1 = v346.Position + v346.ZVector * math_min_ret + Vector3.new(0, math_min_ret2 * 2, 0),
            P2 = u344 + Vector3.new(0, math_min_ret2 * 2, 0),
            Seconds = p345,
            EndScale = Config.FIELD_GROW,

            OnArrive = function(u349, u350) -- Line: 2368, Name: OnArrive
                -- upvalues: u344 (copy), Config (ref), TweenService (ref)
                local FIELD_FLASH_RADIUS = Config.FIELD_FLASH_RADIUS;
                local FIELD_FLASH_TIME = Config.FIELD_FLASH_TIME;
                require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
                    Pos = u344,
                    Dur = FIELD_FLASH_TIME,
                    Radius = FIELD_FLASH_RADIUS,
                    Color = Config.PROJECTILE_COLOR
                });
                local FIELD_FADE = Config.FIELD_FADE;
                task.delay(0, function() -- Line: 2269
                    -- upvalues: u350 (copy), FIELD_FADE (copy), TweenService (ref), u349 (copy)
                    for _, v in ipairs(u350) do
                        if v.Parent then
                            TweenService:Create(v, TweenInfo.new(FIELD_FADE, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Transparency = 1
                            }):Play();
                        end;
                    end;

                    task.delay(FIELD_FADE + 0.05, function() -- Line: 2277
                        -- upvalues: u349 (ref)
                        u349:Destroy();
                    end);
                end);
            end
        });
    end;

    if not p341 then
        launchBall(v346.Position, u344, p345, Config.FIELD_FLASH_RADIUS, Config.FIELD_FLASH_TIME);
    end;
end;

local function activateSound(p351, u352, u353, p354, u355) -- Line: 2399
    -- upvalues: Config (copy), RunService (copy)
    local Sounds = script:FindFirstChild("Sounds");

    if Sounds then
        Sounds = Sounds:FindFirstChild(p351.Sound);
    end;

    if not (Sounds and Sounds:IsA("Sound")) then
        return;
    end;

    local SoundTools = require(game.ReplicatedStorage.SoundTools);
    local u356 = Sounds:Clone();
    u356.Name = "RuneActivateSound";
    u356.RollOffMode = Enum.RollOffMode.Linear;
    u356.RollOffMinDistance = Config.ACTIVATE_SOUND_FULL;
    u356.RollOffMaxDistance = Config.ACTIVATE_SOUND_REACH;
    local v357 = Config.ACTIVATE_SOUND_FOLLOWS == true;
    local os_clock_ret = os.clock();
    local v358;

    if v357 then
        v358 = u352;
    else
        v358 = u353;
    end;

    SoundTools.Play(u356, v358, 15);

    if not u356.IsLoaded then
        u356.Loaded:Once(function() -- Line: 2430
            -- upvalues: os_clock_ret (copy), u356 (copy)
            local v359 = os.clock() - os_clock_ret;

            if v359 > 0.05 and u356.Parent then
                u356.TimePosition = v359;
            end;
        end);
    end;

    if not v357 then
        return;
    end;

    local Parent = u356.Parent;

    if not (Parent and Parent:IsA("Attachment")) then
        return;
    end;

    task.delay(p354, function() -- Line: 2444
        -- upvalues: RunService (ref), Parent (copy), u355 (copy), u352 (copy), u353 (copy)
        local os_clock_ret2 = os.clock();
        local u360 = nil;
        u360 = RunService.Heartbeat:Connect(function() -- Line: 2449
            -- upvalues: Parent (ref), u360 (ref), os_clock_ret2 (copy), u355 (ref), u352 (ref), u353 (ref)
            if not Parent.Parent then
                u360:Disconnect();

                return;
            end;

            local v361 = (os.clock() - os_clock_ret2) / math.max(u355, 0.01);
            local math_clamp_ret = math.clamp(v361, 0, 1);
            Parent.WorldPosition = u352:Lerp(u353, math_clamp_ret);

            if math_clamp_ret >= 1 then
                u360:Disconnect();
            end;
        end);
    end);
end;

local function onActivated(p362) -- Line: 2470
    -- upvalues: Runes (copy), Players (copy), Config (copy), u6 (copy), activateSound (copy), playCamera (copy), shine (copy), setSeal (copy), launchToField (copy), launchToHole (copy), launchBall (copy)
    if not Runes.Enabled then
        return;
    end;

    if type(p362) ~= "table" then
        return;
    end;

    local u363;

    if type(p362.UserId) == "number" then
        u363 = Players:GetPlayerByUserId(p362.UserId);
    else
        u363 = false;
    end;

    local v364 = u363 == Players.LocalPlayer;

    if u363 then
        u363 = Runes.GetHive(u363);
    end;

    local v365;

    if type(p362.Combo) == "table" then
        v365 = p362.Combo.Slots;
    else
        v365 = false;
    end;

    local u366, u367;

    if u363 and type(v365) == "table" then
        u366, u367 = Runes.GetSlotsPlace(u363, v365);
    else
        u366 = nil;
        u367 = nil;
    end;

    local v368;

    if typeof(p362.Base) == "CFrame" then
        v368 = p362.Base;
    else
        v368 = nil;
    end;

    local u369 = Runes.ShapeFromKey(p362.Shape);
    local u370;

    if type(p362.Scale) == "number" and p362.Scale > 0 then
        u370 = p362.Scale;
    else
        u370 = Config.SCALE;
    end;

    local u371;

    if typeof(p362.From) == "Vector3" then
        u371 = p362.From;
    else
        u371 = u366 and u366.Position;
    end;

    local u372;

    if typeof(p362.To) == "Vector3" then
        u372 = p362.To;
    elseif v368 then
        u372 = v368.Position;
    end;

    if not (u371 and u372) then
        return;
    end;

    local u373 = v368 or CFrame.new(u372);
    local ActivateSound = Runes.GetActivateSound(p362.Sound);
    local ActivateTimes, u374, u375 = Runes.GetActivateTimes(p362.Sound, (u372 - u371).Magnitude);

    if type(p362.Flight) == "number" then
        u374 = p362.Flight;
    end;

    if type(p362.Pause) == "number" then
        u375 = math.max(p362.Pause, 0);
    end;

    local u376;

    if typeof(p362.Target) == "Vector3" then
        u376 = p362.Target;
    else
        u376 = nil;
    end;

    local u377;

    if type(p362.FieldFlight) == "number" then
        u377 = p362.FieldFlight;
    elseif u376 then
        u377 = Runes.GetFlightTime((u376 - u372).Magnitude);
    else
        u377 = u376;
    end;

    local u378;

    if v364 then
        u378 = u6[p362.ID];
    else
        u378 = nil;
    end;

    if ActivateSound and (v364 or Config.ACTIVATE_SOUND_OTHERS) then
        local success, result = pcall(activateSound, ActivateSound, u371, u372, ActivateTimes, u374);

        if not success then
            warn("Runes: the sound of a Rune being activated was not played: " .. tostring(result));
        end;
    end;

    if v364 and (u363 and u366) then
        local success, result = pcall(playCamera, u363, u366, u367, ActivateTimes);

        if not success then
            warn("Runes: the cutscene\'s camera failed: " .. tostring(result));
        end;
    end;

    if u363 and u366 then
        task.delay(math.max(ActivateTimes - (Config.LAUNCH_AFTER_ZOOM - Config.SHINE_AFTER_ZOOM), 0), function() -- Line: 2544
            -- upvalues: shine (ref), u363 (copy), u366 (ref), u367 (ref)
            local success, result = pcall(shine, u363, u366, u367);

            if not success then
                warn("Runes: the combo\'s shine failed: " .. tostring(result));
            end;
        end);
    end;

    local function landed() -- Line: 2552
        -- upvalues: u378 (copy), setSeal (ref), u376 (copy), u375 (ref), launchToField (ref), u369 (copy), u370 (copy), u373 (ref), u377 (copy)
        if u378 and (u378.Model and not u378.Hold) then
            setSeal(u378, true, true);
        end;

        if u376 then
            task.delay(u375, function() -- Line: 2562
                -- upvalues: launchToField (ref), u369 (ref), u370 (ref), u373 (ref), u376 (ref), u377 (ref)
                local success, result = pcall(launchToField, u369, u370, u373, u376, u377);

                if not success then
                    warn("Runes: the piece that flies into the field failed: " .. tostring(result));
                end;
            end);
        end;
    end;

    local u379 = not Config.PIECE_ENABLED and 0 or math.clamp(Config.PIECE_APPEAR_TIME, 0, ActivateTimes);
    task.delay(ActivateTimes - u379, function() -- Line: 2576
        -- upvalues: Config (ref), u369 (copy), u366 (ref), launchToHole (ref), u370 (copy), u373 (ref), u374 (copy), u379 (copy), u378 (copy), landed (copy), launchBall (ref), u371 (copy), u372 (copy)
        local v380;

        if Config.PIECE_ENABLED and (u369 and u366) then
            local success, result = pcall(launchToHole, u369, u370, u373, u366, u374, u379, u378 ~= nil, landed);

            if success then
                v380 = result == true;
            else
                v380 = success;
            end;

            if not success then
                warn("Runes: the piece that flies to the hole failed: " .. tostring(result));
            end;
        else
            v380 = false;
        end;

        if not v380 then
            task.delay(u379, function() -- Line: 2589
                -- upvalues: launchBall (ref), u371 (ref), u372 (ref), u374 (ref), landed (ref)
                local success, result = pcall(launchBall, u371, u372, u374);

                if not success then
                    warn("Runes: the projectile failed: " .. tostring(result));
                end;

                task.delay(u374, landed);
            end);
        end;
    end);
end;

local u381 = {};
local u382 = {};
local u383 = {};

local function glowRune(p384) -- Line: 2629
    -- upvalues: Runes (copy), Config (copy), RuneBuilder (copy), TweenService (copy), glow (copy)
    local Model = p384.Model;
    local Entry = p384.Entry;
    local u385;

    if Model then
        u385 = Model.PrimaryPart;
    else
        u385 = Model;
    end;

    local v386 = Runes.ShapeFromKey(Entry.Shape);

    if not (u385 and v386) then
        return;
    end;

    local v387 = Entry.Scale or Config.SCALE;
    local v388 = Config.WAKE_LINE_WIDTH * v387;
    local BorderParts = RuneBuilder.GetBorderParts(Model);

    for _, v in ipairs(BorderParts) do
        v.Material = Enum.Material.Neon;
        v.Color = Config.WAKE_FLASH_COLOR;
        local v389 = {
            Color = Config.BORDER_COLOR
        };
        TweenService:Create(v, TweenInfo.new(Config.WAKE_FLASH_TIME, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v389):Play();
    end;

    task.delay(Config.WAKE_FLASH_TIME + 0.02, function() -- Line: 2654
        -- upvalues: BorderParts (copy), Config (ref)
        for _, v in ipairs(BorderParts) do
            if v.Parent then
                v.Material = Config.BORDER_MATERIAL;
                v.Color = Config.BORDER_COLOR;
            end;
        end;
    end);
    local BorderLines, v390 = RuneBuilder.GetBorderLines(v386, v387, v388 * (1 + Config.GLOW_SWELL / 2));
    local u391 = v390 + Config.GLOW_LINE_ABOVE;
    local u392 = {};
    local v393 = {};

    for _, v in ipairs(BorderLines) do
        local v394 = v;

        for i, v2 in ipairs(v) do
            local Direction = v2.Direction;
            local Inward = v2.Inward;

            local function _(p395) -- Line: 2676
                -- upvalues: u391 (copy), Direction (copy), Inward (copy), u385 (copy), u392 (copy)
                local Attachment = Instance.new("Attachment");
                Attachment.CFrame = CFrame.fromMatrix(Vector3.new(p395.X, p395.Y, u391), Vector3.new(Direction.X, Direction.Y, 0), (Vector3.new(Inward.X, Inward.Y, 0)));
                Attachment.Parent = u385;
                table.insert(u392, Attachment);

                return Attachment;
            end;

            local From = v2.From;
            local Attachment = Instance.new("Attachment");
            Attachment.CFrame = CFrame.fromMatrix(Vector3.new(From.X, From.Y, u391), Vector3.new(Direction.X, Direction.Y, 0), (Vector3.new(Inward.X, Inward.Y, 0)));
            Attachment.Parent = u385;
            table.insert(u392, Attachment);
            local To = v2.To;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.CFrame = CFrame.fromMatrix(Vector3.new(To.X, To.Y, u391), Vector3.new(Direction.X, Direction.Y, 0), (Vector3.new(Inward.X, Inward.Y, 0)));
            Attachment2.Parent = u385;
            table.insert(u392, Attachment2);
            local Beam = Instance.new("Beam");
            Beam.Name = "GlowLine";
            Beam.Attachment0 = Attachment;
            Beam.Attachment1 = Attachment2;
            Beam.Width0 = v388;
            Beam.Width1 = v388;
            Beam.FaceCamera = false;
            Beam.Segments = 1;
            Beam.LightEmission = Config.GLOW_EMISSION;
            Beam.LightInfluence = 0;
            Beam.Brightness = Config.GLOW_BRIGHTNESS;
            Beam.Transparency = NumberSequence.new(1);
            Beam.Parent = u385;
            table.insert(u392, Beam);
            table.insert(v393, {
                Beam = Beam,
                From = v2.Along,
                To = not v394[i + 1] and 1 or v394[i + 1].Along,
                Width = v388
            });
        end;
    end;

    glow(v393, u392, function() -- Line: 2697
        -- upvalues: u385 (copy)
        return u385.Parent ~= nil;
    end, Config.WAKE_TIME);
end;

local function wakeSound(p396) -- Line: 2704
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
    local u397 = Sounds:Clone();
    u397.Name = "RuneWakeSound";
    local WAKE_SOUND_LENGTH = Config.WAKE_SOUND_LENGTH;
    local v398 = WAKE_SOUND_LENGTH <= 0;
    local v399 = v398 and 30 or WAKE_SOUND_LENGTH;

    if Config.WAKE_SOUND_AT_RUNE then
        u397.RollOffMode = Enum.RollOffMode.Linear;
        u397.RollOffMinDistance = Config.WAKE_SOUND_FULL;
        u397.RollOffMaxDistance = Config.WAKE_SOUND_REACH;
        SoundTools.Play(u397, p396.Entry.CFrame.Position, v399 + 0.2);
    else
        SoundTools.Play(u397, nil, v399 + 0.2, false, game:GetService("SoundService"));
    end;

    if not v398 then
        local math_clamp_ret = math.clamp(Config.WAKE_SOUND_FADE, 0.01, v399);
        task.delay(v399 - math_clamp_ret, function() -- Line: 2742
            -- upvalues: u397 (copy), math_clamp_ret (copy), TweenService (ref)
            if u397.Parent then
                TweenService:Create(u397, TweenInfo.new(math_clamp_ret, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Volume = 0
                }):Play();
            end;
        end);
    end;
end;

local function wake(p400) -- Line: 2752
    -- upvalues: Config (copy), u6 (copy), Runes (copy), wakeSound (copy), u382 (copy), u381 (copy)
    if not Config.WAKE_ENABLED then
        return;
    end;

    local v401 = u6[p400];

    if not (v401 and (v401.Model and not v401.Hold)) then
        return;
    end;

    if not (v401.Sealed or v401.Entry.Busy) then
        local Entry = v401.Entry;

        if not Entry.Closed and Runes.GetCooldownLeft(Entry.LastUsed, Entry.Cooldown) <= 0 then
            local success, result = pcall(wakeSound, v401);

            if not success then
                warn("Runes: a Rune\'s waking sound was not played: " .. tostring(result));
            end;

            u382[p400] = nil;
            u381[p400] = v401.Entry.Shape;
        end;
    end;
end;

local function lookForGlow() -- Line: 2777
    -- upvalues: Config (copy), Players (copy), u6 (copy), u382 (copy), u381 (copy), Runes (copy), u1 (copy), u383 (copy), glowRune (copy)
    if not Config.WAKE_ENABLED then
        return;
    end;

    local LocalPlayer = Players.LocalPlayer;
    local v402;

    if LocalPlayer then
        v402 = LocalPlayer.Character;
    else
        v402 = LocalPlayer;
    end;

    if v402 then
        v402 = v402.PrimaryPart;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    for i, v in pairs(u6) do
        local Shape = v.Entry.Shape;

        if v.Entry.GlowOwed and u382[i] ~= Shape then
            u381[i] = Shape;
        end;

        if u381[i] and u381[i] ~= Shape then
            u381[i] = nil;
        end;

        local v403 = false;

        if u381[i] and (v402 and (workspace_CurrentCamera and (v.Model and not (v.Hold or (v.Sealed or v.Entry.Busy))))) then
            local Entry = v.Entry;

            if not Entry.Closed and Runes.GetCooldownLeft(Entry.LastUsed, Entry.Cooldown) <= 0 and u1.FindCombo(LocalPlayer, v.Model) then
                local CFrame2 = v.Entry.CFrame;
                local v404 = CFrame2:PointToObjectSpace(v402.Position);

                if v404.Magnitude <= Config.WAKE_NEAR then
                    if Config.WAKE_IN_VIEW then
                        local v405;
                        v405, v403 = workspace_CurrentCamera:WorldToViewportPoint(CFrame2.Position);

                        if v403 then
                            v403 = v404.Z > 0;
                        end;
                    else
                        v403 = true;
                    end;
                end;
            end;
        end;

        if v403 then
            u383[i] = u383[i] or os.clock();

            if os.clock() - u383[i] >= Config.WAKE_NEAR_WAIT then
                u383[i] = nil;
                u381[i] = nil;
                u382[i] = Shape;
                glowRune(v);
            end;
        else
            u383[i] = nil;
        end;
    end;
end;

local u406 = {};
local u407 = {};

local function lookForChangeReady(p408) -- Line: 2870
    -- upvalues: Config (copy), Players (copy), u1 (copy), Runes (copy), u406 (copy), playOwnSound (copy)
    local ID = p408.ID;
    local v409;

    if Config.CHANGE_READY_SOUND and (p408.Model and not p408.Entry.Busy) then
        local LocalPlayer = Players.LocalPlayer;

        if u1.FindCombo(LocalPlayer, p408.Model) or not Runes.GetHive(LocalPlayer) then
            v409 = nil;
        else
            v409 = Runes.GetChangeLeft(p408.Entry.SilentSince);
        end;
    else
        v409 = nil;
    end;

    if not v409 then
        u406[ID] = nil;

        return;
    end;

    if v409 > 0 then
        u406[ID] = true;

        return;
    end;

    if u406[ID] then
        u406[ID] = nil;
        playOwnSound("ChangeReady", "RuneChangeReadySound", 8, p408.Entry.CFrame.Position, Config.UNLOCK_SOUND_FULL, Config.UNLOCK_SOUND_REACH);
    end;
end;

local function onRankReward(p410, p411, p412) -- Line: 2896
    -- upvalues: Config (copy), playOwnSound (copy)
    if not Config.RANK_UP_SOUND then
        return;
    end;

    if type(p410) ~= "string" then
        return;
    end;

    local v413 = false;

    if type(p412) == "table" then
        for _, v in ipairs(p412) do
            if type(v) == "table" and type(v.Category) == "string" then
                v413 = true;
                break;
            end;
        end;
    end;

    if not v413 then
        return;
    end;

    playOwnSound("RankUp", "RuneRankUpSound", 10);
end;

local function anomalyEnded(p414) -- Line: 2920
    -- upvalues: Config (copy), u407 (copy), Runes (copy), playOwnSound (copy)
    if not Config.ANOMALY_END_SOUND then
        return;
    end;

    local os_clock_ret = os.clock();

    if u407[p414] and os_clock_ret - u407[p414] < 5 then
        return;
    end;

    u407[p414] = os_clock_ret;
    local FieldMiddle = Runes.GetFieldMiddle(p414);

    if not FieldMiddle then
        return;
    end;

    local v415 = playOwnSound("AnomalyEnding", "AnomalyEndSound", 10, FieldMiddle + Vector3.new(0, Config.ANOMALY_BEGIN_SOUND_ABOVE - Config.FIELD_TARGET_ABOVE, 0), Config.ANOMALY_BEGIN_SOUND_FULL, Config.ANOMALY_BEGIN_SOUND_REACH);

    if v415 then
        v415:SetAttribute("Field", p414);
    end;
end;

local function onOwn(p416, p417, p418, p419) -- Line: 2945
    -- upvalues: onList (copy), u8 (copy), Runes (copy), reveal (copy), transform (copy), wake (copy)
    if p416 == "List" then
        onList(p417);
        u8.Update();

        return;
    end;

    if not Runes.Enabled then
        return;
    end;

    if p416 == "Reveal" then
        reveal(p417, p418);

        return;
    end;

    if p416 == "Transform" then
        transform(p417, p418, p419 == "Change");

        return;
    end;

    if p416 == "Wake" then
        wake(p417);
    end;
end;

function u1.Init() -- Line: 2966
    -- upvalues: u2 (ref), u4 (ref), Config (copy), onOwn (copy), onActivated (copy), onRankReward (copy), anomalyEnded (copy), u5 (ref), lookForGlow (copy), u8 (copy), u6 (copy), refreshSink (copy), u63 (ref), refreshSeal (copy), lookForChangeReady (copy)
    if u2 then
        return;
    end;

    u2 = true;
    task.spawn(function() -- Line: 2974
        local Sounds = script:FindFirstChild("Sounds");

        if not Sounds then
            return;
        end;

        local u420 = {};

        for _, child in ipairs(Sounds:GetChildren()) do
            if child:IsA("Sound") then
                table.insert(u420, child);
            end;
        end;

        pcall(function() -- Line: 2983
            -- upvalues: u420 (copy)
            game:GetService("ContentProvider"):PreloadAsync(u420);
        end);
    end);
    u4 = workspace:FindFirstChild(Config.LOCAL_FOLDER_NAME);

    if not u4 then
        u4 = Instance.new("Folder");
        u4.Name = Config.LOCAL_FOLDER_NAME;
        u4.Parent = workspace;
    end;

    local Events = require(game.ReplicatedStorage.Events);

    local function listen(u421, u422, u423) -- Line: 3002
        -- upvalues: Events (copy)
        local function safe(...) -- Line: 3004
            -- upvalues: u423 (copy), u422 (copy)
            local success, result = pcall(u423, ...);

            if not success then
                warn("Runes: " .. u422 .. ": " .. tostring(result));
            end;
        end;

        if pcall(Events.ClientListen, u421, safe) then
            return;
        end;

        task.spawn(function() -- Line: 3013
            -- upvalues: u421 (copy), safe (copy)
            local v424 = game.ReplicatedStorage:WaitForChild("Events"):WaitForChild(u421, 60);

            if v424 and v424:IsA("RemoteEvent") then
                v424.OnClientEvent:Connect(safe);
            end;
        end);
    end;

    listen("RuneOwnEvent", "this player\'s Runes could not be shown", onOwn);
    listen("RuneActivatedEvent", "an activation could not be shown", onActivated);
    listen("AnomalyRankRewardEvent", "the sound of a rank going up could not be played", onRankReward);

    if type(Config.ANOMALIES) == "table" then
        for i, v in pairs(Config.ANOMALIES) do
            listen(tostring(v) .. "Event", "the sound of an anomaly ending could not be played", function(p425) -- Line: 3031
                -- upvalues: anomalyEnded (ref), i (copy)
                if type(p425) == "table" and p425.Action == "End" then
                    anomalyEnded(i);
                end;
            end);
        end;
    end;

    task.spawn(function() -- Line: 3041
        -- upvalues: u5 (ref), Events (copy)
        for i = 1, 40 do
            if u5 then
                break;
            end;

            pcall(function() -- Line: 3044
                -- upvalues: Events (ref)
                Events.ClientCall("RuneEvent", "List");
            end);
            task.wait(3);
            local _ = i;
        end;
    end);
    task.spawn(function() -- Line: 3052
        -- upvalues: Config (ref), lookForGlow (ref)
        while true do
            local v426, v427;

            repeat
                task.wait(Config.WAKE_LOOK_EVERY);
                v426, v427 = pcall(lookForGlow);
            until not v426;

            warn("Runes: a Rune\'s glow was not looked for: " .. tostring(v427));
            task.wait(10);
        end;
    end);
    task.spawn(function() -- Line: 3065
        -- upvalues: u8 (ref), u6 (ref), refreshSink (ref), u63 (ref), refreshSeal (ref), lookForChangeReady (ref)
        while true do
            task.wait(1);
            u8.Update();

            for _, v in pairs(u6) do
                pcall(refreshSink, v, false);
                pcall(u63, v);
                local success, result = pcall(refreshSeal, v, false);

                if not success then
                    warn("Runes: a Rune\'s seal was not looked at: " .. tostring(result));
                end;

                pcall(lookForChangeReady, v);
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