-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1, Name: init
    p1.DisplayName = "Gifted Bucko Bee";
    require(game.ReplicatedStorage.Quests.Beesmas2026Quests).InitBuckoBee(p1);
    local Value = game.ReplicatedStorage.Xmas2019Deadline.Value;
    p1:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value
            },
            {
                Type = "Have Flags",
                Flags = { "BuckoBeeTranslated" }
            }
        },
        Quest = {
            Name = "Bucko Bee\'s Ornament",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 250000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Color = "Blue",
                    Amount = 100000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 500
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 25
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Army Ant",
                    Amount = 10
                }, {
                    Type = "Use Toy",
                    Toy = "Blue Field Booster",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 250000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "BlueExtract",
                    Amount = 5
                }, {
                    Category = "Ornament",
                    Type = "Snowman"
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Nothing clears one\'s mind more than a serene landscape covered in snow.", "Cools everything down and helps silence noise. Literally and figuratively.", "Winter is definitely the season of choice for the cool, calm, collected Blue Bees.", "This year, we\'ve got a perfect idea for an [Ornament] that\'ll celebrate winter.", "But we\'ll need your help to finish it, here\'s what you\'ve got to do:", "Collect 250,000,000 Blue pollen...", "Collect 100,000,000 Blue pollen from the Cactus Field...", "Collect 500 Blueberry Tokens...", "Defeat 25 Mantises...", "Defeat 10 Army Ants...", "And use the Blue Field Booster 5 times." }
        },
        Finish = {
            Say = { "Beautiful work out there! Now I can wrap this up...", "...(Snip snip snip)...", "...(Knock knock knock)...", "Here we are: The [Snowman Ornament]!", "The perfect representation of the Blue Bees\' love for winter.", "It\'s even got the face of a Frosty Bee.", "Snowmen are a classic icon of Beesmas,", "At least they have been ever since that cartoon came out in the 60s.", "With this [Ornament] on the tree, you\'ll receive the following boosts:", "+10% Capacity", "x1.1 Blue Pollen", "x1.25 Pollen from the Blue Flower Field", "And x1.25 Pollen from the Pine Tree Forest!", "Can\'t wait to see Riley Bee\'s face when you put that on the tree.", "Merry Beesmas and a happy new year!" }
        }
    });
    local Value2 = game.ReplicatedStorage.EggHuntDeadline.Value;
    p1:AddOverrideEvent({
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value2
            },
            {
                Type = "Have Flags",
                Flags = { "BuckoBeeTranslated" }
            }
        },
        Quest = {
            Name = "Egg Hunt: Bucko Bee",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 200
                }, {
                    Type = "Collect Tokens",
                    Tag = "Treat",
                    Amount = 200
                }, {
                    Type = "Collect Tokens",
                    Tag = "Gumdrops",
                    Amount = 10
                }, {
                    Type = "Collect Tokens",
                    Tag = "Pineapple",
                    Amount = 50
                }, {
                    Type = "Collect Tokens",
                    Tag = "Royal Jelly",
                    Amount = 1
                }, {
                    Type = "Collect Tokens",
                    Tag = "Moon Charm",
                    Amount = 5
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blue Jelly Bean",
                    Amount = 5
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ticket",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 15000000
                }, {
                    Category = "Eggs",
                    Type = "MarshmallowBee",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "BlueExtract",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "MoonCharm",
                    Amount = 50
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 15
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 5
                }, {
                    Category = "Buff",
                    Type = "Blue Flower Field Boost",
                    Amount = 5
                } },
            Expiration = Value2
        },
        Start = {
            Say = { "Egg Hunts are all about the thrill of hunting for hidden stuff,", "And the excitement that comes with a stroke of luck.", "When us bees at the Blue HQ were told to come up with an Egg Hunt quest...", "We knew exactly what to do. Keep it simple. Keep it cool.", "But simple doesn\'t have to be easy!", "For our quest, we want you to hunt for a bunch of different tokens.", "Nothing else. Just token hunting, to really capture that traditional thrill.", "We put together a brilliant basket for you when you\'re done.", "As a heads up, you might want to make room for [Micro-Converters]." }
        },
        Ongoing = {
            Say = { "Some tokens are pretty obscure.", "[Royal Jelly] tokens, [Ticket] tokens, you\'ll probably need to get those from mobs.", "The rest will show up eventually. You know how it is." }
        },
        Finish = {
            Say = { "Look at all those beautiful tokens.", "We really put the hunt in Egg Hunt, didn\'t we?", "Well then, like I said, we\'ve got something special for you.", "Just think of me as your own personal Beeaster Bunny!" }
        }
    });
    p1:AddEvent({
        Type = "Options",
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "BuckoBeeTranslated" }
            } },
        Start = {
            Say = { "Buzzuh zz bzz bzz.", "BUZZ bzz bz. Bzzzuh?", "(Gifted Bucko Bee is speaking in buzzes)" }
        },
        Unready = {
            Say = { "Bzzh zz zz." }
        },
        Options = {
            {
                Text = "Give Translator to Gifted Bucko Bee.",
                ActionTag = "GiveTranslatorToBuckoBee",
                Requirements = { {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Translator",
                                Amount = 1
                            } }
                    } },

                Action = function(p2) -- Line: 197, Name: Action
                    require(game.ServerStorage.PlayerTools).GiveTranslator(p2, "BuckoBeeTranslated");
                end,

                Response = {
                    Say = {
                        "What\'s this?",
                        "Hmm, amazing...",
                        "A device that lets me talk to beekeepers...",
                        "Well then, let me introduce myself!",
                        "I\'m Bucko Bee - Leader of the Blue Bees!",
                        "And this is the Blue Headquarters.",
                        "Here, the Blue Bees and I are constantly working...",
                        "Thinking, planning, honing our skills...",
                        "Doing everything we can to advance the Blue cause.",
                        "We\'ve discovered a method to boost the blue fields.",
                        "We\'ve developed highly advanced Blue Guards.",
                        "That\'s what sets us apart - why we\'re always one step ahead of the Red Bees!",
                        "I see you\'ve discovered quite a few Blue Bees. Seem to have some great Blue potential.",
                        "But you\'ll need some training if you\'re hoping to rank up to a Blue Master.",
                        "Complete my quests, and I\'ll reward you with some [Blue Extracts].",
                        "Those can be used to boost your blue pollen collection...",
                        "Or to craft some of the equipment we\'ve developed in house.",
                        "Each time you complete one of my quests, they\'ll become more challenging.",
                        "To make it worth your effort, you\'ll be rewarded a bonus after every 5.",
                        "What do you say? Ready to start?",
                        "Talk to me again, and we\'ll dive right in."
                    }
                }
            },
            {
                Text = "Leave",
                Response = {
                    Say = { "Bzzh zz zz." }
                }
            }
        }
    });
    p1:AddEvent({
        Type = "Repeat Quest",
        QuestPool = "Bucko Bee",
        Unready = {
            Say = { "Hmmm... not quite ready yet." }
        },
        Cooldown = {
            Say = { "A cooldown?", "If you\'re seeing this, there\'s probably a problem.", "Might have something to do with the clock on your device changing.", "Report it to Onett - the real one, not the guy trying to get that lid open." }
        },
        Start = {
            Say = { "Brave, Bold, Blue.", "It\'s time for another blue-themed quest.", "Complete it, and you\'ll be another step closer to realizing your True Blue potential!", "I\'ll also reward you with a [Blue Extract].", "[Blue Extracts] boost blue pollen by x1.25 for 10 minutes.", "They\'re also used as materials for making advanced blue equipment.", "After every 5th quest, I\'ll reward you a bonus.", "And after certain milestones, the bonus may be truly brilliant.", "I\'ve loaded the next quest into your Quest Menu.", "Report back when it\'s complete." }
        },
        Ongoing = {
            Say = { "My quests becoming progressively more challenging.", "There\'s no end to this fight - we just keep moving.", "It\'s this ongoing work that gives us an edge over other bees.", "Do you have what it takes to become True Blue?", "Complete my quests to prove it." }
        },
        Finish = {
            Say = { "Beautiful work!", "You\'ve earned yourself a [Blue Extract].", "But there\'s no time to rest.", "Blue Bees are constantly working, striving...", "That\'s what gives us an edge over the Red Bees.", "Keep moving forward, into the blue." }
        }
    });
end;