-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: getMsg
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);

    if not ClientStatCache:Get() then
        return "error";
    end;

    local v1 = ClientStatCache:GetDailyTotal("Honey") - (ClientStatCache:GetDailyTotal("ChallengeHoney") or 0) - (ClientStatCache:GetDailyTotal({ "EggsReceived", "SysHoney" }) or 0);

    return "You\'ve made " .. require(game.ReplicatedStorage.NumberCommas)(v1) .. " Honey today", nil, true;
end;