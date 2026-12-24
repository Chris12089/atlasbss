-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 7, Name: Description
        return "Obtain " .. p1.BeeType .. " Bee";
    end,

    Check = function(p2, p3) -- Line: 11, Name: Check
        return require(game.ReplicatedStorage.StatTools).HasEventBee(p3, p2.BeeType);
    end
};