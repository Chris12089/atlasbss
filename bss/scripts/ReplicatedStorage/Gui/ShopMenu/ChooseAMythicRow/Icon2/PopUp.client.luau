-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;

if not script_Parent.Visible then
    return;
end;

local Size = script_Parent.Size;
UDim2.new(-Size.X.Scale, -Size.X.Offset, 0, 0);
local TweenService = game:GetService("TweenService");
script_Parent.Size = Size:Lerp(UDim2.new(0, 0, 0, 0), 0.95);
script_Parent:TweenSize(Size, Enum.EasingDirection.Out, Enum.EasingStyle.Bounce, 1.15);
task.wait(1.15);
local v1 = Size:Lerp(UDim2.new(0, 0, 0, 0), 0.1);
TweenService:Create(script_Parent, TweenInfo.new(2.48, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
    Size = v1
}):Play();