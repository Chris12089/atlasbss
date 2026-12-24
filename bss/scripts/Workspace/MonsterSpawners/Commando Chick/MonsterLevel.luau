-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2
    local PlayerTools = require(game.ServerStorage.PlayerTools);
    local v2 = PlayerTools.ModelToPlayer(p1);
    local v3 = PlayerTools.GetStats(v2).Totals.Kills["Commando Chick"] or 0;

    if v3 < 2 then
        return 3;
    end;

    local v4 = 1;
    local v5 = 3;

    while v3 > 0 do
        v3 = v3 - v4;

        if v3 < 0 then
            break;
        end;

        v5 = v5 + 1;
        v4 = v4 + 0.75;
    end;

    return math.clamp(v5, 1, 25);
end;