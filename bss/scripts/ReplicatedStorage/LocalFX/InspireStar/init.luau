-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
game:GetService("Debris");
require(game.ReplicatedStorage.SoundTools);
TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false);
CFrame.fromEulerAnglesXYZ(0, 3.141592653589793, 0);
local TweenInfo_new_ret = TweenInfo.new(3, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false);
TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false);
local TweenInfo_new_ret2 = TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false);

return function(p1) -- Line: 25, Name: run
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), TweenInfo_new_ret2 (copy)
    local Pos = p1.Pos;
    local v2 = p1.Combo or 0;
    local u3 = script.Star:Clone();
    local u4 = Pos + Vector3.new(0, 4, 0);
    local u5 = u4 + Vector3.new(0, 15, 0);
    u3.CFrame = CFrame.new(u4);
    u3.Parent = game.Workspace.Particles;
    u3.Size = Vector3.new(0.2, 0.2, 0.2);
    TweenService:Create(u3, TweenInfo_new_ret, {
        Size = Vector3.new(4, 4, 1.5)
    }):Play();
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = 0;
    NumberValue.Parent = u3;
    NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 57
        -- upvalues: NumberValue (copy), u4 (copy), u5 (copy), u3 (copy)
        local Value = NumberValue.Value;
        local v6 = Value / 5;
        u3.CFrame = CFrame.new(u4:Lerp(u5, v6)) * CFrame.fromEulerAnglesXYZ(0, math.rad(180 * (Value * 3 % 1)), 0);
        u3.Transparency = v6 * v6;
    end);
    local u7 = TweenService:Create(NumberValue, TweenInfo_new_ret2, {
        Value = 5
    });
    u7.Completed:Connect(function() -- Line: 76
        -- upvalues: u3 (copy), u7 (copy)
        u3:Destroy();
        u7:Destroy();
    end);
    u7:Play();
    u3.Sound.Volume = p1.Volume or 0.5;
    u3.Sound.PlaybackSpeed = 1 + v2 / 10;
    u3.Sound:Play();
end;