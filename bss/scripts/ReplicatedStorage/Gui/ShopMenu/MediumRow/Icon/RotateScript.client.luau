-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;

if not script_Parent.Visible then
    return;
end;

local Size = script_Parent.Size;
local _ = script_Parent.Position;
script_Parent.Size = Size:Lerp(UDim2.new(0, 0, 0, 0), 0.95);
script_Parent:TweenSize(Size, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 1.5);