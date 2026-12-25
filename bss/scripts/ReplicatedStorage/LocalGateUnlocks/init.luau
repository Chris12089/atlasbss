-- Decompiled with Potassium's decompiler.

local v1 = {};
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local GateUnlocks = require(game.ReplicatedStorage.GateUnlocks);
local EVENT = GateUnlocks.EVENT;
local u2 = { "TouchGui" };
local u3 = nil;
local u4 = {};

local function repaint() -- Line: 69
    local success, result = pcall(function() -- Line: 71
        require(game.ReplicatedStorage.GateManager).UpdateGateColors();
    end);

    if not success then
        warn("Gate unlocks: the gates were not painted again: " .. tostring(result));
    end;
end;

local function tell(...) -- Line: 80
    -- upvalues: EVENT (copy)
    return pcall(function(...) -- Line: 82
        -- upvalues: EVENT (ref)
        require(game.ReplicatedStorage.Events).ClientCall(EVENT, ...);
    end, ...);
end;

local function ask(u5, p6) -- Line: 91
    -- upvalues: u4 (copy), tell (copy), GateUnlocks (copy)
    local u7 = {
        Stage = "asked",
        Tries = p6 + 1
    };
    u4[u5] = u7;

    if tell("Unlock", u5) then
        task.delay(GateUnlocks.ASK_TIMEOUT, function() -- Line: 104
            -- upvalues: u4 (ref), u5 (copy), u7 (copy)
            if u4[u5] == u7 then
                u4[u5] = {
                    Stage = "refused",
                    At = os.clock(),
                    Tries = u7.Tries
                };
                local success, result = pcall(function() -- Line: 71
                    require(game.ReplicatedStorage.GateManager).UpdateGateColors();
                end);

                if not success then
                    warn("Gate unlocks: the gates were not painted again: " .. tostring(result));
                end;
            end;
        end);

        return true;
    end;

    u4[u5] = {
        Stage = "refused",
        Tries = 3,
        At = os.clock()
    };

    return false;
end;

function v1.LooksOpen(p8, p9) -- Line: 116
    -- upvalues: GateUnlocks (copy), u4 (copy), u3 (ref), ask (copy)
    if not GateUnlocks.ENABLED then
        return p9;
    end;

    local Entry = GateUnlocks.GetEntry(p8);

    if not Entry then
        return p9;
    end;

    local ID = Entry.ID;
    local v10 = u4[ID];
    local v11;

    if v10 then
        v11 = v10.Stage;
    else
        v11 = v10;
    end;

    if v11 == "waiting" then
        return false;
    end;

    if v11 == "open" then
        return true;
    end;

    if not p9 then
        if v11 == "asked" then
            u4[ID] = {
                Stage = "refused",
                At = os.clock(),
                Tries = v10.Tries
            };
        end;

        return false;
    end;

    if not u3 then
        return true;
    end;

    if u3[ID] then
        return true;
    end;

    if v11 == "queued" then
        return true;
    end;

    if v11 == "asked" then
        return false;
    end;

    local v12;

    if v11 == "refused" then
        v12 = v10.Tries;

        if v12 >= 3 then
            return true;
        end;

        if os.clock() - v10.At < GateUnlocks.ASK_AGAIN then
            return true;
        end;
    else
        v12 = 0;
    end;

    return not ask(ID, v12);
end;

