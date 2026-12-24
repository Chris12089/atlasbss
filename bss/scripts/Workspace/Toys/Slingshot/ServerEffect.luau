-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local WorldPosition = script_Parent.Body.Mount.WorldPosition;
CFrame.new(WorldPosition, WorldPosition + (script_Parent.Body.ShootAt.WorldPosition - WorldPosition).Unit);
local Sound = script_Parent.Sound;

return function(p1) -- Line: 20
    -- upvalues: Sound (copy)
    Sound:play();
    local Character = p1.Character;

    if Character:FindFirstChild("UpperTorso") or Character:FindFirstChild("Torso") then
    end;
end;