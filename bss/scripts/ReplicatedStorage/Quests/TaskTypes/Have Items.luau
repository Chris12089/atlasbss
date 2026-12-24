-- Decompiled with Potassium's decompiler.

local EggTypes = require(game.ReplicatedStorage.EggTypes);
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

return {
    Validate = function(p1) -- Line: 10, Name: Validate
        if not p1.Amount then
            return false, "no amount specified for have item task";
        end;

        if p1.Item then
            return true;
        end;

        return false, "no item specified for have item task";
    end,

    UnitName = function(p2) -- Line: 20, Name: UnitName
        -- upvalues: EggTypes (copy)
        return EggTypes.Get(p2.Item).PluralDisplayName;
    end,

    Description = function(p3, p4) -- Line: 28, Name: Description
        -- upvalues: EggTypes (copy), NumberCommas (copy)
        if p3.DescriptionOverride then
            return p3.DescriptionOverride;
        end;

        EggTypes.Get(p3.Item);
        local Amount = p3.Amount;

        if type(Amount) == "function" then
            Amount = Amount(p4);
        end;

        local v5 = EggTypes.Get(p3.Item);

        if Amount == 1 then
            return "Obtain 1 " .. v5.DisplayName .. ".";
        end;

        return "Obtain " .. NumberCommas(Amount) .. " " .. v5.PluralDisplayName .. ".";
    end,

    GetStat = function(p6, p7, p8) -- Line: 56, Name: GetStat
        return p8 and 0 or (p7.Eggs[p6.Item] or 0);
    end,

    Fulfill = function(p9, p10) -- Line: 67, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p10);

        if not Stats then
            return;
        end;

        local Amount = p9.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(Stats);
        end;

        local v11 = {
            Category = "Eggs",
            Type = p9.Item,
            Amount = Amount
        };
        require(game.ReplicatedStorage.ItemPackages).Give(v11, Stats, p10);
    end
};