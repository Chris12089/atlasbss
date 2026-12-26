-- Decompiled with Potassium's decompiler.

local ContextActionService = game:GetService("ContextActionService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local script_Parent = require(script.Parent);
local v1 = {};

while not Players.LocalPlayer do
    task.wait();
end;

local LocalPlayer = Players.LocalPlayer;
local u2 = nil;
local u3 = 0;
local u4 = 0;
local u5 = nil;
local u6 = nil;
local u7 = false;
local u8 = false;
local u9 = false;
local u10 = false;

local function onThrottleAccel(p11, p12, p13) -- Line: 39
    -- upvalues: script_Parent (copy), u3 (ref), u8 (ref), u7 (ref)
    script_Parent:AddToPlayerMovement((Vector3.new(0, 0, -u3)));
    u3 = (p12 == Enum.UserInputState.End or u8) and 0 or -1;
    script_Parent:AddToPlayerMovement((Vector3.new(0, 0, u3)));
    u7 = p12 ~= Enum.UserInputState.End;

    if p12 == Enum.UserInputState.End and u8 then
        u3 = 1;
        script_Parent:AddToPlayerMovement((Vector3.new(0, 0, u3)));
    end;
end;

local function onThrottleDeccel(p14, p15, p16) -- Line: 50
    -- upvalues: script_Parent (copy), u3 (ref), u7 (ref), u8 (ref)
    script_Parent:AddToPlayerMovement((Vector3.new(0, 0, -u3)));
    u3 = (p15 == Enum.UserInputState.End or u7) and 0 or 1;
    script_Parent:AddToPlayerMovement((Vector3.new(0, 0, u3)));
    u8 = p15 ~= Enum.UserInputState.End;

    if p15 == Enum.UserInputState.End and u7 then
        u3 = -1;
        script_Parent:AddToPlayerMovement((Vector3.new(0, 0, u3)));
    end;
end;

local function onSteerRight(p17, p18, p19) -- Line: 61
    -- upvalues: script_Parent (copy), u4 (ref), u10 (ref), u9 (ref)
    script_Parent:AddToPlayerMovement((Vector3.new(-u4, 0, 0)));
    u4 = (p18 == Enum.UserInputState.End or u10) and 0 or 1;
    script_Parent:AddToPlayerMovement((Vector3.new(u4, 0, 0)));
    u9 = p18 ~= Enum.UserInputState.End;

    if p18 == Enum.UserInputState.End and u10 then
        u4 = -1;
        script_Parent:AddToPlayerMovement((Vector3.new(u4, 0, 0)));
    end;
end;

local function onSteerLeft(p20, p21, p22) -- Line: 72
    -- upvalues: script_Parent (copy), u4 (ref), u9 (ref), u10 (ref)
    script_Parent:AddToPlayerMovement((Vector3.new(-u4, 0, 0)));
    u4 = (p21 == Enum.UserInputState.End or u9) and 0 or -1;
    script_Parent:AddToPlayerMovement((Vector3.new(u4, 0, 0)));
    u10 = p21 ~= Enum.UserInputState.End;

    if p21 == Enum.UserInputState.End and u9 then
        u4 = 1;
        script_Parent:AddToPlayerMovement((Vector3.new(u4, 0, 0)));
    end;
end;

local function getHumanoid() -- Line: 83
    -- upvalues: LocalPlayer (copy)
    local v23 = LocalPlayer and LocalPlayer.Character;

    if v23 then
        for _, child in pairs(v23:GetChildren()) do
            if child:IsA("Humanoid") then
                return child;
            end;
        end;
    end;
end;

local function getClosestFittingValue(p24) -- Line: 94
    return p24 > 0.5 and 1 or (p24 < -0.5 and -1 or 0);
end;

local function onRenderStepped() -- Line: 103
    -- upvalues: u2 (ref), script_Parent (copy), u3 (ref)
    if u2 then
        local MoveVector = script_Parent:GetMoveVector();

        if pcall(function() -- Line: 107
            -- upvalues: u2 (ref), u3 (ref), MoveVector (copy)
            game:GetService("UserInputService"):GetGamepadConnected(Enum.UserInputType.Gamepad1);
            u2.ThrottleFloat = -MoveVector.z;
            u2.SteerFloat = MoveVector.x;
        end) == false then
            game:GetService("UserInputService"):GetGamepadConnected(Enum.UserInputType.Gamepad1);
            local v25 = -MoveVector.z;
            u2.Throttle = v25 > 0.5 and 1 or (v25 < -0.5 and -1 or 0);
            local x = MoveVector.x;
            u2.Steer = x > 0.5 and 1 or (x < -0.5 and -1 or 0);
        end;
    end;
end;

local function onSeated(p26, p27) -- Line: 127
    -- upvalues: u2 (ref), ContextActionService (copy), onThrottleAccel (copy), onThrottleDeccel (copy), onSteerRight (copy), onSteerLeft (copy), RunService (copy), onRenderStepped (copy), u6 (ref), script_Parent (copy), u4 (ref), u3 (ref)
    if p26 then
        if p27 and p27:IsA("VehicleSeat") then
            u2 = p27;
            ContextActionService:BindAction("throttleAccel", onThrottleAccel, false, Enum.KeyCode.ButtonR2);
            ContextActionService:BindAction("throttleDeccel", onThrottleDeccel, false, Enum.KeyCode.ButtonL2);
            ContextActionService:BindAction("arrowSteerRight", onSteerRight, false, Enum.KeyCode.Right);
            ContextActionService:BindAction("arrowSteerLeft", onSteerLeft, false, Enum.KeyCode.Left);

            if not pcall(function() -- Line: 137
                -- upvalues: RunService (ref), onRenderStepped (ref)
                RunService:BindToRenderStep("VehicleControlStep", Enum.RenderPriority.Input.Value, onRenderStepped);
            end) then
                if u6 then
                    return;
                end;

                u6 = RunService.RenderStepped:connect(onRenderStepped);
            end;
        end;
    else
        u2 = nil;
        ContextActionService:UnbindAction("throttleAccel");
        ContextActionService:UnbindAction("throttleDeccel");
        ContextActionService:UnbindAction("arrowSteerRight");
        ContextActionService:UnbindAction("arrowSteerLeft");
        script_Parent:AddToPlayerMovement((Vector3.new(-u4, 0, -u3)));
        u3 = 0;
        u4 = 0;

        if not pcall(function() -- Line: 155
            -- upvalues: RunService (ref)
            RunService:UnbindFromRenderStep("VehicleControlStep");
        end) and u6 then
            u6:disconnect();
            u6 = nil;
        end;
    end;
end;

local function CharacterAdded(p28) -- Line: 163
    -- upvalues: getHumanoid (copy), u5 (ref), onSeated (copy)
    local v29 = getHumanoid();

    while not v29 do
        task.wait();
        v29 = getHumanoid();
    end;

    if u5 then
        u5:disconnect();
        u5 = nil;
    end;

    u5 = v29.Seated:connect(onSeated);
end;

if LocalPlayer.Character then
    CharacterAdded(LocalPlayer.Character);
end;

LocalPlayer.CharacterAdded:connect(CharacterAdded);

return v1;