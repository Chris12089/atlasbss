-- Decompiled with Potassium's decompiler.

local u1 = { 10, 20, 40, 50, 70, 90, 110, 130, 150, 200, 250, 300, 350, 400, 450, 500, 550, 600, 650, 700, 750, 800, 850, 1000 };

return function(p2) -- Line: 88, Name: getCost
    -- upvalues: u1 (copy)
    if not p2 then
        return nil;
    end;

    if not p2.Transient then
        return nil;
    end;

    local RetroChallengeData = p2.Transient.RetroChallengeData;

    if not RetroChallengeData then
        return nil;
    end;

    if not RetroChallengeData.RentalBeeCount or RetroChallengeData.RentalBeeCount <= 0 then
        return nil, "No Rental Bees";
    end;

    local RentalBeeLevel = RetroChallengeData.RentalBeeLevel;

    if RentalBeeLevel >= 25 then
        return nil, "Max Lvl Unlocked";
    end;

    return {
        Category = "Eggs",
        Type = "Brick",
        Amount = u1[math.min(RentalBeeLevel, #u1)]
    };
end;