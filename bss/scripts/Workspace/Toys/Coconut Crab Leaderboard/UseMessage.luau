-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: getMsg
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local Score = require(game.ReplicatedStorage.ChallengeTools).GetScore(v1, "CoconutCrab", nil, nil, true);

    return "Your fastest Coconut Crab slaying: " .. require(game.ReplicatedStorage.TimeString)(Score), nil, true;
end;