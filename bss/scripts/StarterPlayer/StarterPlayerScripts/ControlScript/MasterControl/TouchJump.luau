-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local GuiService = game:GetService("GuiService");
local script_Parent = require(script.Parent);
local v1 = {};

while not Players.LocalPlayer do
    task.wait();
end;

local LocalPlayer = Players.LocalPlayer;
local Humanoid = script_Parent:GetHumanoid();
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = false;
local u8 = 0;
local u9 = true;

local function disableButton() -- Line: 37
    -- upvalues: u2 (ref), u3 (ref)
    u2.Visible = false;
    u3();
end;

local function enableButton() -- Line: 42
    -- upvalues: Humanoid (ref), u7 (ref), u2 (ref)
    if Humanoid and (u7 and (u7 and Humanoid.JumpPower > 0)) then
        u2.Visible = true;
    end;
end;

local function updateEnabled() -- Line: 52
    -- upvalues: u8 (ref), u9 (ref), Humanoid (ref), u7 (ref), u2 (ref), u3 (ref)
    if u8 > 0 and u9 then
        if Humanoid and (u7 and (u7 and Humanoid.JumpPower > 0)) then
            u2.Visible = true;
        end;
    else
        u2.Visible = false;
        u3();
    end;
end;

local function humanoidChanged(p10) -- Line: 60
    -- upvalues: u8 (ref), Humanoid (ref), u9 (ref), u7 (ref), u2 (ref), u3 (ref), u6 (ref)
    if p10 == "JumpPower" then
        u8 = Humanoid.JumpPower;

        if u8 <= 0 or not u9 then
            u2.Visible = false;
            u3();

            return;
        end;

        if Humanoid and (u7 and (u7 and Humanoid.JumpPower > 0)) then
            u2.Visible = true;
        end;
    elseif p10 == "Parent" and not Humanoid.Parent then
        u6:disconnect();
    end;
end;

local function humandoidStateEnabledChanged(p11, p12) -- Line: 71
    -- upvalues: u9 (ref), u8 (ref), Humanoid (ref), u7 (ref), u2 (ref), u3 (ref)
    if p11 == Enum.HumanoidStateType.Jumping then
        u9 = p12;

        if u8 > 0 and u9 then
            if Humanoid and (u7 and (u7 and Humanoid.JumpPower > 0)) then
                u2.Visible = true;
            end;
        else
            u2.Visible = false;
            u3();
        end;
    end;
end;

local function characterAdded(p13) -- Line: 78
    -- upvalues: u6 (ref), Humanoid (ref), script_Parent (copy), humanoidChanged (copy), u5 (ref), humandoidStateEnabledChanged (copy), u8 (ref), u9 (ref), u7 (ref), u2 (ref), u3 (ref)
    if u6 then
        u6:disconnect();
    end;

    Humanoid = nil;

    repeat
        Humanoid = script_Parent:GetHumanoid();
        task.wait();
    until Humanoid and Humanoid.Parent == p13;

    u6 = Humanoid.Changed:connect(humanoidChanged);
    u5 = Humanoid.StateEnabledChanged:connect(humandoidStateEnabledChanged);
    u8 = Humanoid.JumpPower;
    u9 = Humanoid:GetStateEnabled(Enum.HumanoidStateType.Jumping);

    if u8 > 0 and u9 then
        if Humanoid and (u7 and (u7 and Humanoid.JumpPower > 0)) then
            u2.Visible = true;
        end;
    else
        u2.Visible = false;
        u3();
    end;
end;

local function setupCharacterAddedFunction() -- Line: 95
    -- upvalues: u4 (ref), LocalPlayer (copy), characterAdded (copy)
    u4 = LocalPlayer.CharacterAdded:connect(characterAdded);

    if LocalPlayer.Character then
        characterAdded(LocalPlayer.Character);
    end;
end;

function v1.Enable(p14) -- Line: 103
    -- upvalues: u7 (ref), Humanoid (ref), u2 (ref)
    u7 = true;

    if Humanoid and (u7 and (u7 and Humanoid.JumpPower > 0)) then
        u2.Visible = true;
    end;
end;

function v1.Disable(p15) -- Line: 108
    -- upvalues: u7 (ref), u2 (ref), u3 (ref)
    u7 = false;
    u2.Visible = false;
    u3();
end;

function v1.Create(p16, p17) -- Line: 113
    -- upvalues: u2 (ref), script_Parent (copy), u3 (ref), GuiService (copy), u4 (ref), LocalPlayer (copy), characterAdded (copy)
    if u2 then
        u2:Destroy();
        u2 = nil;
    end;

    local v18 = math.min(p17.AbsoluteSize.x, p17.AbsoluteSize.y) <= 500;
    local v19 = v18 and 70 or 120;
    u2 = Instance.new("ImageButton");
    u2.Name = "JumpButton";
    u2.Visible = false;
    u2.BackgroundTransparency = 1;
    u2.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png";
    u2.ImageRectOffset = Vector2.new(1, 146);
    u2.ImageRectSize = Vector2.new(144, 144);
    u2.Size = UDim2.new(0, v19, 0, v19);
    u2.Position = v18 and UDim2.new(1, -(v19 * 1.5 - 10), 1, -v19 - 20) or UDim2.new(1, -(v19 * 1.5 - 10), 1, -v19 * 1.75);
    local u20 = nil;
    u2.InputBegan:connect(function(p21) -- Line: 136
        -- upvalues: u20 (ref), u2 (ref), script_Parent (ref)
        if u20 or (p21.UserInputType ~= Enum.UserInputType.Touch or p21.UserInputState ~= Enum.UserInputState.Begin) then
            return;
        end;

        u20 = p21;
        u2.ImageRectOffset = Vector2.new(146, 146);
        script_Parent:SetIsJumping(true);
    end);

    u3 = function() -- Line: 149
        -- upvalues: u20 (ref), script_Parent (ref), u2 (ref)
        u20 = nil;
        script_Parent:SetIsJumping(false);
        u2.ImageRectOffset = Vector2.new(1, 146);
    end;

    u2.InputEnded:connect(function(p22) -- Line: 155
        -- upvalues: u20 (ref), u3 (ref)
        if p22 == u20 then
            u3();
        end;
    end);
    GuiService.MenuOpened:connect(function() -- Line: 161
        -- upvalues: u20 (ref), u3 (ref)
        if u20 then
            u3();
        end;
    end);

    if not u4 then
        u4 = LocalPlayer.CharacterAdded:connect(characterAdded);

        if LocalPlayer.Character then
            characterAdded(LocalPlayer.Character);
        end;
    end;

    u2.Parent = p17;
end;

return v1;