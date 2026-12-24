-- Decompiled with Potassium's decompiler.

return function() -- Line: 3, Name: getMsg
    local LocalNectarCondenser = require(game.ReplicatedStorage.LocalNectarCondenser);
    local v1, v2 = require(game.ReplicatedStorage.ClientStatTools).CheckCooldown("NectarCondenser", LocalNectarCondenser.USE_COOLDOWN);

    if v1 then
        return "Inspect the Nectar Condenser", "Blue", false;
    end;

    local v3 = require(game.ReplicatedStorage.OsTime)() - v2;
    local v4 = LocalNectarCondenser.USE_COOLDOWN - v3;

    return "Inspect the Nectar Condenser (" .. require(game.ReplicatedStorage.TimeString)((math.ceil(v4))) .. ")", "Red", true, true;
end;