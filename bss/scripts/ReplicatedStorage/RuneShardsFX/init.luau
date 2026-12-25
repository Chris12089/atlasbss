-- Decompiled with Potassium's decompiler.

local u1 = {};
local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local script_Config = require(script.Config);
local u2 = {};
u1.SETTINGS = {
    {
        Name = "RiseSeconds",
        Constant = "RISE_SECONDS",
        Min = 0.05,
        Max = 30
    },
    {
        Name = "AssembleSeconds",
        Constant = "ASSEMBLE_SECONDS",
        Min = 0.05,
        Max = 30
    },
    {
        Name = "HoldSeconds",
        Constant = "HOLD_SECONDS",
        Min = 0,
        Max = 30
    },
    {
        Name = "FallSeconds",
        Constant = "FALL_SECONDS",
        Min = 0.05,
        Max = 30
    },
    {
        Name = "Size",
        Constant = "SIZE",
        Min = 0.05,
        Max = 20
    },
    {
        Name = "StartSize",
        Constant = "START_SIZE",
        Min = 0.01,
        Max = 1
    },
    {
        Name = "Height",
        Constant = "HEIGHT",
        Min = 1,
        Max = 300
    },
    {
        Name = "Spread",
        Constant = "SPREAD",
        Min = 1,
        Max = 20
    },
    {
        Name = "Scatter",
        Constant = "SCATTER",
        Min = 0,
        Max = 50
    },
    {
        Name = "TumbleTurns",
        Constant = "TUMBLE_TURNS",
        Min = 0,
        Max = 20
    },
    {
        Name = "Click",
        Constant = "CLICK",
        Min = 0,
        Max = 10
    },
    {
        Name = "AssembleFlashRadius",
        Constant = "ASSEMBLE_FLASH_RADIUS",
        Min = 0,
        Max = 100
    },
    {
        Name = "AssembleFlashTime",
        Constant = "ASSEMBLE_FLASH_TIME",
        Min = 0,
        Max = 10
    },
    {
        Name = "WindUp",
        Constant = "WIND_UP",
        Min = 0,
        Max = 100
    },
    {
        Name = "TurnBy",
        Constant = "TURN_BY",
        Min = 0.05,
        Max = 1
    }
};

local function usable(p3, p4) -- Line: 92
    local v5;

    if type(p4) == "number" and (p4 == p4 and p3.Min <= p4) then
        v5 = p4 <= p3.Max;
    else
        v5 = false;
    end;

    return v5;
end;

local function savedFolder() -- Line: 97
    -- upvalues: RunService (copy), script_Config (copy)
    if not RunService:IsServer() then
        return nil;
    end;

    if script_Config.SAVED_SETTINGS_ENABLED == true then
        return game:GetService("ServerStorage"):FindFirstChild("RuneShardsSettings");
    end;

    return nil;
end;

function u1.GetSettings(p6) -- Line: 105
    -- upvalues: RunService (copy), script_Config (copy), u1 (copy)
    local v7;

    if RunService:IsServer() and script_Config.SAVED_SETTINGS_ENABLED == true then
        v7 = game:GetService("ServerStorage"):FindFirstChild("RuneShardsSettings");
    else
        v7 = nil;
    end;

    local v8 = {};

    for _, v in ipairs(u1.SETTINGS) do
        local v9;

        if type(p6) == "table" then
            v9 = p6[v.Name];
        else
            v9 = false;
        end;

        local v10;

        if type(v9) == "number" and (v9 == v9 and v.Min <= v9) then
            v10 = v9 <= v.Max;
        else
            v10 = false;
        end;

        if not v10 then
            local v11;

            if v7 then
                v11 = v7:FindFirstChild(v.Name);
            else
                v11 = v7;
            end;

            v9 = v11 and v11:IsA("NumberValue") and v11.Value;
        end;

        local v12;

        if type(v9) == "number" and (v9 == v9 and v.Min <= v9) then
            v12 = v9 <= v.Max;
        else
            v12 = false;
        end;

        if not v12 then
            v9 = script_Config[v.Constant];
        end;

        v8[v.Name] = v9;
    end;

    return v8;
end;

