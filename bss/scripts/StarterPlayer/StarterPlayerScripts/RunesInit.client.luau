-- Decompiled with Potassium's decompiler.

local success, result = pcall(function() -- Line: 6
    require(game.ReplicatedStorage:WaitForChild("LocalRunes")).Init();
end);

if not success then
    warn("Runes did not start for this player: " .. tostring(result));
end;