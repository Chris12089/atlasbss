-- Decompiled with Potassium's decompiler.

local StatReqs = require(game.ReplicatedStorage.StatReqs);

return {
    Validate = function(p1) -- Line: 8, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "No amount";
    end,

    UnitName = function(p2) -- Line: 14, Name: UnitName
        return "error";
    end,

    Description = function(p3) -- Line: 20, Name: Description
        -- upvalues: StatReqs (copy)
        return StatReqs.Desc(p3) .. ".";
    end,

    GetStat = function(p4, p5, p6) -- Line: 28, Name: GetStat
        return p6 and 0 or require(game.ReplicatedStorage.StatTools).GetDiscoveredGiftedTypesCount(p5);
    end,

    Fulfill = function(p7, p8) -- Line: 39, Name: Fulfill
        print("fulfill for Discover Gifted Bee Types not implemented");
    end
};