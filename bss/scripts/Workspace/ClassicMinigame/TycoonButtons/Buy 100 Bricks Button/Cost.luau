-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 15, Name: getCost
    if not p1 then
        return nil;
    end;

    if not p1.Transient then
        return nil;
    end;

    local RetroChallengeData = p1.Transient.RetroChallengeData;

    if not RetroChallengeData then
        return nil;
    end;

    local BricksBought = RetroChallengeData.BricksBought;

    return {
        Category = "Honey",
        Amount = require(game.ReplicatedStorage.RetroChallengeUtils).GetBrickCost(100, BricksBought)
    };
end;