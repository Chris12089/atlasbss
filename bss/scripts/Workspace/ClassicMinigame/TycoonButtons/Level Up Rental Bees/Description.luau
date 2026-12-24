-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1, Name: getDesc
    local v2, v3 = require(script.Parent.Cost)(p1);

    if v2 then
        return "Level Up Rental Bees (" .. require(game.ReplicatedStorage.NumberCommas)(v2.Amount) .. " Bricks 🧱)";
    end;

    return "Level Up Rental Bees (" .. v3 .. ")";
end;