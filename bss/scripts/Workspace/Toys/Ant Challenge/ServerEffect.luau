-- Decompiled with Potassium's decompiler.

local _ = script.Parent;

return function(p1) -- Line: 4
    local PlayerTools = require(game.ServerStorage.PlayerTools);

    if PlayerTools.CheckIfRoboBearChallengeRoundIsRunning(p1) then
        print("RBC is running?");

        return;
    end;

    if not PlayerTools.CheckReqs(p1, {
        Type = "Have Bees",
        Amount = 20
    }) then
        PlayerTools.MessagePrompt(p1, "You must have 20 bees to start the Ant Challenge.", true);

        return false;
    end;

    require(game.ServerStorage.PollenTools).InstantConvert(p1);
    require(game.ServerStorage.Challenges.AntHillChallenge).Start(script.Parent, p1);
end;