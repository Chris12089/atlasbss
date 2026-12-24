-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: getMsg
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v2 = require(game.ReplicatedStorage.HoneycombFileTools).Count(v1.Honeycomb, {
        Gifted = true
    });

    if v2 <= 0 then
        return "Claim 1 Royal Jelly per Gifted Bee.";
    end;

    local v3;

    if v2 > 1 then
        v3 = v2 .. " Royal Jellies).";
    else
        v3 = v2 .. " Royal Jelly).";
    end;

    return "Claim 1 Royal Jelly per Gifted Bee (" .. v3;
end;