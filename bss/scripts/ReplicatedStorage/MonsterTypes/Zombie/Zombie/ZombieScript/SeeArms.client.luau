-- Decompiled with Potassium's decompiler.

local LocalPlayer = game.Players.LocalPlayer;
local u1 = LocalPlayer.Character or LocalPlayer.CharacterAdded:wait();
game:GetService("RunService").RenderStepped:Connect(function() -- Line: 4
    -- upvalues: u1 (copy)
    for _, child in pairs(u1:GetChildren()) do
        if string.match(child.Name, "Left") and not (string.match(child.Name, "Leg") or string.match(child.Name, "Foot")) or string.match(child.Name, "Right") and not (string.match(child.Name, "Leg") or string.match(child.Name, "Foot")) then
            child.LocalTransparencyModifier = 0;
        end;
    end;
end);