function u1.SetSettings(p13) -- Line: 134
    -- upvalues: RunService (copy), u1 (copy)
    if not RunService:IsServer() then
        return u1.GetSettings();
    end;

    local ServerStorage = game:GetService("ServerStorage");
    local RuneShardsSettings = ServerStorage:FindFirstChild("RuneShardsSettings");

    if not RuneShardsSettings then
        RuneShardsSettings = Instance.new("Folder");
        RuneShardsSettings.Name = "RuneShardsSettings";
        RuneShardsSettings.Parent = ServerStorage;
    end;

    for _, v in ipairs(u1.SETTINGS) do
        local v14;

        if type(p13) == "table" then
            v14 = p13[v.Name];
        else
            v14 = false;
        end;

        local v15;

        if type(v14) == "number" and (v14 == v14 and v.Min <= v14) then
            v15 = v14 <= v.Max;
        else
            v15 = false;
        end;

        if v15 then
            local v16 = RuneShardsSettings:FindFirstChild(v.Name);

            if not (v16 and v16:IsA("NumberValue")) then
                if v16 then
                    v16:Destroy();
                end;

                v16 = Instance.new("NumberValue");
                v16.Name = v.Name;
                v16.Parent = RuneShardsSettings;
            end;

            v16.Value = v14;
        end;
    end;

    return u1.GetSettings();
end;

function u1.ClearSettings() -- Line: 168
    -- upvalues: RunService (copy), u1 (copy)
    local v17 = RunService:IsServer() and game:GetService("ServerStorage"):FindFirstChild("RuneShardsSettings");

    if v17 then
        for _, child in ipairs(v17:GetChildren()) do
            if child:IsA("NumberValue") then
                child:Destroy();
            end;
        end;
    end;

    return u1.GetSettings();
end;

function u1.IsEnabled() -- Line: 187
    -- upvalues: script_Config (copy)
    return script_Config.ANIMATION_ENABLED == true;
end;

local u18 = { 0.15, 0.35, 0.6, 1 };
local u19 = {};

local function soundOriginal(p20) -- Line: 223
    local LocalRunes = game.ReplicatedStorage:FindFirstChild("LocalRunes");

    if LocalRunes then
        LocalRunes = LocalRunes:FindFirstChild("Sounds");
    end;

    if LocalRunes then
        if type(p20) == "string" then
            LocalRunes = LocalRunes:FindFirstChild(p20);
        else
            LocalRunes = false;
        end;
    end;

    if LocalRunes and (LocalRunes:IsA("Sound") and LocalRunes.SoundId ~= "") then
        return LocalRunes;
    end;

    return nil;
end;

local function soundCue(p21) -- Line: 233
    -- upvalues: script_Config (copy), soundOriginal (copy)
    if script_Config.ACTIVATE_SOUND ~= true then
        return nil;
    end;

    local ACTIVATE_SOUNDS = script_Config.ACTIVATE_SOUNDS;
    local v22;

    if type(ACTIVATE_SOUNDS) == "table" and type(p21) == "number" then
        v22 = ACTIVATE_SOUNDS[p21];
    else
        v22 = false;
    end;

    if type(v22) ~= "table" then
        return nil;
    end;

    if type(v22.Lock) ~= "number" or (type(v22.Shot) ~= "number" or type(v22.Land) ~= "number") then
        return nil;
    end;

    if v22.Lock < 0 or (v22.Shot <= v22.Lock or v22.Land <= v22.Shot) then
        return nil;
    end;

    if soundOriginal(v22.Sound) then
        return v22;
    end;

    return nil;
end;

function u1.GetSounds() -- Line: 246
    -- upvalues: script_Config (copy), soundCue (copy)
    local v23 = {};
    local v24 = {};

    if type(script_Config.ACTIVATE_SOUNDS) == "table" then
        for i in ipairs(script_Config.ACTIVATE_SOUNDS) do
            local v25 = soundCue(i);

            if v25 then
                table.insert(v23, i);
                v24[i] = v25.Sound;
            end;
        end;
    end;

    return v23, v24;
end;

local function newSound(p26) -- Line: 263
    local Config = require(game.ReplicatedStorage.Runes.Config);
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "RuneShardsSound";
    local v27 = p26:Clone();
    v27.Name = "RuneShardsSound";
    v27.Looped = false;
    v27.RollOffMode = Enum.RollOffMode.Linear;
    v27.RollOffMinDistance = Config.ACTIVATE_SOUND_FULL;
    v27.RollOffMaxDistance = Config.ACTIVATE_SOUND_REACH;
    v27.Parent = Attachment;
    Attachment.Parent = workspace:FindFirstChild("Baseplate") or workspace.Terrain;

    return v27, Attachment;
