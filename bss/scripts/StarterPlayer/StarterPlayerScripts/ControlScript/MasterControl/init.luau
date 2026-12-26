-- Decompiled with Potassium's decompiler.

local Jumping = Enum.HumanoidStateType.Jumping;
local Freefall = Enum.HumanoidStateType.Freefall;
local Landed = Enum.HumanoidStateType.Landed;
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local v1 = {
    ControlState = nil,
    TouchJumpModule = nil
};

while not Players.LocalPlayer do
    Players.PlayerAdded:wait();
end;

local LocalPlayer = Players.LocalPlayer;
local Character = LocalPlayer.Character;
local u2 = nil;
local u3 = false;
local u4 = Vector3.new(0, 0, 0);
local u5 = true;
local u6 = true;
local BindableEvent = Instance.new("BindableEvent");
BindableEvent.Name = "ClickToMoveFailStateChanged";

function v1.GetHumanoid(p7) -- Line: 41
    -- upvalues: Character (ref), u2 (ref)
    if Character then
        if u2 then
            return u2;
        end;

        u2 = Character:FindFirstChildOfClass("Humanoid");

        return u2;
    end;
end;

local u8 = nil;
local u9 = nil;

local function characterAdded(u10) -- Line: 54
    -- upvalues: u8 (ref), u9 (ref), Character (ref), u2 (ref)
    if u8 then
        u8:disconnect();
    end;

    if u9 then
        u9:disconnect();
    end;

    Character = u10;
    u2 = Character:FindFirstChildOfClass("Humanoid");
    u8 = u10.AncestryChanged:connect(function() -- Line: 65
        -- upvalues: u10 (copy), Character (ref)
        if u10.Parent == nil then
            Character = nil;

            return;
        end;

        Character = u10;
    end);
    u9 = u10.ChildRemoved:connect(function(p11) -- Line: 73
        -- upvalues: u2 (ref)
        if p11 == u2 then
            u2 = nil;
        end;
    end);
end;

if Character then
    characterAdded(Character);
end;

LocalPlayer.CharacterAdded:connect(characterAdded);
local GetHumanoid = v1.GetHumanoid;
local Move = LocalPlayer.Move;

local function u13() -- Line: 88
    -- upvalues: u6 (ref), GetHumanoid (copy), u5 (ref), u3 (ref), Jumping (copy), Freefall (copy), Landed (copy), Move (copy), LocalPlayer (copy), u4 (ref)
    if not u6 then
        return;
    end;

    local v12 = GetHumanoid();

    if not v12 then
        return;
    end;

    if u5 and (u3 and not v12.PlatformStand) then
        local State = v12:GetState();

        if State ~= Jumping and (State ~= Freefall and State ~= Landed) then
            v12.Jump = u3;
        end;
    end;

    Move(LocalPlayer, u4, true);
end;

function v1.Init(p14) -- Line: 106
    -- upvalues: RunService (copy), u13 (copy)
    RunService:BindToRenderStep("MasterControlStep", Enum.RenderPriority.Input.Value, u13);
end;

function v1.Enable(p15) -- Line: 110
    -- upvalues: u6 (ref), u5 (ref)
    u6 = true;
    u5 = true;

    if p15.ControlState.Current then
        p15.ControlState.Current:Enable();
    end;
end;

function v1.Disable(p16) -- Line: 119
    -- upvalues: u13 (copy), u3 (ref), u6 (ref)
    if p16.ControlState.Current then
        p16.ControlState.Current:Disable();
    end;

    u13();
    u3 = false;
    u6 = false;
end;

function v1.EnableJump(p17) -- Line: 134
    -- upvalues: u5 (ref), u6 (ref)
    u5 = true;

    if u6 and p17.ControlState:IsTouchJumpModuleUsed() then
        p17.TouchJumpModule:Enable();
    end;
end;

function v1.DisableJump(p18) -- Line: 141
    -- upvalues: u5 (ref)
    u5 = false;

    if p18.ControlState:IsTouchJumpModuleUsed() then
        p18.TouchJumpModule:Disable();
    end;
end;

function v1.AddToPlayerMovement(p19, p20) -- Line: 148
    -- upvalues: u4 (ref)
    u4 = Vector3.new(u4.X + p20.X, u4.Y + p20.Y, u4.Z + p20.Z);
end;

function v1.GetMoveVector(p21) -- Line: 152
    -- upvalues: u4 (ref)
    return u4;
end;

function v1.SetIsJumping(p22, p23) -- Line: 156
    -- upvalues: u5 (ref), u3 (ref)
    if not u5 then
        return;
    end;

    u3 = p23;
    local Humanoid = p22:GetHumanoid();

    if Humanoid and not Humanoid.PlatformStand then
        Humanoid.Jump = u3;
    end;
end;

function v1.DoJump(p24) -- Line: 165
    -- upvalues: u5 (ref)
    if not u5 then
        return;
    end;

    local Humanoid = p24:GetHumanoid();

    if Humanoid then
        Humanoid.Jump = true;
    end;
end;

function v1.GetClickToMoveFailStateChanged(p25) -- Line: 173
    -- upvalues: BindableEvent (copy)
    return BindableEvent;
end;

return v1;