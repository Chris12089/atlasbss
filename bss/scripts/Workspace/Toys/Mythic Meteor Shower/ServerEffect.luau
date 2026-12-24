-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2
    if require(game.ServerStorage.PlayerTools).CheckIfRoboBearChallengeRoundIsRunning(p1) then
        return;
    end;

    require(game.ServerStorage.GameEffectsServer).Run({
        Type = "MythicMeteorShower",
        Player = p1
    });
end;