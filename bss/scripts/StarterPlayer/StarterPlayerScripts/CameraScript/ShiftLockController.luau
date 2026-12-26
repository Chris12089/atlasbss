-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local GameSettings = UserSettings().GameSettings;
local u1 = {};

while not Players.LocalPlayer do
    Players.PlayerAdded:wait();
end;

local LocalPlayer = Players.LocalPlayer;
local Mouse = LocalPlayer:GetMouse();
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = false;
local u6 = false;
local u7 = false;
u1.OnShiftLockToggled = Instance.new("BindableEvent");

local function isShiftLockMode() -- Line: 42
    -- upvalues: LocalPlayer (copy), GameSettings (copy)
    local DevEnableMouseLock = LocalPlayer.DevEnableMouseLock;

    if DevEnableMouseLock then
        if LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.ClickToMove or GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
            DevEnableMouseLock = false;
        else
            DevEnableMouseLock = LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
        end;
    end;

    return DevEnableMouseLock;
end;

local DevEnableMouseLock = LocalPlayer.DevEnableMouseLock;

if DevEnableMouseLock then
    if LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.ClickToMove or GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
        DevEnableMouseLock = false;
    else
        DevEnableMouseLock = LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
    end;
end;

local u8 = DevEnableMouseLock;

local function onShiftLockToggled() -- Line: 72
    -- upvalues: u5 (ref), u3 (ref), Mouse (copy), u1 (copy)
    u5 = not u5;

    if u5 then
        u3.Image = "rbxasset://textures/ui/mouseLock_on.png";

        if Mouse then
            Mouse.Icon = "rbxasset://textures/MouseLockedCursor.png";
        end;
    else
        u3.Image = "rbxasset://textures/ui/mouseLock_off.png";

        if Mouse then
            Mouse.Icon = "";
        end;
    end;

    u1.OnShiftLockToggled:Fire();
end;

local u9 = false;

local function initialize(p10) -- Line: 95
    -- upvalues: u9 (ref), u2 (ref), PlayerGui (copy), u3 (ref), onShiftLockToggled (copy), u5 (ref), Mouse (copy), u1 (copy), u8 (ref)
    if p10 then
        if u9 then
            return;
        end;

        if u2 then
            return;
        end;

        u9 = true;
        u2 = PlayerGui:WaitForChild("ShiftLockButton");
        u3 = u2.MouseLockLabel;
        u3.MouseButton1Click:connect(onShiftLockToggled);
        u3.Image = u5 and "rbxasset://textures/ui/mouseLock_on.png" or "rbxasset://textures/ui/mouseLock_off.png";
        u3.Visible = true;

        return;
    end;

    if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
        game:GetService("ContextActionService"):BindAction("LTriggerShiftLock", function(p11, p12, p13) -- Line: 119
            -- upvalues: u5 (ref), u3 (ref), Mouse (ref), u1 (ref)
            if p12 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            u5 = not u5;

            if u5 then
                u3.Image = "rbxasset://textures/ui/mouseLock_on.png";

                if Mouse then
                    Mouse.Icon = "rbxasset://textures/MouseLockedCursor.png";
                end;
            else
                u3.Image = "rbxasset://textures/ui/mouseLock_off.png";

                if Mouse then
                    Mouse.Icon = "";
                end;
            end;

            u1.OnShiftLockToggled:Fire();
        end, false, Enum.KeyCode.ButtonL2);
    end;

    if u2 then
        u2:Destroy();
        u2 = nil;
    end;

    u2 = Instance.new("ScreenGui");
    u2.Name = "ControlGui";
    local Frame = Instance.new("Frame");
    Frame.Name = "BottomLeftControl";
    Frame.Size = UDim2.new(0, 130, 0, 46);
    Frame.Position = UDim2.new(0, 0, 1, -46);
    Frame.BackgroundTransparency = 1;
    Frame.Parent = u2;
    u3 = Instance.new("ImageButton");
    u3.Name = "MouseLockLabel";
    u3.Size = UDim2.new(0, 31, 0, 31);
    u3.Position = UDim2.new(0, 12, 0, 2);
    u3.BackgroundTransparency = 1;
    u3.Image = u5 and "rbxasset://textures/ui/mouseLock_on.png" or "rbxasset://textures/ui/mouseLock_off.png";
    u3.Visible = true;
    u3.Parent = Frame;
    u3.MouseButton1Click:connect(onShiftLockToggled);
    u2.Parent = u8 and PlayerGui or nil;
end;

function u1.IsShiftLocked(p14) -- Line: 164
    -- upvalues: u8 (ref), u5 (ref)
    return u8 and u5;
end;

