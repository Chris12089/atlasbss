-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1, Name: init
    require(game.ReplicatedStorage.Quests.Beesmas2026Quests).InitRileyBee(p1);
    p1.DisplayName = "Gifted Riley Bee";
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
                Flags = { "RileyBeeTranslated" }
            }
        },
        Quest = {
            Name = "Riley Bee\'s Ornament",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 250000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Color = "Red",
                    Amount = 100000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Strawberry",
                    Amount = 500
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Scorpion",
                    Amount = 25
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Fire Ant",
                    Amount = 10
                }, {
                    Type = "Use Toy",
                    Toy = "Red Field Booster",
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
                    Type = "RedExtract",
                    Amount = 5
                }, {
                    Category = "Ornament",
                    Type = "Electric Candle"
                } },
            Expiration = Value
        },
        Start = {
            Say = { "YEAH!!!! BEESMAS!!!!", "What you get me this year? Let me see!", "...", "Oh, we\'re not doing presents this year?", "Aww man... Well, that\'s alright!", "We can still work to SPICE up the Beesmas tree!", "I\'ve got an idea for a perfect ornament to represent the Red Bees.", "Let\'s just say it\'s going to be pretty hot!", "Here\'s what I\'ll need from you:", "Collect 250,000,000 Red pollen...", "Collect 100,000,000 Red pollen from the Cactus Field...", "Collect 500 Strawberry Tokens...", "Defeat 25 Scorpions...", "Defeat 10 Fire Ants...", "And use the Red Field Booster 5 Times!", "OK, give it all you\'ve got. We can\'t let the Blue Bees show us up!" }
        },
        Finish = {
            Say = { "Right on!!! With that out of the way, let me finish up...", "...(Snip snip snip)...", "...(Glue glue glue)...", "OOOOO! SMOKIN\' HOT!", "It\'s the [Electric Candle Ornament]!", "With that flashing LED flame, we\'ll stand out on the tree for sure!", "It represents the firey-hot nature of the Red Bees! And the new Flame Heat mechanic.", "Stand near any flame created by a Fire Bee or an ability like Ignite to build up Flame Heat.", "The higher your Flame Heat, the more Red Pollen, Red Instant Conversion, and Bee Attack you have!", "Yep. This candle will completely out-shine whatever the Blue Bees put on the tree.", "With it on the Beesmas Tree, you\'ll receive the following boosts:", "+10% Capacity", "x1.1 Red pollen", "x1.25 Pollen from the Mushroom Field.", "And x1.25 Pollen from the Rose Field!", "Happy holidays!!" }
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
                Flags = { "RileyBeeTranslated" }
            }
        },
        Quest = {
            Name = "Egg Hunt: Riley Bee",
            Tasks = { {
                    Type = "Collect Goo",
                    Zone = "Rose Field",
                    Amount = 10000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Color = "Red",
                    Amount = 2500000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Strawberry",
                    Amount = 200
                }, {
                    Type = "Collect Tokens",
                    Tag = "Red Bomb",
                    Amount = 800
                }, {
                    Type = "Collect Tokens",
                    Tag = "Red Jelly Bean",
                    Amount = 5
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Fire Ant",
                    Amount = 50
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
                    Type = "RedExtract",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 5
                }, {
                    Category = "Buff",
                    Type = "Mushroom Field Boost",
                    Amount = 5
                } },
            Expiration = Value2
        },
        Start = {
            Say = { "Egg Hunt time!!", "We each get to give you a limited time quest, huh?", "Well I won\'t go easy just cause it\'s an event!", "That\'s right, hotshot. You wouldn\'t be talking to me if you couldn\'t handle it!", "This [Marshmallow Bee] is so cute I don\'t want to give it up.", "Plus I\'ve got a LOT more to give out as a reward, so it\'s got to be a challenge.", "So rev up those bees of yours and get ready to rock!" }
        },
        Ongoing = {
            Say = { "I figured I\'d put a little of everything in the Egg Hunt quest.", "Really go all out cause it\'s a special occasion.", "That\'s how we do it here in the Red HQ! We go all out!" }
        },
        Finish = {
            Say = { "Egg Hunt, more like [Strawberry] and Red Bomb hunt, am I right?", "Haha!! That was pretty tough, wasn\'t I right?", "Not tough enough to stop you and your RED BEES! Can\'t stop us!", "Now here\'s a special Egg Hunt basket prepared right here in the Red HQ.", "It\'s got TONS of rad stuff!! You\'ll see over there. 👉" }
        }
    });
    p1:AddEvent({
        Type = "Options",
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "RileyBeeTranslated" }
            } },
        Start = {
            Say = { "BzzzzZZz buzz Bzz.", "Bzz BZZ bz buzzz zz!!", "(Gifted Riley Bee is speaking in buzzes)" }
        },
        Unready = {
            Say = { "Bzzz bbuz zzz?" }
        },
        Options = {
            {
                Text = "Give Translator to Gifted Riley Bee.",
                ActionTag = "GiveTranslatorToRileyBee",
                Requirements = { {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "Translator",
                                Amount = 1
                            } }
                    } },

                Action = function(p2) -- Line: 210, Name: Action
                    require(game.ServerStorage.PlayerTools).GiveTranslator(p2, "RileyBeeTranslated");
                end,

                Response = {
                    Say = { "Get this thing out of my face!!", "...", "Whoa - you understood me?", "I\'m speaking with a beekeeper!", "That\'s radder than a Rad Bee!!", "I\'m Riley Bee, Leader of the Red Bees.", "And this is the Red Headquarters!", "Here, the Red Bees and I coordinate, plan, train, and strategize...", "We\'ve discovered how to boost the red flower fields!", "We\'ve developed highly advanced Red Guards!", "That\'s why WE\'RE the best. Red ROCKS - Blue just can\'t keep up!", "You look like a promising Red Beekeeper!", "But to truly become a Red Master, you\'ll need some guidance.", "Complete my quests, and I\'ll reward you with some [Red Extracts]!", "Those can be used to boost your red pollen collection...", "Or to craft some of our state-of-the-art red equipment!", "Each time you perform a quest for me, they\'ll become more difficult.", "But every once in a while, you may just earn yourself some RIGHTEOUS rewards!", "Sound good?", "OK! Talk to me again when you\'re ready to start." }
                }
            },
            {
                Text = "Leave",
                Response = {
                    Say = { "Bzz buzz?!" }
                }
            }
        }
    });
    p1:AddEvent({
        Type = "Repeat Quest",
        QuestPool = "Riley Bee",
        Unready = {
            Say = { "I\'m busy - BUZZ OFF!" }
        },
        Cooldown = {
            Say = { "A cooldown!!???!", "If you\'re seeing this, there\'s probably a problem.", "Might have something to do with the clock on your device changing.", "Report it to Onett - the real one, not the guy trying to get that lid open." }
        },
        Start = {
            Say = { "Red ROCKS! Alright!!!", "It\'s time for another red-related quest.", "Complete it, and you\'ll be 1 step closer to becoming a Red Master!!", "AND - you\'ll earn yourself a [Red Extract]!", "[Red Extracts] boost red pollen by x1.25 for 10 minutes...", "And they\'re used to craft some radical red equipment.", "After every 5th quest, I\'ll give you a bonus...", "And every once in a while - that bonus may be HUGE!!!!", "I\'ve loaded the next quest into your Quest Menu.", "Get it done and report back!" }
        },
        Ongoing = {
            Say = { "Each time you complete one of my quests, they get harder!", "Harder and harder - they just keep going!!!", "Want to know why?", "CAUSE RED BEES DON\'T QUIT!", "That\'s why WE\'RE ON TOP!!!", "Go out there and finish my quest!" }
        },
        Finish = {
            Say = { "Right on right on right on!!!!", "Good work out there, you\'re advancing the red cause!", "Here\'s a [Red Extract] to help you advance even more!!", "We gotta keep on working, keep on fighting...", "Keep on keeping on to keep ahead of the Blue Bees!", "RED RULES!!!!!" }
        }
    });
end;