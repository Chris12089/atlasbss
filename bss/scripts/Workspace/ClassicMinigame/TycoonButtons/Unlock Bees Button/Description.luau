-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1, Name: getDesc
    local v2 = require(script.Parent.Cost)(p1);

    return not v2 and "Unlock A Bee (Max Bees Unlocked)" or "Unlock A Bee (" .. require(game.ReplicatedStorage.NumberCommas)(v2.Amount) .. " Bricks 🧱)";
end;