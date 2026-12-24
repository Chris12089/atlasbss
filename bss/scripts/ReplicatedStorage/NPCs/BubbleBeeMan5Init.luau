-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2, Name: init
    p1.DisplayName = "Bubble Bee Man";
    p1:AddOverrideEvent({
        Type = "Dialogue",
        StartReqs = { {
                Type = "Have Flags",
                Negate = true,
                Flags = { "BBMApologized22" }
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "BBMApologized22" }
            } },
        Start = {
            ActionTag = "BBMGrantsApology2",
            Say = { "Welllllllllllllllp.", "I blew it. I missed Beemas", "m-my one job.", "fudge", "Now all the good for nothing naughty brats go unpunished.", "Cause there aint no justice in this world.", ".........................................", "I frogot to WRITE MY DANG NAUGHTY LIST", "NOW THE SNOWS ALL GONE AND I MISSED MY SHOT, TO PUT THE INSOLENT YOUTHS IN THEIR PLACE, AND EVERYTHING IS RUINED", "and THE MAGIC OF BEESMAS, IS GONE. FOREVER.", "ehrr. please... please don\'t tell Bee Bear", "I-I-I-I;ll make it up to you. Somehow I\'lll, i\'ll do it", "uhhhh", "I-I-I-I;ll figure it out", "A summersmas quest of some sort..... SOMETHING", "But until then, please. Accept my apology." },
            Requirements = { {
                    Type = "Have Flags",
                    Negate = true,
                    Flags = { "BBMApologized22" }
                } },

            Action = function(p2) -- Line: 56, Name: Action
            end
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            ActionTag = "SelectAndEquipBBMMask",
            Say = {},

            Action = function(p3) -- Line: 158, Name: Action
                local Stats = require(game.ServerStorage.PlayerTools).GetStats(p3);

                if not Stats then
                    return;
                end;

                local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
                local v4 = {
                    Category = "Accessory",
                    Type = "Mondo B.B.M. Mask"
                };

                if ItemPackages.PlayerHas(v4, Stats, p3) then
                    ItemPackages.Equip(v4, Stats, p3);

                    return;
                end;

                local v5 = {
                    Category = "Accessory",
                    Type = "B.B.M. Mask"
                };

                if ItemPackages.PlayerHas(v5, Stats, p3) then
                    ItemPackages.Equip(v5, Stats, p3);
                end;
            end
        }
    });
end;