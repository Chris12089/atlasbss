-- Decompiled with Potassium's decompiler.

local u1 = {};
local TimeString = require(game.ReplicatedStorage.TimeString);
local u2 = nil;
local u3 = nil;
local u4 = -1;

local function findWindow() -- Line: 41
    -- upvalues: u3 (ref), u2 (ref)
    if u3 then
        return u3;
    end;

    local ScreenGui = game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui", 60);

    if not ScreenGui then
        return nil;
    end;

    u2 = ScreenGui:WaitForChild("ChallengeInfo", 60);

    if not u2 then
        return nil;
    end;

    u3 = u2:WaitForChild("GolfChallengeInfo", 60);

    return u3;
end;

local function ownPositions() -- Line: 60
    -- upvalues: u3 (ref)
    return UDim2.new(1, -u3.AbsoluteSize.X, 0, 0), UDim2.new(1, 0, 0, 0);
end;

local u5 = nil;
local u6 = 0;

local function buildChart(p7) -- Line: 76
    -- upvalues: u3 (ref), u5 (ref), u6 (ref)
    local ParChart = u3:FindFirstChild("ParChart");

    if not ParChart then
        return;
    end;

    if u5 and u6 == p7 then
        return;
    end;

    ParChart:ClearAllChildren();
    u5 = {};
    u6 = p7;
    local CountValue = u3.CountValue;

    local function cell(p8, p9, p10, p11, p12, p13) -- Line: 89
        -- upvalues: CountValue (copy), ParChart (copy)
        local TextLabel = Instance.new("TextLabel");
        TextLabel.BorderSizePixel = 0;
        TextLabel.BackgroundColor3 = p13;
        TextLabel.BackgroundTransparency = p12;
        TextLabel.Font = CountValue.Font;
        TextLabel.TextSize = CountValue.TextSize - 1;
        TextLabel.TextColor3 = CountValue.TextColor3;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel.Text = p8;
        TextLabel.Position = UDim2.new(p9, 0, 0, p11 * 13);
        TextLabel.Size = UDim2.new(p10, -1, 0, 12);
        TextLabel.Parent = ParChart;

        return TextLabel;
    end;

    local Color3_new_ret = Color3.new(0, 0, 0);
    local Color3_new_ret2 = Color3.new(1, 1, 1);
    cell("Hole", 0, 0.24, 0, 0.75, Color3_new_ret);
    cell("Par", 0, 0.24, 1, 0.75, Color3_new_ret);
    local v14 = 0.76 / p7;

    for i = 1, p7 do
        local v15 = 0.24 + (i - 1) * v14;
        cell(tostring(i), v15, v14, 0, 0.75, Color3_new_ret);
        u5[i] = cell("-", v15, v14, 1, 0.85, Color3_new_ret2);
        local _ = i;
    end;
end;

local function setTime(p16) -- Line: 120
    -- upvalues: u3 (ref), TimeString (copy)
    u3.TimeValue.Text = "Time: " .. TimeString((math.max(p16, 0)));
end;

function u1.Start(u17, u18, u19, u20, u21, u22) -- Line: 125
    -- upvalues: findWindow (copy), u4 (ref), u3 (ref), TimeString (copy), u1 (copy)
    task.spawn(function() -- Line: 127
        -- upvalues: findWindow (ref), u4 (ref), u17 (copy), u3 (ref), TimeString (ref), u1 (ref), u18 (copy), u19 (copy), u20 (copy), u21 (copy), u22 (copy)
        task.wait();

        if not findWindow() then
            return;
        end;

        local u23 = u4 + 1;
        u4 = u23;
        local u24 = tick() + u17;
        u3.Visible = true;
        u3.TimeValue.Text = "Time: " .. TimeString((math.max(u17, 0)));
        u1.UpdateHole(u18, u19, u20, u21, u22);
        local PopupStack = require(game.ReplicatedStorage.Gui.PopupStack);

        if not (PopupStack.ShowBox and PopupStack.ShowBox(u3, {
            Mini = true
        })) then
            local UDim2_new_ret = UDim2.new(1, -u3.AbsoluteSize.X, 0, 0);
            UDim2.new(1, 0, 0, 0);
            u3:TweenPosition(UDim2_new_ret, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true);
        end;

        task.spawn(function() -- Line: 150
            -- upvalues: u4 (ref), u23 (copy), u24 (copy), u3 (ref), TimeString (ref), u1 (ref)
            task.wait();

            while u4 == u23 do
                local v25 = u24 - tick();

                if v25 <= 0 then
                    break;
                end;

                u3.TimeValue.Text = "Time: " .. TimeString((math.max(v25, 0)));
                task.wait(1);
            end;

            if u4 == u23 then
                u1.Stop();
            end;
        end);
    end);
end;

function u1.UpdateHole(p26, p27, p28, p29, p30) -- Line: 182
    -- upvalues: u3 (ref), buildChart (copy), u5 (ref)
    if not u3 then
        return;
    end;

    if not (p26 and p27) then
        return;
    end;

    local v31 = tonumber(p29) or 0;
    local v32 = p30 or {};
    pcall(buildChart, #p27);

    if u5 then
        for i, v in ipairs(u5) do
            local v33 = not p28 and i == p26;

            if v32[i] then
                v.Text = tostring(v32[i]);
            elseif v33 then
                v.Text = tostring(v31);
            else
                v.Text = "-";
            end;

            v.BackgroundTransparency = v33 and 0.55 or 0.85;
        end;
    end;

    if p28 then
        u3.HoleLine.Text = "Complete!";
        u3.CountValue.Text = tostring(#p27) .. " of " .. tostring(#p27);

        return;
    end;

    u3.HoleLine.Text = "Hole: " .. tostring(p27[p26] or "");
    u3.CountValue.Text = tostring(p26) .. " of " .. tostring(#p27);
end;

function u1.Stop() -- Line: 217
    -- upvalues: u4 (ref), u3 (ref)
    u4 = u4 + 1;

    if not u3 then
        return;
    end;

    local PopupStack = require(game.ReplicatedStorage.Gui.PopupStack);

    if PopupStack.HideBox and PopupStack.HideBox(u3) then
        return;
    end;

    UDim2.new(1, -u3.AbsoluteSize.X, 0, 0);
    u3:TweenPosition(UDim2.new(1, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.25, true, function() -- Line: 227
        -- upvalues: u3 (ref)
        u3.Visible = false;
    end);
end;

return u1;