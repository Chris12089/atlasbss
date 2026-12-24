-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = nil;

function v1.Init(p3) -- Line: 7
    -- upvalues: u2 (ref)
    u2 = p3:WaitForChild("ErrorMessage");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(u2);
    u2.Visible = false;
    require(game.ReplicatedStorage.Events).ClientListen("ErrorMessage", function(p4) -- Line: 19
        -- upvalues: u2 (ref)
        if p4 == "Close" then
            u2.Visible = false;

            return;
        end;

        u2.Text = p4;
        u2.Visible = true;
    end);
end;

return v1;