-- Decompiled with Potassium's decompiler.

local u1 = {};
local TimeString = require(game.ReplicatedStorage.TimeString);
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
local u2 = nil;
local u3 = nil;
local u4 = -1;

function u1.Init(p5) -- Line: 11
    -- upvalues: u2 (ref), u3 (ref)
    u2 = p5:WaitForChild("ChallengeInfo");
    u3 = u2:WaitForChild("SBChallengeInfo");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(u2);
end;

function u1.Start(u6, u7, u8) -- Line: 25
    -- upvalues: u2 (ref), u3 (ref), u4 (ref), u1 (copy), TimeString (copy)
    task.spawn(function() -- Line: 27
        -- upvalues: u7 (ref), u2 (ref), u3 (ref), u4 (ref), u6 (copy), u1 (ref), u8 (copy), TimeString (ref)
        task.wait();

        if not u7 then
            u7 = 0;
        end;

        while not u2 do
            task.wait(1);
        end;

        u3.Visible = true;
        local u9 = u4 + 1;
        u4 = u9;
        local u10 = tick() + u6;
        u1.UpdateScore(u7);
        u1.UpdateTarget(u8, 1);

        if not require(game.ReplicatedStorage.Gui.PopupStack).ShowBox(u3) then
            u3:TweenPosition(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true);
        end;

        task.spawn(function() -- Line: 57
            -- upvalues: u4 (ref), u9 (copy), u10 (copy), u3 (ref), TimeString (ref), u1 (ref)
            task.wait();

            while u4 == u9 do
                local v11 = u10 - tick();

                if v11 <= 0 then
                    break;
                end;

                u3.TimeValue.Text = TimeString(v11);
                task.wait(1);
            end;

            if u4 == u9 then
                u1.Stop();
            end;
        end);
    end);
end;

function u1.UpdateScore(p12) -- Line: 89
    -- upvalues: u3 (ref), NumberCommas (copy)
    if not u3 then
        return;
    end;

    u3.ScoreValue.Text = NumberCommas(p12);
end;

function u1.UpdateTarget(p13, p14) -- Line: 94
    -- upvalues: u3 (ref)
    if not u3 then
        return;
    end;

    u3.TargetValue.Text = "Lvl " .. p14 .. " at " .. p13;
end;

function u1.Stop() -- Line: 103
    -- upvalues: u4 (ref), u3 (ref)
    u4 = u4 + 1;

    if not u3 then
        return;
    end;

    if require(game.ReplicatedStorage.Gui.PopupStack).HideBox(u3) then
        return;
    end;

    u3:TweenPosition(UDim2.new(1, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function() -- Line: 110
        -- upvalues: u3 (ref)
        u3.Visible = false;
    end);
end;

return u1;