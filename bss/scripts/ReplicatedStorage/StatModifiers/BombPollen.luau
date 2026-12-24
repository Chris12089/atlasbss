-- Decompiled with Potassium's decompiler.

return {
    Base = function(p1) -- Line: 5, Name: Base
        return 1;
    end,

    Description = function(p2, p3) -- Line: 7, Name: Description
        local Value = p2.Value;
        local v4 = "";
        local v5 = nil;

        if p2.Op == "Add" then
            v4 = v4 .. "+" .. math.floor(Value * 100) .. "%";
            v5 = Value < 0;
        elseif p2.Op == "Mul" then
            v4 = v4 .. "x" .. Value;

            if Value < 1 then
                v5 = true;
            else
                v5 = false;
            end;
        end;

        local v6;

        if p3 and p3.Color then
            v6 = v4 .. " " .. p3.Color .. " Bomb Pollen";
        else
            v6 = v4 .. " Bomb Pollen";
        end;

        return require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v6, p2), v5;
    end,

    Effect = function(p7, p8, p9, p10, p11) -- Line: 43, Name: Effect
    end
};