-- Decompiled with Potassium's decompiler.

return {
    NegativeIsGood = true,
    Min = 0,
    Max = 1,

    Base = function(p1) -- Line: 6, Name: Base
        return 1;
    end,

    Description = function(p2, p3) -- Line: 10, Name: Description
        local v4 = 1 - p2.Value;
        local v5 = "";

        if p2.Op == "Mul" then
            v5 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(v4);
        else
            warn("invalid operator for PollenPreserved");
        end;

        local v6;

        if p3 then
            local v7 = v5 .. " Unique";

            if p3.Color then
                v6 = v7 .. " Instant " .. p3.Color .. " Conversion";
            elseif p3.Zone then
                v6 = v7 .. " Instant " .. p3.Zone .. " Conversion";
            elseif p3.Tag then
                v6 = v7 .. " Instant " .. p3.Tag .. " Conversion";
            else
                v6 = v7 .. " Instant Conversion";
            end;
        else
            v6 = v5 .. " Unique Instant Conversion";
        end;

        if p2.FromUpgrade and p2.FromUpgrade ~= 0 then
            local v8 = 1 - p2.FromUpgrade;
            local math_floor_ret = math.floor((1 - p2.Value / p2.FromUpgrade) * 100 + 0.5);
            local math_floor_ret2 = math.floor(v8 * 100 + 0.5);
            local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
            v6 = v6 .. " (" .. NumberCommas(math_floor_ret) .. "+" .. NumberCommas(math_floor_ret2) .. ")";
        end;

        return v6;
    end,

    Effect = function(p9, p10, p11, p12, p13) -- Line: 88, Name: Effect
    end
};