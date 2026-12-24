-- Decompiled with Potassium's decompiler.

local HoneycombFileTools = require(game.ReplicatedStorage.HoneycombFileTools);

return {
    Validate = function(p1) -- Line: 8, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "No amount";
    end,

    UnitName = function(p2) -- Line: 14, Name: UnitName
        return "Gifted Bee Types";
    end,

    Description = function(p3) -- Line: 20, Name: Description
        local v4 = "Obtain " .. p3.Amount .. " Gifted Bee Type";

        if p3.Amount > 1 then
            v4 = v4 .. "s";
        end;

        return v4 .. ".";
    end,

    GetStat = function(p5, p6, p7) -- Line: 28, Name: GetStat
        -- upvalues: HoneycombFileTools (copy)
        return p7 and 0 or HoneycombFileTools.CountUniqueGifteds(p6.Honeycomb);
    end,

    Fulfill = function(p8, p9) -- Line: 36, Name: Fulfill
        print("fulfill for Have Gifted Types not implemented");
    end
};