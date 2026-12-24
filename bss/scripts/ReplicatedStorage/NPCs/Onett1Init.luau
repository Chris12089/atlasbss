-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2, Name: init
    require(game.ReplicatedStorage.Quests.Beesmas2026Quests).InitOnett(p1);
    p1:AddOverrideEvent({
        Type = "Dialogue",
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "MotherAskOnett" }
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "OnettSaidMother" }
            } },
        Start = {
            ActionTag = "ReceiveXmas2019Boost",
            Say = { "...", "Huh? Mother Bear sent you?", "...\"What\'s taking so long?\"", "It\'s complicated. OK?", "I\'ve pivoted a little bit, on what the feature was going to be.", "And then I was traveling... and it was hard to work while traveling...", "Spread thin. Like, trying to juggle stuff. Trying to recoup.", "And, um. OK - I get it!", "It\'ll come! I\'m settled back down, I feel good about the new direction of this update.", "(cough) Everything will be A-OKAY.", "...", "And tell Sun Bear I\'m sorry for the delay.", "Now, uh... I want be alone, with my thoughts." },
            Requirements = { {
                    Type = "Have Flags",
                    Flags = { "MotherAskOnett" }
                }, {
                    Type = "Have Flags",
                    Negate = true,
                    Flags = { "OnettSaidMother" }
                } },

            Action = function(p2) -- Line: 47, Name: Action
                local PlayerTools = require(game.ServerStorage.PlayerTools);
                PlayerTools.SetFlag(p2, "OnettSaidMother");
                PlayerTools.FullCacheReset(p2);
            end
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Star Journey 1",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 25000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 10000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 5000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 2500000
                }, {
                    Type = "Collect Goo",
                    Amount = 1000000,
                    Color = "White"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Haste",
                    Amount = 2500
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 100
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Giant Ant",
                    Amount = 10
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5000000
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 1000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Pineapple",
                    Amount = 25
                } }
        },
        Start = {
            Say = { "Whoa! You made it to the very top of the mountain!", "That was a lot faster than I expected.", "So fast that I haven\'t even finished getting this place ready...", "I\'m working on opening this big lid over here.", "It\'s pretty tricky... stuck real tight.", "When I get it open I\'ll probably need you guys to help me out with whatever\'s inside.", "Until then, I guess I can put you and your bees to the test.", "You\'ll have until I get this thing open to finish 5 quests.", "Complete all 5 and I\'ll give you a [Star Treat].", "A [Star Treat] always converts a bee into a Gifted bee.", "And as a matter of fact, they\'re the only way to obtain Gifted Event bees.", "These quests are absurdly hard. The point is to keep you top beekeepers busy!", "If you\'re not up to the challenge don\'t complain to me!!!!!!", "I got a lot to do!!!!!!!!!!!", "Sorry, I got a little carried away there...", "Anyways, I\'ve put quest #1 in your Quest menu." }
        },
        Ongoing = {
            Say = { "This lid is stuck on tight.", "I\'m working hard to figure out how to open it." }
        },
        Finish = {
            Say = { "Bee Swarm Simulator is my first ROBLOX game.", "I use this as my excuse every time I run into problems!", "If I was a little more experienced, I bet this area would be done by now.", "You\'re lucky I\'m not! You get to do these quests!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Star Journey 2",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 50000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Amount = 25000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Amount = 12500000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 6250000
                }, {
                    Type = "Collect Goo",
                    Amount = 5000000,
                    Color = "Red"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Red Boost",
                    Amount = 5000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Strawberry",
                    Amount = 150
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 500
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Fire Ant",
                    Amount = 100
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 100
                }, {
                    Type = "Use Toy",
                    Toy = "Red Portal",
                    Amount = 10
                }, {
                    Type = "Use Toy",
                    Toy = "Red Field Booster",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000000
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 50
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 2000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 15
                } }
        },
        Start = {
            Say = { "Who would have thought a ROBLOX game would require so much work?", "A simple lid like this is taking me weeks to open...", "The bears and the bees don\'t make it any easier!", "They\'re friendly to you all but they always give me problems.", "If they keep complaining I\'m getting rid of all the fields except the Dandelion Field!", "I wouldn\'t really do that though.", "Anyways, I\'ll put quest #2 in your Quest menu." }
        },
        Ongoing = {
            Say = { "The worst part about the bears is having to write their lines.", "They don\'t say much, but even that\'s too much for me!", "I\'M NOT A WRITER!!!! Why can\'t the bears just think for themselves?", "I\'m looking at you Science Bear." }
        },
        Finish = {
            Say = { "\"Simulator\" games seem all about the rush of a reward after pushing through monotonous tasks.", "Not so different from what motivates most of us to work in real lives!", "The promise of a reward gives meaning to our work... at least that\'s how we feel.", "I really think it\'s the work itself that keeps us playing!", "Do you think that mean\'s I also enjoy opening this lid?", "Um... I won\'t think about it too hard.", "Three more quests and you\'ll get that [Star Treat]." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Star Journey 3",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 100000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pine Tree Forest",
                    Amount = 50000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 25000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 12500000
                }, {
                    Type = "Collect Goo",
                    Amount = 10000000,
                    Color = "Blue"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blue Boost",
                    Amount = 7500
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 250
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 1000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Flying Ant",
                    Amount = 200
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 200
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 1
                }, {
                    Type = "Use Toy",
                    Toy = "Blue Portal",
                    Amount = 20
                }, {
                    Type = "Use Toy",
                    Toy = "Blue Field Booster",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 25000000
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 75
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 5000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 20
                } }
        },
        Start = {
            Say = { "I really like bees and bears even if I sometimes get tired of them.", "I don\'t think anyone can deny how impressive bees are. So coordinated and organized.", "Not only that, but they pollinate plants and make us honey.", "Bees really feel like a force for good don\'t they?", "Bears are great because they look like big dogs.", "They seem like gentle giants even though I know they usually arent.", "In this game we just focus on the good stuff about bears and bees I guess.", "The bees don\'t even have stingers.", "Anyways, what was I doing?", "Oh yeah! I\'ll put the next Star Journey quest in your Quest menu.", "This one has a lot of blue stuff.", "Ok, now I\'ll get back to... opening this lid?" }
        },
        Ongoing = {
            Say = { "The red and blue dichotomy isn\'t as interesting as I hoped for.", "I\'ll keep trying to differentiate them cause right now they\'re basically mirror images of eachother.", "At least it gives some variety on a superficial level!", "(cough)", "Ok well let\'s get back to work." }
        },
        Finish = {
            Say = { "Oh, nice you\'re done! By the way...", "Did you know the King Beetle has a 1 in 7 chance of dropping a [King Beetle Amulet]?", "Also, every time you defeat a King Beetle, the quality of amulets you get from it tends to go up.", "This caps out at 100 King Beetle kills.", "I hoped this mechanic would make defeating the King Beetle more exciting.", "We\'ll see how that works out...", "Anyways here\'s a bunch of stuff as a reward! I know that was hard.", "Nothing compared to the next two though." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Star Journey 4",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 250000000
                }, {
                    Type = "Collect Goo",
                    Amount = 15000000,
                    Zone = "Sunflower Field"
                }, {
                    Type = "Collect Goo",
                    Amount = 15000000,
                    Zone = "Pineapple Patch"
                }, {
                    Type = "Collect Goo",
                    Amount = 15000000,
                    Zone = "Pumpkin Patch"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Focus",
                    Amount = 5000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Token Link",
                    Amount = 5000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 5000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Army Ant",
                    Amount = 150
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 30
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Scorpion",
                    Amount = 30
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 3
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Tunnel Bear",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000000
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 100
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 7000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 25
                } }
        },
        Start = {
            Say = { "ROBLOX is really something else!", "The developer studio is simple to use and Lua is a versatile and forgiving scripting language.", "If you had told me a year ago I\'d be working on a ROBLOX game full time...", "I never would have believed you! I didn\'t even know making ROBLOX games full time was a thing.", "It has been a ton of fun and extremely rewarding.", "I\'m excited to keep working on Bee Swarm Simulator and more ROBLOX games in the future.", "But I got to stay focused on opening this lid first...", "If only I had more upper arm strength. Maybe if my bees had arms...", "Anyways, get ready for a tough one. I\'ve put the 4th quest in your quest menu." }
        },
        Ongoing = {
            Say = { "Do you have a favorite bee?", "I like Rascal Bee\'s laughing face.", "I also love Tabby Bee because it looks like my cat.", "And I\'m sure you can tell I like Basic Bee a lot.", "I put Basic Bee in every game icon cause it\'s #1." }
        },
        Finish = {
            Say = { "Wow! You really like making honey!", "Oh - how was the goo collecting? Thought you were safe with Gummy Bear gone didn\'t you?", "Hah! I spent a long time making the goo so you guys are going to use it whether you like it or not.", "(Actually I\'ll try to save it for only the most difficult quests)", "1 more quest to go! Then you get that [Star Treat]!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Star Journey 5",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 1000000000
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 1000000000
                }, {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 1000000000
                }, {
                    Type = "Collect Pollen",
                    Amount = 100000000,
                    Zone = "Spider Field"
                }, {
                    Type = "Collect Goo",
                    Amount = 25000000,
                    Color = "White"
                }, {
                    Type = "Collect Goo",
                    Amount = 25000000,
                    Zone = "Cactus Field"
                }, {
                    Type = "Collect Goo",
                    Amount = 25000000,
                    Zone = "Clover Field"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 100000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Bomb",
                    Amount = 10000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Baby Love",
                    Amount = 1000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 10000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 50
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Giant Ant",
                    Amount = 50
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 5
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Tunnel Bear",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000000
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 10000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 50
                }, {
                    Category = "Eggs",
                    Type = "StarTreat",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "You\'ve made a lot of progress on these quests but I\'ve hardly nudged this lid open at all.", "Hopefully this last one will take you a long time.", "This update is designed to extend the end game - that\'s the main goal.", "Gifted Bees brings a new \"tier\" past Legendary.", "Leveling bees offers a new use for honey.", "The Ant Challenge gives you a repeatable objective that\'ll always let you challenge yourself.", "And the [Star Amulets] act as the ultimate end game goal.", "You need 30 different Gifted Bee types to obtain a [Diamond Star Amulet]!", "Even the top players in the world should take a while to reach that.", "That\'s the plan anyhow...", "It\'ll all have to hold you over until I get this \"lid\" OPEN.", "Time for the last Star Journey quest! Good luck!!" }
        },
        Ongoing = {
            Say = { "It\'s tricky to give a simulator game longevity, especially without rebirths.", "On top of that, I\'m running out of resources on this map - if I add too much more, it\'ll increase the lag!", "The game is already pretty laggy sometimes as I\'m sure you\'ve seen.", "I\'ll work on that after this lid comes off." }
        },
        Finish = {
            Say = { "Holy moly! You and your bees did it all!", "You must be in like the top 0.01% of ALL players!", "You must really want this [Star Treat]. It\'s all yours!", "I really appreciate the dedication you\'ve shown to the game by the way.", "Players like you are the ones who keep me motivated the most!", "I promise I\'ll keep working to give you guys more goals and keep Bee Swarm Simulator growing.", "First thing I got to do is open this lid!", "I\'ll let you know when I\'ve finished." }
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "I like honey but I don\'t like it THAT much." }
        }
    });
end;