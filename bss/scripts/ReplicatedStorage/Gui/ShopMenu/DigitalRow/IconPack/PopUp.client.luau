-- Decompiled with Potassium's decompiler.

script.Parent.PriceTag.Text = "2500 ";
local script_Parent = script.Parent;

if not script_Parent.Visible then
    return;
end;

local _ = script_Parent.Size;
local _ = script_Parent.Position;
UDim2.new(0, 0, -0.25, 0);
local TweenService = game:GetService("TweenService");
script_Parent.Rotation = -1.5;
TweenService:Create(script_Parent, TweenInfo.new(1.77, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true), {
    Rotation = 1.5
}):Play();