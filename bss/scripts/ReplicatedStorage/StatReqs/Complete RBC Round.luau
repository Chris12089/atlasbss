-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 6, Name: Description
        return "Complete Round " .. p1.Round .. " in Robo Bear\'s Challenge";
    end,

    Check = function(p2, p3) -- Line: 11, Name: Check
        local RoboChallengeLog = require(game.ReplicatedStorage.StatTools).GetRoboChallengeLog(p3);

        if RoboChallengeLog then
            return (RoboChallengeLog.HighestRound or 0) >= p2.Round;
        end;

        return false;
    end
};