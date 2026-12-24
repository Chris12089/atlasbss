-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.EggTypes);
require(game.ReplicatedStorage.NumberCommas);

return {
    Validate = function(p1) -- Line: 8, Name: Validate
        return true;
    end,

    UnitName = function(p2) -- Line: 18, Name: UnitName
        return "Items";
    end,

    Description = function(p3, p4) -- Line: 26, Name: Description
        local v5 = p3.Amount or 1;

        return v5 == 1 and "Purchase 1 Offer from Bee Bear\'s Catalog." or "Purchase " .. v5 .. " Offers from Bee Bear\'s Catalog.";
    end,

    GetStat = function(p6, p7, p8) -- Line: 38, Name: GetStat
        if p8 then
            return 0;
        end;

        local BundleTypes = require(game.ReplicatedStorage.BundleTypes);
        local XMAS_SORTED_LIST_26 = BundleTypes.XMAS_SORTED_LIST_26;

        if not BundleTypes.PlayerStatsCounts(p7) then
            return 0;
        end;

        local v9 = 0;

        for _, v in ipairs(XMAS_SORTED_LIST_26) do
            local v10 = BundleTypes.Get(v);

            if not v10 then
                error("no bundle named " .. v);
            end;

            local v11 = v10:PlayerStatsToCount(p7);

            if v11 and v11 > 0 then
                v9 = v9 + 1;
            end;
        end;

        return v9;
    end,

    Fulfill = function(p12, p13) -- Line: 101, Name: Fulfill
        print("fulfill not implemented for Puchase Bee Bear\'s Catalog Items");
    end
};