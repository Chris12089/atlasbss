-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 25, Name: getCost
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

    local UnlockedBeeCount = RetroChallengeData.UnlockedBeeCount;

    if UnlockedBeeCount >= 50 then
        return nil;
    end;

    local v2 = (5 + UnlockedBeeCount * 5 + math.pow(UnlockedBeeCount, 1.25) * 5) / 5;

    return {
        Category = "Eggs",
        Type = "Brick",
        Amount = math.ceil(v2) * 5
    };
end;