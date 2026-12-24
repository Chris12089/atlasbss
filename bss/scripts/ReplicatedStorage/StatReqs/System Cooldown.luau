-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 5, Name: Description
        return "";
    end,

    Check = function(p2, p3) -- Line: 9, Name: Check
        return require(game.ReplicatedStorage.StatTools).CheckCooldown(p3, p2.Tag, p2.Length);
    end
};