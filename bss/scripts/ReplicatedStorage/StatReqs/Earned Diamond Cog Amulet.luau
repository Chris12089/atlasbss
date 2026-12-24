-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        return "Earn a Diamond Cog Amulet";
    end,

    Check = function(p2, p3) -- Line: 11, Name: Check
        local RoboChallengeLog = require(game.ReplicatedStorage.StatTools).GetRoboChallengeLog(p3);

        if RoboChallengeLog then
            return (RoboChallengeLog.HighestRound or 0) >= 20;
        end;

        return false;
    end
};