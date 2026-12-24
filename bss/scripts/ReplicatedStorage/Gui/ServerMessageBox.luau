-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = nil;

function v1.Init(p3) -- Line: 7
    -- upvalues: u2 (ref)
    u2 = p3:WaitForChild("ServerMessage");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(u2);
    u2.Visible = false;
    require(game.ReplicatedStorage.Events).ClientListen("ServerMessage", function(p4) -- Line: 19
        -- upvalues: u2 (ref)
        local v5 = p4 == nil and "Close" or p4;

        if v5 == "Close" then
            u2.Visible = false;

            return;
        end;

        u2.TextBox.Text = v5;
        u2.Visible = true;
    end);
end;

return v1;