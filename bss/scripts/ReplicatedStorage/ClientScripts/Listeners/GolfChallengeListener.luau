-- Decompiled with Potassium's decompiler.

local Events = require(game.ReplicatedStorage.Events);
pcall(function() -- Line: 12
    -- upvalues: Events (copy)
    Events.ClientListen("GolfChallengeEvent", function(p1) -- Line: 14
        local GolfChallengeGui = require(game.ReplicatedStorage.Gui.GolfChallengeGui);

        if p1.Action == "Start" then
            GolfChallengeGui.Start(p1.TimeLeft, p1.Hole, p1.Holes, p1.Finished, p1.Par, p1.Pars);

            return;
        end;

        if p1.Action == "Close" then
            GolfChallengeGui.Stop();

            return;
        end;

        if p1.Action ~= "UpdateHole" and p1.Action ~= "UpdatePar" then
            return;
        end;

        GolfChallengeGui.UpdateHole(p1.Hole, p1.Holes, p1.Finished, p1.Par, p1.Pars);
    end);
end);
task.spawn(function() -- Line: 44
    task.wait();
    local success, result = pcall(function() -- Line: 46
        require(game.ReplicatedStorage.LocalAnimation.LocalGolfCourses).Init();
    end);

    if not success then
        warn("LocalGolfCourses failed to start: " .. tostring(result));
    end;
end);
task.spawn(function() -- Line: 55
    task.wait();
    local success, result = pcall(function() -- Line: 57
        require(game.ReplicatedStorage.LocalAnimation.LocalGolfBalls).Init();
    end);

    if not success then
        warn("LocalGolfBalls failed to start: " .. tostring(result));
    end;
end);

return {};