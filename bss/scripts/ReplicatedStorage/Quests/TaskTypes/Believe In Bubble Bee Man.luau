-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.EggTypes);

return {
    Validate = function(p1) -- Line: 5, Name: Validate
        return true;
    end,

    UnitName = function(p2) -- Line: 12, Name: UnitName
        return "Belive In Bubble Bee Man";
    end,

    Description = function(p3, p4) -- Line: 18, Name: Description
        return "Believe in Bubble Bee Man.";
    end,

    GetStat = function(p5, p6, p7) -- Line: 26, Name: GetStat
        return p7 and 0 or (require(game.ReplicatedStorage.StatTools).HasFlag(p6, "BeelieveInBBM") and 1 or 0);
    end,

    Fulfill = function(p8, p9) -- Line: 41, Name: Fulfill
        require(game.ServerStorage.PlayerTools).SetFlag(p9, "BeelieveInBBM");
    end
};