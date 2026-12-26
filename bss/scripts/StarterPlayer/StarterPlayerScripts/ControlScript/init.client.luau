-- Decompiled with Potassium's decompiler.

game:GetService("ContextActionService");
local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local VRService = game:GetService("VRService");
local GameSettings = UserSettings().GameSettings;

while not (UserInputService.KeyboardEnabled or (UserInputService.TouchEnabled or UserInputService.GamepadEnabled)) do
    task.wait();
end;

while not Players.LocalPlayer do
    task.wait();
end;

local u1 = nil;
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local TouchEnabled = UserInputService.TouchEnabled;
local u2 = TouchEnabled and GameSettings.TouchMovementMode or GameSettings.ComputerMovementMode;
local u3 = TouchEnabled and LocalPlayer.DevTouchMovementMode or LocalPlayer.DevComputerMovementMode;
local u4 = TouchEnabled and u3 == Enum.DevTouchMovementMode.UserChoice and true or u3 == Enum.DevComputerMovementMode.UserChoice;
local u5 = nil;
local u6 = nil;
local ModalEnabled = UserInputService.ModalEnabled;
local u7 = false;
local PlayerScripts = LocalPlayer:WaitForChild("PlayerScripts");

if pcall(function() -- Line: 58
    -- upvalues: PlayerScripts (copy)
    PlayerScripts:RegisterTouchMovementMode(Enum.TouchMovementMode.Default);
end) then
    PlayerScripts:RegisterTouchMovementMode(Enum.TouchMovementMode.Thumbstick);
    PlayerScripts:RegisterTouchMovementMode(Enum.TouchMovementMode.DPad);
    PlayerScripts:RegisterTouchMovementMode(Enum.TouchMovementMode.Thumbpad);
    PlayerScripts:RegisterTouchMovementMode(Enum.TouchMovementMode.ClickToMove);
    PlayerScripts:RegisterTouchMovementMode(Enum.TouchMovementMode.DynamicThumbstick);
    PlayerScripts:RegisterComputerMovementMode(Enum.ComputerMovementMode.Default);
    PlayerScripts:RegisterComputerMovementMode(Enum.ComputerMovementMode.KeyboardMouse);
    PlayerScripts:RegisterComputerMovementMode(Enum.ComputerMovementMode.ClickToMove);
end;

local success = pcall(function() -- Line: 73
    return Enum.DevTouchMovementMode.DynamicThumbstick and Enum.TouchMovementMode.DynamicThumbstick;
end);
local u8 = nil;
local u9 = {};
local u10 = {
    Current = nil
};

function u10.SwitchTo(p11, p12) -- Line: 83
    -- upvalues: u10 (copy)
    if u10.Current == p12 then
        return;
    end;

    if u10.Current then
        u10.Current:Disable();
    end;

    u10.Current = p12;

    if u10.Current then
        u10.Current:Enable();
    end;
end;

function u10.IsTouchJumpModuleUsed(p13) -- Line: 97
    -- upvalues: u7 (ref)
    return u7;
end;

local MasterControl = require(script:WaitForChild("MasterControl"));
MasterControl.ControlState = u10;
local script_MasterControl = script.MasterControl;
local DynamicThumbstick = require(script_MasterControl:WaitForChild("DynamicThumbstick"));
local Thumbstick = require(script_MasterControl:WaitForChild("Thumbstick"));
local Thumbpad = require(script_MasterControl:WaitForChild("Thumbpad"));
local DPad = require(script_MasterControl:WaitForChild("DPad"));
local TouchJump = require(script_MasterControl:WaitForChild("TouchJump"));
local ClickToMoveController = require(script_MasterControl:WaitForChild("ClickToMoveController"));
MasterControl.TouchJumpModule = TouchJump;
local VRNavigation = require(script_MasterControl:WaitForChild("VRNavigation"));
local KeyboardMovement = require(script_MasterControl:WaitForChild("KeyboardMovement"));
u9.Gamepad = require(script_MasterControl:WaitForChild("Gamepad"));

