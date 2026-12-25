-- Decompiled with Potassium's decompiler.

local EggTypes = require(game.ReplicatedStorage.EggTypes);
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

return {
    Validate = function(p1) -- Line: 8, Name: Validate
        if not p1.Amount then
            return false, "no amount specified for use item task";
        end;

        if p1.Item then
            return true;
        end;

        return false, "no item specified for use item task";
    end,

    UnitName = function(p2) -- Line: 18, Name: UnitName
        return p2.Item .. " Uses";
    end,

    Description = function(p3, p4) -- Line: 26, Name: Description
        -- upvalues: EggTypes (copy), NumberCommas (copy)
        if p3.DescriptionOverride then
            return p3.DescriptionOverride;
        end;

        local v5 = EggTypes.Get(p3.Item);
        local Amount = p3.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(p4);
        end;

        local v6 = NumberCommas("" .. Amount);

        if v5.TreatValue then
            local v7 = "Feed";
            local v8;

            if Amount == 1 then
                v8 = v7 .. " 1 " .. v5.DisplayName;
            else
                v8 = v7 .. " " .. v6 .. " " .. v5.PluralDisplayName;
            end;

            return v8 .. " to your Bees.";
        end;

        local v9 = "Use";
        local v10;

        if Amount == 1 then
            v10 = v9 .. " 1 " .. v5.DisplayName;
        else
            v10 = v9 .. " " .. v6 .. " " .. v5.PluralDisplayName;
        end;

        return v10 .. ".";
    end,

    GetStat = function(p11, p12) -- Line: 77, Name: GetStat
        return p12.Totals.EggUses[p11.Item] or 0;
    end,

    Fulfill = function(p13, p14) -- Line: 86, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p14);

        if not Stats then
            return;
        end;

        local v15 = Stats.Totals.EggUses[p13.Item] or 0;
        local Amount = p13.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(require(game.ServerStorage.PlayerTools).GetStats(p14));
        end;

        Stats.Totals.EggUses[p13.Item] = v15 + Amount;
    end
};