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
        return "error";
    end,

    Description = function(p3) -- Line: 20, Name: Description
        local Amount = p3.Amount;

        if p3.Level then
            if Amount == 1 then
                return "Raise a Bee to Level " .. p3.Level .. ".";
            end;

            return "Raise " .. Amount .. " Bees to Level " .. p3.Level .. ".";
        end;

        if p3.BeeType then
            if Amount == 1 then
                return "Obtain a " .. p3.BeeType .. " Bee.";
            end;

            return "Obtain " .. Amount .. " " .. p3.BeeType .. " Bees.";
        end;

        if not p3.Color then
            return "Obtain " .. Amount .. " Bees.";
        end;

        if Amount == 1 then
            return "Obtain a " .. p3.Color .. " Bee.";
        end;

        return "Obtain " .. Amount .. " " .. p3.Color .. " Bees.";
    end,

    GetStat = function(p4, p5, p6) -- Line: 46, Name: GetStat
        -- upvalues: HoneycombFileTools (copy)
        return p6 and 0 or HoneycombFileTools.Count(p5.Honeycomb, p4);
    end,

    Fulfill = function(p7, p8) -- Line: 54, Name: Fulfill
        print("fulfill for Have Bees not implemented");
    end
};