function getTouchModule()
    -- upvalues: u4 (ref), success (copy), u3 (ref), DynamicThumbstick (copy), u7 (ref), Thumbstick (copy), Thumbpad (copy), DPad (copy), ClickToMoveController (copy), u2 (ref)
    local v14 = nil;

    if u4 then
        if success and u2 == Enum.TouchMovementMode.DynamicThumbstick then
            u7 = true;

            return DynamicThumbstick;
        end;

        if u2 == Enum.TouchMovementMode.Default or u2 == Enum.TouchMovementMode.Thumbstick then
            u7 = true;

            return Thumbstick;
        end;

        if u2 == Enum.TouchMovementMode.Thumbpad then
            u7 = true;

            return Thumbpad;
        end;

        if u2 == Enum.TouchMovementMode.DPad then
            u7 = false;

            return DPad;
        end;

        if u2 == Enum.TouchMovementMode.ClickToMove then
            v14 = ClickToMoveController;
            u7 = false;
        end;
    else
        if success and u3 == Enum.DevTouchMovementMode.DynamicThumbstick then
            u7 = true;

            return DynamicThumbstick;
        end;

        if u3 == Enum.DevTouchMovementMode.Thumbstick then
            u7 = true;

            return Thumbstick;
        end;

        if u3 == Enum.DevTouchMovementMode.Thumbpad then
            u7 = true;

            return Thumbpad;
        end;

        if u3 == Enum.DevTouchMovementMode.DPad then
            u7 = false;

            return DPad;
        end;

        if u3 == Enum.DevTouchMovementMode.ClickToMove then
            u7 = false;

            return ClickToMoveController;
        end;

        if u3 == Enum.DevTouchMovementMode.Scriptable then
            return nil;
        end;
    end;

    return v14;
end;

function setJumpModule(p15)
    -- upvalues: TouchJump (copy), u10 (copy), u9 (copy)
    if p15 then
        if u10.Current == u9.Touch then
            TouchJump:Enable();
        end;

        return;
    end;

    TouchJump:Disable();
end;

function setClickToMove()
    -- upvalues: u3 (ref), u2 (ref), u1 (ref), u8 (ref), u10 (copy)
    if u3 == Enum.DevTouchMovementMode.ClickToMove or (u3 == Enum.DevComputerMovementMode.ClickToMove or (u2 == Enum.ComputerMovementMode.ClickToMove or u2 == Enum.TouchMovementMode.ClickToMove)) then
        if u1 == Enum.UserInputType.Touch then
            u8 = u10.Current;
        end;
    elseif u8 then
        u8:Disable();
        u8 = nil;
    end;
end;

u9.Touch = {};
u9.Touch.Current = nil;
u9.Touch.LocalPlayerChangedCon = nil;
u9.Touch.GameSettingsChangedCon = nil;

function u9.Touch.RefreshControlStyle(p16) -- Line: 186
    -- upvalues: u9 (copy), TouchJump (copy)
    if u9.Touch.Current then
        u9.Touch.Current:Disable();
    end;

    setJumpModule(false);
    TouchJump:Disable();
    u9.Touch:Enable();
end;

function u9.Touch.DisconnectEvents(p17) -- Line: 194
    -- upvalues: u9 (copy)
    if u9.Touch.LocalPlayerChangedCon then
        u9.Touch.LocalPlayerChangedCon:disconnect();
        u9.Touch.LocalPlayerChangedCon = nil;
    end;

    if u9.Touch.GameSettingsChangedCon then
        u9.Touch.GameSettingsChangedCon:disconnect();
        u9.Touch.GameSettingsChangedCon = nil;
    end;
end;

function u9.Touch.Enable(p18) -- Line: 204
    -- upvalues: u3 (ref), LocalPlayer (copy), u4 (ref), u2 (ref), GameSettings (copy), u7 (ref), u9 (copy), TouchJump (copy)
    u3 = LocalPlayer.DevTouchMovementMode;
    u4 = u3 == Enum.DevTouchMovementMode.UserChoice;

    if u4 then
        u2 = GameSettings.TouchMovementMode;
    end;

    local v19 = getTouchModule();

    if v19 then
        setClickToMove();
        setJumpModule(u7);
        v19:Enable();
        u9.Touch.Current = v19;

        if u7 then
            TouchJump:Enable();
        end;
    end;

    u9.Touch:DisconnectEvents();
    u9.Touch.LocalPlayerChangedCon = LocalPlayer:GetPropertyChangedSignal("DevTouchMovementMode"):connect(function() -- Line: 224
        -- upvalues: u9 (ref)
        u9.Touch:RefreshControlStyle();
    end);
    u9.Touch.GameSettingsChangedCon = GameSettings:GetPropertyChangedSignal("TouchMovementMode"):connect(function() -- Line: 227
        -- upvalues: u9 (ref)
        u9.Touch:RefreshControlStyle();
    end);
end;

function u9.Touch.Disable(p20) -- Line: 231
    -- upvalues: u9 (copy), Thumbstick (copy), DPad (copy), Thumbpad (copy), DynamicThumbstick (copy), TouchJump (copy), u2 (ref), ClickToMoveController (copy)
    u9.Touch:DisconnectEvents();
    local v21 = getTouchModule();

    if v21 == Thumbstick or (v21 == DPad or (v21 == Thumbpad or v21 == DynamicThumbstick)) then
        v21:Disable();
        setJumpModule(false);
        TouchJump:Disable();
    end;

    if u2 == Enum.ComputerMovementMode.ClickToMove then
        ClickToMoveController:Disable();
    end;
