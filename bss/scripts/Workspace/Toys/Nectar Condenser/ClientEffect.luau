-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 3, Name: effect
    local LocalNectarCondenser = require(game.ReplicatedStorage.LocalNectarCondenser);
    local v2, _ = require(game.ReplicatedStorage.ClientStatTools).CheckCooldown("NectarCondenser", LocalNectarCondenser.USE_COOLDOWN);

    if not v2 then
        return;
    end;

    task.spawn(function() -- Line: 12
        task.wait();
        require(game.ReplicatedStorage.LocalNectarCondenser).ToggleGui();
    end);
end;