-- Decompiled with Potassium's decompiler.

local u1 = -1;

return function() -- Line: 5, Name: getMsg
    -- upvalues: u1 (ref)
    local os_clock_ret = os.clock();
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);

    if os_clock_ret - u1 > 2 then
        u1 = os_clock_ret;
        ClientStatCache:Update();
    end;

    local v2 = ClientStatCache:Get();

    if not v2 then
        return "";
    end;

    local Score = require(game.ReplicatedStorage.ChallengeTools).GetScore(v2, "DmgToAPuffshroom");

    return "The most damage you\'ve done to a single Puffshroom is " .. require(game.ReplicatedStorage.NumberCommas)(Score), nil, true;
end;