-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.MonsterTypes);

return {
    Validate = function(p1) -- Line: 12, Name: Validate
        return true;
    end,

    UnitName = function(p2) -- Line: 17, Name: UnitName
        return "Bees";
    end,

    Description = function(p3, p4) -- Line: 21, Name: Description
        local Amount = p3.Amount;

        if type(Amount) == "function" then
            Amount = Amount(p4);
        end;

        if Amount == 1 then
            return "Choose a " .. p3.Rarity .. " Bee in Robo Bear\'s Challenge.";
        end;

        return "Choose " .. tostring(Amount) .. " " .. p3.Rarity .. " Bees in Robo Bear\'s Challenge.";
    end,

    GetStat = function(p5, p6, p7) -- Line: 48, Name: GetStat
        local RBC = p6.Totals.RBC;

        if not RBC then
            return 0;
        end;

        local BeeRaritiesChosen = RBC.BeeRaritiesChosen;

        return BeeRaritiesChosen and (BeeRaritiesChosen[p5.Rarity] or 0) or 0;
    end,

    Fulfill = function(p8, p9) -- Line: 71, Name: Fulfill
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

        local BeeRaritiesChosen = RBC.BeeRaritiesChosen;

        if not BeeRaritiesChosen then
            BeeRaritiesChosen = {};
            Stats.Totals.RBC.BeeRaritiesChosen = BeeRaritiesChosen;
        end;

        local Amount = p8.Amount;

        if type(Amount) == "function" then
            Amount = Amount(Stats);
        end;

        BeeRaritiesChosen[p8.Rarity] = (BeeRaritiesChosen[p8.Rarity] or 0) + (Amount or 1);
        PlayerTools.CacheResetStat(p9, { "Totals", "RBC" }, {
            UpdateQuestMenu = true
        });
    end
};