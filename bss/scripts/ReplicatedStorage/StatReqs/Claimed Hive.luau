-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        return "Claim a Hive";
    end,

    Check = function(p2, p3) -- Line: 13, Name: Check
        return p3.Transient and p3.Transient.ClaimedHive;
    end
};