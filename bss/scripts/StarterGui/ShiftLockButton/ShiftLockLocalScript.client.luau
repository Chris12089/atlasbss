-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local GameSettings = UserSettings().GameSettings;
local u1 = {};

while not Players.LocalPlayer do
    task.wait();
end;

local LocalPlayer = Players.LocalPlayer;
local Mouse = LocalPlayer:GetMouse();
LocalPlayer:WaitForChild("PlayerGui");
local u2 = nil;
local u3 = true;
local u4 = false;
local u5 = false;
u1.OnShiftLockToggled = Instance.new("BindableEvent");

local function isShiftLockMode() -- Line: 18
    -- upvalues: LocalPlayer (copy), GameSettings (copy)
    local DevEnableMouseLock = LocalPlayer.DevEnableMouseLock;

    if DevEnableMouseLock then
        if GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch and (LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and GameSettings.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove) then
            DevEnableMouseLock = LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
        else
            DevEnableMouseLock = false;
        end;
    end;

    return DevEnableMouseLock;
end;

local u6;

if UserInputService.TouchEnabled then
    u6 = true;
else
    u6 = LocalPlayer.DevEnableMouseLock;

    if u6 then
        if GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch and (LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and GameSettings.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove) then
            u6 = LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
        else
            u6 = false;
        end;
    end;
end;

local function onShiftLockToggled() -- Line: 24
    -- upvalues: u3 (ref), u1 (copy)
    u3 = not u3;
    u1.OnShiftLockToggled:Fire();
end;

local function _() -- Line: 28
end;

function u1.IsShiftLocked(p7) -- Line: 31
    -- upvalues: u6 (ref), u3 (ref)
    return u6 and u3;
end;

function u1.SetIsInFirstPerson(p8, p9) -- Line: 34
    -- upvalues: u5 (ref)
    u5 = p9;
end;

local function mouseLockSwitchFunc(p10, p11, p12) -- Line: 37
    -- upvalues: u6 (ref), u3 (ref), u1 (copy)
    if u6 then
        u3 = not u3;
        u1.OnShiftLockToggled:Fire();
    end;
end;

local function disableShiftLock() -- Line: 42
    -- upvalues: u6 (ref), Mouse (copy), u2 (ref), u4 (ref), u1 (copy)
    u6 = false;
    Mouse.Icon = "";

    if u2 then
        u2:disconnect();
        u2 = nil;
    end;

    u4 = false;
    u1.OnShiftLockToggled:Fire();
end;

local function u15(p13, p14) -- Line: 55
    if p14 then
        return;
    end;

    if p13.UserInputType == Enum.UserInputType.Keyboard and p13.KeyCode ~= Enum.KeyCode.LeftShift then
        local _ = p13.KeyCode == Enum.KeyCode.RightShift;
    end;
end;

local function enableShiftLock() -- Line: 62
    -- upvalues: u6 (ref), LocalPlayer (copy), GameSettings (copy), u3 (ref), u1 (copy), u4 (ref), u2 (ref), UserInputService (copy), u15 (copy)
    local DevEnableMouseLock = LocalPlayer.DevEnableMouseLock;

    if DevEnableMouseLock then
        if GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch and (LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and GameSettings.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove) then
            DevEnableMouseLock = LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
        else
            DevEnableMouseLock = false;
        end;
    end;

    u6 = DevEnableMouseLock;

    if u6 then
        if u3 then
            u1.OnShiftLockToggled:Fire();
        end;

        if not u4 then
            u2 = UserInputService.InputBegan:connect(u15);
            u4 = true;
        end;
    end;
end;

