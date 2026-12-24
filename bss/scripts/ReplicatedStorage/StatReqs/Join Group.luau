-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        return "Join the Group \"" .. p1.Group .. "\"";
    end,

    Check = function(p2, p3) -- Line: 12, Name: Check
        return require(game.ReplicatedStorage.Groups).PlayerIsIn(p2.Group, p3);
    end
};