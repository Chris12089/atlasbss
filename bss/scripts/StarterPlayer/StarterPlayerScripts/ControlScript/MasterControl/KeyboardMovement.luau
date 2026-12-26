-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local ContextActionService = game:GetService("ContextActionService");
game:GetService("StarterPlayer");
local _ = UserSettings().GameSettings;
local v1 = {};

while not Players.LocalPlayer do
    task.wait();
end;

local LocalPlayer = Players.LocalPlayer;
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local script_Parent = require(script.Parent);
local u7 = Vector3.new(0, 0, 0);

local function getHumanoid() -- Line: 32
    -- upvalues: LocalPlayer (copy), u2 (ref)
    local v8 = LocalPlayer and LocalPlayer.Character;

    if v8 then
        if u2 and u2.Parent == v8 then
            return u2;
        end;

        u2 = nil;

        for _, child in pairs(v8:GetChildren()) do
            if child:IsA("Humanoid") then
                u2 = child;

                return u2;
            end;
        end;
    end;
end;

function v1.Enable(p9) -- Line: 50
    -- upvalues: UserInputService (copy), script_Parent (copy), u7 (ref), ContextActionService (copy), getHumanoid (copy), u3 (ref), u4 (ref), u5 (ref), u6 (ref)
    if not UserInputService.KeyboardEnabled then
        return;
    end;

    local u10 = 0;
    local u11 = 0;
    local u12 = 0;
    local u13 = 0;

    local function _(p14) -- Line: 60
        -- upvalues: script_Parent (ref), u7 (ref), u12 (ref), u13 (ref), u10 (ref), u11 (ref)
        if p14 == Enum.UserInputState.Cancel then
            script_Parent:AddToPlayerMovement(-u7);
            u7 = Vector3.new(0, 0, 0);

            return;
        end;

        script_Parent:AddToPlayerMovement(-u7);
        u7 = Vector3.new(u12 + u13, 0, u10 + u11);
        script_Parent:AddToPlayerMovement(u7);
    end;

    local function v18(p15, p16, p17) -- Line: 80
        -- upvalues: u11 (ref), script_Parent (ref), u7 (ref), u12 (ref), u13 (ref), u10 (ref)
        if p16 == Enum.UserInputState.Begin then
            u11 = 1;
        elseif p16 == Enum.UserInputState.End or p16 == Enum.UserInputState.Cancel then
            u11 = 0;
        end;

        if p16 == Enum.UserInputState.Cancel then
            script_Parent:AddToPlayerMovement(-u7);
            u7 = Vector3.new(0, 0, 0);

            return;
        end;

        script_Parent:AddToPlayerMovement(-u7);
        u7 = Vector3.new(u12 + u13, 0, u10 + u11);
        script_Parent:AddToPlayerMovement(u7);
    end;

    local function v22(p19, p20, p21) -- Line: 89
        -- upvalues: u12 (ref), script_Parent (ref), u7 (ref), u13 (ref), u10 (ref), u11 (ref)
        if p20 == Enum.UserInputState.Begin then
            u12 = -1;
        elseif p20 == Enum.UserInputState.End or p20 == Enum.UserInputState.Cancel then
            u12 = 0;
        end;

        if p20 == Enum.UserInputState.Cancel then
            script_Parent:AddToPlayerMovement(-u7);
            u7 = Vector3.new(0, 0, 0);

            return;
        end;

        script_Parent:AddToPlayerMovement(-u7);
        u7 = Vector3.new(u12 + u13, 0, u10 + u11);
        script_Parent:AddToPlayerMovement(u7);
    end;

    local function v26(p23, p24, p25) -- Line: 98
        -- upvalues: u13 (ref), script_Parent (ref), u7 (ref), u12 (ref), u10 (ref), u11 (ref)
        if p24 == Enum.UserInputState.Begin then
            u13 = 1;
        elseif p24 == Enum.UserInputState.End or p24 == Enum.UserInputState.Cancel then
            u13 = 0;
        end;

        if p24 == Enum.UserInputState.Cancel then
            script_Parent:AddToPlayerMovement(-u7);
            u7 = Vector3.new(0, 0, 0);

            return;
        end;

        script_Parent:AddToPlayerMovement(-u7);
        u7 = Vector3.new(u12 + u13, 0, u10 + u11);
        script_Parent:AddToPlayerMovement(u7);
    end;

    local function v30(p27, p28, p29) -- Line: 107
        -- upvalues: script_Parent (ref)
        script_Parent:SetIsJumping(p28 == Enum.UserInputState.Begin);
    end;

    ContextActionService:BindActionToInputTypes("forwardMovement", function(p31, p32, p33) -- Line: 71
        -- upvalues: u10 (ref), script_Parent (ref), u7 (ref), u12 (ref), u13 (ref), u11 (ref)
        if p32 == Enum.UserInputState.Begin then
            u10 = -1;
        elseif p32 == Enum.UserInputState.End or p32 == Enum.UserInputState.Cancel then
            u10 = 0;
        end;

        if p32 == Enum.UserInputState.Cancel then
            script_Parent:AddToPlayerMovement(-u7);
            u7 = Vector3.new(0, 0, 0);

            return;
        end;

        script_Parent:AddToPlayerMovement(-u7);
        u7 = Vector3.new(u12 + u13, 0, u10 + u11);
        script_Parent:AddToPlayerMovement(u7);
    end, false, Enum.PlayerActions.CharacterForward);
    ContextActionService:BindActionToInputTypes("backwardMovement", v18, false, Enum.PlayerActions.CharacterBackward);
    ContextActionService:BindActionToInputTypes("leftMovement", v22, false, Enum.PlayerActions.CharacterLeft);
    ContextActionService:BindActionToInputTypes("rightMovement", v26, false, Enum.PlayerActions.CharacterRight);
    ContextActionService:BindActionToInputTypes("jumpAction", v30, false, Enum.PlayerActions.CharacterJump);

    local function onFocusReleased() -- Line: 119
        -- upvalues: getHumanoid (ref), script_Parent (ref), u7 (ref), u10 (ref), u11 (ref), u12 (ref), u13 (ref)
        if getHumanoid() then
            script_Parent:AddToPlayerMovement(-u7);
            u7 = Vector3.new(0, 0, 0);
            u10 = 0;
            u11 = 0;
            u12 = 0;
            u13 = 0;
            script_Parent:SetIsJumping(false);
        end;
    end;

    local function onTextFocusGained(p34) -- Line: 129
        -- upvalues: script_Parent (ref)
        script_Parent:SetIsJumping(false);
    end;

    u3 = UserInputService.InputBegan:connect(function(p35, p36) -- Line: 133
        -- upvalues: getHumanoid (ref), script_Parent (ref)
        if p35.KeyCode == Enum.KeyCode.Backspace and not p36 then
            local v37 = getHumanoid();

            if v37 and (v37.Sit or v37.PlatformStand) then
                script_Parent:DoJump();
            end;
        end;
    end);
    u4 = UserInputService.TextBoxFocusReleased:connect(onFocusReleased);
    u5 = UserInputService.TextBoxFocused:connect(onTextFocusGained);
    u6 = UserInputService.WindowFocusReleased:connect(onFocusReleased);
end;

function v1.Disable(p38) -- Line: 148
    -- upvalues: ContextActionService (copy), u3 (ref), u4 (ref), u5 (ref), u6 (ref), script_Parent (copy), u7 (ref)
    ContextActionService:UnbindAction("forwardMovement");
    ContextActionService:UnbindAction("backwardMovement");
    ContextActionService:UnbindAction("leftMovement");
    ContextActionService:UnbindAction("rightMovement");
    ContextActionService:UnbindAction("jumpAction");

    if u3 then
        u3:disconnect();
        u3 = nil;
    end;

    if u4 then
        u4:disconnect();
        u4 = nil;
    end;

    if u5 then
        u5:disconnect();
        u5 = nil;
    end;

    if u6 then
        u6:disconnect();
        u6 = nil;
    end;

    script_Parent:AddToPlayerMovement(-u7);
    u7 = Vector3.new(0, 0, 0);
    script_Parent:SetIsJumping(false);
end;

return v1;