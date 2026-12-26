-- Decompiled with Potassium's decompiler.

local success, result = pcall(function() -- Line: 6
    require(game.ReplicatedStorage:WaitForChild("HexTrimHiveSkin")).Init();
end);

if not success then
    warn("Hex Trim Hive Skin: the trim didn\'t start: " .. tostring(result));
end;