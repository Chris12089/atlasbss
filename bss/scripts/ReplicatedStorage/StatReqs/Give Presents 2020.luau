-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        local v2 = "Give " .. tostring(p1.Amount) .. " Presents";

        if p1.Amount > 1 then
            v2 = v2 .. "s";
        end;

        return v2;
    end,

    Check = function(p3, p4) -- Line: 18, Name: Check
        return (p4.Totals.PresentsGiven2020 or 0) >= p3.Amount;
    end
};