-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        return nil;
    end,

    Check = function(p2, p3) -- Line: 13, Name: Check
        if not (p3 and p2) then
            return false;
        end;

        local EquippedCollector = p3.EquippedCollector;

        if not EquippedCollector then
            return false;
        end;

        for _, v in ipairs(p2.Collectors or { p2.Collector }) do
            if v == EquippedCollector then
                return true;
            end;
        end;

        return false;
    end
};