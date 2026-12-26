-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local Players = game:GetService("Players");
local VRService = game:GetService("VRService");
game:GetService("StarterPlayer");
local RootCamera = script:WaitForChild("RootCamera");
local v1 = require(RootCamera:WaitForChild("AttachCamera"))();
local v2 = require(RootCamera:WaitForChild("FixedCamera"))();
local v3 = require(RootCamera:WaitForChild("ScriptableCamera"))();
local v4 = require(RootCamera:WaitForChild("TrackCamera"))();
local v5 = require(RootCamera:WaitForChild("WatchCamera"))();
local u6 = require(RootCamera:WaitForChild("OrbitalCamera"))();
local u7 = require(RootCamera:WaitForChild("ClassicCamera"))();
local u8 = require(RootCamera:WaitForChild("FollowCamera"))();
local PopperCam = require(script:WaitForChild("PopperCam"));
local Invisicam = require(script:WaitForChild("Invisicam"));
local u9 = require(script:WaitForChild("TransparencyController"))();
local u10 = require(RootCamera:WaitForChild("VRCamera"))();
local GameSettings = UserSettings().GameSettings;
local u11 = false;
local success, result = pcall(function() -- Line: 28
    -- upvalues: u11 (ref)
    u11 = UserSettings():IsUserFeatureEnabled("UserAllCamerasInLua");
end);

if not success then
    print("Couldn\'t get feature UserAllCamerasInLua because:", result);
end;

local success2, result2 = pcall(function() -- Line: 35
    return UserSettings():IsUserFeatureEnabled("UserNoCameraClickToMove");
end);
local u12 = success2 and result2;
local u13 = require(script:WaitForChild("ClickToMove"))();
local success3 = pcall(function() -- Line: 39
    local _ = Enum.CameraType.Orbital;
end);
local PlayerScripts = Players.LocalPlayer:WaitForChild("PlayerScripts");

if pcall(function() -- Line: 44
    -- upvalues: PlayerScripts (copy)
    PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Default);
end) then
    PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Follow);
    PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Classic);
    PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Default);
    PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Follow);
    PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Classic);
end;

local u14 = {
    [Enum.CameraType.Attach] = v1,
    [Enum.CameraType.Fixed] = v2,
    [Enum.CameraType.Scriptable] = v3,
    [Enum.CameraType.Track] = v4,
    [Enum.CameraType.Watch] = v5,
    [Enum.CameraType.Follow] = u8
};

if success3 then
    u14[Enum.CameraType.Orbital] = u6;
end;

local u15 = nil;
local u16 = nil;
local u17 = nil;
local u18 = nil;
local u19 = nil;
local u20 = false;

local function IsTouch() -- Line: 80
    -- upvalues: UserInputService (copy)
    return UserInputService.TouchEnabled;
end;

