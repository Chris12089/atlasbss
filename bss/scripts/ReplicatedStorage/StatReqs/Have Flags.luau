-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        return nil;
    end,

    Check = function(p2, p3) -- Line: 11, Name: Check
        return require(game.ReplicatedStorage.StatTools).HasFlags(p3, p2.Flags);
    end
};