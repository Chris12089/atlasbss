-- Decompiled with Potassium's decompiler.

return {
    Validate = function(p1) -- Line: 5, Name: Validate
        if p1.Amount then
            return true;
        end;

        return false, "No amount";
    end,

    UnitName = function(p2) -- Line: 11, Name: UnitName
        return "Honey";
    end,

    Description = function(p3, p4) -- Line: 15, Name: Description
        local Amount = p3.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(p4);
        end;

        return "Make " .. require(game.ReplicatedStorage.NumberCommas)(Amount) .. " Honey.";
    end,

    GetStat = function(p5, p6) -- Line: 24, Name: GetStat
        local v7;

        if p5.Farmed then
            if p5.Challenge then
                v7 = p6.Totals.ChallengeHoney or 0;
            else
                v7 = p6.Totals.FarmedHoney or 0;
            end;
        else
            v7 = p6.Totals.Honey or 0;
        end;

        if not p5.Challenge then
            v7 = v7 - (p6.Totals.ChallengeHoney or 0);
        end;

        return v7;
    end,

    Fulfill = function(p8, p9) -- Line: 52, Name: Fulfill
        local v10 = {
            Category = "Honey",
            Alert = true,
            Source = "Fulfillment",
            Amount = p8.Amount
        };
        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p9);
        require(game.ReplicatedStorage.ItemPackages).Give(v10, Stats, p9);
    end
};