-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local ViewportFrame = Instance.new("ViewportFrame");
ViewportFrame.Size = UDim2.new(0.3, 0, 0.4, 0);
ViewportFrame.Position = UDim2.new(0, 15, 0, 15);
ViewportFrame.BackgroundColor3 = Color3.new(0, 0, 0);
ViewportFrame.BorderColor3 = Color3.new(0.6, 0.5, 0.4);
ViewportFrame.BorderSizePixel = 2;
ViewportFrame.BackgroundTransparency = 0.25;
ViewportFrame.Parent = script.Parent;
local Part = Instance.new("Part");
Part.Material = Enum.Material.Concrete;
Part.Color = Color3.new(0.25, 0.75, 1);
Part.Position = Vector3.new(0, 0, 0);
Part.Parent = ViewportFrame;
local Camera = Instance.new("Camera");
ViewportFrame.CurrentCamera = Camera;
Camera.Parent = ViewportFrame;
Camera.CFrame = CFrame.new(Vector3.new(0, 2, 12), Part.Position);
task.wait(2);
local v1 = {
    CFrame = CFrame.new(Vector3.new(0, 6, 4), Part.Position)
};
TweenService:Create(Camera, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v1):Play();