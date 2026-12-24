-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: getMsg
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v1 then
        return "";
    end;

    local QuestPoolCounts = v1.Totals.QuestPoolCounts;
    local v2;

    if QuestPoolCounts then
        v2 = QuestPoolCounts["Bucko Bee"];
    else
        v2 = nil;
    end;

    return "You\'ve completed " .. require(game.ReplicatedStorage.NumberCommas)(v2 or 0) .. " Bucko Bee Quests", nil, true;
end;