local function passable(u13) -- Line: 173
    local success, result = pcall(function() -- Line: 175
        -- upvalues: u13 (copy)
        local v14 = require(game.ReplicatedStorage.ClientStatCache):Get();

        return require(game.ReplicatedStorage.StatReqs).Check(v14, require(u13.Requirements));
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

local function isQuiet() -- Line: 183
    -- upvalues: Players (copy)
    local success, result = pcall(function() -- Line: 189
        -- upvalues: Players (ref)
        if require(game.ReplicatedStorage.CameraTools).GetActiveCamState() ~= "Default" then
            return false;
        end;

        if workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable then
            return false;
        end;

        local v15 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

        if v15 then
            v15 = v15:FindFirstChild("ScreenGui");
        end;

        if v15 then
            v15 = v15:FindFirstChild("BeePopUp");
        end;

        if v15 and (v15:IsA("GuiObject") and v15.Visible) then
            return false;
        end;

        local u16 = false;
        pcall(function() -- Line: 206
            -- upvalues: u16 (ref)
            local v17 = game:GetService("TextChatService"):FindFirstChildOfClass("ChatInputBarConfiguration");
            local v18;

            if v17 == nil then
                v18 = false;
            else
                v18 = v17.IsFocused == true;
            end;

            u16 = v18;
        end);

        return not u16;
    end);

    return not success and true or result;
end;

local function waitForQuiet() -- Line: 223
    -- upvalues: Players (copy), GateUnlocks (copy)
    local os_clock_ret = os.clock();
    local v19 = nil;

    while true do
        local os_clock_ret2 = os.clock();
        local success, result = pcall(function() -- Line: 189
            -- upvalues: Players (ref)
            if require(game.ReplicatedStorage.CameraTools).GetActiveCamState() ~= "Default" then
                return false;
            end;

            if workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable then
                return false;
            end;

            local v20 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

            if v20 then
                v20 = v20:FindFirstChild("ScreenGui");
            end;

            if v20 then
                v20 = v20:FindFirstChild("BeePopUp");
            end;

            if v20 and (v20:IsA("GuiObject") and v20.Visible) then
                return false;
            end;

            local u21 = false;
            pcall(function() -- Line: 206
                -- upvalues: u21 (ref)
                local v22 = game:GetService("TextChatService"):FindFirstChildOfClass("ChatInputBarConfiguration");
                local v23;

                if v22 == nil then
                    v23 = false;
                else
                    v23 = v22.IsFocused == true;
                end;

                u21 = v23;
            end);

            return not u21;
        end);

        if not success and true or result then
            v19 = v19 or os_clock_ret2;

            if os_clock_ret2 - v19 >= GateUnlocks.DELAY then
                return true;
            end;
        else
            v19 = nil;
        end;

        if os_clock_ret2 - os_clock_ret > GateUnlocks.QUIET_MAX then
            return false;
        end;

        task.wait(0.1);
    end;
end;

local function hideInterface() -- Line: 251
    -- upvalues: u2 (copy), Players (copy)
    local StarterGui = game:GetService("StarterGui");
    local v24 = {};

    for _, v in ipairs(u2) do
        v24[v] = true;
    end;

    local u25 = {};
    local v26 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v26 then
        for _, child in ipairs(v26:GetChildren()) do
            if child:IsA("ScreenGui") and (child.Enabled and not v24[child.Name]) then
                child.Enabled = false;
                table.insert(u25, child);
            end;
        end;
    end;

    local u27 = {};

    for _, v in ipairs(Enum.CoreGuiType:GetEnumItems()) do
        if v ~= Enum.CoreGuiType.All then
            local success, result = pcall(function() -- Line: 285
                -- upvalues: StarterGui (copy), v (copy)
                return StarterGui:GetCoreGuiEnabled(v);
            end);

            if success and (result and pcall(function() -- Line: 290
                -- upvalues: StarterGui (copy), v (copy)
                StarterGui:SetCoreGuiEnabled(v, false);
            end)) then
                table.insert(u27, v);
            end;
        end;
    end;

    local u28 = false;
    pcall(function() -- Line: 303
        -- upvalues: StarterGui (copy), u28 (ref)
        if StarterGui:GetCore("TopbarEnabled") == true then
            StarterGui:SetCore("TopbarEnabled", false);
            u28 = true;
        end;
    end);
    local u29 = false;

    return function() -- Line: 312
        -- upvalues: u29 (ref), u25 (copy), u27 (copy), StarterGui (copy), u28 (ref)
        if u29 then
            return;
        end;

        u29 = true;

        for _, v in ipairs(u25) do
            if v.Parent then
                v.Enabled = true;
            end;
        end;

        for _, v in ipairs(u27) do
            pcall(function() -- Line: 324
                -- upvalues: StarterGui (ref), v (copy)
                StarterGui:SetCoreGuiEnabled(v, true);
            end);
        end;

        if u28 then
            pcall(function() -- Line: 330
                -- upvalues: StarterGui (ref)
                StarterGui:SetCore("TopbarEnabled", true);
            end);
        end;
    end;
end;

local function takeScreen() -- Line: 340
    -- upvalues: GateUnlocks (copy), hideInterface (copy), Players (copy)
    local u30;

    if GateUnlocks.HIDES_UI then
        u30 = hideInterface();
    else
        u30 = nil;
    end;

    local u31;

    if GateUnlocks.FREEZES_PLAYER then
        pcall(function() -- Line: 356
            -- upvalues: Players (ref)
            require(game.ReplicatedStorage.CameraTools).DisablePlayerMovement();
            Players.LocalPlayer:Move(Vector3.new(), true);
        end);
        u31 = true;
    else
        u31 = false;
    end;

    local u32 = false;

    return function() -- Line: 364
        -- upvalues: u32 (ref), u30 (ref), u31 (ref)
        if u32 then
            return;
        end;

        u32 = true;

        if u30 then
            pcall(u30);
        end;

        if u31 then
            pcall(function() -- Line: 374
                require(game.ReplicatedStorage.CameraTools).EnablePlayerMovement();
            end);
        end;
    end;
end;

local function endView(p33, p34, p35) -- Line: 384
    -- upvalues: GateUnlocks (copy)
    if p35 and (p35.Parent and (p35.WorldPosition - p34.Position).Magnitude > 1) then
        return CFrame.lookAt(p35.WorldPosition, p34.Position);
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v36 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
    local math_tan_ret = math.tan(v36);
    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local v37 = math_tan_ret * (ViewportSize.X / math.max(ViewportSize.Y, 1));
    local Size = p34.Size;
    local math_max_ret = math.max(Size.X, Size.Z);
    local math_max_ret2 = math.max(Size.Y / 2 / math_tan_ret, math_max_ret / 2 / v37);
    local Position = p34.Position;
    local v38 = p33 - Position;
    local math_min_ret = math.min(math_max_ret2 * GateUnlocks.END_MARGIN, v38.Magnitude * GateUnlocks.END_SHARE);

    return CFrame.lookAt(Position + v38.Unit * math_min_ret, Position);
end;

local function startCamera(u39, u40, u41, u42) -- Line: 418
    -- upvalues: GateUnlocks (copy)
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    local CFrame2 = workspace.CurrentCamera.CFrame;
    local u43 = nil;
    local u44 = false;

    local function moveIn() -- Line: 432
        -- upvalues: u44 (ref), u43 (ref), CameraTools (copy), u39 (copy), u40 (copy), GateUnlocks (ref), u42 (copy), u41 (copy), CFrame2 (copy)
        if u44 then
            return;
        end;

        u43 = CameraTools.Cutscenes.ZoomDisplay(u39, u40, GateUnlocks.ZOOM_TIME, math.max(u42 - u41 - GateUnlocks.ZOOM_TIME, 0), false);
        u43:DoOnComplete(function() -- Line: 438
            -- upvalues: CameraTools (ref), CFrame2 (ref)
            CameraTools.GetActiveCamera().CFrame = CFrame2;
        end);
    end;

    if u41 <= 0 then
        moveIn();
    else
        local u45 = CameraTools.Cutscenes.ZoomDisplay(u39, u39, 0, u41 + 0.5, false);
        u43 = u45;
        task.delay(u41, function() -- Line: 453
            -- upvalues: u44 (ref), u45 (copy), moveIn (copy)
            if u44 then
                return;
            end;

            u45:Destroy();
            moveIn();
        end);
    end;

    return function() -- Line: 461
        -- upvalues: u44 (ref), u43 (ref), CameraTools (copy), CFrame2 (copy)
        if u44 then
            return;
        end;

        u44 = true;

        if u43 and not u43.Completed then
            u43:Destroy();
            CameraTools.GetActiveCamera().CFrame = CFrame2;
        end;
    end;
end;

local u46 = nil;

local function getSound() -- Line: 478
    -- upvalues: u46 (ref)
    local Sounds = script:FindFirstChild("Sounds");

    if Sounds then
        Sounds = Sounds:FindFirstChild("Unlock");
    end;

    if not (Sounds and (Sounds:IsA("Sound") and Sounds.SoundId ~= "")) then
        return nil;
    end;

    if not (u46 and (u46.Parent and u46.SoundId == Sounds.SoundId)) then
        if u46 then
            u46:Destroy();
        end;

        u46 = Sounds:Clone();
        u46.Name = "GateUnlockSound";
        u46.Parent = game:GetService("SoundService");
    end;

    u46.Volume = Sounds.Volume;
    u46.PlaybackSpeed = Sounds.PlaybackSpeed;

    return u46;
end;

local function flash(p47, p48) -- Line: 509
    -- upvalues: GateUnlocks (copy)
    local Size = p47.Size;
    local v49 = math.max(Size.X, Size.Y, Size.Z) * GateUnlocks.ORB_RADIUS_SHARE;
    local math_clamp_ret = math.clamp(v49, GateUnlocks.ORB_RADIUS_MIN, GateUnlocks.ORB_RADIUS_MAX);

    if p48 then
        math_clamp_ret = math.min(math_clamp_ret, p48 * GateUnlocks.ORB_CAMERA_SHARE);
    end;

    require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
        Pos = p47.Position,
        Radius = math_clamp_ret,
        Color = GateUnlocks.ORB_COLOR,
        Dur = GateUnlocks.ORB_TIME
    });
