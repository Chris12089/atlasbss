-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 9, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "No amount";
    end,

    UnitName = function(p2) -- Line: 15, Name: UnitName
        return "Hive Combos Discovered";
    end,

    Description = function(p3) -- Line: 21, Name: Description
        return "Discover " .. tostring(p3.Amount) .. " Hive Combos.";
    end,

    GetStat = function(p4, p5, p6) -- Line: 27, Name: GetStat
        if p6 then
            return 0;
        end;

        if p5 then
            p5 = p5.HiveCombos;
        end;

        local v7;

        if type(p5) == "table" then
            v7 = p5.Discovered;
        else
            v7 = false;
        end;

        return type(v7) == "table" and #v7 or 0;
    end,

    Fulfill = function(p8, p9) -- Line: 44, Name: Fulfill
    end
};