-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2, Name: init
    p1.Expiration = 1526256000;
    p1:AddEvent({
        Quest = {
            Name = "Token Teaser",
            Expiration = 1526256000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 10
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 2
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 2
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1500
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "Check this place out, not bad!", "This mountain is world famous for its honey, so I decided to come see it for myself.", "I\'m Sun Bear, one of the traveling bears.", "I see you\'ve noticed my [Belt Bag].", "I don\'t go anywhere without this thing.", "I happen to have another one if you\'re interested. BUT, I\'ll need something from you in exchange.", "I want you to demonstrate what makes this place so special.", "Show me what your bees are made of!", "Complete these 6 quests, all involving bee abilities, and I\'ll give you a [Belt Bag].", "But make it quick! I\'m only here for a few weeks.", "First off, activate 10 Ability Tokens.", "And while your at it, defeat 2 Ladybugs and 2 Rhino Beetles.", "Go on now! It\'s time to see what all the hype is about." }
        },
        Ongoing = {
            Say = { "Not all bees create Ability Tokens, but most do.", "Collecting them is how you activate your bee\'s abilities.", "Try it out, activate 10 Ability Tokens.", "And while your at it, defeat 2 Ladybugs and 2 Rhino Beetles." }
        },
        Finish = {
            Say = { "So that\'s what those things look like!", "Those are pretty cool. So cool I\'ll give you one of these:", "It\'s a [Ticket]! It can be used to activate special machines or purchase Event Bees from the Ticket Tent.", "You can get them from quests or from defeating bugs and monsters...", "And if you\'re lucky, you may even find one in the flowers.", "But that\'s enough about [Tickets], I know what you really want.", "Complete 5 more quests and I\'ll give you a [Belt Bag]." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Bring On The Bombs",
            Expiration = 1526256000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Bomb",
                    Amount = 25
                }, {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 5000
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5500
                } }
        },
        Start = {
            Say = { "When I first heard about Buzz Bombs I thought it sounded ridiculous.", "How could a bee produce a bomb that collects pollen?", "But I\'ve seen enough crazy things to know that anything possible.", "I just got to see those bombs in action.", "Collect 25 \"Bomb\" Ability Tokens and 5,000 pollen from that Dandelion Field right there." }
        },
        Ongoing = {
            Say = { "I don\'t care which bombs they are, I mean a bombs a bomb right?", "They all look awesome to me!", "Come back when you\'ve collect 25 \"Bomb\" Ability Tokens and 5,000 pollen from the Dandelion Field." }
        },
        Finish = {
            Say = { "Now we\'re getting somewhere! You demolished that field with those things!", "But there\'s more I wanna see.", "Complete 4 more quests and I\'ll give you a [Belt Bag]. Trust me, these things are great." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Boost Brilliance",
            Expiration = 1526256000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Boost",
                    Amount = 50
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 8
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 8000
                }, {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 8000
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 13500
                } }
        },
        Start = {
            Say = { "Now, bombs are undeniably cool, what with the explosion and the whole spectacle of it.", "But I\'m the kind of bear who can appreciate a more subdued kind of cool.", "I want to check out those Boost tokens I\'ve heard so much about.", "Red and Blue Boost increase the pollen you receive from Red or Blue flowers for 20 seconds.", "The best part is, they apparently stack up to 10 times!", "I gotta see this for myself.", "Collect 50 \"Boost\" Ability Tokens.", "And while you\'re at it, collect 5,000 Red and Blue pollen.", "Oh, and defeat 8 Ladybugs, why not?" }
        },
        Ongoing = {
            Say = { "I wonder if there\'s a bee with a White Boost out there somewhere.", "Now that would be cool. Maybe I\'ll search for one when I\'m done here.", "But I still have stuff to see!", "Collect 5,000 Red and Blue Pollen, defeat 8 Ladybugs,", "And collect 50 \"Boost\" Ability Tokens! That\'s what I really want to see." }
        },
        Finish = {
            Say = { "Haha, that was pretty cool not gonna lie.", "I like how the pitch of the sound they make increases as your combo gets higher.", "But we\'re just getting started! I have a lot I want to see and I don\'t have much time.", "3 more quests and I\'ll give you a [Belt Bag] like mine." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "A Need For Haste",
            Expiration = 1526256000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Haste",
                    Amount = 75
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 12
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 31000
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 21500
                } }
        },
        Start = {
            Say = { "I\'ve got a need. A need for Haste.", "That\'s right, I want to see what those Haste tokens do.", "Is it true they can make you move up to TWICE as fast?", "Now that sounds like my kind of ability.", "Collect 75 \"Haste\" Ability Tokens.", "And to put that speed to work...", "Collect 31,000 pollen from the Clover Field and defeat 12 Rhino Beetles" }
        },
        Ongoing = {
            Say = { "What are you standing around talking to me for!?", "I want to see you move fast!", "Collect 31,000 pollen from the Clover Field, defeat 12 Rhino Beetles,", "And collect 75 \"Haste\" Ability Tokens!" }
        },
        Finish = {
            Say = { "Haste seems like the best bee ability to me.", "Think about how much time you waste just walking around...", "And at the end of the day, time is honey.", "But that\'s enough about Haste.", "2 more quest and I\'ll give you a snazzy [Belt Bag] like mine." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "B&B",
            Expiration = 1526256000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Bomb",
                    Amount = 150
                }, {
                    Type = "Collect Tokens",
                    Tag = "Boost",
                    Amount = 150
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 2
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 30500
                } }
        },
        Start = {
            Say = { "Huh, I just thought of something.", "Boosts and bombs on their own, they\'re great and all...", "But imagine if you were to combine them! Boost up your bombs!", "Oh yeah, I can see it now, bombs collecting thousands of pollen at once!", "You just gotta show me that combination in action.", "Collect 150 \"Boost\" Ability Tokens, 150 \"Bomb\" Ability Tokens,", "And defeat 2 Spiders." }
        },
        Ongoing = {
            Say = { "x10 Bomb Combo... x10 Red Boost... large flower bonus...", "The numbers become insane!", "Come on, put those combos to work.", "Collect 150 \"Boost\" Ability Tokens, 150 \"Bomb\" Ability Tokens,", "And defeat 2 Spiders." }
        },
        Finish = {
            Say = { "Now that\'s what I\'m talking about!", "Just 1 more quest and I\'ll give you a mint condition [Belt Bag]." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Snag A Belt Bag",
            Expiration = 1526256000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 1000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 50000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 4
                } },
            Rewards = { {
                    Category = "Accessory",
                    Type = "Belt Bag"
                } }
        },
        Start = {
            Say = { "I\'m starting to see what makes this place so special.", "Those Ability Tokens are out of this world!", "Ok, if you want a [Belt Bag], you\'re gonna have to show me a grand finale.", "How about this:", "Collect 50,000 pollen from the Pineapple Patch...", "Defeat 4 Mantises...", "And collect 1,000 Ability Tokens!" }
        },
        Ongoing = {
            Say = { "Running around collecting tokens looks really satisfying.", "Man, I gotta get myself some bees.", "Ok, here\'s what I\'ll need to see before I give you a [Belt Bag]:", "Collect 50,000 pollen from the Pineapple Patch...", "Defeat 4 Mantises...", "And collect 1,000 Ability Tokens." }
        },
        Finish = {
            Say = { "Whoahoho! Now THAT was cool.", "You\'ve earned this, a brand new [Belt Bag].", "It grants +15,000 Container Space, +50% Conversion Rate, and 1% Critical Chance.", "Container Space allows you to collect more pollen before you have to return to the hive to make honey.", "Base Conversion Rate lets your bees convert more pollen to honey at a time.", "Critical Chance allows you and your bees to occasionally get twice as much pollen from flowers!", "It also lets your bees occasionally deal double damage to enemies.", "Told you it would be worth it, didn\'t I?", "But I\'m not quite done with this place, come talk to me again when you want to show me more." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Focus Feature",
            Expiration = 1526256000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Focus",
                    Amount = 100
                }, {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 100000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 75000
                } }
        },
        Start = {
            Say = { "Whats that? You want to know why my [Belt Bag] looks different from yours?", "That\'s because mines not just any [Belt Bag]...", "Mines a [Mondo Belt Bag]!!", "I told you I\'d give you one like mine... I never said it\'d be identical.", "So you want a [Mondo Belt Bag], huh?", "You have any idea how valuable these things are?", "I\'m gonna have to see a LOT more cool stuff before I hand out one of these.", "For one, I want to see the ability Focus.", "Focus increases your Critical Chance by 3%, and stacks up to 10 times.", "I\'ve heard Looker, Commander, and Music Bees all have that ability.", "So go on then, I\'m getting bored!", "Collect 100,000 pollen from the Cactus Field...", "Defeat 3 Spiders...", "And collect 100 \"Focus\" Ability Tokens!" }
        },
        Ongoing = {
            Say = { "Looker, Commander, and Music Bees all have the ability Focus.", "You\'re gonna need some of them if you\'re going to complete this quest.", "Collect 100,000 pollen from the Cactus Field...", "Defeat 1 Werewolf...", "And collect 100 \"Focus\" Ability Tokens." }
        },
        Finish = {
            Say = { "Did you see those critical hits?", "You can tell you got a critical hit when the pollen number shakes and flashes green.", "Imagine if you had a 100% Critical Chance!", "Ok, complete 5 more quests and I\'ll give you a [Mondo Belt Bag] that\'s just as cool as mine." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Look At Those Links",
            Expiration = 1526256000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Token Link",
                    Amount = 150
                }, {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 80000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 80000
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 90000
                } }
        },
        Start = {
            Say = { "You know whats even cooler than collecting tokens one at a time?", "Collecting ALL active tokens at once!", "I\'ve heard that\'s what the ability Token Link can do.", "Not only that, but it grants bonus honey for every token it collects.", "Isn\'t that something?", "To complete this next quest, you\'re going to need a Rage, Shocked, Exhausted or Music Bee.", "Those are the only bees I know of with the ability Token Link.", "Here\'s what I want to see:", "Collect 80,000 White pollen, 80,000 pollen from the Bamboo Field,", "And collect 150 \"Token Link\" Tokens." }
        },
        Ongoing = {
            Say = { "I\'ve heard Luck increases the amount of honey you get from abilities like Token Link.", "For example, if you have a Beekeeper\'s Mask and Baby Love from Baby Bee...", "You\'d get 1,000 honey from Honey Gift instead of 250!", "Here\'s what I want to see next:", "Collect 80,000 White pollen, 80,000 pollen from the Bamboo Field,", "And collect 150 \"Token Link\" Tokens." }
        },
        Finish = {
            Say = { "There\'s nothing cooler than seeing Token Link activate a ton of abilities at once!", "It really lights up the fields with those white beams.", "But I\'m still not satisfied, I want to see more!", "4 more quests and I\'ll give you a [Mondo Belt Bag].", "You\'re gonna love this thing, trust me." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Bring Back The Boosts",
            Expiration = 1526256000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Boost",
                    Amount = 500
                }, {
                    Type = "Collect Pollen",
                    Amount = 250000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Scorpion",
                    Amount = 6
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 200000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "You know what, I wanna see more boosts.", "I know, I know, you already showed me a bunch of them.", "But I still don\'t feel like I have a full understanding of them, you know?", "Come on now, you get to see them whenever you want. I\'m only vising.", "Collect 250,000 pollen, defeat 6 Scorpions...", "And show me 500 \"Boost\" Ability Tokens.", "I\'m the one with the [Mondo Belt Bag], so I choose what I get to see!" }
        },
        Ongoing = {
            Say = { "Red Boosts are created by Rad, Riley, and Shy Bees.", "Blue Boosts are created by Bucko, Cool, Diamond, amd Frosty Bees.", "Collect 250,000 pollen, defeat 6 Scorpions...", "And collect 500 \"Boost\" Ability Tokens, either color is fine." }
        },
        Finish = {
            Say = { "Boosts are simply bonkers.", "Ok, 3 more quests and you\'ll be sporting a [Mondo Belt Bag] like mine." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Non-Stop Action",
            Expiration = 1526256000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Bomb",
                    Amount = 1000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 150000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 2
                } }
        },
        Start = {
            Say = { "Ok, back to the bombs! I need a better look at them.", "Besides, I\'m sure you never get sick of those things.", "Oh, and you know what else would be really cool?", "Let me see you take on some of those infamous Werewolves I\'ve heard all about.", "Who would have thought there\'d be Werewolves in a peaceful looking place like this?", "Collect 1,000 \"Bomb\" Ability Tokens, and defeat 3 Werewolves." }
        },
        Ongoing = {
            Say = { "Bombs seem to fade away faster than other tokens.", "I bet that\'s because they offer larger combo bonuses than the other abilities.", "Anyways, collect 1,000 \"Bomb\" Ability Tokens and defeat 3 Werewolves." }
        },
        Finish = {
            Say = { "That\'s some intense stuff!!", "I\'m pretty happy with all I\'ve seen so far, but if you want this [Mondo Belt Bag] I\'ll need to see a bit more.", "2 more quests to go." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Fat Stacks",
            Expiration = 1526256000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Haste",
                    Amount = 500
                }, {
                    Type = "Collect Tokens",
                    Tag = "Boost",
                    Amount = 1000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pine Tree Forest",
                    Amount = 150000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 125000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 100000
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Honey",
                    Amount = 200000
                } }
        },
        Start = {
            Say = { "I think I\'m starting to understand how the beekeepers of this place produce so much honey.", "It\'s all about keeping those ability combos going - never losing your stacks!", "Each bee can\'t do much on it\'s own, but together they\'ve got insane potential.", "And you\'re the link that ties them all together.", "Get out there and get those combos rolling!", "Collect 150,000 pollen from the Pine Tree Forest...", "Collect 125,000 pollen from the Pumpkin Patch...", "Collect 100,000 pollen from the Pineapple Patch...", "And collect 500 \"Haste\" and 1000 \"Boost\" Tokens." }
        },
        Ongoing = {
            Say = { "Some abilities combo, others don\'t.", "I\'ve noticed that some Legendary and Event bees tend to have abilities that stand on their own.", "I guess those bees are so good they don\'t need anyone else\'s help.", "Anyways, I didn\'t come here to chat all day. I came here to see cool stuff.", "Collect 150,000 pollen from the Pine Tree Forest...", "125,000 pollen from the Pumpkin Patch...", "100,000 pollen from the Pineapple Patch...", "And collect 500 \"Haste\" and 1000 \"Boost\" Tokens." }
        },
        Finish = {
            Say = { "Hah, I was right. That\'s exactly how you do it.", "Ok, 1 more quest and I\'ll give you a [Mondo Belt Bag]. Promise." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "The Mondo Mission",
            Expiration = 1526256000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 10000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "King Beetle",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Accessory",
                    Type = "Mondo Belt Bag"
                } }
        },
        Start = {
            Say = { "Now, let\'s just be real for a second.", "[Mondo Belt Bags] are worth MILLIONS of honey, you understand?", "Now, I\'m a pretty well off bear, not gonna lie...", "But even the richest bear doesn\'t have enough honey to be tossing [Mondo Belt Bags] around.", "If you want this bag, I\'ll need to see something priceless.", "Something I\'ve only heard about in legends...", "I want to you take down a King Beetle!", "Now, I\'m not even sure if those things exist. But if they do...", "They\'d probably be hanging round the Blue Flower Field, or the Clover Field, places with lots of beetles.", "If the rumors are correct, defeating one won\'t be easy.", "But hey, it wasn\'t easy for me to get this [Mondo Belt Bag] either.", "If you want this bag, here\'s what you gotta do:", "Collect 10,000 Ability Tokens and defeat 1 King Beetle." }
        },
        Ongoing = {
            Say = { "I don\'t care how hard it is, don\'t come whining to me!", "If you want my [Mondo Belt Bag] you\'ll need to show me something that\'ll blow my mind.", "And the only thing I have left to see is someone taking down a King Beetle!" }
        },
        Finish = {
            Say = { "Holy smacks! That was AWESOME!", "This place is, without a doubt, one of the coolest little maps I\'ve ever visited in my life.", "And trust me, I\'ve been all over the place.", "Well, you\'ve been a great host, I can\'t deny that.", "So go ahead and take this, my other [Mondo Belt Bag]!", "It grants you +50,000 Container Space, +100% Conversion Rate, and +2% Critical Chance.", "You and your bees surpassed my expectations, and my expectations were high.", "After all that action, I think I\'ll just relax some.", "I\'ll be heading out soon anyways.", "Take it easy." }
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "This mountain is world famous, and now I know why.", "For such a quaint little place, you sure do run an impressive operation.", "This won\'t be the last time I stop by, thats for sure." }
        }
    });
end;