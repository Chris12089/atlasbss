-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 6, Name: Validate
        return true;
    end,

    UnitName = function(p2) -- Line: 13, Name: UnitName
        return p2.UnitName;
    end,

    Description = function(p3, p4) -- Line: 19, Name: Description
        return p3.Description;
    end,

    GetStat = function(p5, p6, p7) -- Line: 26, Name: GetStat
        if p7 then
            return 0;
        end;

        local v8 = p5.Flags or { p5.Flag };

        return require(game.ReplicatedStorage.StatTools).HasFlags(p6, v8) and 1 or 0;
    end,

    Fulfill = function(p9, p10) -- Line: 54, Name: Fulfill
        local v11 = p9.Flags or { p9.Flag };
        require(game.ServerStorage.PlayerTools).SetFlags(p10, v11);
    end
};