-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.Events);
local _ = game.Players.LocalPlayer;
local ScreenGui = require(game.ReplicatedStorage.ScreenInfo):GetScreenGui();
local Children = script:GetChildren();
local u1 = {};
local v2 = {};

for _, v in ipairs(Children) do
    local v3 = require(v);

    if v3 then
        v3.Name = v.Name;
        u1[v.Name] = v3;
    end;
end;

local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;
local ActivateButton = ScreenGui:WaitForChild("ActivateButton");
require(game.ReplicatedStorage.ScreenInfo).ResizeGui(ActivateButton);
local _ = ActivateButton.Size;
local u8 = false;
local Position = ActivateButton.Position;
local UDim2_new_ret = UDim2.new(Position.X.Scale, Position.X.Offset, 0, -(ActivateButton.Size.Y.Offset * 2 + 32));
ActivateButton.Position = UDim2_new_ret;
ActivateButton.Visible = true;
local UserInputService = game:GetService("UserInputService");

if game:GetService("GuiService"):IsTenFootInterface() then
    ActivateButton.KeyTag.Text = " ";
    ActivateButton.KeyTag.GamepadButtonIcon.Image = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonX);
else
    ActivateButton.KeyTag.GamepadButtonIcon.Visible = false;

    if UserInputService.TouchEnabled then
        ActivateButton.KeyTag.Text = " Tap ";
        ActivateButton.KeyTag.TextScaled = true;
    end;
end;

local Size = ActivateButton.TextBox.Size;
local Size2 = ActivateButton.BigTextBox.Size;
local Size3 = ActivateButton.TextBox.Size;
local Position2 = ActivateButton.BigTextBox.Position;
local Position3 = ActivateButton.TextBox.Position;
local u9 = false;

local function pressActivateButton() -- Line: 103
    -- upvalues: u9 (ref), u4 (ref), u5 (ref)
    if u9 or not (u4 and u5) then
        return;
    end;

    u9 = true;
    u5.ButtonEffect(game.Players.LocalPlayer, u4);
    task.wait(0.1);
    u9 = false;
end;

local ContextActionService = game:GetService("ContextActionService");

local function activateButtonAction(p10, p11, p12) -- Line: 126
    -- upvalues: u9 (ref), u4 (ref), u5 (ref)
    if u9 or not (u4 and u5) then
        return Enum.ContextActionResult.Pass;
    end;

    if p11 == Enum.UserInputState.Begin and (not u9 and u4) then
        if not u5 then
            return;
        end;

        u9 = true;
        u5.ButtonEffect(game.Players.LocalPlayer, u4);
        task.wait(0.1);
        u9 = false;
    end;
end;

ActivateButton.MouseButton1Click:Connect(function(p13) -- Line: 152
    -- upvalues: u9 (ref), u4 (ref), u5 (ref)
    if not u9 and u4 then
        if not u5 then
            return;
        end;

        u9 = true;
        u5.ButtonEffect(game.Players.LocalPlayer, u4);
        task.wait(0.1);
        u9 = false;
    end;
end);

local function hideActivateButton() -- Line: 157
    -- upvalues: u8 (ref), ActivateButton (copy), UDim2_new_ret (copy), ContextActionService (copy)
    if not u8 then
        return;
    end;

    u8 = false;
    ActivateButton:TweenPosition(UDim2_new_ret, "Out", "Quad", 0.1, true);
    ContextActionService:UnbindAction("activatablesKeyPressE");
end;

local function showActivateButton() -- Line: 165
    -- upvalues: u8 (ref), ActivateButton (copy), Position (copy), ContextActionService (copy), activateButtonAction (copy)
    if u8 then
        return;
    end;

    u8 = true;
    ActivateButton:TweenPosition(Position, "Out", "Back", 0.25, true);
    ContextActionService:BindAction("activatablesKeyPressE", activateButtonAction, false, Enum.KeyCode.E, Enum.KeyCode.ButtonX);
end;

local u14 = 123;

local function initAlwaysHideKey() -- Line: 180
    -- upvalues: u14 (ref)
    if u14 ~= 123 then
        return;
    end;

    u14 = not game:GetService("UserInputService").KeyboardEnabled;
