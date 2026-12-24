-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.MonsterTypes);

return {
    Validate = function(p1) -- Line: 14, Name: Validate
        return true;
    end,

    UnitName = function(p2) -- Line: 27, Name: UnitName
        return "Damage";
    end,

    Description = function(p3, p4) -- Line: 32, Name: Description
        local Amount = p3.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(p4);
        end;

        return "Reach " .. require(game.ReplicatedStorage.NumberCommas)(Amount) .. " Damage Dealt to a Single Puffshroom.";
    end,

    GetStat = function(p5, p6, p7) -- Line: 45, Name: GetStat
        return p7 and 0 or require(game.ReplicatedStorage.ChallengeTools).GetScore(p6, "DmgToAPuffshroom");
    end,

    Fulfill = function(p8, p9) -- Line: 62, Name: Fulfill
        local Stats = require(game.ServerStorage.PlayerTools).GetStats(p9);

        if not Stats then
            return;
        end;

        require(game.ReplicatedStorage.ChallengeTools).RegisterScore(Stats, "DmgToAPuffshroom", p8.Amount);
    end
};