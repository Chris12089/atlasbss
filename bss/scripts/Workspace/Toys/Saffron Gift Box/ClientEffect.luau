-- Decompiled with Potassium's decompiler.

return function() -- Line: 3
    local LocalPartTools = require(game.ReplicatedStorage.ClientScripts.LocalPartTools);
    task.spawn(function() -- Line: 9
        -- upvalues: LocalPartTools (copy)
        task.wait();
        LocalPartTools.AnimatePresentOpening(script.Parent.Present);
    end);
end;