end;

local function getKeyboardModule() -- Line: 251
    -- upvalues: u4 (ref), u3 (ref), KeyboardMovement (copy), u2 (ref)
    local v22 = nil;

    if u4 then
        if u2 == Enum.ComputerMovementMode.KeyboardMouse or u2 == Enum.ComputerMovementMode.Default then
            return KeyboardMovement;
        end;

        if u2 == Enum.ComputerMovementMode.ClickToMove then
            v22 = KeyboardMovement;
        end;
    else
        if u3 == Enum.DevComputerMovementMode.KeyboardMouse then
            return KeyboardMovement;
        end;

        if u3 == Enum.DevComputerMovementMode.ClickToMove then
            return KeyboardMovement;
        end;
    end;

    return v22;
end;

u9.Keyboard = {};

function u9.Keyboard.RefreshControlStyle(p23) -- Line: 272
    -- upvalues: u9 (copy)
    u9.Keyboard:Disable();
    u9.Keyboard:Enable();
end;

function u9.Keyboard.Enable(p24) -- Line: 276
    -- upvalues: u3 (ref), LocalPlayer (copy), u4 (ref), u2 (ref), GameSettings (copy), getKeyboardModule (copy), ClickToMoveController (copy), u9 (copy)
    u3 = LocalPlayer.DevComputerMovementMode;
    u4 = u3 == Enum.DevComputerMovementMode.UserChoice;

    if u4 then
        u2 = GameSettings.ComputerMovementMode;
    end;

    local v25 = getKeyboardModule();

    if v25 then
        v25:Enable();
    end;

    if u2 == Enum.ComputerMovementMode.ClickToMove then
        ClickToMoveController:Enable();
    end;

    u9.Keyboard:DisconnectEvents();
    u9.Keyboard.LocalPlayerChangedCon = LocalPlayer.Changed:connect(function(p26) -- Line: 293
        -- upvalues: u9 (ref)
        if p26 == "DevComputerMovementMode" then
            u9.Keyboard:RefreshControlStyle();
        end;
    end);
    u9.Keyboard.GameSettingsChangedCon = GameSettings.Changed:connect(function(p27) -- Line: 299
        -- upvalues: u9 (ref)
        if p27 == "ComputerMovementMode" then
            u9.Keyboard:RefreshControlStyle();
        end;
    end);
end;

function u9.Keyboard.DisconnectEvents(p28) -- Line: 305
    -- upvalues: u9 (copy)
    if u9.Keyboard.LocalPlayerChangedCon then
        u9.Keyboard.LocalPlayerChangedCon:disconnect();
        u9.Keyboard.LocalPlayerChangedCon = nil;
    end;

    if u9.Keyboard.GameSettingsChangedCon then
        u9.Keyboard.GameSettingsChangedCon:disconnect();
        u9.Keyboard.GameSettingsChangedCon = nil;
    end;
end;

function u9.Keyboard.Disable(p29) -- Line: 315
    -- upvalues: u9 (copy), getKeyboardModule (copy), u2 (ref), ClickToMoveController (copy)
    u9.Keyboard:DisconnectEvents();
    local v30 = getKeyboardModule();

    if v30 then
        v30:Disable();
    end;

    if u2 == Enum.ComputerMovementMode.ClickToMove then
        ClickToMoveController:Disable();
    end;
end;

u9.VRNavigation = {};

function u9.VRNavigation.Enable(p31) -- Line: 330
    -- upvalues: VRNavigation (copy)
    VRNavigation:Enable();
end;

function u9.VRNavigation.Disable(p32) -- Line: 334
    -- upvalues: VRNavigation (copy)
    VRNavigation:Disable();
end;

require(script_MasterControl:WaitForChild("VehicleController"));

local function createTouchGuiContainer() -- Line: 343
    -- upvalues: u5 (ref), PlayerGui (copy), u6 (ref), Thumbstick (copy), DPad (copy), Thumbpad (copy), TouchJump (copy), DynamicThumbstick (copy)
    if u5 then
        u5:Destroy();
    end;

    u5 = Instance.new("ScreenGui");
    u5.Name = "TouchGui";
    u5.ResetOnSpawn = false;
    u5.Parent = PlayerGui;
    u6 = Instance.new("Frame");
    u6.Name = "TouchControlFrame";
    u6.Size = UDim2.new(1, 0, 1, 0);
    u6.BackgroundTransparency = 1;
    u6.Parent = u5;
    Thumbstick:Create(u6);
    DPad:Create(u6);
    Thumbpad:Create(u6);
    TouchJump:Create(u6);
    DynamicThumbstick:Create(u6);
