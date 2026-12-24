-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.MonsterTypes);
local NumberCommas = require(game.ReplicatedStorage.NumberCommas);

return {
    Validate = function(p1) -- Line: 8, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "no amount specified for token collection task";
    end,

    UnitName = function(p2) -- Line: 17, Name: UnitName
        return (not p2.Tag and "" or p2.Tag) .. " Tokens";
    end,

    Description = function(p3, p4) -- Line: 31, Name: Description
        -- upvalues: NumberCommas (copy)
        if p3.Description and type(p3.Description) == "string" then
            return p3.Description;
        end;

        local Amount = p3.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(p4);
        end;

        local v5 = "Collect " .. NumberCommas(Amount);
        local v6;

        if p3.DisplayAsFrom then
            local v7 = v5 .. " Token";

            if Amount > 1 then
                v7 = v7 .. "s";
            end;

            local DisplayAsFrom = p3.DisplayAsFrom;

            if type(DisplayAsFrom) == "boolean" then
                if p3.Tag then
                    DisplayAsFrom = p3.Tag;
                elseif p3.Tags then
                    DisplayAsFrom = p3.Tags[1];
                end;
            end;

            v6 = v7 .. " from " .. DisplayAsFrom;
        else
            if p3.Tag then
                v5 = v5 .. " " .. p3.Tag;
            end;

            v6 = v5 .. " Token";

            if Amount > 1 then
                v6 = v6 .. "s";
            end;
        end;

        return v6 .. ".";
    end,

    GetStat = function(p8, p9) -- Line: 85, Name: GetStat
        local Collectibles = p9.Totals.Collectibles;

        if not Collectibles then
            return 0;
        end;

        if p8.Tag then
            return Collectibles[p8.Tag] or 0;
        end;

        if not p8.Tags then
            return Collectibles.All or 0;
        end;

        local v10 = 0;

        for _, v in ipairs(p8.Tags) do
            v10 = v10 + (Collectibles[v] or 0);
        end;

        return v10;
    end,

    Fulfill = function(p11, p12) -- Line: 118, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p12);

        if not Stats then
            return;
        end;

        local Collectibles = Stats.Totals.Collectibles;
        local v13 = {};

        if not Collectibles then
            Collectibles = {};
            Stats.Totals.Collectibles = Collectibles;
        end;

        local v14 = Collectibles.All or 0;
        local Amount = p11.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(Stats);
        end;

        local v15 = v14 + Amount;
        Collectibles.All = v15;
        v13.All = v15;
        local Tag = p11.Tag;

        if not Tag and p11.Tags then
            Tag = p11.Tags[1];
        end;

        if Tag then
            local v16 = (Collectibles[Tag] or 0) + Amount;
            Collectibles[Tag] = v16;
            v13[Tag] = v16;
        end;

        require(game.ReplicatedStorage.Events).ServerCall("ServerAbilityTokenEvent", p12, v13);
    end
};