function u1.SetIsInFirstPerson(p15, p16) -- Line: 168
    -- upvalues: u7 (ref)
    u7 = p16;
end;

local function _(p17, p18, p19) -- Line: 173
    -- upvalues: u8 (ref), u5 (ref), u3 (ref), Mouse (copy), u1 (copy)
    if u8 then
        u5 = not u5;

        if u5 then
            u3.Image = "rbxasset://textures/ui/mouseLock_on.png";

            if Mouse then
                Mouse.Icon = "rbxasset://textures/MouseLockedCursor.png";
            end;
        else
            u3.Image = "rbxasset://textures/ui/mouseLock_off.png";

            if Mouse then
                Mouse.Icon = "";
            end;
        end;

        u1.OnShiftLockToggled:Fire();
    end;
end;

local function disableShiftLock() -- Line: 179
    -- upvalues: u2 (ref), u8 (ref), Mouse (copy), u4 (ref), u6 (ref), u1 (copy)
    if u2 then
        u2.Parent = nil;
    end;

    u8 = false;

    if Mouse then
        Mouse.Icon = "";
    end;

    if u4 then
        u4:disconnect();
        u4 = nil;
    end;

    u6 = false;
    u1.OnShiftLockToggled:Fire();
end;

local function onShiftInputBegan(p20, p21) -- Line: 192
    -- upvalues: u8 (ref), u5 (ref), u3 (ref), Mouse (copy), u1 (copy)
    if p21 then
        return;
    end;

    if p20.UserInputType == Enum.UserInputType.Keyboard and (p20.KeyCode == Enum.KeyCode.LeftShift or p20.KeyCode == Enum.KeyCode.RightShift) and u8 then
        u5 = not u5;

        if u5 then
            u3.Image = "rbxasset://textures/ui/mouseLock_on.png";

            if Mouse then
                Mouse.Icon = "rbxasset://textures/MouseLockedCursor.png";
            end;
        else
            u3.Image = "rbxasset://textures/ui/mouseLock_off.png";

            if Mouse then
                Mouse.Icon = "";
            end;
        end;

        u1.OnShiftLockToggled:Fire();
    end;
end;

local function enableShiftLock() -- Line: 201
    -- upvalues: u8 (ref), LocalPlayer (copy), GameSettings (copy), u2 (ref), PlayerGui (copy), u5 (ref), Mouse (copy), u1 (copy), u6 (ref), u4 (ref), UserInputService (copy), onShiftInputBegan (copy)
    local DevEnableMouseLock2 = LocalPlayer.DevEnableMouseLock;

    if DevEnableMouseLock2 then
        if LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.ClickToMove or GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
            DevEnableMouseLock2 = false;
        else
            DevEnableMouseLock2 = LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
        end;
    end;

    u8 = DevEnableMouseLock2;

    if u8 then
        if u2 then
            u2.Parent = PlayerGui;
        end;

        if u5 then
            if Mouse then
                Mouse.Icon = "rbxasset://textures/MouseLockedCursor.png";
            end;

            u1.OnShiftLockToggled:Fire();
        end;

        if not u6 then
            u4 = UserInputService.InputBegan:connect(onShiftInputBegan);
            u6 = true;
        end;
    end;
end;

