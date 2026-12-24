-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;

if not script_Parent.Visible then
    return;
end;

local v1 = script_Parent.Size:Lerp(UDim2.new(0, 0, 0, 0), 0.05);
game:GetService("TweenService"):Create(script_Parent, TweenInfo.new(2.1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true), {
    Size = v1
}):Play();