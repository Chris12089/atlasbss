-- Decompiled with Potassium's decompiler.

local success, result = pcall(function() -- Line: 6
    require(game.ReplicatedStorage:WaitForChild("Gui"):WaitForChild("ShopBonusCard")).Init();
end);

if not success then
    warn("Shop bonus card: it didn\'t start: " .. tostring(result));
end;