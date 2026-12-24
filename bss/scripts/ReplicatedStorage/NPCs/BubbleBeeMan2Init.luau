-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2, Name: init
    p1.DisplayName = "Bubble Bee Man";
    p1:AddEvent({
        Quest = {
            Name = "B.B.M. Mission",
            Expiration = 1549000800,
            StartReqs = { {
                    Type = "Completed Quests",
                    Quests = { "Bee Bear 2020 25" }
                }, {
                    Type = "Have Items",
                    Items = { {
                            Category = "Eggs",
                            Type = "Xmas2021Tracker",
                            Amount = 13
                        } }
                }, {
                    Type = "Before Deadline",
                    Deadline = 0
                } },
            Tasks = { {
                    Type = "Deliver Presents",
                    Amount = 10
                }, {
                    Type = "Complete Quests",
                    Pool = "Riley Bee",
                    Amount = 5
                }, {
                    Type = "Complete Quests",
                    Pool = "Bucko Bee",
                    Amount = 5
                }, {
                    Type = "Collect Tokens",
                    Tag = "Stick Bug",
                    Amount = 250,
                    DisplayAsFrom = "Stick Bug"
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Stump Snail",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 14
                } },

            OnComplete = function(p2) -- Line: 61, Name: OnComplete
                require(game.ServerStorage.PlayerTools).Alert(p2, "🎄 Nice! You saved Beesmas! 🎄", "Festive");
            end
        },
        Unready = {
            Say = { "Uhh...", "..ummm...." }
        },
        Start = {
            Say = { "Hey... hey you...", "Yeah you, hey, it\'s me again.", "It\'s me, Bubble Bee Man, here again in your darkest hour.", "In your darkest hour it\'s me, Bubble Bee Man.", "I\'m here to give you your... the last Beesmas Quest...", "The ultimate Beesmas Quest...", "In Bee Swarm Simulator at least, maybe not the other games.", "Anyways, finish this one, and you\'ll get something nice..", "It\'s a surprise.. a big surprise. That was a hint..", "Well, uh. It\'s in your quest menu. Goodluck?" }
        },
        Ongoing = {
            Say = { "Hey... sorry don\'t really want to talk right now...", "...", "No it\'s not like - that came out ruder than I meant...", "I\'m just sort of doing something, it\'s not you...", "...", "Well anyways don\'t you have a quest? Or I gave you a quest, right?" }
        },
        Finish = {
            Say = { "Nice. You did it, nice. That was sorta hard...", "Well... uhh...", "Ok I guess this is it.", "Merry Beesmas thanks for believing in me.", "Gonna put this really big mask on you now...", "Come talk to me again whenever you want to put it back on.", "It\'s not, like, super powerful...", "But it\'s the novelty of it, right.", "It shows that you did the hardest Beesmas stuff in 2018.", "Yeah I know you get it but whatever take a bunch of other stuff as well." }
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            ActionTag = "EquipMondoBBMMask",
            Say = { "It\'s dark in this... cave? Tent?", "Like, what even is this place.", "Big... bear gate pit... Onett\'s large floating disk hut...", "I\'ve been watching him, like, all Beesmas...", "He doesn\'t do anything in here...", "Anyways, Merry Beesmas.", "You should check out those other Beesmas games." },

            Action = function(p3) -- Line: 153, Name: Action
                local PlayerTools = require(game.ServerStorage.PlayerTools);
                local Stats = PlayerTools.GetStats(p3);

                if not Stats then
                    return;
                end;

                local ItemPackages = require(game.ReplicatedStorage.ItemPackages);
                ItemPackages.Equip({
                    Category = "Accessory",
                    Type = "Mondo B.B.M. Mask"
                }, Stats, p3);
                local StatTools = require(game.ReplicatedStorage.StatTools);

                if not StatTools.HasFlag(Stats, "BBMGaveBells2") then
                    StatTools.SetFlag(Stats, "BBMGaveBells2");
                    PlayerTools.Alert(p3, "Bubble Bee Man: \"Wait... take these. Some secret bells I had behind me.\"");
                    ItemPackages.Give({
                        Category = "Eggs",
                        Type = "NightBell",
                        Amount = 3
                    }, Stats, p3);
                end;
            end
        }
    });
end;