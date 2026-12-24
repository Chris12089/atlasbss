-- Decompiled with Potassium's decompiler.

return function() -- Line: 2, Name: getMsg
    local DailyTotal = require(game.ReplicatedStorage.ClientStatCache):GetDailyTotal({ "Pollen", "Colors", "White" });
    local v1 = require(game.ReplicatedStorage.NumberCommas)(DailyTotal);
    local _, v2 = require(game.ReplicatedStorage.OsDay)();
    require(game.ReplicatedStorage.TimeString)(v2);

    return "You\'ve collected " .. v1 .. " White Pollen today", nil, true;
end;