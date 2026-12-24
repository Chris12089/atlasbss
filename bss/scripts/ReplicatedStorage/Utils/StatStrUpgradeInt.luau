-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 1, Name: append
    if p2.FromUpgrade and p2.FromUpgrade > 0 then
        local FromUpgrade = p2.FromUpgrade;
        local math_floor_ret = math.floor(p2.Value - p2.FromUpgrade);
        local math_floor_ret2 = math.floor(FromUpgrade);
        local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
        p1 = p1 .. " (" .. NumberCommas(math_floor_ret) .. "+" .. NumberCommas(math_floor_ret2) .. ")";
    end;

    return p1;
end;