-- Decompiled with Potassium's decompiler.

return {
    TweenPos = function(p1, p2, p3, u4) -- Line: 4, Name: TweenPos
        local TweenService = game:GetService("TweenService");
        local CFrameValue = Instance.new("CFrameValue");
        CFrameValue.Value = model:GetPrimaryPartCFrame();
        CFrameValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 10
            -- upvalues: CFrameValue (copy)
            if not (model and model.Parent) then
                return;
            end;

            model:SetPrimaryPartCFrame(CFrameValue.Value);
        end);
        local v5 = TweenService:Create(p1, TweenInfo.new(p3, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
            Value = cf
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