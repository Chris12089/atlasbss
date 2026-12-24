-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 7, Name: Description
        return "";
    end,

    Check = function(p2, p3) -- Line: 11, Name: Check
        return require(game.ReplicatedStorage.HoneycombFileTools).Count(p3.Honeycomb, p2) < p2.Amount;
    end
};