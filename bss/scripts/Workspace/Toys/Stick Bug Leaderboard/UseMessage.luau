-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: getMsg
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v1 then
        return "";
    end;

    local v2 = require(game.ReplicatedStorage.ChallengeTools).GetScore(v1, "StickBug", nil, nil) or 0;

    return "Your Highscore: " .. require(game.ReplicatedStorage.NumberCommas)(v2), nil, true;
end;