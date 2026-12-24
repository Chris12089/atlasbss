-- Decompiled with Potassium's decompiler.

local EggTypes = require(game.ReplicatedStorage.EggTypes);
require(game.ReplicatedStorage.NumberCommas);

return {
    Validate = function(p1) -- Line: 9, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "no amount specified for have item task";
    end,

    UnitName = function(p2) -- Line: 18, Name: UnitName
        return "Ornaments";
    end,

    Description = function(p3, p4) -- Line: 24, Name: Description
        -- upvalues: EggTypes (copy)
        EggTypes.Get(p3.Item);
        local Amount = p3.Amount;
        local v5;

        if type(Amount) == "number" then
            v5 = "" .. Amount;
        else
            v5 = "" .. Amount(p4);
        end;

        return v5 == 1 and "Put 1 Ornament on the Beesmas Tree." or "Put " .. v5 .. " Ornaments on the Beesmas Tree.";
    end,

    GetStat = function(p6, p7, p8) -- Line: 45, Name: GetStat
        return p8 and 0 or require(game.ReplicatedStorage.XmasTreeTools).CountStatsOrnaments(p7);
    end,

    Fulfill = function(p9, p10) -- Line: 56, Name: Fulfill
        print("fulfill not implemented for task type Have Ornaments");
    end
};