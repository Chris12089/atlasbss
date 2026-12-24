-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;
local u3 = false;
local u4 = false;
local u5 = 0;
local Translate = require(game.ReplicatedStorage.Translate);

function u1.Show(p6, p7) -- Line: 18
    -- upvalues: u3 (ref), u2 (ref), u4 (ref), u5 (ref), Translate (copy)
    if u3 then
        return nil;
    end;

    if not u2 then
        return nil;
    end;

    u3 = true;
    u4 = false;
    u5 = 0;
    local TextBox = u2.Box.TextBox;
    TextBox.TextScaled = false;
    TextBox.Text = Translate(p6);
    u2.Visible = true;
    TextBox.TextScaled = p7 or not TextBox.TextFits;

    if game:GetService("UserInputService").GamepadEnabled then
        game:GetService("ContextActionService"):BindAction("MessagePromptClose", function(p8, p9, p10) -- Line: 43
            -- upvalues: u3 (ref), u5 (ref)
            if p9 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            if not u3 then
                return Enum.ContextActionResult.Pass;
            end;

            u5 = 2;
        end, false, Enum.KeyCode.ButtonB);
    end;

    while u5 == 0 do
        task.wait(0.05);
    end;

    u2.Visible = false;
    game:GetService("ContextActionService"):UnbindAction("MessagePromptClose");
    u3 = false;

    return u5 == 1;
end;

function u1.Init(p11) -- Line: 77
    -- upvalues: u2 (ref), u4 (ref), u5 (ref), u1 (copy)
    u2 = p11:WaitForChild("MessagePromptBox");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(u2);
    u2.Visible = false;
    u2.Box.OkButton.MouseButton1Click:Connect(function() -- Line: 85
        -- upvalues: u4 (ref), u5 (ref)
        if u4 then
            return;
        end;

        u4 = true;
        u5 = 1;
    end);
    require(game.ReplicatedStorage.Events).ClientListen("ServerMessagePrompt", function(p12, p13) -- Line: 93
        -- upvalues: u1 (ref)
        u1.Show(p12, p13);
    end);
end;

return u1;