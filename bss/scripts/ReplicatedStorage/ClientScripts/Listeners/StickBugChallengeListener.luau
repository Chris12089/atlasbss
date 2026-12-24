-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.Events).ClientListen("StickBugEvent", function(p1) -- Line: 8
    local StickBugChallengeGui = require(game.ReplicatedStorage.Gui.StickBugChallengeGui);

    if p1.Action == "Start" then
        StickBugChallengeGui.Start(p1.TimeLeft, p1.Score, p1.Target);

        return;
    end;

    if p1.Action == "Close" then
        StickBugChallengeGui.Stop();

        return;
    end;

    if p1.Action == "UpdateScore" then
        StickBugChallengeGui.UpdateScore(p1.Score);

        return;
    end;

    if p1.Action ~= "UpdateTarget" then
        return;
    end;

    StickBugChallengeGui.UpdateTarget(p1.Target, p1.Level);
end);

return {};