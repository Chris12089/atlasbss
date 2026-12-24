-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2, Name: init
    p1.DisplayName = "Bubble Bee Man";
    require(game.ReplicatedStorage.Quests.Beesmas2025Quests).InitBubbleBeeMan(p1);
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            ActionTag = "SelectAndEquipBBMMask",
            Say = { "If you.. when you, like, believe in me in a spiritual way...", "Well I don\'t know exactly what happens but..", "Like, it can make you happier around a certain time of the year.", "They call it... beesmas", "...", "But not right now" },

            Action = function(p2) -- Line: 68, Name: Action
                local Stats = require(game.ServerStorage.PlayerTools).GetStats(p2);

                if not Stats then
                    return;
                end;

                local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
                local v3 = {
                    Category = "Accessory",
                    Type = "Mondo B.B.M. Mask"
                };

                if ItemPackages.PlayerHas(v3, Stats, p2) then
                    ItemPackages.Equip(v3, Stats, p2);

                    return;
                end;

                local v4 = {
                    Category = "Accessory",
                    Type = "B.B.M. Mask"
                };

                if ItemPackages.PlayerHas(v4, Stats, p2) then
                    ItemPackages.Equip(v4, Stats, p2);
                end;
            end
        }
    });
end;