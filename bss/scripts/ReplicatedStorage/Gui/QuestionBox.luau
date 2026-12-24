-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = nil;
local u3 = false;
local u4 = false;
local u5 = 0;
local u6 = false;
local u7 = nil;
local u8 = 0;
local Translate = require(game.ReplicatedStorage.Translate);

function v1.Ask(p9, p10) -- Line: 25
    -- upvalues: u3 (ref), u2 (ref), u4 (ref), u5 (ref), Translate (copy), u8 (ref), u6 (ref), u7 (ref)
    if u3 then
        return nil;
    end;

    if not u2 then
        return nil;
    end;

    u3 = true;
    u4 = true;
    u5 = 0;
    local v11 = false;
    u2.Box.TextBox.Text = Translate(p9);
    local _ = p10 == nil;
    u2.Box.TextBox.TextScaled = false;
    u2.Visible = true;
    u2.Box.TextBox.TextScaled = not u2.Box.TextBox.TextFits;
    local UserInputService = game:GetService("UserInputService");

    if game:GetService("GuiService"):IsTenFootInterface() then
        u2.Box.YesButton.GamepadButtonIcon.Image = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonX);
        u2.Box.NoButton.GamepadButtonIcon.Image = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonB);
        u2.Box.YesButton.GamepadButtonIcon.Visible = true;
        u2.Box.NoButton.GamepadButtonIcon.Visible = true;
    else
        u2.Box.YesButton.GamepadButtonIcon.Visible = false;
        u2.Box.NoButton.GamepadButtonIcon.Visible = false;
    end;

    u8 = u8 + 1;
    local v12 = "QuestionGamepadYes" .. tostring(u8);
    local v13 = "QuestionGamepadNo" .. tostring(u8);

    if UserInputService.GamepadEnabled then
        local ContextActionService = game:GetService("ContextActionService");
        ContextActionService:BindAction(v12, function(p14, p15, p16) -- Line: 83
            -- upvalues: u3 (ref), u4 (ref), u5 (ref)
            if not u3 then
                return Enum.ContextActionResult.Pass;
            end;

            if p15 == Enum.UserInputState.Begin then
                if u4 then
                    return;
                end;

                u4 = true;
                u5 = 1;
            end;
        end, false, Enum.KeyCode.ButtonX);
        ContextActionService:BindAction("QuestionBoxGamepadNo", function(p17, p18, p19) -- Line: 95
            -- upvalues: u3 (ref), u4 (ref), u5 (ref)
            if p18 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            if not u3 then
                return Enum.ContextActionResult.Pass;
            end;

            if u4 then
                return;
            end;

            u4 = true;
            u5 = 2;
        end, false, Enum.KeyCode.ButtonB);

        if require(game.ReplicatedStorage.TestingConsts).GAMEPAD or not UserInputService.MouseEnabled then
            local game_GamepadService = game.GamepadService;
            v11 = game_GamepadService.GamepadCursorEnabled;

            if v11 then
                game_GamepadService:DisableGamepadCursor();
            end;

            local GuiService = game:GetService("GuiService");
            u6 = GuiService.GuiNavigationEnabled;
            u7 = GuiService.SelectedObject;
            GuiService.GuiNavigationEnabled = true;
            GuiService:AddSelectionParent("QuestionBoxSelection", u2.Box);
            u2.Box.SelectionGroup = true;
            GuiService:Select(u2.Box);
        end;
    end;

    task.wait(0.2);
    u4 = false;

    while u5 == 0 do
        task.wait(0.05);
    end;

    if UserInputService.GamepadEnabled then
        if v11 then
            game.GamepadService:EnableGamepadCursor(nil);
        end;

        local ContextActionService = game:GetService("ContextActionService");
        ContextActionService:UnbindAction(v12);
        ContextActionService:UnbindAction(v13);
        local GuiService = game:GetService("GuiService");
        GuiService:RemoveSelectionGroup("QuestionBoxSelection");
        GuiService.GuiNavigationEnabled = u6;

        if u6 then
            GuiService.SelectedObject = u7;
        else
            GuiService.SelectedObject = nil;
        end;
    end;

    u2.Visible = false;
    u3 = false;

    return u5 == 1;
end;

function v1.Init(p20) -- Line: 188
    -- upvalues: u2 (ref), u4 (ref), u5 (ref)
    u2 = p20:WaitForChild("QuestionBox");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(u2);
    u2.Visible = false;
    u2.Box.YesButton.MouseButton1Click:Connect(function() -- Line: 198
        -- upvalues: u4 (ref), u5 (ref)
        if u4 then
            return;
        end;

        u4 = true;
        u5 = 1;
    end);
    u2.Box.NoButton.MouseButton1Click:Connect(function() -- Line: 205
        -- upvalues: u4 (ref), u5 (ref)
        if u4 then
            return;
        end;

        u4 = true;
        u5 = 2;
    end);
end;

return v1;