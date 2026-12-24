-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.MonsterTypes);

return {
    Validate = function(p1) -- Line: 12, Name: Validate
        return true;
    end,

    UnitName = function(p2) -- Line: 17, Name: UnitName
        return "Quests";
    end,

    Description = function(p3, p4) -- Line: 21, Name: Description
        local Tag = p3.Tag;
        local Amount = p3.Amount;

        if type(Amount) == "function" then
            Amount = Amount(p4);
        end;

        return "Complete " .. tostring(Amount) .. " \"" .. Tag .. "\" Quests in Robo Bear\'s Challenge.";
    end,

    GetStat = function(p5, p6, p7) -- Line: 36, Name: GetStat
        local RBC = p6.Totals.RBC;

        if not RBC then
            return 0;
        end;

        local QuestCompletions = RBC.QuestCompletions;

        return QuestCompletions and (QuestCompletions[p5.Tag] or 0) or 0;
    end,

    Fulfill = function(p8, p9) -- Line: 57, Name: Fulfill
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        local Stats = PlayerTools.GetStats(p9);

        if not Stats then
            return;
        end;

        local RBC = Stats.Totals.RBC;

        if not RBC then
            RBC = {};
            Stats.Totals.RBC = RBC;
        end;

        local QuestCompletions = RBC.QuestCompletions;

        if not QuestCompletions then
            QuestCompletions = {};
            Stats.Totals.RBC.QuestCompletions = QuestCompletions;
        end;

        local Amount = p8.Amount;

        if type(Amount) == "function" then
            Amount = Amount(Stats);
        end;

        QuestCompletions[p8.Tag] = (QuestCompletions[p8.Tag] or 0) + (Amount or 1);
        PlayerTools.CacheResetStat(p9, { "Totals", "RBC" }, {
            UpdateQuestMenu = true
        });
    end
};