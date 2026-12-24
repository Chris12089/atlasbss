-- Decompiled with Potassium's decompiler.

return function() -- Line: 3
    local v1 = require(game.ReplicatedStorage.OsTime)() - 18000;
    local math_floor_ret = math.floor(v1 / 86400);

    return math_floor_ret, 86400 - (v1 - math_floor_ret * 86400);
end;