end;

local function play(u50, p51) -- Line: 535
    -- upvalues: u4 (copy), waitForQuiet (copy), u3 (ref), tell (copy), GateUnlocks (copy), endView (copy), getSound (copy), takeScreen (copy), startCamera (copy), flash (copy), TweenService (copy)
    local ID = u50.ID;
    local Door = u50.Door;

    local function finish() -- Line: 544
        -- upvalues: u4 (ref), ID (copy)
        u4[ID] = nil;
        local success, result = pcall(function() -- Line: 71
            require(game.ReplicatedStorage.GateManager).UpdateGateColors();
        end);

        if not success then
            warn("Gate unlocks: the gates were not painted again: " .. tostring(result));
        end;
    end;

    if not waitForQuiet() then
        u4[ID] = nil;
        local success, result = pcall(function() -- Line: 71
            require(game.ReplicatedStorage.GateManager).UpdateGateColors();
        end);

        if not success then
            warn("Gate unlocks: the gates were not painted again: " .. tostring(result));
        end;

        return;
    end;

    if not p51 then
        local success, result = pcall(function() -- Line: 175
            -- upvalues: u50 (copy)
            local v52 = require(game.ReplicatedStorage.ClientStatCache):Get();

            return require(game.ReplicatedStorage.StatReqs).Check(v52, require(u50.Requirements));
        end);

        if success then
            success = result == true;
        end;

        if not success then
            if u3 then
                u3[ID] = nil;
            end;

            tell("Missed", ID);
            u4[ID] = nil;
            local success2, result2 = pcall(function() -- Line: 71
                require(game.ReplicatedStorage.GateManager).UpdateGateColors();
            end);

            if not success2 then
                warn("Gate unlocks: the gates were not painted again: " .. tostring(result2));
            end;

            return;
        end;
    end;

    local WorldPosition = u50.CameraPos.WorldPosition;
    local Position = Door.Position;

    if not Door.Parent or (WorldPosition - Position).Magnitude <= 1 then
        u4[ID] = nil;
        local success, result = pcall(function() -- Line: 71
            require(game.ReplicatedStorage.GateManager).UpdateGateColors();
        end);

        if not success then
            warn("Gate unlocks: the gates were not painted again: " .. tostring(result));
        end;

        return;
    end;

    local u53 = Door:FindFirstChild("DefaultTransparency") == nil;
    u4[ID] = {
        Stage = "waiting"
    };
    local success, result = pcall(function() -- Line: 71
        require(game.ReplicatedStorage.GateManager).UpdateGateColors();
    end);

    if not success then
        warn("Gate unlocks: the gates were not painted again: " .. tostring(result));
    end;

    if u53 then
        Door.Color = GateUnlocks.RED;
        Door.Transparency = GateUnlocks.RED_TRANSPARENCY;
    end;

    local CFrame_lookAt_ret = CFrame.lookAt(WorldPosition, Position);
    local u54 = endView(WorldPosition, Door, u50.CameraEnd);
    local math_max_ret = math.max(GateUnlocks.START_HOLD, 0);
    local u55 = math_max_ret + GateUnlocks.FLASH_AT;
    local u56 = u55 + GateUnlocks.AFTER;
    pcall(getSound);
    local v57 = takeScreen();
    local u58 = nil;
    local success2, result2 = pcall(function() -- Line: 600
        -- upvalues: u58 (ref), startCamera (ref), CFrame_lookAt_ret (copy), u54 (copy), math_max_ret (copy), u56 (copy), u55 (copy), u4 (ref), ID (copy), flash (ref), Door (copy), Position (copy), getSound (ref), u53 (copy), TweenService (ref), GateUnlocks (ref)
        u58 = startCamera(CFrame_lookAt_ret, u54, math_max_ret, u56);
        task.wait(u55);
        u4[ID] = {
            Stage = "open"
        };
        local success2, result2 = pcall(flash, Door, (u54.Position - Position).Magnitude);

        if not success2 then
            warn("Gate unlocks: the orb was not shown: " .. tostring(result2));
        end;

        pcall(function() -- Line: 614
            -- upvalues: getSound (ref)
            local v59 = getSound();

            if v59 then
                v59.TimePosition = 0;
                v59:Play();
            end;
        end);

        if u53 then
            TweenService:Create(Door, TweenInfo.new(GateUnlocks.COLOR_TIME, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Color = GateUnlocks.GREEN,
                Transparency = GateUnlocks.GREEN_TRANSPARENCY
            }):Play();
        end;

        task.wait(GateUnlocks.AFTER);
    end);

    if u58 then
        pcall(u58);
    end;

    v57();
    u4[ID] = nil;
    local success3, result3 = pcall(function() -- Line: 71
        require(game.ReplicatedStorage.GateManager).UpdateGateColors();
    end);

    if not success3 then
        warn("Gate unlocks: the gates were not painted again: " .. tostring(result3));
    end;

    if not success2 then
        error(result2, 0);
    end;
