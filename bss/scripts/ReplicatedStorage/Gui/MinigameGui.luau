-- Decompiled with Potassium's decompiler.

local u1 = {};
local MemoryMatch = require(game.ReplicatedStorage.Gui.MemoryMatch);
local TweenService = game:GetService("TweenService");
local u2 = false;
local u3 = nil;
local u4 = nil;
local NumberValue = Instance.new("NumberValue");
NumberValue.Value = 1;
NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 26
    -- upvalues: u3 (ref), NumberValue (copy)
    if not u3 then
        return;
    end;

    local Value = NumberValue.Value;

    if Value >= 1 then
        u3.Visible = false;

        return;
    end;

    u3.BackgroundTransparency = 0.6 + 0.4 * Value;
    u3.Visible = true;
end);
local u7 = {
    MemoryMatch = {
        Start = function(p5) -- Line: 55
            -- upvalues: MemoryMatch (copy), u3 (ref)
            local v6 = MemoryMatch.new(p5);
            require(game.ReplicatedStorage.MemoryMatchManager).SetActiveGame(v6);
            v6:Start(u3);

            return v6;
        end
    }
};

function u1.Show() -- Line: 81
    -- upvalues: u2 (ref), TweenService (copy), NumberValue (copy)
    if u2 then
        return;
    end;

    u2 = true;
    TweenService:Create(NumberValue, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Value = 0
    }):Play();
end;

function u1.Hide() -- Line: 89
    -- upvalues: u2 (ref), TweenService (copy), NumberValue (copy)
    if not u2 then
        return;
    end;

    u2 = false;
    TweenService:Create(NumberValue, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Value = 1
    }):Play();
end;

function u1.Init(p8) -- Line: 99
    -- upvalues: u3 (ref)
    u3 = p8:WaitForChild("MinigameLayer");
    local GuiInset, _ = game:GetService("GuiService"):GetGuiInset();
    local Y = GuiInset.Y;
    u3.Size = UDim2.new(1, 0, 1, Y);
    u3.Position = UDim2.new(0, 0, 0, -Y);
end;

function u1.StartGame(p9, p10) -- Line: 116
    -- upvalues: u4 (ref), u7 (copy), u1 (copy)
    if u4 then
        return nil;
    end;

    if not u7[p9] then
        return nil;
    end;

    function p10.OnComplete() -- Line: 121
        -- upvalues: u1 (ref)
        u1.EndGame();
    end;

    u1.Show();
    u4 = {
        Type = p9,
        Params = p10,
        Game = u7[p9].Start(p10)
    };

    return u4;
end;

function u1.EndGame() -- Line: 139
    -- upvalues: u4 (ref), u1 (copy)
    if not u4 then
        return;
    end;

    u1.Hide();
    u4.Game:Destroy();
    u4 = nil;
end;

return u1;