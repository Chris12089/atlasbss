-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.EggTypes);
require(game.ReplicatedStorage.NumberCommas);

return {
    Validate = function(p1) -- Line: 9, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "no amount specified for equip beequip";
    end,

    UnitName = function(p2) -- Line: 18, Name: UnitName
        return "Beequips";
    end,

    Description = function(p3, p4) -- Line: 24, Name: Description
        local Amount = p3.Amount;
        local v5;

        if type(Amount) == "number" then
            v5 = "" .. Amount;
        else
            v5 = "" .. Amount(p4);
        end;

        return v5 == 1 and "Equip a Beequip to a Bee." or "Equip " .. v5 .. " Beequips to Bees in your Hive.";
    end,

    GetStat = function(p6, p7, p8) -- Line: 42, Name: GetStat
        return p8 and 0 or require(game.ReplicatedStorage.Beequips).CountEquipped(p7);
    end,

    Fulfill = function(p9, p10) -- Line: 58, Name: Fulfill
        print("fulfill not implemented for task type Equip Beequips");
    end
};