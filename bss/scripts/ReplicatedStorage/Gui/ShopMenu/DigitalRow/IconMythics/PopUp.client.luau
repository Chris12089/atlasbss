-- Decompiled with Potassium's decompiler.

local Parent = script.Parent.Parent;
local v1 = nil;

while not v1 do
    v1 = Parent:WaitForChild("PriceTag", 0.01);
end;

v1.Text = "2500";
local v2 = require(game.ReplicatedStorage.ClientStatCache):Get();

if v2 then
    local StatTools = require(game.ReplicatedStorage.StatTools);

    if not StatTools.CheckReqs(v2, {
        Type = "Bought Robux Deal",
        Name = "Digital Bee"
    }) and StatTools.HasEventBee(v2, "Digital") then
        Parent:WaitForChild("Title").Text = "1000 Tickets";
        Parent:WaitForChild("TitleShade").Text = "1000 Tickets";
        local PackContainsBG = Parent:WaitForChild("PackContainsBG");
        PackContainsBG:WaitForChild("MainLbl").Text = "1000 Tickets";
        PackContainsBG:WaitForChild("MainLbl2").Text = "1000 Tickets";
    end;
end;

local Description1 = Parent:WaitForChild("Description1");
Description1.TextScaled = not Description1.TextFits;
local Subtext = Parent:WaitForChild("Subtext");
Subtext.TextScaled = not Subtext.TextFits;
local script_Parent = script.Parent;

if not script_Parent.Visible then
    return;
end;

local Size = script_Parent.Size;
local Position = script_Parent.Position;
local UDim2_new_ret = UDim2.new(-0.5, 0, -0.5, 0);
require(game.ReplicatedStorage.GlitchFX).GlitchDigitalShopGui(script.Parent);
script_Parent.Size = Size:Lerp(UDim2.new(0, 0, 0, 0), 0.9);
script_Parent.Position = Position + UDim2_new_ret;
script_Parent:TweenPosition(Position, Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.6);
script_Parent:TweenSize(Size, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 2, 9);
local TweenService = game:GetService("TweenService");
script_Parent.Rotation = -3;
TweenService:Create(script_Parent, TweenInfo.new(1.31, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, -1, true), {
    Rotation = 3
}):Play();