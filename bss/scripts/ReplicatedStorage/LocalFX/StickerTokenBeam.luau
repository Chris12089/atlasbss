-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 5, Name: run
    local v2 = ((p1.EventId or 1) - 1) % 6 + 1;
    require(game.ReplicatedStorage.ParticleTools):MakeStickerGlob(p1.Pos[1], p1.Pos[2], 0.5, nil, 0.6, v2);
end;