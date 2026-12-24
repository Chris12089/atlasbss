-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: getMsg
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if v1 then
        return "Earn 15 Badges to Enter the Badge Bearer\'s Guild " .. require(game.ReplicatedStorage.StatReqs).ProgressDescription(v1, {
            Type = "Earn Badges",
            Amount = 15
        }), nil, true;
    end;

    return "";
end;