end;

local u60 = {};
local u61 = false;

local function show(u62, u63) -- Line: 653
    -- upvalues: u4 (copy), u3 (ref), u60 (copy), play (copy), tell (copy), u61 (ref)
    local ID = u62.ID;
    local v64 = u4[ID] and u4[ID].Stage;

    if v64 == "waiting" or (v64 == "open" or v64 == "queued") then
        return;
    end;

    u4[ID] = {
        Stage = u63 and "queued" or "waiting"
    };

    if not u63 and u3 then
        u3[ID] = true;
    end;

    table.insert(u60, function() -- Line: 668
        -- upvalues: play (ref), u62 (copy), u63 (copy), tell (ref), ID (copy)
        local success, result = pcall(play, u62, u63);

        if u63 then
            tell("Shown", ID);
        end;

        if not success then
            error(result, 0);
        end;
    end);

    if u61 then
        return;
    end;

    u61 = true;
    task.spawn(function() -- Line: 687
        -- upvalues: u60 (ref), u61 (ref)
        while #u60 > 0 do
            local table_remove_ret = table.remove(u60, 1);
            local success, result = pcall(table_remove_ret);

            if not success then
                warn("Gate unlocks: a gate\'s cutscene failed: " .. tostring(result));
            end;
        end;

        u61 = false;
    end);
