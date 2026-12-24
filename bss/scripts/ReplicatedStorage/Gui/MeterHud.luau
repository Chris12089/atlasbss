-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;

function u1.FetchGui() -- Line: 6
    -- upvalues: u2 (ref)
    if u2 then
        return u2;
    end;

    u2 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui"):WaitForChild("MeterHUD");

    return u2;
end;

function u1.Hide() -- Line: 20
    -- upvalues: u1 (copy)
    u1.FetchGui().Visible = false;
end;

function u1.Show() -- Line: 29
    -- upvalues: u1 (copy)
    u1.FetchGui().Visible = true;
end;

return u1;