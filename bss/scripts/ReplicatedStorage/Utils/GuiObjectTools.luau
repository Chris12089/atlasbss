-- Decompiled with Potassium's decompiler.

local u5 = {
    SizeScaleToOffset = function(p1) -- Line: 5, Name: SizeScaleToOffset
        local Parent = p1.Parent;

        if not Parent then
            warn("Cannot convert scale to offset without parent");

            return;
        end;

        local AbsoluteSize = Parent.AbsoluteSize;
        local v2 = AbsoluteSize * (p1.AbsoluteSize / AbsoluteSize);
        p1.Size = UDim2.new(0, v2.X, 0, v2.Y);
    end,

    PositionScaleToOffset = function(p3) -- Line: 63, Name: PositionScaleToOffset
        local Parent = p3.Parent;

        if not Parent then
            warn("Cannot convert scale to offset without parent");

            return;
        end;

        local v4 = p3.AbsolutePosition - Parent.AbsolutePosition;
        p3.Position = UDim2.new(0, v4.X, 0, v4.Y);
    end
};

function u5.ScaleToOffset(p6) -- Line: 82
    -- upvalues: u5 (copy)
    if not (p6 and p6:IsA("GuiObject")) then
        return;
    end;

    u5.SizeScaleToOffset(p6);
    u5.PositionScaleToOffset(p6);
end;

function u5.ChildrenScaleToOffset(p7) -- Line: 88
    -- upvalues: u5 (copy)
    for _, child in ipairs(p7:GetChildren()) do
        u5.ChildrenScaleToOffset(child);
        u5.ScaleToOffset(child);
    end;
end;

return u5;