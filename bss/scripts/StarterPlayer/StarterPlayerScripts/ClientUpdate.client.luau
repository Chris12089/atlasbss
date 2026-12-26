-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.Activatables);
require(game.ReplicatedStorage.Events);
local NPCs = require(game.ReplicatedStorage.NPCs);
local MonsterTimers = require(game.ReplicatedStorage.ClientScripts.MonsterTimers);
local GuideArrows = require(game.ReplicatedStorage.GuideArrows);
require(game.ReplicatedStorage.ParticleTools);
task.spawn(function() -- Line: 17
    -- upvalues: MonsterTimers (copy), NPCs (copy), GuideArrows (copy)
    require(game.ReplicatedStorage.ClientStatCache):WaitUntilLoad();
    local v1 = 0;

    while task.wait(0.1) do
        if v1 % 10 == 0 then
            MonsterTimers.Update();
            NPCs.UpdateAlerts();
        end;

        GuideArrows.Update();
        v1 = v1 + 1;
    end;
end);