GameSettings.Changed:connect(function(p22) -- Line: 218
    -- upvalues: GameSettings (copy), u8 (ref), LocalPlayer (copy), u2 (ref), PlayerGui (copy), u5 (ref), Mouse (copy), u1 (copy), u6 (ref), u4 (ref), UserInputService (copy), onShiftInputBegan (copy)
    if p22 == "ControlMode" then
        if GameSettings.ControlMode ~= Enum.ControlMode.MouseLockSwitch then
            if u2 then
                u2.Parent = nil;
            end;

            u8 = false;

            if Mouse then
                Mouse.Icon = "";
            end;

            if u4 then
                u4:disconnect();
                u4 = nil;
            end;

            u6 = false;
            u1.OnShiftLockToggled:Fire();

            return;
        end;

        local DevEnableMouseLock2 = LocalPlayer.DevEnableMouseLock;

        if DevEnableMouseLock2 then
            if LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.ClickToMove or GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
                DevEnableMouseLock2 = false;
            else
                DevEnableMouseLock2 = LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
            end;
        end;

        u8 = DevEnableMouseLock2;

        if u8 then
            if u2 then
                u2.Parent = PlayerGui;
            end;

            if u5 then
                if Mouse then
                    Mouse.Icon = "rbxasset://textures/MouseLockedCursor.png";
                end;

                u1.OnShiftLockToggled:Fire();
            end;

            if not u6 then
                u4 = UserInputService.InputBegan:connect(onShiftInputBegan);
                u6 = true;
            end;
        end;
    elseif p22 == "ComputerMovementMode" then
        if GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
            if u2 then
                u2.Parent = nil;
            end;

            u8 = false;

            if Mouse then
                Mouse.Icon = "";
            end;

            if u4 then
                u4:disconnect();
                u4 = nil;
            end;

            u6 = false;
            u1.OnShiftLockToggled:Fire();

            return;
        end;

        local DevEnableMouseLock2 = LocalPlayer.DevEnableMouseLock;

        if DevEnableMouseLock2 then
            if LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.ClickToMove or GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
                DevEnableMouseLock2 = false;
            else
                DevEnableMouseLock2 = LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
            end;
        end;

        u8 = DevEnableMouseLock2;

        if u8 then
            if u2 then
                u2.Parent = PlayerGui;
            end;

            if u5 then
                if Mouse then
                    Mouse.Icon = "rbxasset://textures/MouseLockedCursor.png";
                end;

                u1.OnShiftLockToggled:Fire();
            end;

            if not u6 then
                u4 = UserInputService.InputBegan:connect(onShiftInputBegan);
                u6 = true;
            end;
        end;
    end;
end);
LocalPlayer.Changed:connect(function(p23) -- Line: 234
    -- upvalues: LocalPlayer (copy), u8 (ref), GameSettings (copy), u2 (ref), PlayerGui (copy), u5 (ref), Mouse (copy), u1 (copy), u6 (ref), u4 (ref), UserInputService (copy), onShiftInputBegan (copy)
    if p23 == "DevEnableMouseLock" then
        if not LocalPlayer.DevEnableMouseLock then
            if u2 then
                u2.Parent = nil;
            end;

            u8 = false;

            if Mouse then
                Mouse.Icon = "";
            end;

            if u4 then
                u4:disconnect();
                u4 = nil;
            end;

            u6 = false;
            u1.OnShiftLockToggled:Fire();

            return;
        end;

        local DevEnableMouseLock2 = LocalPlayer.DevEnableMouseLock;

        if DevEnableMouseLock2 then
            if LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.ClickToMove or GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
                DevEnableMouseLock2 = false;
            else
                DevEnableMouseLock2 = LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
            end;
        end;

        u8 = DevEnableMouseLock2;

        if u8 then
            if u2 then
                u2.Parent = PlayerGui;
            end;

            if u5 then
                if Mouse then
                    Mouse.Icon = "rbxasset://textures/MouseLockedCursor.png";
                end;

                u1.OnShiftLockToggled:Fire();
            end;

            if not u6 then
                u4 = UserInputService.InputBegan:connect(onShiftInputBegan);
                u6 = true;
            end;
        end;
    elseif p23 == "DevComputerMovementMode" then
        if LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.ClickToMove or LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.Scriptable then
            if u2 then
                u2.Parent = nil;
            end;

            u8 = false;

            if Mouse then
                Mouse.Icon = "";
            end;

            if u4 then
                u4:disconnect();
                u4 = nil;
            end;

            u6 = false;
            u1.OnShiftLockToggled:Fire();

            return;
        end;

        local DevEnableMouseLock2 = LocalPlayer.DevEnableMouseLock;

        if DevEnableMouseLock2 then
            if LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.ClickToMove or GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
                DevEnableMouseLock2 = false;
            else
                DevEnableMouseLock2 = LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
            end;
        end;

        u8 = DevEnableMouseLock2;

        if u8 then
            if u2 then
                u2.Parent = PlayerGui;
            end;

            if u5 then
                if Mouse then
                    Mouse.Icon = "rbxasset://textures/MouseLockedCursor.png";
                end;

                u1.OnShiftLockToggled:Fire();
            end;

            if not u6 then
                u4 = UserInputService.InputBegan:connect(onShiftInputBegan);
                u6 = true;
            end;
        end;
    end;
end);
LocalPlayer.CharacterAdded:connect(function(p24) -- Line: 252
    -- upvalues: initialize (copy), UserInputService (copy)
    initialize(UserInputService.TouchEnabled);
end);
initialize(UserInputService.TouchEnabled);
local DevEnableMouseLock2 = LocalPlayer.DevEnableMouseLock;

if DevEnableMouseLock2 then
    if LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.ClickToMove or GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
        DevEnableMouseLock2 = false;
    else
        DevEnableMouseLock2 = LocalPlayer.DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable;
    end;
end;

if DevEnableMouseLock2 then
    u4 = UserInputService.InputBegan:connect(onShiftInputBegan);
    u6 = true;
end;

return u1;