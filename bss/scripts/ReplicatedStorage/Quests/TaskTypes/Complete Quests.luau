-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 6, Name: Validate
        return (p1.Amount ~= nil or p1.Name ~= nil) and true or p1.Pool ~= nil;
    end,

    UnitName = function(p2) -- Line: 10, Name: UnitName
        if p2.Name then
            return "\"" .. p2.Name .. "\"";
        end;

        return (not p2.Pool and "" or p2.Pool .. " ") .. "Quests";
    end,

    Description = function(p3) -- Line: 27, Name: Description
        if p3.Name then
            return "Complete \"" .. p3.Name .. "\".";
        end;

        local v4 = p3.Amount or 1;
        local v5 = "Complete " .. require(game.ReplicatedStorage.NumberCommas)(v4) .. " ";

        if p3.Pool then
            v5 = v5 .. p3.Pool .. " ";
        end;

        local v6 = v5 .. "Quest";

        if v4 > 1 then
            v6 = v6 .. "s";
        end;

        return v6 .. ".";
    end,

    GetStat = function(p7, p8) -- Line: 59, Name: GetStat
        if p7.Name then
            return require(game.ReplicatedStorage.Quests):FlaggedComplete(p7.Name, p8) and 1 or 0;
        end;

        local QuestPoolCounts = p8.Totals.QuestPoolCounts;

        if not QuestPoolCounts then
            QuestPoolCounts = {};
            p8.Totals.QuestPoolCount = QuestPoolCounts;
        end;

        if p7.Pool then
            return QuestPoolCounts[p7.Pool] or 0;
        end;

        local v9 = #p8.Quests.Completed;

        for _, v in pairs(QuestPoolCounts) do
            v9 = v9 + v;
        end;

        return v9;
    end,

    Fulfill = function(p10, p11) -- Line: 99, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p11);

        if not Stats then
            return;
        end;

        local Pool = p10.Pool;
        local v12 = not (Pool or p10.Name) and "Brown Bear" or Pool;

        if v12 then
            local QuestPoolCounts = Stats.Totals.QuestPoolCounts;

            if not QuestPoolCounts then
                QuestPoolCounts = {};
                Stats.Totals.QuestPoolCounts = QuestPoolCounts;
            end;

            QuestPoolCounts[v12] = (QuestPoolCounts[v12] or 1) + p10.Amount;
        end;

        require(game.ServerStorage.PlayerTools).CacheReset(p11, Stats);
    end
};