end;

function u1.Prepare() -- Line: 280
    -- upvalues: RunService (copy), u1 (copy), soundCue (copy), u19 (copy), newSound (copy), soundOriginal (copy)
    if not RunService:IsClient() then
        return;
    end;

    for _, v in ipairs((u1.GetSounds())) do
        local v28 = soundCue(v);
        local v29;

        if v28 then
            v29 = u19[v28.Sound];
        else
            v29 = v28;
        end;

        if v28 and not (v29 and (v29.Parent and v29.Parent.Parent)) then
            u19[v28.Sound] = newSound((soundOriginal(v28.Sound)));
        end;
    end;
end;

local function playSound(p30, p31, p32) -- Line: 296
    -- upvalues: soundOriginal (copy), u19 (copy), newSound (copy), u18 (copy)
    local v33 = soundOriginal(p30.Sound);

    if not v33 then
        return nil;
    end;

    local u34 = u19[p30.Sound];
    local u35;

    if u34 and (u34.Parent and (u34.Parent.Parent and (not u34.IsPlaying or u34.TimePosition >= p30.Land + 1.75))) then
        u35 = nil;
    else
        local v36;
        u34, v36 = newSound(v33);
        u35 = v36;
        game:GetService("Debris"):AddItem(u35, 15);
    end;

    u34.Volume = v33.Volume;
    u34.Parent.WorldPosition = p31;
    local u37 = false;
    local u38 = os.clock() - p32;

    local function due() -- Line: 318
        -- upvalues: u38 (copy)
        return os.clock() - u38;
    end;

    local function start() -- Line: 322
        -- upvalues: u37 (ref), u34 (ref), u38 (copy), u18 (ref)
        if u37 or not u34.Parent then
            return;
        end;

        local v39 = os.clock() - u38;
        u34.TimePosition = math.max(v39, 0);
        u34:Play();

        if not u34.IsLoaded then
            u34.Loaded:Once(function() -- Line: 332
                -- upvalues: u37 (ref), u34 (ref), u38 (ref)
                if not u37 and u34.Parent then
                    local v40 = os.clock() - u38;
                    u34.TimePosition = math.max(v40, 0);
                end;
            end);
        end;

        for _, v in ipairs(u18) do
            task.delay(v, function() -- Line: 340
                -- upvalues: u37 (ref), u34 (ref), u38 (ref)
                if u37 or not (u34.Parent and u34.IsPlaying) then
                    return;
                end;

                local v41 = u34.TimePosition - (os.clock() - u38);

                if math.abs(v41) > 0.1 then
                    local v42 = os.clock() - u38;
                    u34.TimePosition = math.max(v42, 0);
                end;
            end);
        end;
    end;

    if p32 < 0 then
        task.delay(-p32, start);
    else
        start();
    end;

    return function() -- Line: 356
        -- upvalues: u37 (ref), u34 (ref), u35 (ref)
        u37 = true;

        if u34.Parent then
            u34:Stop();
        end;

        if u35 then
            u35:Destroy();
        end;
    end;
end;

