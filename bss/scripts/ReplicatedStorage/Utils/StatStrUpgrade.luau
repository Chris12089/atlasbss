-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 1, Name: append
    if p2.FromUpgrade and p2.FromUpgrade > 0 then
        local v3 = p2.Value - p2.FromUpgrade;
        local FromUpgrade = p2.FromUpgrade;

        if p2.Op == "Add" then
            local math_floor_ret = math.floor(v3 * 100 + 0.5);
            local math_floor_ret2 = math.floor(FromUpgrade * 100 + 0.5);
            local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

            return p1 .. " (" .. NumberCommas(math_floor_ret) .. "+" .. NumberCommas(math_floor_ret2) .. ")";
        end;

        if p2.Op == "Mul" then
            p1 = p1 .. " (" .. v3 .. "+" .. FromUpgrade .. ")";
        end;
    end;

    return p1;
end;