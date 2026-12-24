-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = nil;
local u3 = false;
local u4 = false;
local u5 = nil;
local u6 = false;
local u7 = nil;

local function setButtonState(p8, p9) -- Line: 15
    if p9 then
        p8.AutoButtonColor = true;
        p8.Transparency = 0;

        return;
    end;

    p8.AutoButtonColor = false;
    p8.Transparency = 0.5;
end;

function v1.Ask(p10, p11, p12) -- Line: 28
    -- upvalues: u3 (ref), u2 (ref), u5 (ref), u4 (ref), u6 (ref), u7 (ref)
    if u3 then
        return nil;
    end;

    if not u2 then
        return nil;
    end;

    u5 = 0;
    u3 = true;
    u4 = false;
    u6 = false;
    u7 = p11;

    if p12 then
        u2.Box.ButtonMax.Text = p12;
    end;

    u2.Box.TextBox.Text = p10;
    u2.Visible = true;
    local Button50 = u2.Box.Button50;

    if p11 >= 50 then
        Button50.AutoButtonColor = true;
        Button50.Transparency = 0;
    else
        Button50.AutoButtonColor = false;
        Button50.Transparency = 0.5;
    end;

    while not u6 do
        task.wait(0.05);
    end;

    u2.Visible = false;
    u3 = false;

    return u5;
end;

function v1.Init(p13) -- Line: 66
    -- upvalues: u2 (ref), u4 (ref), u5 (ref), u6 (ref), u7 (ref)
    u2 = p13:WaitForChild("QuantityBox");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(u2);
    u2.Visible = false;
    u2.Box.Button1.MouseButton1Click:Connect(function() -- Line: 75
        -- upvalues: u4 (ref), u5 (ref), u6 (ref)
        if u4 then
            return;
        end;

        u4 = true;
        u5 = 1;
        u6 = true;
    end);
    u2.Box.Button50.MouseButton1Click:Connect(function() -- Line: 82
        -- upvalues: u4 (ref), u7 (ref), u5 (ref), u6 (ref)
        if u4 then
            return;
        end;

        if u7 >= 50 then
            u4 = true;
            u5 = 50;
            u6 = true;
        end;
    end);
    u2.Box.ButtonMax.MouseButton1Click:Connect(function() -- Line: 91
        -- upvalues: u4 (ref), u5 (ref), u7 (ref), u6 (ref)
        if u4 then
            return;
        end;

        u4 = true;
        u5 = u7;
        u6 = true;
    end);
    u2.Box.CancelButton.MouseButton1Click:Connect(function() -- Line: 98
        -- upvalues: u4 (ref), u5 (ref), u6 (ref)
        if u4 then
            return;
        end;

        u4 = true;
        u5 = 0;
        u6 = true;
    end);
end;

return v1;