-- Decompiled with Potassium's decompiler.

return function() -- Line: 3, Name: getMsg
    if require(game.ReplicatedStorage.ClientStatTools).CheckIfRoboBearChallengeRoundIsRunning() then
        return "You Can\'t Use This During a Robo Bear Challenge Round", "Red", true, true;
    end;

    return "Summon a Mythic Meteor Shower";
end;