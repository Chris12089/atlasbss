-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;

if not script_Parent.Visible then
    return;
end;

local Size = script_Parent.Size;
local Position = script_Parent.Position;
local UDim2_new_ret = UDim2.new(0, 0, -0.25, 0);
script_Parent.Size = Size:Lerp(UDim2.new(0, 0, 0, 0), 0.95);
script_Parent.Position = Position + UDim2_new_ret;
script_Parent:TweenPosition(Position, Enum.EasingDirection.Out, Enum.EasingStyle.Back, 0.5);
script_Parent:TweenSize(Size, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 1.5);
local TweenService = game:GetService("TweenService");
script_Parent.Rotation = -8;
TweenService:Create(script_Parent, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true), {
    Rotation = 8
}):Play();