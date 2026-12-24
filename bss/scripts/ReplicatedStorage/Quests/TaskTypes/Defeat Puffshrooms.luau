-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.MonsterTypes);

return {
    Validate = function(p1) -- Line: 14, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "No amount";
    end,

    UnitName = function(p2) -- Line: 29, Name: UnitName
        return "Puffshrooms";
    end,

    Description = function(p3, p4) -- Line: 35, Name: Description
        local Zone = p3.Zone;
        local Rarity = p3.Rarity;
        local Level = p3.Level;
        local Amount = p3.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(p4);
        end;

        local v5 = "Pop " .. require(game.ReplicatedStorage.NumberCommas)(Amount) .. " ";

        if Level ~= nil then
            v5 = v5 .. "Level " .. tostring(Level) .. "+ ";
        end;

        if Rarity then
            v5 = v5 .. Rarity .. " ";
        end;

        local v6 = v5 .. "Puffshroom";

        if Amount > 1 then
            v6 = v6 .. "s";
        end;

        if Zone ~= nil then
            v6 = v6 .. " in the " .. Zone;
        end;

        return v6 .. ".";
    end,

    GetStat = function(p7, p8) -- Line: 127, Name: GetStat
        local StatTools = require(game.ReplicatedStorage.StatTools);
        local Zone = p7.Zone;
        local Rarity = p7.Rarity;
        local Level = p7.Level;

        if Zone then
            return StatTools.GetShroomZoneCount(p8, Zone, Rarity);
        end;

        if Rarity then
            return StatTools.GetShroomRarityCount(p8, Rarity);
        end;

        if Level then
            return StatTools.GetShroomLevelCount(p8, Level);
        end;

        return StatTools.GetTotalShroomCount(p8);
    end,

    GetServerStat = function(p9) -- Line: 160, Name: GetServerStat
    end,

    GetGroupStat = function(p10, p11) -- Line: 170, Name: GetGroupStat
    end,

    Fulfill = function(p12, p13) -- Line: 177, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerTools).GetStats(p13);

        if not Stats then
            return;
        end;

        require(game.ReplicatedStorage.StatTools).IncrementShroomTotal(Stats, p12.Level, p12.Rarity, p12.Zone, p12.Amount);
        require(game.ServerStorage.PlayerTools).CacheReset(p13);
    end
};