GameSettings.Changed:connect(function(p16) -- Line: 77
    -- upvalues: GameSettings (copy), u6 (ref), LocalPlayer (copy), u3 (ref), u1 (copy), u4 (ref), u2 (ref), UserInputService (copy), u15 (copy), Mouse (copy)
    if p16 == "ControlMode" then
        if GameSettings.ControlMode ~= Enum.ControlMode.MouseLockSwitch then
            u6 = false;
            Mouse.Icon = "";

            if u2 then
                u2:disconnect();
                u2 = nil;
            end;

            u4 = false;
            u1.OnShiftLockToggled:Fire();

            return;
        end;

        local DevEnableMouseLock = LocalPlayer.DevEnableMouseLock;

        if DevEnableMouseLock then
            if GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch and (LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and GameSettings.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove) then
                DevEnableMouseLock = LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
            else
                DevEnableMouseLock = false;
            end;
        end;

        u6 = DevEnableMouseLock;

        if u6 then
            if u3 then
                u1.OnShiftLockToggled:Fire();
            end;

            if not u4 then
                u2 = UserInputService.InputBegan:connect(u15);
                u4 = true;
            end;
        end;
    elseif p16 == "ComputerMovementMode" then
        if GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
            u6 = false;
            Mouse.Icon = "";

            if u2 then
                u2:disconnect();
                u2 = nil;
            end;

            u4 = false;
            u1.OnShiftLockToggled:Fire();

            return;
        end;

        local DevEnableMouseLock = LocalPlayer.DevEnableMouseLock;

        if DevEnableMouseLock then
            if GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch and (LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and GameSettings.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove) then
                DevEnableMouseLock = LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
            else
                DevEnableMouseLock = false;
            end;
        end;

        u6 = DevEnableMouseLock;

        if u6 then
            if u3 then
                u1.OnShiftLockToggled:Fire();
            end;

            if not u4 then
                u2 = UserInputService.InputBegan:connect(u15);
                u4 = true;
            end;
        end;
    end;
end);
LocalPlayer.Changed:connect(function(p17) -- Line: 92
    -- upvalues: LocalPlayer (copy), u6 (ref), GameSettings (copy), u3 (ref), u1 (copy), u4 (ref), u2 (ref), UserInputService (copy), u15 (copy), Mouse (copy)
    if p17 == "DevEnableMouseLock" then
        if not LocalPlayer.DevEnableMouseLock then
            u6 = false;
            Mouse.Icon = "";

            if u2 then
                u2:disconnect();
                u2 = nil;
            end;

            u4 = false;
            u1.OnShiftLockToggled:Fire();

            return;
        end;

        local DevEnableMouseLock = LocalPlayer.DevEnableMouseLock;

        if DevEnableMouseLock then
            if GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch and (LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and GameSettings.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove) then
                DevEnableMouseLock = LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
            else
                DevEnableMouseLock = false;
            end;
        end;

        u6 = DevEnableMouseLock;

        if u6 then
            if u3 then
                u1.OnShiftLockToggled:Fire();
            end;

            if not u4 then
                u2 = UserInputService.InputBegan:connect(u15);
                u4 = true;
            end;
        end;
    elseif p17 == "DevComputerMovementMode" then
        if LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.ClickToMove or LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.Scriptable then
            u6 = false;
            Mouse.Icon = "";

            if u2 then
                u2:disconnect();
                u2 = nil;
            end;

            u4 = false;
            u1.OnShiftLockToggled:Fire();

            return;
        end;

        local DevEnableMouseLock = LocalPlayer.DevEnableMouseLock;

        if DevEnableMouseLock then
            if GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch and (LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and GameSettings.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove) then
                DevEnableMouseLock = LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
            else
                DevEnableMouseLock = false;
            end;
        end;

        u6 = DevEnableMouseLock;

        if u6 then
            if u3 then
                u1.OnShiftLockToggled:Fire();
            end;

            if not u4 then
                u2 = UserInputService.InputBegan:connect(u15);
                u4 = true;
            end;
        end;
    end;
end);
LocalPlayer.CharacterAdded:connect(function(p18) -- Line: 107
    -- upvalues: UserInputService (copy)
    local _ = UserInputService.TouchEnabled;
end);

if not UserInputService.TouchEnabled then
    local DevEnableMouseLock = LocalPlayer.DevEnableMouseLock;

    if DevEnableMouseLock then
        if GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch and (LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and GameSettings.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove) then
            DevEnableMouseLock = LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
        else
            DevEnableMouseLock = false;
        end;
    end;

    if DevEnableMouseLock then
        u2 = UserInputService.InputBegan:connect(u15);
        u4 = true;
    end;
end;

local DevEnableMouseLock = LocalPlayer.DevEnableMouseLock;

if DevEnableMouseLock then
    if GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch and (LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.ClickToMove and GameSettings.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove) then
        DevEnableMouseLock = LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
    else
        DevEnableMouseLock = false;
    end;
end;

u6 = DevEnableMouseLock;

if u6 then
    if u3 then
        u1.OnShiftLockToggled:Fire();
    end;

    if not u4 then
        u2 = UserInputService.InputBegan:connect(u15);
        u4 = true;
    end;
end;

return u1;