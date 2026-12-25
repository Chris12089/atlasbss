-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 4
    local XmasTreeTools = require(game.ReplicatedStorage.XmasTreeTools);
    local PlayerTools = require(game.ServerStorage.PlayerTools);
    local Stats = PlayerTools.GetStats(p1);
    XmasTreeTools.GiveStatsOrnament(Stats, "Snowman");
    XmasTreeTools.GiveStatsOrnament(Stats, "Honey Jar");
    XmasTreeTools.GiveStatsOrnament(Stats, "Boxing Glove");
    PlayerTools.CacheReset(p1);
end;