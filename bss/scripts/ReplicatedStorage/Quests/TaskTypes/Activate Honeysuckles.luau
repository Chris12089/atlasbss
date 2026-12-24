-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.EggTypes);
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

return {
    Validate = function(p1) -- Line: 8, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "no amount specified for activate honeysuckles task";
    end,

    UnitName = function(p2) -- Line: 17, Name: UnitName
        return p2.Item .. " Uses";
    end,

    Description = function(p3, p4) -- Line: 25, Name: Description
        -- upvalues: NumberCommas (copy)
        local Amount = p3.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(p4);
        end;

        local v5 = "Use " .. NumberCommas(Amount) .. " Honeysuckle";

        if Amount > 1 then
            v5 = v5 .. "s";
        end;

        return v5 .. ".";
    end,

    GetStat = function(p6, p7) -- Line: 52, Name: GetStat
        return p7.Totals.HoneysuckleUses or 0;
    end,

    Fulfill = function(p8, p9) -- Line: 59, Name: Fulfill
        if not require(game.ServerStorage.PlayerStatManager).GetStats(p9) then
            return;
        end;

        local Amount = p8.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(require(game.ServerStorage.PlayerTools).GetStats(p9));
        end;

        require(game.ServerStorage.PlayerTools).IncrementTotal(p9, "HoneysuckleUses", Amount, true);
    end
};