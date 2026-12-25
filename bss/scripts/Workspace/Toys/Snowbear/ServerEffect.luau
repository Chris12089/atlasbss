-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 3
    local WorldPosition = script.Parent.Platform.SnowbearSpawnPos.WorldPosition;
    require(game.ServerStorage.SnowBears).SpawnForPlayer(p1, WorldPosition);
end;