-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1, Name: getDesc
    local Value = script.Parent.BrickBuyAmount.Value;
    local v2 = require(script.Parent.Cost)(p1);

    return "Buy " .. Value .. " Bricks (Cost: " .. require(game.ReplicatedStorage.NumberCommas)(v2.Amount) .. " Honey)";
end;