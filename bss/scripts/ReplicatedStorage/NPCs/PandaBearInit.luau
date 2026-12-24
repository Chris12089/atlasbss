-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1, Name: init
    require(game.ReplicatedStorage.Quests.Beesmas2026Quests).InitPandaBear(p1);
    p1:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = { {
                Type = "Completed Quests",
                Quests = { "GetWhiteDrive" }
            } },
        Quest = {
            Name = "GetRedDrive",
            DisplayName = "Ready For The Red Drive?",
            Tasks = { {
                    Type = "Have Total",
                    Amount = 500000000,
                    Description = "Reach 500,000,000 Total Red Pollen Collected.",
                    Tag = { "Pollen", "Colors", "Red" }
                }, {
                    Type = "Get Score",
                    Challenge = "AntChallenge",
                    Amount = 100,
                    Description = "Earn a Diamond Amulet in the Ant Challenge."
                }, {
                    Type = "Get Score",
                    Challenge = "StickBug",
                    Amount = 1000000,
                    Description = "Earn a Bronze Amulet in the Stick Bug Challenge."
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "WindyBlowHits",
                    Amount = 50,
                    Description = "Get Blown Away by Windy Bee 50 times."
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000000
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "LoadedDice",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedDrive",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = { "Hold on a second, what\'s that you\'ve got?", "Is that a [White Drive]!? Hmm, so I was right...", "Yesterday while I was putting some Scorpions in their place", "I found a [Red Drive] just like yours in the Rose Field.", "These must be the key to activating that Robo Bear.", "But I don\'t trust that thing, not one bit...", "My panda-senses are telling me it\'ll be our TOUGHEST foe yet.", "Before we power it on, I\'ll need to TEST your MIGHT.", "Can you bonk over 100 ants in 5 minutes?", "Can you whoop the Stick Bug for over 1,000,000 points??", "Are you hard enough to survive getting flung by the Windy Bee???", "If not, you aren\'t ready for this [Red Drive]." }
        },
        Finish = {
            Say = { "Check out those Amulets. You\'re tough all right.", "But tough enough for that Robo Bear? Not so sure about that...", "I\'ll give you this [Red Drive], but be warned:", "The Robo Bear\'s challenge will be the hardest one yet!", "You\'ll need to keep training to even stand a chance.", "So stay diligent. And good luck - you\'ll need it." }
        }
    });
    p1:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = { {
                Type = "Before Deadline",
                Deadline = 0
            } },
        Quest = {
            Name = "Hostage Rescue",
            Theme = "EggHunt",
            Expiration = 0,
            Tasks = { {
                    Type = "Capture Chicks",
                    MonsterType = "Hostage Chick",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 500000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Box-O-Frogs",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Coconut",
                    Amount = 25,
                    IgnoreCap = true
                } },

            OnComplete = function(p2) -- Line: 110, Name: OnComplete
                require(game.ServerStorage.PlayerTools).IncrementTotal(p2, "ChickQuests", 1, true);
            end
        },
        Start = {
            Say = { "This mountain is no place for a helpless Chick 🐣.", "It\'s WAY too dangerous. Sun Bear should have known better.", "Now the Chicks 🐣 are getting kidnapped by baddies!", "How low can those bugs go... we knew they were bad, but not THIS bad.", "Defeat bugs and monsters around the map for a chance to free the Hostage Chicks 🐣", "They won\'t appear every time, so you\'ll just have to keep fighting.", "The Spider and Werewolf are good places to start.", "Save and captured 10 Hostage Chicks 🐣, then report back to me." }
        },
        Finish = {
            Say = { "That\'s right. No kidnapping on this mountain, not under our watch!", "I just hope these Chicks 🐣 have learned their lesson, and NEVER come back.", "You\'re walking a thin line, Sun Bear... he better watch himself." }
        }
    });
    local Value = game.ReplicatedStorage.Xmas2019Deadline.Value;
    p1:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "Panda Bear\'s Ornament",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 100000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Rhino Beetle",
                    Amount = 25,
                    DisplayAsFrom = true
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ladybug",
                    Amount = 25,
                    DisplayAsFrom = true
                }, {
                    Type = "Earn Badges",
                    Set = "Battle",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Ornament",
                    Type = "Boxing Glove"
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Decorating the Beesmas Tree?", "While our mountain is under ATTACK?", "The Rhino Beetles don\'t break for Beesmas", "And neither do we!", "...", "Well, I guess we can do both at the same time.", "I\'ll start making the [Ornament] while you complete this:", "Collect 100,000 Pollen from the Bamboo Field...", "Collect 25 Tokens from Rhino Beetles...", "Collect 25 Tokens from Ladybugs...", "And claim the first Battle Badge!", "To claim the Battle Badge, you need 100 Battle Points.", "You get Battle Points by defeating enemies.", "After you\'ve got 100, open your Badge Menu and press the Battle Badge bar.", "If you want to deck the halls, first you\'ve got to deck those bugs!" }
        },
        Finish = {
            Say = { "Ok, let\'s finish this [Ornament] up.", "...(Snip snip snip)...", "...(Sew sew sew)...", "Here it is. The [Boxing Glove Ornament].", "It represents the brutal side of Beesmas.", "That\'s right. It\'s not all holly jolly.", "With this on the Beesmas Tree, you\'ll receive the following boosts:", "+10% Capacity", "+3% Critical Chance", "And x1.25 Pollen from the Bamboo Field.", "Yeah. Happy holidays." }
        }
    });
    local Value2 = game.ReplicatedStorage.EggHuntDeadline.Value;
    p1:AddOverrideEvent({
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value2
            }
        },
        Quest = {
            Name = "Egg Hunt: Panda Bear",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Rhino Beetle",
                    Amount = 25,
                    DisplayAsFrom = "Rhino Beetles"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500
                }, {
                    Category = "Eggs",
                    Type = "MarshmallowBee",
                    Amount = 2
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 1
                } },
            Expiration = Value2
        },
        Start = {
            Say = { "Hunting eggs?", "The only hunting we have time for is hunting BUGS.", "The Rhino Beetles don\'t stop attacking just because there\'s an event going on!", "When you defeat enemies, they drop rewards in the form of tokens for you to collect.", "For my Egg Hunt, I want you to collect 25 tokens dropped by Rhino Beetles." }
        },
        Ongoing = {
            Say = { "Collect 25 tokens dropped by Rhino Beetles.", "Not seasonal enough for you? Pretend they\'re plastic eggs.", "Once you\'re done, I\'ve got some nice rewards for you." }
        },
        Finish = {
            Say = { "You never know what exactly your foes will drop when you defeat them.", "Anyways, nice work out there. As a reward, heres a [Marshmallow Bee].", "Personally I don\'t eat them. Too much sugar. Bamboo is the only fuel I need to fight.", "That\'s enough messing around. Let\'s get back to work." }
        }
    });
    p1:AddEvent({
        Quest = "Lesson On Ladybugs",
        Start = {
            Say = { "Dangerous creatures all around us...", "You have to be TOUGH to make it up the mountain.", "Your bees will need to know how to FIGHT!", "I\'ll put them to the test.", "First trial: Defeat a Ladybug!" }
        },
        Ongoing = {
            Say = { "Ladybugs are weak!", "Come back when you\'ve defeated one." }
        },
        Finish = {
            Say = { "That was just the beginning!", "By the way, have you noticed your bees returning to the hive on their own?", "They\'re going back to sleep and recover their energy.", "Every time a bee gathers pollen or attacks and enemy, it loses 1 energy.", "You can see how much energy your bee has by clicking on it\'s cell in the hive.", "Take this for now. Come back when you\'re ready for more." }
        }
    });
    p1:AddEvent({
        Quest = "Rhino Rumble",
        Start = {
            Say = { "The Rhino Beetles around here are aggressive and territorial.", "Fortunately for us they\'re pretty WEAK!", "But are they weak enough for a newbie like you?", "Let\'s find out. Defeat 2 Rhino Beetles." }
        },
        Ongoing = {
            Say = { "Rhino Beetles thrive in fields of blue flowers.", "Come back when you\'ve defeated 2 of them." }
        },
        Finish = {
            Say = { "Guess you\'re not a newbie!", "Here\'s a tip: when your bees attack an enemy, they use 1 energy.", "When they run out of energy, they have to return to the hive to sleep.", "You can see how much energy your bees have by clicking on your cell in the have.", "Take this for now. Come back when you\'re ready for more." }
        }
    });
    p1:AddEvent({
        Quest = "Beetle Battle",
        Start = {
            Say = { "So you can handle a few Ladybugs and Rhino Beetles...", "I\'ve bonked HUNDREDS of them!", "If you want to reach my level, you\'ll need to level up your bees.", "If a bee is lower level than a bug it\'s attacking, it will probably MISS.", "Level up your bees or they won\'t be able to fight!", "Now let\'s kick your lessons up a notch.", "Destroy 3 Ladybugs AND 3 Rhino Beetles." }
        },
        Ongoing = {
            Say = { "That\'s right, 3 of each!", "Come back when you\'ve defeated 3 Ladybugs and 3 Rhino Beetles." }
        },
        Finish = {
            Say = { "Good work. We can start your REAL training soon.", "Remember, you better start leveling up your bees!", "As the monsters become higher level, your bees need to become higher level too.", "If the monster\'s level is higher than a bee\'s, the bee\'s attacks will MISS.", "Take this for now. Come back when you\'re ready for more." }
        }
    });
    p1:AddEvent({
        Quest = "Spider Slayer",
        Start = {
            Say = { "As you work your way up the mountain the monsters get TOUGHER.", "You can run from it, but can you slay it?", "I\'m talking about the Spider!", "If you can beat it, I\'ll give you a jar of [Royal Jelly].", "[Royal Jelly] can be used to transform a bee\'s type.", "It is useful for discovering new types of bees.", "Come back when you\'ve defeated the Spider." }
        },
        Ongoing = {
            Say = { "The spider is fast and deadly!", "And because it\'s level 3, your level 1 and 2 bees will have a hard time attacking it.", "You may need to level up your bees.", "Come back when you\'ve defeated it." }
        },
        Finish = {
            Say = { "Isn\'t it creepy? The way it scuttles out of its cave.", "It used to bother me, but not anymore...", "I can slay the Spider with a single bonk!", "As a reward, here\'s a jar of [Royal Jelly].", "Use it on a bee\'s honeycomb cell and they will instantly transform into a new type.", "If you\'re lucky, you\'ll get a bee who knows how to FIGHT, for example...", "Brave Bee stings with the power of 5 bees...", "Rage Bee temporarily boosts the attack power of your entire swarm...", "Lion Bee, he\'s a the toughest of all...", "He strikes with the force of 10 Basic Bees!!!", "When you\'re ready to continue your training, I\'ll be waiting." }
        }
    });
    p1:AddEvent({
        Quest = "Ladybug Bonker",
        Start = {
            Say = { "Do you have what it takes to become a REAL bug bonker like me?", "If you can prove it, I\'ll give you a [Silver Egg].", "[Silver Eggs] always hatch into a Rare, Epic, Legendary, or Mythic bee!", "Complete my next 4 quests to show me you\'re worth it!", "First: Defeat 15 Ladybugs." }
        },
        Ongoing = {
            Say = { "[Silver Eggs] are rare.", "You want this egg, you got to prove yourself.", "Come back when you\'ve defeated 15 Ladybugs." }
        },
        Finish = {
            Say = { "Alright! 3 more quests and the [[Silver Egg]] is yours.", "Make sure you\'re leveling up your bees.", "It gives them more energy, and allows them to attack higher level enemies.", "You\'ll need that as your training progresses." }
        }
    });
    p1:AddEvent({
        Quest = "Spider Slayer 2",
        Start = {
            Say = { "When you defeat an enemy, it takes a while for it to come back.", "They have to regain their strength.", "So this might take a while...", "Defeat 5 Spiders." }
        },
        Ongoing = {
            Say = { "The spider cave is a mystery.", "How deep into the mountain does it go?", "Just how many spiders actually live in there?", "Come back when you\'ve defeated 5 spiders." }
        },
        Finish = {
            Say = { "Took you long enough!", "Alright, 2 more quests and the [Silver Egg] is yours." }
        }
    });
    p1:AddEvent({
        Quest = "Rhino Wrecking",
        Start = {
            Say = { "Did you think your training would start to slow down?", "Figured you\'ve already reached the limit?", "Not so fast! Let\'s kick things up another notch!", "Next up: Defeat 20 Rhino Beetles." }
        },
        Ongoing = {
            Say = { "Before I got here, this mountain was a mess.", "For every Ladybug you see today, there were 50.", "And the Werewolves back then made today\'s Werewolf look like a BABY.", "Come back when you\'ve defeated 20 Rhino Beetles." }
        },
        Finish = {
            Say = { "Alright! 1 more quests and the [Silver Egg] is yours." }
        }
    });
    p1:AddEvent({
        Quest = "Final Showdown",
        Start = {
            Say = { "This is it...", "The FINAL SHOWDOWN before you get your [Silver Egg]!", "Let\'s put it all together!!!!", "Defeat 20 Ladybugs, 20 Rhino Beetles, and 10 Spiders!" }
        },
        Ongoing = {
            Say = { "20 Ladybugs.", "20 Rhino Beetles.", "10 Spiders." }
        },
        Finish = {
            Say = { "I\'m almost impressed!", "You are worthy of this [Silver Egg].", "Take this for now. Come back when you\'re ready for more." }
        }
    });
    p1:AddEvent({
        Quest = "Werewolf Hunter",
        Start = {
            Say = { "Beyond the 15 Bee gate, the enemies get tough.", "You have to get TOUGHER!", "Bonking beetles is one thing.", "Slaying WEREWOLVES is another.", "The Werewolf is level 6 - your lower level bees won\'t stand a chance.", "Remember: You can see how much bond your bee needs to level up.", "Just click on its cell back at the hive.", "Come back when you\'ve leveled your bees and defeated a Werewolf!" }
        },
        Ongoing = {
            Say = { "Werewolves move fast and slash with their claws.", "You\'ll need to stay alert and dodge their attacks!", "Come back when you\'ve defeated a Werewolves." }
        },
        Finish = {
            Say = { "Now that\'s what I call a battle!", "Take this for now. Come back when you\'re ready for more." }
        }
    });
    p1:AddEvent({
        Quest = "Skirmish With Scorpions",
        Start = {
            Say = { "Scorpions are equipped with many means of attacking.", "They\'ve got pinsers that can crush through trees...", "And a stinger that can pierce through ROCK!", "Can you handle that?", "Defeat 15 Scorpions" }
        },
        Ongoing = {
            Say = { "SNIP SNAP!", "One wrong move and the scorpion\'s will break you in half.", "Come back when you\'ve defeated 15 of them." }
        },
        Finish = {
            Say = { "You\'re something else!", "Take this for now. Come back when you\'re ready for more." }
        }
    });
    p1:AddEvent({
        Quest = "Mantis Massacre",
        Start = {
            Say = { "Mantises strike fast from far away.", "They\'re SNEAKY and DEADLY!", "Study their movements to learn their ways.", "Defeat 20 Mantises." }
        },
        Ongoing = {
            Say = { "Mantises are as smart as they are deadly.", "Come back when you\'ve defeated 20." }
        },
        Finish = {
            Say = { "BZZZRAW! Czk czk czk czk! That\'s the cry of the mantis!", "Take this for now. Come back when you\'re ready for more." }
        }
    });
    p1:AddEvent({
        Quest = "The REAL Final Showdown",
        Start = {
            Say = { "Let\'s put it all together.", "Let\'s BONK UP THE MOUNTAIN!", "Complete this quest and I\'ll give you something REALLY special.", "Defeat 10 Ladybugs, 10 Rhino Beetles, 10 Spiders...", "10 Scorpions, 10 Mantises, and 5 Werewolves!", "YOU HEARD ME RIGHT, GO GET EM." }
        },
        Ongoing = {
            Say = { "10 Ladybugs.", "10 Rhino Beetles.", "10 Spiders.", "10 Scorpions.", "10 Mantises.", "5 Werewolves.", "Complete that and I\'ve got something special for you.", "GO GO GO GO GO!" }
        },
        Finish = {
            Say = { "I\'m harsh but I\'m honest:", "You and your bees are certified TOUGH!", "So tough that you deserve my most prized posession...", "A [Gold Egg]!", "It has been a pleasure watching you and your bees grow stronger.", "But for now, your lessons are complete.", "Never stop fighting!", "PEACE!", "...", "Wait... whats that?" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Ant Arrival",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Ant",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 1
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "...", "What?!?! Back there, beyond the 20 Bee gate...", "I was so focused on the mountain that I forgot the threat from below.", "The ANTS are back!", "Well, I\'ve done it before and we\'ll do it again:", "We\'ll exterminate that mud-mound! This is BEE and BEAR territory.", "Take this pass and attempt the Ant Challenge.", "Here\'s how the Ant Challenge works:", "Gather pollen and honey to fill up the meter on the ant hill.", "When it reaches the top, ants will shoot out!", "Bonk as many of those puny bugs as you can before the timer runs out.", "Each ant you defeat gives you 1 score point.", "The higher your score, the better you\'ll be rewarded!", "Come back when you\'ve defeated 10 Ants." }
        },
        Ongoing = {
            Say = { "They attack in waves and move in coordinated patterns.", "They\'re unlike any other monsters on this mountain!", "But that won\'t save them.", "Come back when you\'ve defeated 10 Ants." }
        },
        Finish = {
            Say = { "They have some nerve showing up here again.", "And it looks like this time there\'s more of them...", "IT WON\'T BE ENOUGH! They didn\'t count on you: our secret weapon.", "Talk to me again when you\'re ready to take on more ants." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Winged Wack Attack",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Ant",
                    Amount = 15
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Flying Ant",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 75000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "Ants... they\'re weak and small, but tricky and crafty...", "Just like bees, they come in many forms, and work as a team to overwhelm their enemies.", "Flying Ants are FAST and use their wings to leap-attack from far away!", "Think you can out-maneuver them?", "Defeat 15 Ants and 10 Flying Ants." }
        },
        Ongoing = {
            Say = { "The ants are highly unpredictable.", "They switch up their tactics, and send out different types of ants all the time.", "You will need to be adaptable.", "Defeat 15 Ants and 10 Flying Ants." }
        },
        Finish = {
            Say = { "Every time you attempt an Ant Challenge, you steal back some stuff the ants have taken from the mountain.", "This always includes an [Ant Amulet]!", "Amulets are special items which offer different types of boosts.", "You never know exactly which boosts you\'re going to get.", "The more ants you defeat, the better your [Ant Amulet] will tend to be.", "One day you may even earn yourself a top-of-the-line [Diamond Ant Amulet]!", "Take this for now. Come back when you\'re ready for more." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Fire Fighter",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Fire Ant",
                    Amount = 15
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "Each wave of ants becomes tougher.", "After a while, they send out the big guns.", "One of their trickier threats is the Fire Ant.", "It ignites flowers as it walks through them.", "Step on a burning flower and SZZZIZZAHH: just like that you\'re burnt to a crisp.", "We can\'t let them burn our flowers. Defeat 15 Fire Ants and report back." }
        },
        Ongoing = {
            Say = { "You can\'t bonk fire.", "That makes it a truly challenging foe...", "But NO FOE is challenging enough to stop us!", "Defeat 15 Fire Ants and report back." }
        },
        Finish = {
            Say = { "Some items offer damage reduction to help you survive more hits from monsters.", "But those items won\'t save you from BURNING!", "As you\'ve seen, the only way to survive Fire Ants is to be quick, nimble and smart about how you move.", "Take this for now. Come back when you\'re ready for more." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Army Ant Assault",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Ant",
                    Amount = 25
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Army Ant",
                    Amount = 15
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 200000
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "HUT, 2, 3, 4, HUT, 2, 3, 4...", "That\'s the marching song of the Ant Army!", "If you spot an ant wearing a helmet... you better pay attention.", "Those are Army Ants! Their thick helmets reduce all incoming damage.", "To break through them, you\'ll need to hit extra hard.", "Defeat 25 Ants and 15 Army Ants, then report back." }
        },
        Ongoing = {
            Say = { "Although they switch things up, there\'s a pattern to the ants\' tactics.", "They tend to send similar ants out in waves.", "Keep track of the pattern to help you determine how far you need to go to reach certain ants.", "Come back when you\'ve defeated 25 Ants and 15 Army Ants." }
        },
        Finish = {
            Say = { "Don\'t get cocky, this is just the beginning!", "The ants increase in level as you get further in the challenge.", "You\'ll need to make sure your bees are leveled up too if you want to really get far.", "Take this for now. Come back when you\'re ready for more." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Colossal Combat",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Giant Ant",
                    Amount = 10
                }, {
                    Type = "Get Score",
                    Challenge = "AntChallenge",
                    Amount = 50,
                    Description = "Get a Score of 50 in the Ant Challenge."
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 400000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Diamond",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "When the ants start to panic they send out their secret weapon...", "The GIANT ANT!!!", "This colossal beast has more health than 10 other ants COMBINED.", "It moves slowly, but don\'t let that fool you...", "It\'s the BADDEST bug around!", "Defeat 10 of them and report back.", "And to prove you\'re ready to move on, get a high score of 50 in the Ant Challenge.", "After that, I\'ve got a special reward for you..." }
        },
        Ongoing = {
            Say = { "Years ago, all ants were the size of Giant Ants.", "And the Giant Ants back then were the size of the mountain!", "It was hard work, but I managed to bonk them down to size.", "Come back when you\'ve defeated 10 Giant Ants and achieved a score of 50 in the Ant Challenge." }
        },
        Finish = {
            Say = { "That\'s what I like to see!", "But this is just the beginning...", "We\'ve won the battle but not the war!", "Are you ready to become a full time ant exterminator?", "It\'ll be tough, but I\'ll make it worth your while.", "I recently received some new special eggs during my own monster slaying rounds.", "And I\'m willing to give them to you if you help me fight off these ants!", "Here\'s a little payment up front: a [Diamond Egg]!", "[Diamond Eggs] ALWAYS hatch into Legendary or Mythic Bees.", "And if you complete my next 5 quests, I have something even better for you...", "A [Star Egg]!", "[Star Eggs] always hatch into a Gifted Bee you don\'t already have.", "Gifted Bees have increased stats, offer bonuses to your ENTIRE hive...", "They allow you receive free Royal Jellies from the Star Hall above the Noob Bear\'s shop...", "And most importantly, their attacks deal 50% more damage! They\'re ELITE FIGHTERS!", "Come talk to me again when you\'re ready for the REAL fight." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Eager Exterminator",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Ant",
                    Amount = 50
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 15
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 5
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 750000
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 6
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "So you want that [Star Egg], huh?", "Or maybe you just want to keep this mountain safe!", "Either way, you\'ve got a LOT of work to do.", "We\'re being assaulted from multiple fronts!", "I\'ll need you to defend us from threats both above and below.", "Defeat 50 Ants, 15 Ladybugs, 5 Spiders, and 1 Werewolf." }
        },
        Ongoing = {
            Say = { "HUT, 2, 3, 4, HUT, 2, 3, 4...", "The ants use their marching song to coordinate their movements...", "That\'s what separates them from the lone hunters like the Spider and Werewolf.", "Come back when you\'ve defeated 50 Ants, 15 Ladybugs, 5 Spiders, and 1 Werewolf." }
        },
        Finish = {
            Say = { "Good work.", "Here\'s a tip: when you see one of the doors blink red during the Ant Challenge...", "That means a LAWNMOWER is about to strike!", "This viscious machine may be the FASTEST and DEADLIEST foe you\'ve faced yet.", "And to make it worse, it\'s immune to all attacks!", "When you see it coming, just get out of its way.", "Take this for now. Complete 4 more quests to earn yourself the [Star Egg]." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Leaper Lickin\'",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Flying Ant",
                    Amount = 30
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 15
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1000000
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 7
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "The most agile foes are the deadliest.", "If you let your guard down for just a moment...", "sRAAAAAHHH! They\'ve lept from a far - You are already dead.", "This next quest will put your reaction time to the test.", "Defeat 30 Flying Ants, 15 Mantises, and 3 Werewolves." }
        },
        Ongoing = {
            Say = { "I can leap farther than any Werewolf or Mantis.", "When my adrenaline is flowing, I can even jump from here past the 25 Bee Gate.", "Come back when you\'ve defeated 30 Flying Ants, 15 Mantises, and 3 Werewolves." }
        },
        Finish = {
            Say = { "Looks like you came back relatively unscathed.", "Take this for now. Complete 3 more quests to earn yourself the [Star Egg]." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Colossal Combat 2",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Ant",
                    Amount = 50
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Giant Ant",
                    Amount = 20
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Scorpion",
                    Amount = 20
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 40
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1500000
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 8
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "To take your combat to the next level, your bees will need to master Critical Hits.", "A Critical Hit deals massively increased damage to an enemy.", "Use the ability \"Focus\'\" to raise your critical chance.", "And earn Battle Badges to increase the power of your Critical Hits.", "Next up:", "Defeat 50 Ants, 20 Giant Ants, 20 Scorpions, and 40 Rhino Beetles." }
        },
        Ongoing = {
            Say = { "The more Critical Power you have, the more valuable Critical Hits become.", "Come back when you\'ve defeated 50 Ants, 20 Giant Ants, 20 Scorpions, and 40 Rhino Beetles." }
        },
        Finish = {
            Say = { "The ants aren\'t slowing down and we won\'t either!", "Take this for now. Complete 2 more quests to earn yourself the [Star Egg]." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Outrageous Onslaught",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Ant",
                    Amount = 100
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Army Ant",
                    Amount = 50
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 30
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 20
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500000
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 9
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "Listen up!", "Here are some insider tips that\'ll take your bug bonking to the next level:", "First, you\'ll need to obtain a Gifted Brave and a Gifted Rage bee.", "What makes them so special?", "They rally your entire swarm, permanently increases the attack of ALL your bees by 1!", "Second, you should hunt for amulets that increase bee attack.", "[Diamond Ant Amulets] and [King Beetle Amulets] both have a chance to boost bee attack.", "I\'ll talk more about those later...", "Now get back out there!", "Defeat 100 Ants, 50 Army Ants,30 Ladybugs, 20 Mantises, 5 Werewolves." }
        },
        Ongoing = {
            Say = { "Some bonuses from amulets are rarer than others.", "You\'ll need to hunt for many amulets to obtain the best ones.", "Defeat 100 Ants, 50 Army Ants,30 Ladybugs, 20 Mantises, 5 Werewolves." }
        },
        Finish = {
            Say = { "Good work.", "Here\'s another tip:", "The Rage Bee\'s ability can stack up to 3 times.", "To progress farther in the Ant Challenge, you\'ll need to keep Rage consistently stacked.", "Keeping a few Rage Bees in your hive will help you with the challenges to come.", "Take this for now. 1 more quest and the [Star Egg] is yours." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Royal Rumble",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Fire Ant",
                    Amount = 100
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Giant Ant",
                    Amount = 30
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 1
                }, {
                    Type = "Get Score",
                    Challenge = "AntChallenge",
                    Amount = 75,
                    Description = "Get a Score of 75 in the Ant Challenge."
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5000000
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Star",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "We don\'t believe in royalty on this mountain!", "If you want respect you have to EARN it.", "There\'s one creature who doesn\'t agree:", "The King Beetle.", "He\'s the BOLDEST, BRASHEST bug around. Thinks he was born better than the rest!", "He\'s always stealing our Royal Jelly and stashing it away under the Clover Field...", "It\'s time to put him in his place!", "If you\'re lucky, you might even obtain a [King Beetle Amulet].", "My [Star Egg] is yours if you complete this quest:", "Defeat 100 Fire Ants, 30 Giant Ants, 1 King Beetle...", "And obtain a score of 75 or more in the Ant Challenge." }
        },
        Ongoing = {
            Say = { "[Star Eggs] always hatch into a Gifted Bee you don\'t already have.", "Why\'s that important?", "Because you can\'t obtain the same Gifted Hive Bonus twice!", "In addition, you require different types of gifted bees to generate [Star Amulets].", "That means it\'s best to have a variety of Gifted Bees.", "Now, hurry up if you want this [Star Egg]:", "Defeat 100 Fire Ants, 30 Giant Ants, 1 King Beetle...", "And obtain a score of 75 or more in the Ant Challenge." }
        },
        Finish = {
            Say = { "You gave that King Beetle a ROYAL WRECKING!", "And you\'ve kept the ants at bay... for now...", "So I\'m willing to give you this: my [Star Egg].", "Hatch it and you will always obtain a Gifted Bee you don\'t already have.", "After that, go check out the Star Hall above the Noob Bear\'s shop.", "For every Gifted Bee type you have, you can claim 1 Royal Jelly every day.", "And once you\'ve obtained enough different Gifted Bee types, you can generate [Star Amulets].", "But don\'t take too long - we aren\'t finished yet." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Ultimate Ant Annihilation 1",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Ant",
                    Amount = 250
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 10
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000000
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 11
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "Are you ready for your biggest challenge?", "Think you\'re tough enough to take out those ants once and for all??", "If you can - I\'ve got something even better than the [Star Egg] to give you.", "A [Star Treat]!", "Feed one to a bee, and it will immediately become Gifted!", "This lets you choose whichever Gifted Hive Bonus you want.", "And it\'s the ONLY way to obtain Gifted Event Bees!", "If you want this [Star Treat] here\'s what you\'ll need to do:", "Eradicate that ant hill once and for all and BONK UP THE MOUNTAIN!", "Quest #1 of 5:", "Defeat 250 Ants, 10 Spiders, and 5 Werewolves." }
        },
        Ongoing = {
            Say = { "The Tabby Bee was raised by cats - which are natural born KILLERS.", "Feed a Tabby Bee a [Star Treat] and it becomes a Gifted Tabby Bee!", "Gifted Tabby Bee permanently increases the Critical Power of your entire swarm by 50%...", "Allowing your bees to dish out even more damage.", "Now go out there and defeat 250 Ants, 10 Spiders, and 5 Werewolves." }
        },
        Finish = {
            Say = { "Each individual ant is PUNY and WEAK.", "But together, they stand a chance of taking over the world!", "Lucky for us, the bees are always one step ahead.", "Just 4 more quests and I\'ll give you my [Star Treat]." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Ultimate Ant Annihilation 2",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Ant",
                    Amount = 250
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Flying Ant",
                    Amount = 150
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Scorpion",
                    Amount = 50
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 15000000
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 6
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 12
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "Every time you defeat a King Beetle, you have a small chance of obtaining a [King Beetle Amulet].", "And each King Beetle you defeat increases the average quality of the next amulet you obtain.", "You\'ll need to hunt down many King Beetles to get an optimal one!", "Now prepare for ROUND 2:", "Defeat 250 Ants, 150 Flying Ants, 50 Scorpions, and 1 King Beetle!" }
        },
        Ongoing = {
            Say = { "All monsters have a variety of items they can drop on defeat.", "For example, Scorpions can drop [Pineapples] and [Strawberries]...", "And they even have a tiny chance of dropping [Gold Eggs]!", "Defeating monsters is how I obtained the eggs I gave to you.", "Go test your luck:", "Defeat 250 Ants, 150 Flying Ants, 50 Scorpions, and 1 King Beetle!" }
        },
        Finish = {
            Say = { "FEEL THE BONK!!!!", "Just 3 more quests and I\'ll give you my [Star Treat]." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Ultimate Ant Annihilation 3",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Ant",
                    Amount = 500
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Army Ant",
                    Amount = 150
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 75
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 20000000
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 7
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 13
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "What? Getting tired?", "It isn\'t going to get any easier!", "Tough it up and get ready for the main event...", "WE\'RE IN THE END GAME NOW!", "Defeat 500 Ants, 150 Army Ants, 75 Mantises, and 1 King Beetle." }
        },
        Ongoing = {
            Say = { "Defending the mountain isn\'t easy, but someone has to do it.", "Can\'t make honey if the ANTS take over!", "Go out there and defeat 500 Ants, 150 Army Ants, 75 Mantises, and 1 King Beetle." }
        },
        Finish = {
            Say = { "Looks like my lessons are starting to pay off.", "You\'re a force to be reckoned with!", "Let\'s stay focused and close it out!", "Just 2 more quests and I\'ll give you my [Star Treat]." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Ultimate Ant Annihilation 4",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Fire Ant",
                    Amount = 500
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Flying Ant",
                    Amount = 250
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 250
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 250
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 25000000
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 8
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 14
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "They\'re panicing now...", "They\'re throwing out everything they\'ve got, trying to get us to back down.", "Call their bluff! Let\'s end the ants once and for all!", "And let\'s not neglect our duty to protect the fields...", "The Ladybugs and Rhino Beetles are weak but SNEAKY - they\'ll strike while you\'re distracted.", "Defeat 500 Fire Ants, 250 Flying Ants, 250 Ladybugs, 250 Rhino Beetles, and 1 King Beetle." }
        },
        Ongoing = {
            Say = { "While you\'re busy taking down the ants, I\'m fighting to keep other threats at bay...", "The mountain is constantly under threat by enemies you could never even DREAM of.", "You do your part, I\'ll do mine.", "Defeat 500 Fire Ants, 250 Flying Ants, 250 Ladybugs, 250 Rhino Beetles, and 1 King Beetle." }
        },
        Finish = {
            Say = { "You\'re doing me proud out there.", "But the biggest challenge is yet to come...", "Complete it, and the [Star Treat] is yours." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Ultimate Ant Annihilation 5",
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Ant",
                    Amount = 1000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Army Ant",
                    Amount = 500
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Giant Ant",
                    Amount = 100
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 3
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Tunnel Bear",
                    Amount = 1
                }, {
                    Type = "Get Score",
                    Challenge = "AntChallenge",
                    Amount = 100,
                    Description = "Get a Score of 100 in the Ant Challenge."
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "StarTreat",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "When you first got here, you looked like a chump.", "You had a handful of bees, a tiny backpack...", "You could hardly hold your own with the beetles!", "But I saw the potential in you and your swarm.", "Here we are, after all your training...", "And the potential I saw has become a reality!", "I taught you how to FIGHT! Now I need something in return:", "BONK THOSE BUGS SO HARD THEY STAY OFF OUR OF OUR MOUNTAIN FOR 1,000 YEARS!", "And one more thing...", "Help me defeat another threat that\'s been lurking beneath the ground this whole time.", "Take down the Tunnel Bear!", "Prepare your swarm and dive into the top of the Instant Converter near Science Bear.", "Come back when you\'ve finished this final quest and the [Star Treat] is yours." }
        },
        Ongoing = {
            Say = { "We\'re under attack from all sides. This is no time to chat.", "Defeat 1000 Ants, 500 Army Ants, 100 Giant Ants...", "3 King Beetles, and 1 Tunnel Bear." }
        },
        Finish = {
            Say = { "A natural born FIGHTER just like myself!", "The mountain is safe for now thanks to you and your bees.", "I\'m proud to have you as a partner in defending our home.", "Here it is: your [Star Treat]!", "Feed it to any bee and it will immediately become Gifted.", "Keep training and working to grow your swarm...", "We\'re safe for now, but a new threat could surface at any time." }
        }
    });
    p1:AddEvent({
        Ongoing = {
            Say = { "I\'ve got no more challenges for you!", "Maybe after the next update...", "Until then, keep training, keep fighting...", "Keep this mountain safe!", "Oh, and one more thing:", "\"BOPMASTER\"" }
        }
    });
end;