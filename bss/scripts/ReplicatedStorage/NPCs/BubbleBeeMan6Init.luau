-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2, Name: init
    p1.DisplayName = "Bubble Bee Man";
    require(game.ReplicatedStorage.Quests.Beesmas2026Quests).InitBubbleBeeMan(p1);
    p1:AddOverrideEvent({
        Type = "Dialogue",
        StartReqs = { {
                Type = "Completed Quests",
                Quests = { "BeeBear25_20" }
            }, {
                Type = "Have Flags",
                Negate = true,
                Flags = { "BBMApologized" }
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "BBMApologized" }
            } },
        Start = {
            ActionTag = "BBMGrantsApology",
            Say = { "Welllllllllllllllp.", "I blew it. I missed Beemas", "m-my one job.", "fudge", "Now all the good for nothing naughty brats go unpunished.", "Cause there aint no justice in this world.", ".........................................", "I frogot to WRITE MY DANG NAUGHTY LIST", "NOW THE SNOWS ALL GONE AND I MISSED MY SHOT, TO PUT THE INSOLENT YOUTHS IN THEIR PLACE, AND EVERYTHING IS RUINED", "and THE MAGIC OF BEESMAS, IS GONE. FOREVER.", "ehrr. please... please don\'t tell Bee Bear", "I-I-I-I;ll make it up to you. Somehow I\'lll, i\'ll do it", "uhhhh", "I-I-I-I;ll figure it out", "A summersmas quest of some sort..... SOMETHING", "But until then, please. Accept my apology." },
            Requirements = { {
                    Type = "Have Flags",
                    Negate = true,
                    Flags = { "BBMApologized" }
                } },

            Action = function(p2) -- Line: 61, Name: Action
                local PlayerTools = require(game.ServerStorage.PlayerTools);
                local Stats = PlayerTools.GetStats(p2);

                if not Stats then
                    return;
                end;

                local StatTools = require(game.ReplicatedStorage.StatTools);

                if not StatTools.CheckReqs(Stats, {
                    Type = "Completed Quests",
                    Quests = { "BeeBear25_20" }
                }) then
                    return;
                end;

                if StatTools.HasFlag(Stats, "BBMApologized") then
                    return;
                end;

                StatTools.SetFlag(Stats, "BBMApologized");
                PlayerTools.GiveItems(p2, { {
                        Category = "Eggs",
                        Type = "BBMApology",
                        Amount = 1
                    } });
                local SoundTools = require(game.ReplicatedStorage.SoundTools);
                local Sound = Instance.new("Sound");
                Sound.SoundId = "rbxassetid://139128219805000";
                SoundTools.Play(Sound, Vector3.new(91.55, 316.54, -262.095), 5);
            end
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            ActionTag = "SelectAndEquipBBMMask",
            Say = { "If you.. when you, like, believe in me in a spiritual way...", "Well I don\'t know exactly what happens but..", "Like, it can make you happier around a certain time of the year.", "They call it... beesmas", "...", "But not right now" },

            Action = function(p3) -- Line: 170, Name: Action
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