end;

local function onEvent(p65, p66, p67) -- Line: 706
    -- upvalues: u3 (ref), u4 (copy), GateUnlocks (copy), show (copy)
    if p65 == "List" then
        if type(p66) ~= "table" then
            return;
        end;

        local v68 = {};

        for _, v in ipairs(p66) do
            if type(v) == "string" then
                v68[v] = true;
            end;
        end;

        u3 = v68;

        for i, v in pairs(u4) do
            if v.Stage == "asked" or v.Stage == "refused" then
                u4[i] = nil;
            end;
        end;

        local success, result = pcall(function() -- Line: 71
            require(game.ReplicatedStorage.GateManager).UpdateGateColors();
        end);

        if not success then
            warn("Gate unlocks: the gates were not painted again: " .. tostring(result));
        end;
    elseif p65 == "Play" then
        if type(p66) ~= "string" then
            return;
        end;

        if p67 == true then
            GateUnlocks.LookAgain();
        end;

        local v69 = GateUnlocks.FindGate(p66);

        if not v69 then
            return;
        end;

        show(v69, p67 == true);
        local success, result = pcall(function() -- Line: 71
            require(game.ReplicatedStorage.GateManager).UpdateGateColors();
        end);

        if not success then
            warn("Gate unlocks: the gates were not painted again: " .. tostring(result));
        end;
    elseif p65 == "No" then
        if type(p66) ~= "string" then
            return;
        end;

        local v70 = u4[p66];
        local v71;

        if v70 then
            v71 = v70.Stage == "asked";
        else
            v71 = v70;
        end;

        if p67 == true then
            if u3 then
                u3[p66] = true;
            end;

            if v71 then
                u4[p66] = nil;
            end;
        elseif v71 then
            u4[p66] = {
                Stage = "refused",
                At = os.clock(),
                Tries = v70.Tries
            };
        end;

        local success, result = pcall(function() -- Line: 71
            require(game.ReplicatedStorage.GateManager).UpdateGateColors();
        end);

        if not success then
            warn("Gate unlocks: the gates were not painted again: " .. tostring(result));
        end;
    end;
end;

local function start() -- Line: 775
    -- upvalues: EVENT (copy), onEvent (copy), getSound (copy), GateUnlocks (copy), u3 (ref), tell (copy)
    local success, result = pcall(function() -- Line: 778
        -- upvalues: EVENT (ref), onEvent (ref)
        require(game.ReplicatedStorage.Events).ClientListen(EVENT, function(...) -- Line: 779
            -- upvalues: onEvent (ref)
            local success, result = pcall(onEvent, ...);

            if not success then
                warn("Gate unlocks: what the server said could not be acted on: " .. tostring(result));
            end;
        end);
    end);

    if not success then
        warn("Gate unlocks did not start in this player\'s game: " .. tostring(result));

        return;
    end;

    pcall(getSound);
    task.spawn(function() -- Line: 796
        -- upvalues: GateUnlocks (ref), u3 (ref), tell (ref)
        for i = 1, GateUnlocks.LIST_TRIES do
            if u3 then
                return;
            end;

            tell("List");
            task.wait(GateUnlocks.LIST_WAIT);
            local _ = i;
        end;
    end);
end;

if GateUnlocks.ENABLED and (RunService:IsClient() and Players.LocalPlayer) then
    start();
end;

return v1;