-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = nil;
local u3 = false;
local u4 = false;
local u5 = 1;
local u6 = nil;
local u7 = false;
local u8 = false;
local u9 = nil;
local u10 = false;
local u11 = nil;
local u12 = nil;
local u13 = false;
local u14 = false;
local u15 = nil;

local function setButtonState(p16, p17) -- Line: 25
    if p17 then
        p16.AutoButtonColor = true;
        p16.Transparency = 0;

        return;
    end;

    p16.AutoButtonColor = false;
    p16.Transparency = 0.5;
end;

function v1.Ask(p18, p19, p20, p21, p22, p23, p24) -- Line: 38
    -- upvalues: u3 (ref), u2 (ref), u6 (ref), u4 (ref), u10 (ref), u7 (ref), u8 (ref), u11 (ref), u12 (ref), u9 (ref), u13 (ref), u14 (ref), u15 (ref)
    if u3 then
        return nil;
    end;

    if not u2 then
        return nil;
    end;

    u6 = 0;
    u3 = true;
    u4 = false;
    u10 = false;
    u7 = false;
    u8 = false;
    u11 = p22;
    u12 = p19;

    if p20 then
        u2.Box.ButtonMax.Text = p20;
    end;

    u2.Box.TextBox.Text = p18;
    u2.Visible = true;
    u2.Box.NumberBox.Text = "1";
    u2.Box.ButtonGifted.Visible = p21;
    local v25;

    if p23 == true then
        v25 = not p21;
    else
        v25 = false;
    end;

    u2.Box.ButtonMutation.Visible = v25;
    u9 = p24;
    local ButtonMutation = u2.Box.ButtonMutation;

    if u9 == nil then
        ButtonMutation.AutoButtonColor = true;
        ButtonMutation.Transparency = 0;
    else
        ButtonMutation.AutoButtonColor = false;
        ButtonMutation.Transparency = 0.5;
    end;

    local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);
    local UserInputService = game:GetService("UserInputService");

    if GamepadUtil.UseGamepadUI() then
        local game_GamepadService = game.GamepadService;
        u13 = game_GamepadService.GamepadCursorEnabled;

        if u13 then
            game_GamepadService:DisableGamepadCursor();
        end;

        local GuiService = game:GetService("GuiService");
        u14 = GuiService.GuiNavigationEnabled;
        u15 = GuiService.SelectedObject;
        GuiService.GuiNavigationEnabled = true;
        GuiService:AddSelectionParent("QuestionBoxSelection", u2.Box);
        u2.Box.SelectionGroup = true;
        GuiService:Select(u2.Box);
    end;

    while not u10 do
        task.wait(0.05);
    end;

    u2.Visible = false;

    if UserInputService.GamepadEnabled then
        if u13 then
            game.GamepadService:EnableGamepadCursor(nil);
        end;

        game:GetService("ContextActionService");
        local GuiService = game:GetService("GuiService");
        GuiService:RemoveSelectionGroup("QuestionBoxSelection");
        GuiService.GuiNavigationEnabled = u14;

        if u14 then
            GuiService.SelectedObject = u15;

            if u15 then
                print("selectedObj " .. u15.Name);
            end;
        else
            GuiService.SelectedObject = nil;
        end;
    end;

    u3 = false;

    return u6, u7, u8;
end;

function v1.Init(p26) -- Line: 177
    -- upvalues: u2 (ref), u5 (ref), u11 (ref), u4 (ref), u6 (ref), u10 (ref), u7 (ref), u9 (ref), u3 (ref), u8 (ref), u12 (ref)
    if u2 then
        return;
    end;

    u2 = p26:WaitForChild("QuantityBox");
    local v27 = u2.Box.ButtonGifted:Clone();
    v27.Name = "ButtonMutation";
    v27.Text = "Until Mutation\n☢️";
    v27.TextSize = 22;
    v27.Visible = false;
    v27.Parent = u2.Box;
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(u2);
    u2.Visible = false;
    local u28 = -1;
    local u29 = nil;
    local NumberBox = u2.Box.NumberBox;
    local u30 = "1";
    NumberBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 268
        -- upvalues: NumberBox (copy), u29 (ref), u28 (ref), u30 (ref), u5 (ref), u11 (ref)
        local Text = NumberBox.Text;

        if Text == u29 then
            u29 = nil;

            return;
        end;

        local os_clock_ret = os.clock();

        if os_clock_ret - u28 < 0.04 then
            u29 = u30;
            NumberBox.Text = u30;

            return;
        end;

        u28 = os_clock_ret;
        local v31 = Text:gsub("%D+", "");
        local v32 = tonumber(v31);

        if not v32 then
            u5 = 1;

            return;
        end;

        local math_clamp_ret = math.clamp(v32, 1, u11);
        u5 = math_clamp_ret;
        local v33 = tostring(math_clamp_ret);
        u30 = v33;
        u29 = v33;
        NumberBox.Text = u29;
    end);
    local _ = u2.Box.NumberBox;
    u2.Box.ButtonSelection.MouseButton1Click:Connect(function() -- Line: 361
        -- upvalues: u4 (ref), u5 (ref), u6 (ref), u11 (ref), u10 (ref)
        if u4 then
            return;
        end;

        if not u5 then
            u5 = 0;
        end;

        u6 = math.clamp(u5, 1, u11);
        u4 = true;
        u10 = true;
    end);
    u2.Box.ButtonGifted.MouseButton1Click:Connect(function() -- Line: 373
        -- upvalues: u4 (ref), u7 (ref), u6 (ref), u5 (ref), u10 (ref)
        if u4 then
            return;
        end;

        u4 = true;
        u7 = true;
        u6 = u5;
        u10 = true;
    end);
    v27.MouseButton1Click:Connect(function() -- Line: 382
        -- upvalues: u4 (ref), u9 (ref), u2 (ref), u3 (ref), u10 (ref), u8 (ref), u6 (ref), u5 (ref)
        if u4 then
            return;
        end;

        u4 = true;

        if not u9 then
            u8 = true;
            u6 = u5;
            u10 = true;

            return;
        end;

        local MessagePromptBox = require(game.ReplicatedStorage.Gui.MessagePromptBox);
        u2.Visible = false;
        MessagePromptBox.Show(u9);

        if u3 and not u10 then
            u2.Visible = true;

            if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
                game:GetService("GuiService"):Select(u2.Box);
            end;
        end;

        u4 = false;
    end);
    u2.Box.ButtonMax.MouseButton1Click:Connect(function() -- Line: 412
        -- upvalues: u4 (ref), u12 (ref), u6 (ref), u10 (ref)
        if u4 then
            return;
        end;

        u4 = true;
        local QuestionBox = require(game.ReplicatedStorage.Gui.QuestionBox);
        local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

        if not QuestionBox.Ask("Feed " .. NumberCommas(u12) .. "?") then
            u4 = false;

            return;
        end;

        u6 = u12;
        u10 = true;
    end);
    u2.Box.CancelButton.MouseButton1Click:Connect(function() -- Line: 428
        -- upvalues: u4 (ref), u6 (ref), u10 (ref)
        if u4 then
            return;
        end;

        u4 = true;
        u6 = 0;
        u10 = true;
    end);
end;

return v1;