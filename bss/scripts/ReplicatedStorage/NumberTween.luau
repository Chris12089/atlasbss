-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local TweenService = game:GetService("TweenService");

function u1.new(p2) -- Line: 7
    -- upvalues: u1 (copy), TweenService (copy)
    local u3 = p2 or {};
    local u4 = {};
    setmetatable(u4, u1);
    u4.Start = u3.Start or 0;
    u4.Goal = u3.Goal or 1;
    u4.Dur = u3.Dur or 1;
    u4.EasingStyle = u3.EasingStyle or Enum.EasingStyle.Linear;
    u4.EasingDir = u3.EasingDir or Enum.EasingDirection.Out;
    u4.OnComplete = u3.OnComplete;
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = u4.Start;
    u4.Ref = NumberValue;

    if u3.OnUpdate then
        NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 45
            -- upvalues: u3 (ref), NumberValue (copy)
            u3.OnUpdate(NumberValue.Value);
        end);
    end;

    local u5 = TweenService:Create(NumberValue, TweenInfo.new(u4.Dur, u4.EasingStyle, u4.EasingDir), {
        Value = u4.Goal
    });
    u5.Completed:Connect(function(p6) -- Line: 56
        -- upvalues: u4 (copy), NumberValue (copy), u5 (copy)
        if u4.OnComplete then
            u4.OnComplete(NumberValue.Value);
        end;

        u4.Ref:Destroy();
        u5:Destroy();
    end);
    u4.Tween = u5;

    return u4;
end;

function u1.Play(p7) -- Line: 79
    p7.Tween:Play();
end;

function u1.Run(p8) -- Line: 84
    p8.Tween:Play();
end;

return u1;