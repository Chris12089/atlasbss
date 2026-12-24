-- Decompiled with Potassium's decompiler.

local u1 = {};
local TimeString = require(game.ReplicatedStorage.TimeString);
local u2 = 180;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;

function u1.StartParty(p8) -- Line: 16
    -- upvalues: u4 (ref), u2 (ref), TimeString (copy), u1 (copy), u7 (ref)
    local Rank = p8.Rank;
    local NumBots = p8.NumBots;
    u4.TitleBar.Text = "🎉 " .. (p8.PlayerName or "Somebody") .. "\'s Robo Party  ";
    u4.RankLabel.Text = "Rank: " .. Rank;
    u4.RobotsLabel.Text = "Robots Remaining: " .. NumBots;

    if p8.RoundTime then
        u2 = p8.RoundTime;
    else
        u2 = 180;
    end;

    u4.TimeLabel.Text = "Time: " .. TimeString(u2);
    u1.Show();

    if u7 then
        u7:Disconnect();
    end;

    local u9 = tick();
    local u10 = 0;
    u7 = game:GetService("RunService").RenderStepped:Connect(function(p11) -- Line: 42
        -- upvalues: u10 (ref), u9 (copy), u2 (ref), u4 (ref), TimeString (ref)
        u10 = u10 + p11;

        if u10 < 1 then
            return;
        end;

        u10 = 0;
        local v12 = tick() - u9;
        local v13 = u2 - math.floor(v12) + 0.5;
        local math_floor_ret = math.floor(v13);
        u4.TimeLabel.Text = "Time: " .. TimeString(math_floor_ret);
    end);
end;

function u1.Init(p14) -- Line: 55
    -- upvalues: u3 (ref), u4 (ref), u5 (ref), u6 (ref), u1 (copy), u7 (ref)
    u3 = p14:WaitForChild("RoboPartyInfo");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(u3);
    u4 = u3:WaitForChild("MainFrame");
    u5 = u4.Position;
    u6 = UDim2.new(1, 0, u5.Y.Scale, u5.Y.Offset);
    u3.Visible = false;
    u4.Position = u6;
    require(game.ReplicatedStorage.Events).ClientListen("RoboPartyStart", u1.StartParty);
    require(game.ReplicatedStorage.Events).ClientListen("RoboPartyUpdate", function(p15) -- Line: 71
        -- upvalues: u4 (ref)
        u4.RobotsLabel.Text = "Robots Remaining: " .. p15.NumBots;
    end);
    require(game.ReplicatedStorage.Events).ClientListen("RoboPartyEnd", function(p16) -- Line: 77
        -- upvalues: u7 (ref), u1 (ref)
        if u7 then
            u7:Disconnect();
            u7 = nil;
        end;

        u1.Hide();
        local v17;

        if p16 then
            v17 = p16.Rewards;
        else
            v17 = nil;
        end;

        if v17 then
            require(game.ReplicatedStorage.Gui.RewardsSidePopUp).Push(v17, "Party Rewards!");
        end;
    end);
end;

function u1.Show() -- Line: 93
    -- upvalues: u3 (ref), u4 (ref), u5 (ref)
    u3.Visible = true;

    if not require(game.ReplicatedStorage.Gui.PopupStack).ShowBox(u4, {
        Mini = true
    }) then
        u4:TweenPosition(u5, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true);
    end;
end;

function u1.Hide() -- Line: 102
    -- upvalues: u4 (ref), u3 (ref), u6 (ref)
    if require(game.ReplicatedStorage.Gui.PopupStack).HideBox(u4, function() -- Line: 103
        -- upvalues: u3 (ref)
        u3.Visible = false;
    end) then
        return;
    end;

    u4:TweenPosition(u6, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function() -- Line: 104
        -- upvalues: u3 (ref)
        u3.Visible = false;
    end);
end;

return u1;