function u1.GetTimes(p43, p44, p45) -- Line: 369
    -- upvalues: u1 (copy), soundCue (copy)
    local v46 = (type(p43) ~= "number" or p43 <= 0) and 1 or p43;
    local v47 = p44 or u1.GetSettings();
    local v48 = {
        Rise = math.max(v47.RiseSeconds, 0.05) * v46,
        Assemble = math.max(v47.AssembleSeconds, 0.05) * v46,
        Hold = math.max(v47.HoldSeconds, 0) * v46,
        Fall = math.max(v47.FallSeconds, 0.05) * v46
    };

    if p45 == nil then
        local Sounds = u1.GetSounds();

        if #Sounds > 0 then
            p45 = Sounds[math.random(#Sounds)];
        end;
    end;

    local v49 = soundCue(p45);

    if v49 then
        v48.Hold = (v49.Shot - v49.Lock) * v46;
        v48.Fall = (v49.Land - v49.Shot) * v46;
        v48.Sound = p45;
        v48.Quiet = v46 ~= 1;
    end;

    return v48, v48.Rise + v48.Assemble + v48.Hold + v48.Fall;
end;

local u50 = { "Rise", "Assemble", "Hold", "Fall" };

local function readTimes(p51, p52) -- Line: 411
    -- upvalues: u1 (copy), u50 (copy), soundCue (copy)
    local Times = u1.GetTimes(1, p52, 0);
    local v53 = {};

    for _, v in ipairs(u50) do
        local v54;

        if type(p51) == "table" then
            v54 = p51[v];
        else
            v54 = false;
        end;

        local v55;

        if type(v54) == "number" and v54 == v54 then
            v55 = math.clamp(v54, 0, 60);
        else
            v55 = Times[v];
        end;

        v53[v] = v55;
    end;

    v53.Rise = math.max(v53.Rise, 0.05);
    v53.Assemble = math.max(v53.Assemble, 0.05);
    v53.Fall = math.max(v53.Fall, 0.05);

    if type(p51) == "table" and (p51.Quiet ~= true and soundCue(p51.Sound)) then
        v53.Sound = p51.Sound;
    end;

    return v53;
end;

local function curve(p56, p57, p58, p59, p60) -- Line: 430
    local v61 = 1 - p60;

    return p56 * (v61 * v61 * v61) + p57 * (3 * v61 * v61 * p60) + p58 * (3 * v61 * p60 * p60) + p59 * (p60 * p60 * p60);
end;

local function smooth(p62) -- Line: 437
    return p62 * p62 * (3 - 2 * p62);
end;

local function addTrail(p63, p64) -- Line: 442
    if p64.PROJECTILE_TRAIL_TIME <= 0 or p64.PROJECTILE_TRAIL_WIDTH <= 0 then
        return nil;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(p64.PROJECTILE_TRAIL_WIDTH / 2, 0, 0);
    Attachment.Parent = p63;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(-p64.PROJECTILE_TRAIL_WIDTH / 2, 0, 0);
    Attachment2.Parent = p63;
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.Lifetime = p64.PROJECTILE_TRAIL_TIME;
    Trail.Color = ColorSequence.new(p64.PROJECTILE_COLOR);
    Trail.Transparency = NumberSequence.new(0.4, 1);
    Trail.WidthScale = NumberSequence.new(1, 0);
    Trail.LightEmission = 0.5;
    Trail.FaceCamera = true;
    Trail.Enabled = false;
    Trail.Parent = p63;

    return Trail;
end;

local function flash(p65, p66, p67, p68) -- Line: 473
    if p66 <= 0 or p67 <= 0 then
        return;
    end;

    require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
        Pos = p65,
        Dur = p67,
        Radius = p66,
        Color = p68
    });
end;

