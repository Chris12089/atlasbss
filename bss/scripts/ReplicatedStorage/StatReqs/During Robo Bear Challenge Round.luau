-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        return "n/a";
    end,

    Check = function(p2, p3) -- Line: 12, Name: Check
        return require(game.ReplicatedStorage.StatTools).CheckIfRoboBearChallengeRoundIsRunning(p3);
    end
};