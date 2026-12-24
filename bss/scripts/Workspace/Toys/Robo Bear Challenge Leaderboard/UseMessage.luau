-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: getMsg
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v1 then
        return "";
    end;

    local RoboChallenges = v1.RoboChallenges;
    local v2 = RoboChallenges and (RoboChallenges.HighestScore or 0) or 0;

    return "Your highest score in Robo Bear\'s Challenge: " .. require(game.ReplicatedStorage.NumberCommas)(v2), nil, true;
end;