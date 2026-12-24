-- Decompiled with Potassium's decompiler.

return {
    TweenCF = function(u1, p2, p3, u4) -- Line: 4, Name: TweenCF
        local TweenService = game:GetService("TweenService");
        local CFrameValue = Instance.new("CFrameValue");
        CFrameValue.Value = u1:GetPrimaryPartCFrame();
        CFrameValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 10
            -- upvalues: u1 (copy), CFrameValue (copy)
            if not (u1 and u1.Parent) then
                return;
            end;

            u1:SetPrimaryPartCFrame(CFrameValue.Value);
        end);
        local v5 = TweenService:Create(CFrameValue, TweenInfo.new(p3, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
            Value = p2
        });
        v5:Play();

        if u4 then
            v5.Completed:Connect(function() -- Line: 21
                -- upvalues: u4 (copy)
                u4();
            end);
        end;
    end
};