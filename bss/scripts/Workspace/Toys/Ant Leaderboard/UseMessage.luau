-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: getMsg
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v1 then
        return "";
    end;

    local Score = require(game.ReplicatedStorage.ChallengeTools).GetScore(v1, "AntChallenge");

    return "Your Highscore: " .. require(game.ReplicatedStorage.NumberCommas)(Score), nil, true;
end;