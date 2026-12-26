-- Decompiled with Potassium's decompiler.

local script_Parent = require(script.Parent);
local Players = game:GetService("Players");
game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local ContextActionService = game:GetService("ContextActionService");
game:GetService("StarterPlayer");
local _ = UserSettings().GameSettings;
local u1 = nil;
local v2 = {};
local u3 = nil;
local u4 = Vector3.new(0, 0, 0);
local u5 = nil;

while not Players.LocalPlayer do
    task.wait();
end;

local LocalPlayer = Players.LocalPlayer;

function assignActivateGamepad()
    -- upvalues: UserInputService (copy), u3 (ref)
    local ConnectedGamepads = UserInputService:GetConnectedGamepads();

    if #ConnectedGamepads > 0 then
        for i = 1, #ConnectedGamepads do
            local v6;

            if u3 == nil then
                u3 = ConnectedGamepads[i];
                v6 = i;
            elseif ConnectedGamepads[i].Value < u3.Value then
                u3 = ConnectedGamepads[i];
                v6 = i;
            else
                v6 = i;
            end;
        end;
    end;

    if u3 == nil then
        u3 = Enum.UserInputType.Gamepad1;
    end;
end;

function v2.Enable(p7) -- Line: 50
    -- upvalues: LocalPlayer (copy), UserInputService (copy), script_Parent (copy), u4 (ref), u3 (ref), ContextActionService (copy), u5 (ref), u1 (ref)
    local u8 = 0;
    local u9 = 0;
    local u10 = 0;
    local u11 = 0;
    local _ = LocalPlayer.Move;
    local GamepadSupports = UserInputService.GamepadSupports;

    local function v15(p12, p13, p14) -- Line: 59
        -- upvalues: script_Parent (ref), u4 (ref), u3 (ref)
        if p13 == Enum.UserInputState.Cancel then
            script_Parent:AddToPlayerMovement(-u4);
            u4 = Vector3.new(0, 0, 0);

            return;
        end;

        if u3 ~= p14.UserInputType then
            return;
        end;

        if p14.KeyCode ~= Enum.KeyCode.Thumbstick1 then
            return;
        end;

        if p14.Position.magnitude <= 0.22 then
            script_Parent:AddToPlayerMovement(-u4);
            u4 = Vector3.new(0, 0, 0);

            return;
        end;

        script_Parent:AddToPlayerMovement(-u4);
        u4 = Vector3.new(p14.Position.X, 0, -p14.Position.Y);
        script_Parent:AddToPlayerMovement(u4);
    end;

    local function _(p16) -- Line: 91
        -- upvalues: LocalPlayer (ref), script_Parent (ref), u4 (ref), u10 (ref), u11 (ref), u8 (ref), u9 (ref)
        if LocalPlayer and LocalPlayer.Character then
            script_Parent:AddToPlayerMovement(-u4);
            u4 = Vector3.new(u10 + u11, 0, u8 + u9);
            script_Parent:AddToPlayerMovement(u4);
        end;
    end;

    local function v20(p17, p18, p19) -- Line: 99
        -- upvalues: u8 (ref), LocalPlayer (ref), script_Parent (ref), u4 (ref), u10 (ref), u11 (ref), u9 (ref)
        if p18 == Enum.UserInputState.End then
            u8 = -1;
        elseif p18 == Enum.UserInputState.Begin or p18 == Enum.UserInputState.Cancel then
            u8 = 0;
        end;

        local _ = p19.UserInputType;

        if LocalPlayer and LocalPlayer.Character then
            script_Parent:AddToPlayerMovement(-u4);
            u4 = Vector3.new(u10 + u11, 0, u8 + u9);
            script_Parent:AddToPlayerMovement(u4);
        end;
    end;

    local function v24(p21, p22, p23) -- Line: 109
        -- upvalues: u9 (ref), LocalPlayer (ref), script_Parent (ref), u4 (ref), u10 (ref), u11 (ref), u8 (ref)
        if p22 == Enum.UserInputState.End then
            u9 = 1;
        elseif p22 == Enum.UserInputState.Begin or p22 == Enum.UserInputState.Cancel then
            u9 = 0;
        end;

        local _ = p23.UserInputType;

        if LocalPlayer and LocalPlayer.Character then
            script_Parent:AddToPlayerMovement(-u4);
            u4 = Vector3.new(u10 + u11, 0, u8 + u9);
            script_Parent:AddToPlayerMovement(u4);
        end;
    end;

    local function v28(p25, p26, p27) -- Line: 119
        -- upvalues: u10 (ref), LocalPlayer (ref), script_Parent (ref), u4 (ref), u11 (ref), u8 (ref), u9 (ref)
        if p26 == Enum.UserInputState.End then
            u10 = -1;
        elseif p26 == Enum.UserInputState.Begin or p26 == Enum.UserInputState.Cancel then
            u10 = 0;
        end;

        local _ = p27.UserInputType;

        if LocalPlayer and LocalPlayer.Character then
            script_Parent:AddToPlayerMovement(-u4);
            u4 = Vector3.new(u10 + u11, 0, u8 + u9);
            script_Parent:AddToPlayerMovement(u4);
        end;
    end;

    local function v32(p29, p30, p31) -- Line: 129
        -- upvalues: u11 (ref), LocalPlayer (ref), script_Parent (ref), u4 (ref), u10 (ref), u8 (ref), u9 (ref)
        if p30 == Enum.UserInputState.End then
            u11 = 1;
        elseif p30 == Enum.UserInputState.Begin or p30 == Enum.UserInputState.Cancel then
            u11 = 0;
        end;

        local _ = p31.UserInputType;

        if LocalPlayer and LocalPlayer.Character then
            script_Parent:AddToPlayerMovement(-u4);
            u4 = Vector3.new(u10 + u11, 0, u8 + u9);
            script_Parent:AddToPlayerMovement(u4);
        end;
    end;

    local function setActivateGamepad() -- Line: 139
        assignActivateGamepad();
    end;

    ContextActionService:BindAction("JumpButton", function(p33, p34, p35) -- Line: 79
        -- upvalues: script_Parent (ref), u3 (ref)
        if p34 == Enum.UserInputState.Cancel then
            script_Parent:SetIsJumping(false);

            return;
        end;

        if u3 ~= p35.UserInputType then
            return;
        end;

        if p35.KeyCode ~= Enum.KeyCode.ButtonA then
            return;
        end;

        script_Parent:SetIsJumping(p35.UserInputState == Enum.UserInputState.Begin);
    end, false, Enum.KeyCode.ButtonA);
    ContextActionService:BindAction("MoveThumbstick", v15, false, Enum.KeyCode.Thumbstick1);
    assignActivateGamepad();

    if not GamepadSupports(UserInputService, u3, Enum.KeyCode.Thumbstick1) then
        ContextActionService:BindAction("forwardDpad", v20, false, Enum.KeyCode.DPadUp);
        ContextActionService:BindAction("backwardDpad", v24, false, Enum.KeyCode.DPadDown);
        ContextActionService:BindAction("leftDpad", v28, false, Enum.KeyCode.DPadLeft);
        ContextActionService:BindAction("rightDpad", v32, false, Enum.KeyCode.DPadRight);
    end;

    u5 = UserInputService.GamepadDisconnected:connect(function(p36) -- Line: 169
        -- upvalues: u3 (ref), script_Parent (ref), u4 (ref)
        if u3 ~= p36 then
            return;
        end;

        script_Parent:AddToPlayerMovement(-u4);
        u4 = Vector3.new(0, 0, 0);
        u3 = nil;
        assignActivateGamepad();
    end);
    u1 = UserInputService.GamepadConnected:connect(function(p37) -- Line: 179
        -- upvalues: u3 (ref)
        if u3 == nil then
            assignActivateGamepad();
        end;
    end);
end;

function v2.Disable(p38) -- Line: 186
    -- upvalues: ContextActionService (copy), u3 (ref), u5 (ref), u1 (ref), script_Parent (copy), u4 (ref)
    ContextActionService:UnbindAction("forwardDpad");
    ContextActionService:UnbindAction("backwardDpad");
    ContextActionService:UnbindAction("leftDpad");
    ContextActionService:UnbindAction("rightDpad");
    ContextActionService:UnbindAction("MoveThumbstick");
    ContextActionService:UnbindAction("JumpButton");

    if u3 then
        ContextActionService:UnbindActivate(u3, Enum.KeyCode.ButtonR2);
    end;

    if u5 then
        u5:disconnect();
    end;

    if u1 then
        u1:disconnect();
    end;

    u3 = nil;
    script_Parent:AddToPlayerMovement(-u4);
    u4 = Vector3.new(0, 0, 0);
    script_Parent:SetIsJumping(false);
end;

return v2;