end;

LocalPlayer.Changed:connect(function(p33) -- Line: 366
    -- upvalues: u1 (ref), u10 (copy), u9 (copy), UserInputService (copy)
    if u1 == Enum.UserInputType.Touch and p33 == "DevTouchMovementMode" then
        u10:SwitchTo(u9.Touch);

        return;
    end;

    if UserInputService.KeyboardEnabled and p33 == "DevComputerMovementMode" then
        u10:SwitchTo(u9.Keyboard);
    end;
end);
GameSettings.Changed:connect(function(p34) -- Line: 374
    -- upvalues: u4 (ref), u2 (ref), GameSettings (copy), u10 (copy), u9 (copy)
    if not u4 then
        return;
    end;

    if p34 == "TouchMovementMode" or p34 == "ComputerMovementMode" then
        u2 = GameSettings[p34];

        if p34 == "TouchMovementMode" then
            u10:SwitchTo(u9.Touch);

            return;
        end;

        if p34 == "ComputerMovementMode" then
            u10:SwitchTo(u9.Keyboard);
        end;
    end;
end);
UserInputService.Changed:connect(function(p35) -- Line: 387
    -- upvalues: ModalEnabled (ref), UserInputService (copy), u1 (ref), u10 (copy), u9 (copy)
    if p35 == "ModalEnabled" then
        ModalEnabled = UserInputService.ModalEnabled;

        if u1 == Enum.UserInputType.Touch then
            if u10.Current == u9.Touch and ModalEnabled then
                u10:SwitchTo(nil);

                return;
            end;

            if u10.Current == nil and not ModalEnabled then
                u10:SwitchTo(u9.Touch);
            end;
        end;
    end;
end);
local ClickToMoveFailStateChanged = MasterControl:GetClickToMoveFailStateChanged();

if ClickToMoveFailStateChanged then
    ClickToMoveFailStateChanged.Event:connect(function(p36) -- Line: 404
        -- upvalues: u1 (ref), u8 (ref), u10 (copy)
        if u1 == Enum.UserInputType.Touch and u8 then
            if p36 then
                u10:SwitchTo(u8);

                return;
            end;

            u10:SwitchTo(nil);
        end;
    end);
end;

local function v38(p37) -- Line: 415
    -- upvalues: u1 (ref), VRService (copy), u10 (copy), u9 (copy)
    u1 = p37;

    if VRService.VREnabled then
        u10:SwitchTo(u9.VRNavigation);

        return;
    end;

    if u1 == Enum.UserInputType.Touch then
        u10:SwitchTo(u9.Touch);

        return;
    end;

    if u1 == Enum.UserInputType.Keyboard or (u1 == Enum.UserInputType.MouseButton1 or (u1 == Enum.UserInputType.MouseButton2 or (u1 == Enum.UserInputType.MouseButton3 or (u1 == Enum.UserInputType.MouseWheel or u1 == Enum.UserInputType.MouseMovement)))) then
        u10:SwitchTo(u9.Keyboard);

        return;
    end;

    if u1 == Enum.UserInputType.Gamepad1 or (u1 == Enum.UserInputType.Gamepad2 or (u1 == Enum.UserInputType.Gamepad3 or u1 == Enum.UserInputType.Gamepad4)) then
        u10:SwitchTo(u9.Gamepad);
    end;
end;

if TouchEnabled then
    createTouchGuiContainer();
end;

MasterControl:Init();
UserInputService.GamepadDisconnected:connect(function(p39) -- Line: 446
    -- upvalues: UserInputService (copy), VRService (copy), u10 (copy), u9 (copy), TouchEnabled (copy)
    if #UserInputService:GetConnectedGamepads() > 0 then
        return;
    end;

    if not VRService.VREnabled then
        if UserInputService.KeyboardEnabled then
            u10:SwitchTo(u9.Keyboard);

            return;
        end;

        if TouchEnabled then
            u10:SwitchTo(u9.Touch);
        end;
    end;
end);
UserInputService.GamepadConnected:connect(function(p40) -- Line: 459
    -- upvalues: VRService (copy), u10 (copy), u9 (copy)
    if not VRService.VREnabled then
        u10:SwitchTo(u9.Gamepad);
    end;
end);
v38(UserInputService:GetLastInputType());
UserInputService.LastInputTypeChanged:connect(v38);
VRService:GetPropertyChangedSignal("VREnabled"):Connect(function() -- Line: 468
    -- upvalues: VRService (copy), u10 (copy), u9 (copy)
    if VRService.VREnabled then
        u10:SwitchTo(u9.VRNavigation);
    end;
end);