local function shouldUsePlayerScriptsCamera() -- Line: 84
    -- upvalues: Players (copy), u11 (ref), success3 (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    return u11 and true or (Players.LocalPlayer and (workspace_CurrentCamera == nil or (workspace_CurrentCamera.CameraType == Enum.CameraType.Custom or success3 and workspace_CurrentCamera.CameraType == Enum.CameraType.Orbital)) and true or false);
end;

local function isClickToMoveOn() -- Line: 100
    -- upvalues: Players (copy), u11 (ref), success3 (copy), u20 (ref), u19 (ref), UserInputService (copy), GameSettings (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local LocalPlayer = Players.LocalPlayer;

    if (u11 and true or (Players.LocalPlayer and (workspace_CurrentCamera == nil or (workspace_CurrentCamera.CameraType == Enum.CameraType.Custom or success3 and workspace_CurrentCamera.CameraType == Enum.CameraType.Orbital)) and true or false)) and LocalPlayer then
        if u20 and u19 == Enum.UserInputType.Touch or UserInputService.TouchEnabled then
            if LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.ClickToMove or LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice and GameSettings.TouchMovementMode == Enum.TouchMovementMode.ClickToMove then
                return true;
            end;
        elseif LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.ClickToMove or LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice and GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
            return true;
        end;
    end;

    return false;
end;

local function getCurrentCameraMode() -- Line: 119
    -- upvalues: Players (copy), u11 (ref), success3 (copy), u20 (ref), u19 (ref), UserInputService (copy), u12 (copy), isClickToMoveOn (copy), GameSettings (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local LocalPlayer = Players.LocalPlayer;

    if (u11 and true or (Players.LocalPlayer and (workspace_CurrentCamera == nil or (workspace_CurrentCamera.CameraType == Enum.CameraType.Custom or success3 and workspace_CurrentCamera.CameraType == Enum.CameraType.Orbital)) and true or false)) and LocalPlayer then
        if u20 and u19 == Enum.UserInputType.Touch or UserInputService.TouchEnabled then
            if not u12 and isClickToMoveOn() then
                return Enum.DevTouchMovementMode.ClickToMove.Name;
            end;

            if LocalPlayer.DevTouchCameraMode ~= Enum.DevTouchCameraMovementMode.UserChoice then
                return LocalPlayer.DevTouchCameraMode.Name;
            end;

            local TouchCameraMovementMode = GameSettings.TouchCameraMovementMode;

            if TouchCameraMovementMode == Enum.TouchCameraMovementMode.Default then
                return Enum.TouchCameraMovementMode.Follow.Name;
            end;

            return TouchCameraMovementMode.Name;
        end;

        if not u12 and isClickToMoveOn() then
            return Enum.DevComputerMovementMode.ClickToMove.Name;
        end;

        if LocalPlayer.DevComputerCameraMode ~= Enum.DevComputerCameraMovementMode.UserChoice then
            return LocalPlayer.DevComputerCameraMode.Name;
        end;

        local ComputerCameraMovementMode = GameSettings.ComputerCameraMovementMode;

        if ComputerCameraMovementMode == Enum.ComputerCameraMovementMode.Default then
            return Enum.ComputerCameraMovementMode.Classic.Name;
        end;

        return ComputerCameraMovementMode.Name;
    end;
end;

local function getCameraOcclusionMode() -- Line: 151
    -- upvalues: Players (copy), u11 (ref), success3 (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local LocalPlayer = Players.LocalPlayer;

    if (u11 and true or (Players.LocalPlayer and (workspace_CurrentCamera == nil or (workspace_CurrentCamera.CameraType == Enum.CameraType.Custom or success3 and workspace_CurrentCamera.CameraType == Enum.CameraType.Orbital)) and true or false)) and LocalPlayer then
        return LocalPlayer.DevCameraOcclusionMode;
    end;
end;

local function shouldUseOcclusionModule() -- Line: 160
    -- upvalues: Players (copy)
    return Players.LocalPlayer and (game.Workspace.CurrentCamera and game.Workspace.CurrentCamera.CameraType == Enum.CameraType.Custom) and true or false;
end;

local function Update() -- Line: 168
    -- upvalues: u15 (ref), u16 (ref), VRService (copy), Players (copy), u11 (ref), success3 (copy), u9 (copy)
    if u15 then
        u15:Update();
    end;

    if u16 and not VRService.VREnabled then
        u16:Update(u15);
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if u11 and true or (Players.LocalPlayer and (workspace_CurrentCamera == nil or (workspace_CurrentCamera.CameraType == Enum.CameraType.Custom or success3 and workspace_CurrentCamera.CameraType == Enum.CameraType.Orbital)) and true or false) then
        u9:Update();
    end;
end;

local function SetEnabledCamera(p21) -- Line: 180
    -- upvalues: u15 (ref)
    if u15 ~= p21 then
        if u15 then
            u15:SetEnabled(false);
        end;

        u15 = p21;

        if u15 then
            u15:SetEnabled(true);
        end;
    end;
end;

local function OnCameraMovementModeChange(p22) -- Line: 192
    -- upvalues: u12 (copy), u13 (copy), u15 (ref), u9 (copy), VRService (copy), u10 (copy), u11 (ref), u7 (copy), u8 (copy), success3 (copy), u6 (copy), u14 (copy), Players (copy), u16 (ref), Invisicam (copy), PopperCam (copy)
    if p22 == Enum.DevComputerMovementMode.ClickToMove.Name then
        if u12 then
            return;
        end;

        u13:Start();

        if u15 ~= nil then
            if u15 then
                u15:SetEnabled(false);
            end;

            u15 = nil;

            if u15 then
                u15:SetEnabled(true);
            end;
        end;

        u9:SetEnabled(true);
    else
        local v23 = workspace.CurrentCamera and workspace.CurrentCamera.CameraType;

        if VRService.VREnabled and v23 ~= Enum.CameraType.Scriptable then
            local v24 = u10;

            if u15 ~= v24 then
                if u15 then
                    u15:SetEnabled(false);
                end;

                u15 = v24;

                if u15 then
                    u15:SetEnabled(true);
                end;
            end;

            u9:SetEnabled(false);
        elseif (v23 == Enum.CameraType.Custom or not u11) and p22 == Enum.ComputerCameraMovementMode.Classic.Name then
            local v25 = u7;

            if u15 ~= v25 then
                if u15 then
                    u15:SetEnabled(false);
                end;

                u15 = v25;

                if u15 then
                    u15:SetEnabled(true);
                end;
            end;

            u9:SetEnabled(true);
        elseif (v23 == Enum.CameraType.Custom or not u11) and p22 == Enum.ComputerCameraMovementMode.Follow.Name then
            local v26 = u8;

            if u15 ~= v26 then
                if u15 then
                    u15:SetEnabled(false);
                end;

                u15 = v26;

                if u15 then
                    u15:SetEnabled(true);
                end;
            end;

            u9:SetEnabled(true);
        elseif (v23 == Enum.CameraType.Custom or not u11) and (success3 and p22 == Enum.ComputerCameraMovementMode.Orbital.Name) then
            local v27 = u6;

            if u15 ~= v27 then
                if u15 then
                    u15:SetEnabled(false);
                end;

                u15 = v27;

                if u15 then
                    u15:SetEnabled(true);
                end;
            end;

            u9:SetEnabled(true);
        elseif u11 and u14[v23] then
            local v28 = u14[v23];

            if u15 ~= v28 then
                if u15 then
                    u15:SetEnabled(false);
                end;

                u15 = v28;

                if u15 then
                    u15:SetEnabled(true);
                end;
            end;

            u9:SetEnabled(false);
        else
            if u15 ~= nil then
                if u15 then
                    u15:SetEnabled(false);
                end;

                u15 = nil;

                if u15 then
                    u15:SetEnabled(true);
                end;
            end;

            u9:SetEnabled(false);
        end;

        u13:Stop();
    end;

    local v29 = Players.LocalPlayer and (game.Workspace.CurrentCamera and game.Workspace.CurrentCamera.CameraType == Enum.CameraType.Custom) and true or false;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local LocalPlayer = Players.LocalPlayer;
    local v30;

    if (u11 and true or (Players.LocalPlayer and (workspace_CurrentCamera == nil or (workspace_CurrentCamera.CameraType == Enum.CameraType.Custom or success3 and workspace_CurrentCamera.CameraType == Enum.CameraType.Orbital)) and true or false)) and LocalPlayer then
        v30 = LocalPlayer.DevCameraOcclusionMode;
    else
        v30 = nil;
    end;

    if u16 == Invisicam and (v30 ~= Enum.DevCameraOcclusionMode.Invisicam or not v29) then
        Invisicam:Cleanup();
    end;

    if not v29 then
        u16 = nil;

        return;
    end;

    if v30 == Enum.DevCameraOcclusionMode.Zoom and (success3 and p22 ~= Enum.ComputerCameraMovementMode.Orbital.Name) then
        u16 = PopperCam;

        return;
    end;

    if v30 == Enum.DevCameraOcclusionMode.Invisicam then
        u16 = Invisicam;

        return;
    end;

    u16 = nil;
end;

local function OnCameraTypeChanged(p31) -- Line: 245
    -- upvalues: UserInputService (copy)
    if p31 == Enum.CameraType.Scriptable then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
    end;
end;

local function OnCameraSubjectChanged(p32) -- Line: 252
    -- upvalues: u9 (copy)
    u9:SetSubject(p32);
end;

local function OnNewCamera() -- Line: 256
    -- upvalues: OnCameraMovementModeChange (copy), getCurrentCameraMode (copy), u17 (ref), u18 (ref), u9 (copy), UserInputService (copy)
    OnCameraMovementModeChange(getCurrentCameraMode());
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        if u17 then
            u17:disconnect();
        end;

        if u18 then
            u18:disconnect();
        end;

        u17 = workspace_CurrentCamera:GetPropertyChangedSignal("CameraSubject"):connect(function() -- Line: 269
            -- upvalues: workspace_CurrentCamera (copy), u9 (ref)
            u9:SetSubject(workspace_CurrentCamera.CameraSubject);
        end);
        u18 = workspace_CurrentCamera:GetPropertyChangedSignal("CameraType"):connect(function() -- Line: 273
            -- upvalues: OnCameraMovementModeChange (ref), getCurrentCameraMode (ref), workspace_CurrentCamera (copy), UserInputService (ref)
            OnCameraMovementModeChange(getCurrentCameraMode());

            if workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable then
                UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
            end;
        end);
        u9:SetSubject(workspace_CurrentCamera.CameraSubject);

        if workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
        end;
    end;
end;

local function OnPlayerAdded(p33) -- Line: 284
    -- upvalues: OnNewCamera (copy), OnCameraMovementModeChange (copy), getCurrentCameraMode (copy), GameSettings (copy), RunService (copy), Update (copy)
    workspace.Changed:connect(function(p34) -- Line: 285
        -- upvalues: OnNewCamera (ref)
        if p34 == "CurrentCamera" then
            OnNewCamera();
        end;
    end);
    p33.Changed:connect(function(p35) -- Line: 291
        -- upvalues: OnCameraMovementModeChange (ref), getCurrentCameraMode (ref)
        OnCameraMovementModeChange(getCurrentCameraMode());
    end);
    GameSettings.Changed:connect(function(p36) -- Line: 295
        -- upvalues: OnCameraMovementModeChange (ref), getCurrentCameraMode (ref)
        OnCameraMovementModeChange(getCurrentCameraMode());
    end);
    RunService:BindToRenderStep("cameraRenderUpdate", Enum.RenderPriority.Camera.Value, Update);
    OnNewCamera();
    OnCameraMovementModeChange(getCurrentCameraMode());
end;

while Players.LocalPlayer == nil do
    Players.PlayerAdded:wait();
end;

u20 = pcall(function() -- Line: 307
    -- upvalues: u19 (ref), UserInputService (copy)
    u19 = UserInputService:GetLastInputType();
    UserInputService.LastInputTypeChanged:connect(function(p37) -- Line: 309
        -- upvalues: u19 (ref)
        u19 = p37;
    end);
end);
OnPlayerAdded(Players.LocalPlayer);
VRService:GetPropertyChangedSignal("VREnabled"):connect(function() -- Line: 316, Name: OnVREnabled
    -- upvalues: OnCameraMovementModeChange (copy), getCurrentCameraMode (copy)
    OnCameraMovementModeChange(getCurrentCameraMode());
end);