-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;

if not script_Parent.Visible then
    return;
end;

local Size = script_Parent.Size;
UDim2.new(-Size.X.Scale, -Size.X.Offset, 0, 0);
local TweenService = game:GetService("TweenService");
script_Parent.Rotation = -3 + math.random() * 3 * 2;
TweenService:Create(script_Parent, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
    Rotation = 3
}):Play();
script_Parent.Size = Size:Lerp(UDim2.new(0, 0, 0, 0), 0.25);
script_Parent:TweenSize(Size, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 2.5);
task.wait(2.5);
local v1 = Size:Lerp(UDim2.new(0, 0, 0, 0), 0.05);
script_Parent.Size = Size:Lerp(v1, math.random());
TweenService:Create(script_Parent, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
    Size = v1
}):Play();