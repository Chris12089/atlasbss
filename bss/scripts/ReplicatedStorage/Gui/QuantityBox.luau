-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = nil;
local u3 = false;
local u4 = false;
local u5 = 1;
local u6 = nil;
local u7 = false;
local u8 = false;
local u9 = false;
local u10 = nil;
local u11 = nil;
local u12 = false;
local u13 = false;
local u14 = nil;

local function setButtonState(p15, p16) -- Line: 24
    if p16 then
        p15.AutoButtonColor = true;
        p15.Transparency = 0;

        return;
    end;

    p15.AutoButtonColor = false;
    p15.Transparency = 0.5;
end;

function v1.Ask(p17, p18, p19, p20, p21, p22) -- Line: 37
    -- upvalues: u3 (ref), u2 (ref), u6 (ref), u4 (ref), u9 (ref), u7 (ref), u8 (ref), u10 (ref), u11 (ref), u12 (ref), u13 (ref), u14 (ref)
    if u3 then
        return nil;
    end;

    if not u2 then
        return nil;
    end;

    u6 = 0;
    u3 = true;
    u4 = false;
    u9 = false;
    u7 = false;
    u8 = false;
    u10 = p21;
    u11 = p18;

    if p19 then
        u2.Box.ButtonMax.Text = p19;
    end;

    u2.Box.TextBox.Text = p17;
    u2.Visible = true;
    u2.Box.NumberBox.Text = "1";
    u2.Box.ButtonGifted.Visible = p20;
    local v23;

    if p22 == true then
        v23 = not p20;
    else
        v23 = false;
    end;

    u2.Box.ButtonMutation.Visible = v23;
    local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);
    local UserInputService = game:GetService("UserInputService");

    if GamepadUtil.UseGamepadUI() then
        local game_GamepadService = game.GamepadService;
        u12 = game_GamepadService.GamepadCursorEnabled;

        if u12 then
            game_GamepadService:DisableGamepadCursor();
        end;

        local GuiService = game:GetService("GuiService");
        u13 = GuiService.GuiNavigationEnabled;
        u14 = GuiService.SelectedObject;
        GuiService.GuiNavigationEnabled = true;
        GuiService:AddSelectionParent("QuestionBoxSelection", u2.Box);
        u2.Box.SelectionGroup = true;
        GuiService:Select(u2.Box);
    end;

    while not u9 do
        task.wait(0.05);
    end;

    u2.Visible = false;

    if UserInputService.GamepadEnabled then
        if u12 then
            game.GamepadService:EnableGamepadCursor(nil);
        end;

        game:GetService("ContextActionService");
        local GuiService = game:GetService("GuiService");
        GuiService:RemoveSelectionGroup("QuestionBoxSelection");
        GuiService.GuiNavigationEnabled = u13;

        if u13 then
            GuiService.SelectedObject = u14;

            if u14 then
                print("selectedObj " .. u14.Name);
            end;
        else
            GuiService.SelectedObject = nil;
        end;
    end;

    u3 = false;

    return u6, u7, u8;
end;

function v1.Init(p24) -- Line: 171
    -- upvalues: u2 (ref), u5 (ref), u10 (ref), u4 (ref), u6 (ref), u9 (ref), u7 (ref), u8 (ref), u11 (ref)
    if u2 then
        return;
    end;

    u2 = p24:WaitForChild("QuantityBox");
    local v25 = u2.Box.ButtonGifted:Clone();
    v25.Name = "ButtonMutation";
    v25.Text = "Until Mutation\n☢️";
    v25.TextSize = 22;
    v25.Visible = false;
    v25.Parent = u2.Box;
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(u2);
    u2.Visible = false;
    local u26 = -1;
    local u27 = nil;
    local NumberBox = u2.Box.NumberBox;
    local u28 = "1";
    NumberBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 262
        -- upvalues: NumberBox (copy), u27 (ref), u26 (ref), u28 (ref), u5 (ref), u10 (ref)
        local Text = NumberBox.Text;

        if Text == u27 then
            u27 = nil;

            return;
        end;

        local os_clock_ret = os.clock();

        if os_clock_ret - u26 < 0.04 then
            u27 = u28;
            NumberBox.Text = u28;

            return;
        end;

        u26 = os_clock_ret;
        local v29 = Text:gsub("%D+", "");
        local v30 = tonumber(v29);

        if not v30 then
            u5 = 1;

            return;
        end;

        local math_clamp_ret = math.clamp(v30, 1, u10);
        u5 = math_clamp_ret;
        local v31 = tostring(math_clamp_ret);
        u28 = v31;
        u27 = v31;
        NumberBox.Text = u27;
    end);
    local _ = u2.Box.NumberBox;
    u2.Box.ButtonSelection.MouseButton1Click:Connect(function() -- Line: 355
        -- upvalues: u4 (ref), u5 (ref), u6 (ref), u10 (ref), u9 (ref)
        if u4 then
            return;
        end;

        if not u5 then
            u5 = 0;
        end;

        u6 = math.clamp(u5, 1, u10);
        u4 = true;
        u9 = true;
    end);
    u2.Box.ButtonGifted.MouseButton1Click:Connect(function() -- Line: 367
        -- upvalues: u4 (ref), u7 (ref), u6 (ref), u5 (ref), u9 (ref)
        if u4 then
            return;
        end;

        u4 = true;
        u7 = true;
        u6 = u5;
        u9 = true;
    end);
    v25.MouseButton1Click:Connect(function() -- Line: 376
        -- upvalues: u4 (ref), u8 (ref), u6 (ref), u5 (ref), u9 (ref)
        if u4 then
            return;
        end;

        u4 = true;
        u8 = true;
        u6 = u5;
        u9 = true;
    end);
    u2.Box.ButtonMax.MouseButton1Click:Connect(function() -- Line: 384
        -- upvalues: u4 (ref), u11 (ref), u6 (ref), u9 (ref)
        if u4 then
            return;
        end;

        u4 = true;
        local QuestionBox = require(game.ReplicatedStorage.Gui.QuestionBox);
        local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

        if not QuestionBox.Ask("Feed " .. NumberCommas(u11) .. "?") then
            u4 = false;

            return;
        end;

        u6 = u11;
        u9 = true;
    end);
    u2.Box.CancelButton.MouseButton1Click:Connect(function() -- Line: 400
        -- upvalues: u4 (ref), u6 (ref), u9 (ref)
        if u4 then
            return;
        end;

        u4 = true;
        u6 = 0;
        u9 = true;
    end);
end;

return v1;