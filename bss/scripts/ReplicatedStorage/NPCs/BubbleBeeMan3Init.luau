-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2, Name: init
    p1.DisplayName = "Bubble Bee Man";
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            ActionTag = "EquipBBMMask",
            Say = { "Uh... umm...", "Nothing to see here..." },

            Action = function(p2) -- Line: 19, Name: Action
                local Stats = require(game.ServerStorage.PlayerTools).GetStats(p2);

                if not Stats then
                    return;
                end;

                require(game.ReplicatedStorage.ItemPackages).Equip({
                    Category = "Accessory",
                    Type = "B.B.M. Mask"
                }, Stats, p2);
            end
        }
    });
end;