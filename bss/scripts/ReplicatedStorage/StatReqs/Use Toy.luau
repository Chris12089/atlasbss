-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        local v2 = p1.Amount or 1;
        local v3 = "Use " .. p1.Toy .. " " .. tostring(v2) .. " Time";

        if v2 > 1 then
            v3 = v3 .. "s";
        end;

        return v3;
    end,

    Check = function(p4, p5) -- Line: 20, Name: Check
        local v6 = p4.Amount or 1;
        local v7 = p5.Totals.ToyUses[p4.Toy];

        if v7 then
            v7 = v6 <= v7;
        end;

        return v7;
    end
};