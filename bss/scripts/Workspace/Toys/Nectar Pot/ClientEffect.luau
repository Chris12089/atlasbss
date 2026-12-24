-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 3, Name: effect
    task.spawn(function() -- Line: 5
        task.wait();
        local LocalNectarPots = require(game.ReplicatedStorage.LocalNectarPots);
        local TagPotData = LocalNectarPots.GetTagPotData(script.Parent.NectarPotTag.Value);

        if TagPotData and TagPotData.Type then
            LocalNectarPots.ClaimPotByTag(script.Parent.NectarPotTag.Value);

            return;
        end;

        LocalNectarPots.OpenGui(script.Parent.NectarPotTag.Value);
    end);
end;