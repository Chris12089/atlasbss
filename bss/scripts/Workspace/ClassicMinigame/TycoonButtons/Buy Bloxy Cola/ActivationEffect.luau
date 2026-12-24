-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local PlayerTools = require(game.ServerStorage.PlayerTools);
    local script_Parent = script.Parent;
    PlayerTools.GiveItem(p1, {
        Category = "Buff",
        Amount = 1,
        Alert = true,
        OpenMenu = true,
        Type = script_Parent.BuffType.Value
    });
    PlayerTools.AlertAll(p1.Name .. " drank Bloxy Cola!");
    task.spawn(function() -- Line: 7
        -- upvalues: script_Parent (copy)
        task.wait(0.1);
        script_Parent.Button.OpenSound:Play();
        task.wait(0.3);
        script_Parent.Button.DrinkSound:Play();
    end);
end;