-- Decompiled with Potassium's decompiler.

local Events = require(game.ReplicatedStorage.Events);
local ParticleTools = require(game.ReplicatedStorage.ParticleTools);
Events.ClientListen("PlayerTakeDamage", function(p1, p2, p3) -- Line: 8
    -- upvalues: ParticleTools (copy)
    local Character = game.Players.LocalPlayer.Character;

    if not Character then
        return;
    end;

    ParticleTools:MakeDamageText(Character:FindFirstChild("HumanoidRootPart", true) or Character, p1, p2, true, nil, p3);
end);

return {};