function u1.Play(p69) -- Line: 486
    -- upvalues: RunService (copy), u1 (copy), readTimes (copy), Players (copy), addTrail (copy), flash (copy), u2 (copy), TweenService (copy), soundCue (copy), playSound (copy)
    if not RunService:IsClient() then
        return false;
    end;

    if type(p69) ~= "table" then
        return false;
    end;

    local Target = p69.Target;

    if typeof(Target) ~= "Vector3" then
        return false;
    end;

    local Runes = require(game.ReplicatedStorage.Runes);
    local RuneBuilder = require(game.ReplicatedStorage.Runes.RuneBuilder);
    local Config = require(game.ReplicatedStorage.Runes.Config);
    local u70 = Runes.ShapeFromKey(p69.Shape);
    local v71 = Runes.ShapeFromKey("0:0");

    if not (u70 and v71) then
        return false;
    end;

    local Settings = u1.GetSettings(p69.Settings);
    local u72 = readTimes(p69.Times, Settings);
    local u73;

    if typeof(p69.From) == "Vector3" then
        u73 = p69.From;
    else
        u73 = Target;
    end;

    local v74;

    if type(p69.UserId) == "number" then
        v74 = Players:GetPlayerByUserId(p69.UserId);
    else
        v74 = false;
    end;

    local v75 = v74 and v74.Character and v74.Character:FindFirstChild("HumanoidRootPart");

    if v75 then
        u73 = v75.Position;
    end;

    local math_max_ret = math.max(Settings.Size, 0.05);
    local math_clamp_ret = math.clamp(Settings.StartSize, 0.01, 1);
    local v76 = (u73 - Target) * Vector3.new(1, 0, 1);
    local v77 = v76.Magnitude <= 0.5 and Vector3.new(0, 0, 1) or v76.Unit;
    local u78 = Target + Vector3.new(0, Settings.Height, 0);
    local Rotation = CFrame.lookAt(u78, u78 - v77).Rotation;
    local v79 = -v77;
    local Rotation2 = CFrame.fromMatrix(Target, v79:Cross(Vector3.new(0, 1, 0)), v79, Vector3.new(0, 1, 0)).Rotation;
    local u80 = workspace:FindFirstChild("Particles") or workspace;
    local Random_new_ret = Random.new();
    local v81 = RuneBuilder.Outline(u70, math_max_ret);
    local v82 = #v81.Hexagons;

    if v82 <= 0 then
        return false;
    end;

    local v83 = {};

    for i = 1, v82 do
        v83[i] = i;
        local _ = i;
    end;

    for i = v82, 2, -1 do
        local v84 = Random_new_ret:NextInteger(1, i);
        local v85 = v83[i];
        v83[i] = v83[v84];
        v83[v84] = v85;
        local _ = i;
    end;

    local u86 = u72.Assemble * 0.55;
    local u87 = {};

    for i, v in ipairs(v81.Hexagons) do
        local v88 = RuneBuilder.BuildPiece(v71, math_max_ret);
        v88.Name = "RuneShardsSlot";
        local v89 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local v90 = {
            Piece = v88,
            Middle = Vector3.new(v.Middle.X, v.Middle.Y, 0)
        };
        local math_cos_ret = math.cos(v89);
        local math_sin_ret = math.sin(v89);
        v90.Scatter = Vector3.new(math_cos_ret, math_sin_ret, 0) * Random_new_ret:NextNumber(0.3, 1) * Settings.Scatter;
        v90.Axis = Random_new_ret:NextUnitVector();
        v90.Spin = 6.283185307179586 * Settings.TumbleTurns * Random_new_ret:NextNumber(0.7, 1.3) * (Random_new_ret:NextNumber() < 0.5 and -1 or 1);
        v90.Starts = u72.Rise + (v82 <= 1 and 0 or (v83[i] - 1) / (v82 - 1)) * (u72.Assemble - u86);
        u87[i] = v90;
        v88:ScaleTo(math_clamp_ret);
        v88:PivotTo(CFrame.new(u73) * Rotation);
        v88.Parent = u80;
    end;

    local u91 = nil;
    local u92 = nil;
    local u93 = nil;

    local function clear() -- Line: 579
        -- upvalues: u87 (ref)
        for _, v in ipairs(u87) do
            v.Piece:Destroy();
        end;

        u87 = {};
    end;

    local u94 = u73 + Vector3.new(0, Settings.Height * 0.8, 0);
    local u95 = Vector3.new(u73.X, u78.Y, u73.Z):Lerp(u78, 0.6);
    local u96 = u72.Rise + u72.Assemble;
    local u97 = u96 + u72.Hold;
    local u98 = u97 + u72.Fall;
    local u99 = 0;
    local u100 = nil;
    local u101 = {};

    local function step(p102) -- Line: 598
        -- upvalues: u99 (ref), u96 (copy), u72 (copy), u73 (ref), u94 (copy), u95 (copy), u78 (copy), math_clamp_ret (copy), u87 (ref), u86 (copy), Settings (copy), Rotation (copy), u91 (ref), clear (copy), RuneBuilder (copy), u70 (copy), math_max_ret (copy), u92 (ref), u93 (ref), addTrail (ref), Config (copy), u80 (copy), flash (ref), u97 (copy), u98 (copy), Target (copy), Rotation2 (copy), u100 (ref), u2 (ref), u101 (copy), TweenService (ref)
        u99 = u99 + p102;

        if u99 < u96 then
            local math_clamp_ret2 = math.clamp(u99 / u72.Rise, 0, 1);
            local v103 = 1 - (1 - math_clamp_ret2) ^ 3;
            local v104 = 1 - v103;
            local v105 = u73 * (v104 * v104 * v104) + u94 * (3 * v104 * v104 * v103) + u95 * (3 * v104 * v103 * v103) + u78 * (v103 * v103 * v103);
            local v106 = math_clamp_ret + (1 - math_clamp_ret) * v103;

            for _, v in ipairs(u87) do
                local math_clamp_ret3 = math.clamp((u99 - v.Starts) / u86, 0, 1);
                local Click = Settings.Click;
                local v107 = 1 + (Settings.Spread - 1) * v103 * (1 - (1 + (Click + 1) * (math_clamp_ret3 - 1) ^ 3 + Click * (math_clamp_ret3 - 1) ^ 2));
                local v108 = v.Scatter * v103 * (1 - math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3));
                local v109 = 1 - math.clamp(u99 / (v.Starts + u86), 0, 1);
                local CFrame_fromAxisAngle_ret = CFrame.fromAxisAngle(v.Axis, v.Spin * v109 * v109);

                if math_clamp_ret2 < 1 then
                    v.Piece:ScaleTo(v106);
                elseif not v.Full then
                    v.Full = true;
                    v.Piece:ScaleTo(1);
                end;

                v.Piece:PivotTo(CFrame.new(v105) * Rotation * CFrame.new(v.Middle * v106 * v107 + v108) * CFrame_fromAxisAngle_ret);
            end;

            return;
        end;

        if not u91 then
            clear();
            u91 = RuneBuilder.BuildPiece(u70, math_max_ret);
            u91.Name = "RuneShardsPiece";
            u92 = RuneBuilder.GetPieceParts(u91);
            u91:PivotTo(CFrame.new(u78) * Rotation);
            u93 = addTrail(u91.PrimaryPart, Config);
            u91.Parent = u80;
            flash(u78, Settings.AssembleFlashRadius, Settings.AssembleFlashTime, Config.PROJECTILE_COLOR);
        end;

        local v110 = u78 + Vector3.new(0, Settings.WindUp, 0);

        if u99 < u97 then
            local v111 = (u99 - u96) / math.max(u72.Hold, 0.01);
            local math_clamp_ret2 = math.clamp(v111, 0, 1);
            u91:PivotTo(CFrame.new(u78:Lerp(v110, 1 - (1 - math_clamp_ret2) ^ 2)) * Rotation);

            return;
        end;

        if u99 < u98 then
            if u93 and not u93.Enabled then
                u93.Enabled = true;
            end;

            local math_clamp_ret2 = math.clamp((u99 - u97) / u72.Fall, 0, 1);
            local v112 = math_clamp_ret2 / math.max(Settings.TurnBy, 0.05);
            local math_clamp_ret3 = math.clamp(v112, 0, 1);
            u91:PivotTo(CFrame.new(v110:Lerp(Target, math_clamp_ret2 * math_clamp_ret2)) * Rotation:Lerp(Rotation2, math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3)));

            return;
        end;

        u100:Disconnect();
        u2[u101] = nil;
        u91:PivotTo(CFrame.new(Target) * Rotation2);

        if u93 then
            u93.Enabled = false;
        end;

        flash(Target, Config.FIELD_FLASH_RADIUS, Config.FIELD_FLASH_TIME, Config.PROJECTILE_COLOR);
        local math_max_ret2 = math.max(Config.FIELD_FADE, 0.05);

        for _, v in ipairs(u92) do
            TweenService:Create(v, TweenInfo.new(math_max_ret2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();
        end;

        local u113 = u91;
        task.delay(math_max_ret2 + 0.05, function() -- Line: 693
            -- upvalues: u113 (copy)
            u113:Destroy();
        end);
    end;

    local v114 = nil;
    local v115 = soundCue(u72.Sound);
    local u116;

    if v115 then
        local v117;
        v117, u116 = pcall(playSound, v115, u78, v115.Lock - u96);

        if not v117 then
            u116 = v114;
        end;
    else
        u116 = v114;
    end;

    u100 = RunService.RenderStepped:Connect(function(p118) -- Line: 708
        -- upvalues: step (copy), u100 (ref), clear (copy), u91 (ref), u2 (ref), u101 (copy), u116 (ref)
        local success, result = pcall(step, p118);

        if not success then
            u100:Disconnect();
            clear();

            if u91 then
                u91:Destroy();
            end;

            u2[u101] = nil;

            if u116 then
                pcall(u116);
            end;

            warn("Rune Shards: the animation stopped: " .. tostring(result));
        end;
    end);

    function u101.Stop() -- Line: 724
        -- upvalues: u116 (ref), u100 (ref), clear (copy), u91 (ref), u2 (ref), u101 (copy)
        if u116 then
            pcall(u116);
        end;

        u100:Disconnect();
        clear();

        if u91 then
            u91:Destroy();
        end;

        u2[u101] = nil;
    end;

    u2[u101] = true;

    return true;
end;

function u1.StopAll() -- Line: 738
    -- upvalues: u2 (copy)
    for i in pairs(table.clone(u2)) do
        pcall(i.Stop);
    end;
end;

return u1;