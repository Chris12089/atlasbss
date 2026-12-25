-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 17, Name: Validate
        if p1.Amount or p1.Combo then
            return true;
        end;

        return false, "No amount";
    end,

    UnitName = function(p2) -- Line: 23, Name: UnitName
        return "Hive Combos Discovered";
    end,

    Description = function(p3) -- Line: 29, Name: Description
        if not p3.Combo then
            return p3.Amount == 1 and "Discover a Hive Combo." or "Discover " .. tostring(p3.Amount) .. " Hive Combos.";
        end;

        local v4 = tostring(p3.ComboName or p3.Combo);

        return "Discover " .. (v4:sub(1, 4) == "The " and "" or "the ") .. "\"" .. v4 .. "\" Hive Combo.";
    end,

    GetGoal = function(p5, p6) -- Line: 45, Name: GetGoal
        return p5.Combo and 1 or p5.Amount;
    end,

    GetStat = function(p7, p8, p9) -- Line: 57, Name: GetStat
        if p9 then
            return 0;
        end;

        if p8 then
            p8 = p8.HiveCombos;
        end;

        local v10;

        if type(p8) == "table" then
            v10 = p8.Discovered;
        else
            v10 = false;
        end;

        return type(v10) == "table" and (p7.Combo and (table.find(v10, p7.Combo) and 1 or 0) or #v10) or 0;
    end,

    Fulfill = function(p11, p12) -- Line: 79, Name: Fulfill
    end
};