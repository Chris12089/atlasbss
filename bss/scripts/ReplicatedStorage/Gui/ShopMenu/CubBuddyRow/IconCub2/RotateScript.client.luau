-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;

if not script_Parent.Visible then
    return;
end;

local TweenService = game:GetService("TweenService");
script_Parent.Rotation = -5;
TweenService:Create(script_Parent, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true), {
    Rotation = 5
}):Play();