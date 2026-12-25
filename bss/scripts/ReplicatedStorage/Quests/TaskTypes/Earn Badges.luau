-- Decompiled with Potassium's decompiler.

local u1 = require(game.ReplicatedStorage.StatReqs["Earn Badges"]);

return {
    Validate = function(p2) -- Line: 10, Name: Validate
        return true;
    end,

    UnitName = function(p3) -- Line: 18, Name: UnitName
        -- upvalues: u1 (copy)
        return u1.UnitName(p3);
    end,

    Description = function(p4, p5) -- Line: 24, Name: Description
        -- upvalues: u1 (copy)
        if p4.DescriptionOverride then
            return p4.DescriptionOverride;
        end;

        return u1.Description(p4);
    end,

    GetStat = function(p6, p7, p8) -- Line: 39, Name: GetStat
        return p8 and 0 or require(game.ReplicatedStorage.Badges).Count(p7, p6.Tier, p6.Set);
    end,

    Fulfill = function(p9, p10) -- Line: 54, Name: Fulfill
        print("full get badges not implemented");
    end
};