end;

function v2.SetTargetOverride(p15, p16) -- Line: 192
    -- upvalues: u6 (ref), u7 (ref), u1 (copy)
    u6 = p15;

    if p15 == nil then
        u7 = nil;

        return;
    end;

    u7 = u1[p16];
end;

local u17 = false;

function v2.HideButton() -- Line: 209
    -- upvalues: u17 (ref)
    u17 = true;
end;

function v2.ShowButton() -- Line: 214
    -- upvalues: u17 (ref)
    u17 = false;
end;

function v2.Update() -- Line: 222
    -- upvalues: u17 (ref), u4 (ref), u5 (ref), u8 (ref), ActivateButton (copy), UDim2_new_ret (copy), ContextActionService (copy), u6 (ref), u7 (ref), u1 (copy), ActivateButton (copy), Size (ref), Size2 (copy), Position2 (copy), Size3 (copy), Position3 (copy), ScreenGui (copy), Position (copy), activateButtonAction (copy)
    if u17 then
        u4 = nil;
        u5 = nil;

        if not u8 then
            return;
        end;

        u8 = false;
        ActivateButton:TweenPosition(UDim2_new_ret, "Out", "Quad", 0.1, true);
        ContextActionService:UnbindAction("activatablesKeyPressE");

        return;
    end;

    u4 = u6;
    u5 = u7;
    local LocalPlayer = game.Players.LocalPlayer;
    local Character = LocalPlayer.Character;

    if not u4 and (Character and Character.PrimaryPart) then
        for _, v in pairs(u1) do
            u4 = v.Search(LocalPlayer);

            if u4 then
                u5 = v;
                break;
            end;
        end;
    end;

    if u5 then
        local v18, v19, v20, v21 = u5.ButtonText(LocalPlayer, u4);

        if v20 then
            ActivateButton.KeyTag.Visible = false;
            Size = Size2;
            ActivateButton.TextBox.Position = Position2;
        else
            ActivateButton.KeyTag.Visible = true;
            Size = Size3;
            ActivateButton.TextBox.Position = Position3;
        end;

        if v18 then
            if string.len(v18) <= 0 then
                if not u8 then
                    return;
                end;

                u8 = false;
                ActivateButton:TweenPosition(UDim2_new_ret, "Out", "Quad", 0.1, true);
                ContextActionService:UnbindAction("activatablesKeyPressE");

                return;
            end;

            local TextBox = ActivateButton.TextBox;

            if TextBox.Text ~= v18 then
                TextBox.Text = v18;

                if v21 then
                    TextBox.Size = Size;
                else
                    TextBox.Size = Size:lerp(UDim2.new(UDim.new(0, 0), Size.Y), 0.2);
                    TextBox:TweenSize(Size, "Out", "Quint", 0.15, true);
                end;
            end;

            local v22;

            if v19 then
                if type(v19) == "string" then
                    v19 = ScreenGui:FindFirstChild("BoxColor" .. v19).Value;
                end;

                v22 = v19:lerp(Color3.new(0, 0, 0), 0.25);
            else
                v19 = ScreenGui:FindFirstChild("BoxColorBlue").Value;
                v22 = ScreenGui:FindFirstChild("BorderColorBlue").Value;
            end;

            ActivateButton.BackgroundColor3 = v19;
            ActivateButton.BorderColor3 = v22;
        end;

        if not ActivateButton.ForceInvisible.Value then
            if u8 then
                return;
            end;

            u8 = true;
            ActivateButton:TweenPosition(Position, "Out", "Back", 0.25, true);
            ContextActionService:BindAction("activatablesKeyPressE", activateButtonAction, false, Enum.KeyCode.E, Enum.KeyCode.ButtonX);
        end;

        return;
    end;

    if not u8 then
        return;
    end;

    u8 = false;
    ActivateButton:TweenPosition(UDim2_new_ret, "Out", "Quad", 0.1, true);
    ContextActionService:UnbindAction("activatablesKeyPressE");
end;

function v2.GetTarget() -- Line: 319
    -- upvalues: u4 (ref)
    return u4;
end;

return v2;