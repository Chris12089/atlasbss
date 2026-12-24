-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.NumberCommas);

return {
    Validate = function(p1) -- Line: 11, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "no lvl specified for task Complete Robo Party Rank";
    end,

    UnitName = function(p2) -- Line: 20, Name: UnitName
        return "Snowbear Level";
    end,

    Description = function(p3, p4) -- Line: 26, Name: Description
        local Amount = p3.Amount;
        local v5;

        if type(Amount) == "number" then
            v5 = "" .. Amount;
        else
            v5 = "" .. Amount(p4);
        end;

        return "Complete Rank " .. v5 .. " of your Robo Party Cake.";
    end,

    GetStat = function(p6, p7, p8) -- Line: 40, Name: GetStat
        if p8 then
            return 0;
        end;

        if not p7.MiscInfo.RoboInvasions then
            return 0;
        end;

        local RoboPartyInvasion = p7.MiscInfo.RoboInvasions.RoboPartyInvasion;

        return RoboPartyInvasion and (RoboPartyInvasion.MaxRank or 0) or 0;
    end,

    Fulfill = function(p9, p10) -- Line: 55, Name: Fulfill
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        local Stats = PlayerTools.GetStats(p10);

        if not Stats then
            return;
        end;

        if not Stats.MiscInfo.RoboInvasions then
            Stats.MiscInfo.RoboInvasions = {};
        end;

        local v11 = Stats.MiscInfo.RoboInvasions.RoboPartyInvasion or {
            Rank = 1,
            MaxRank = 0
        };
        v11.MaxRank = math.max(v11.MaxRank, p9.Amount);
        PlayerTools.CacheReset(p10);
    end
};