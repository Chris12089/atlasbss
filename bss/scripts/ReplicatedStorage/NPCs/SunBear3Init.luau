-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2, Name: init
    p1.DisplayName = "Sun Bear";
    p1.Expiration = 1572242400;
    p1:AddEvent({
        Quest = {
            Name = "Bean Bug Busser",
            Expiration = 1572242400,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 25
                }, {
                    Type = "Collect Tokens",
                    Tag = "Bean Bug",
                    Amount = 10,
                    DisplayAsFrom = "Bean Bugs"
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Honey",
                    Amount = 5000
                } }
        },
        Start = {
            Say = {
                "That\'s right, I\'m back.",
                "It\'s me, Sun Bear. The coolest bear.",
                "Back in my favorite podunk mountain town!",
                "Nah I\'m just messin\' with you. This place is special.",
                "But I don\'t have time to chit chat - I\'m not here on vacation.",
                "I was just passing through, and ran into a little trouble.",
                "Nothing I can\'t handle.",
                "But why get my hands dirty when I can pay some chump -",
                "I mean pay some good folks like you to help me. Put you guys to work.",
                "Here\'s the deal: I\'m supposed to be taking a bunch of Bean Bugs to Orlando.",
                "Bean Bugs, you know - purple critters that hop around and shoot [Jelly Beans].",
                "The thing in the cage right behind me.",
                "Anyways, I won\'t bore you with the details. They\'ve broken out.",
                "I need your help to clean up this mess.",
                "Complete 10 quests and I should be able to round them up and head out.",
                "Like I said I\'ll pay you well.",
                "250 [Tickets]! We got a deal?",
                "Nice.",
                "...",
                "You know, 250 [Tickets] don\'t come easy.",
                "How about you make things entertaining for me while I\'m stuck here waiting?",
                "Every year I stop by to see your world famous bees use their crazy abilities.",
                "May as well take in the sights while I\'m here.",
                "Yeah that sounds good. OK.",
                "You want these [Tickets]? You round up those Bean Bugs.",
                "And by round up, I mean collect the Jelly Bean tokens they shoot out of their mouth.",
                "Those Jelly Bean tokens give crazy pollen-collecting buffs!",
                "You beekeepers are lucky I let those bugs loose here.",
                "How do you find them? Well, just wait around I guess.",
                "They hide away most of the time but they\'ll pop out every once in a while.",
                "And while you\'re waiting, let me see those awesome Ability Tokens!",
                "First up: Collect 10 Tokens from Bean Bugs and 25 Ability Tokens.",
                "And make it quick! I\'ve got a deadline.",
                "I\'m out of here when that clock strikes zero with or without those bugs."
            }
        },
        Ongoing = {
            Say = { "Basic Bees don\'t create abilities, but almost all other bees do.", "You\'ll need to spice up your hive with [Royal Jellies] to start generating Ability Tokens.", "I think I saw one sitting on top of the Ticket Tent as I pulled in...", "You\'ll find that to the right of the hives.", "Come back when you\'ve collected 10 Tokens from Bean Bugs and 25 Ability Tokens." }
        },
        Finish = {
            Say = { "Man I can\'t get over the bees from around here.", "Those abilities aren\'t something you see just anywhere.", "Yeah, I\'ve been all around in my RV, seen a ton of bees.", "Bees don\'t make Ability Tokens anywhere else.", "Anyways, you find my Bean Bugs? Well, there\'s way more to go.", "Here, take these. Some [Jelly Beans].", "Don\'t worry, these ones didn\'t come from a Bean Bug.", "9 more quests until you get that fat stack of [Tickets]." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Bombs, Blueberries, and Bean Bugs",
            Expiration = 1572242400,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Bean Bug",
                    Amount = 25,
                    DisplayAsFrom = "Bean Bugs"
                }, {
                    Type = "Collect Tokens",
                    Amount = 50,
                    Tag = "Bomb"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Honey",
                    Amount = 25000
                } }
        },
        Start = {
            Say = { "Every time I come here, there\'s one thing that impresses me the most.", "Watching those \"Bomb\" Tokens light up the fields!", "\"Bomb\" Abilities are the key to collecting massive amounts of pollen in no time.", "If you collect multiple \"Bomb\" Tokens at once, they collect even more!", "At least that\'s what I\'ve heard.", "Why don\'t you go show me what \"Bomb\" Tokens can do?", "Over there in the Blue Flower Field. And bring back some [Blueberries].", "I\'ve heard if you collect from fields with mostly blue flowers, you might find a [Blueberry].", "Yeah, that sounds good. And don\'t forget those Bean Bugs.", "Collect 50 \"Bomb\" Ability Tokens, 5 [Blueberry] Tokens, and 25 tokens from Bean Bugs." }
        },
        Ongoing = {
            Say = { "Only certain bees produce \"Bomb\" Ability Tokens.", "You can see which bees produce which Ability Tokens by clicking on their faces in the Bee Menu.", "You might have to transform your bees with [Royal Jelly] to complete this quest.", "If you need some of that, try talking to Brown Bear.", "Collect 50 \"Bomb\" Ability Tokens, 5 [Blueberry] Tokens, and 25 tokens from Bean Bugs." }
        },
        Finish = {
            Say = { "Whoa! Those bombs look different from last time.", "Way brighter! Totally cool.", "You know what else is cool? Cold hard cash.", "And by cash, I mean [Tickets]. Here\'s a sample of what you\'re in for.", "[Tickets] can be used for tons of things.", "Buying Event Bees, [Royal Jellies], [Magic Beans]", "Even [Stingers] to boost the attack power of your bees for 30 seconds.", "That\'s right, [Stingers]. There\'s a new dispenser behind the 20 Bee Gate, but they\'re pretty expensive.", "Be smart with your tickets. They\'re hard to come by.", "8 more quests to go! These Bean Bugs won\'t round up themselves." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Bean Bugs And Boosts",
            Expiration = 1572242400,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Bean Bug",
                    Amount = 50,
                    DisplayAsFrom = "Bean Bugs"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Boost",
                    Amount = 50
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 100
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 25
                }, {
                    Category = "Honey",
                    Amount = 50000
                } }
        },
        Start = {
            Say = { "You beekeepers know more than anyone that \"Boost\" abilities are where it\'s at.", "Those multiply the amount of pollen you collect from flowers of a specific color.", "Many bees have the Red and Blue Boost abilities.", "And I heard rumors that there\'s even one with a White Boost ability.", "Anyways, you see what I\'m getting at.", "Here\'s what I need:", "Collect 50 \"Boost\" Ability Tokens, 100 Honey Tokens, and 50 tokens from Bean Bugs.", "That\'s the only way we\'ll get those Bean Bugs back in my RV.", "Trust me." }
        },
        Ongoing = {
            Say = { "Where do you find Honey Tokens?", "Where DON\'T you find Honey Tokens, am I right?", "They pop out of mobs when you defeat them, out of the flowers when you collect.", "During Honeystorms they just appear everywhere!", "Trust me, you\'ll find them.", "Collect 50 \"Boost\" Ability Tokens, 100 Honey Tokens, and 50 tokens from Bean Bugs." }
        },
        Finish = {
            Say = { "Man, imagine a beekeeper with \"Boost\" Ability bees.", "They\'d be a real chump.", "Not like you. You\'re cool like me, right?", "You wish. Hah. Nah, you\'re cool.", "Cool enough that I\'ll give you some of my [Gumdrops].", "I eat them cause I\'m normal, but you beekeepers use them to get bonus honey from flowers.", "Open your Items Menu and drag the [Gumdrops] to one of the slots on the bottom of your screen.", "That\'ll let you use them fast whenever you want!", "7 more quests to go and I\'ll have those Bean Bugs in my RV", "And you\'ll have those 250 [Tickets] in your wallet." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Make It Hasty",
            Expiration = 1572242400,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Bean Bug",
                    Amount = 100,
                    DisplayAsFrom = "Bean Bugs"
                }, {
                    Type = "Collect Tokens",
                    Amount = 100,
                    Tag = "Haste"
                }, {
                    Type = "Collect Pollen",
                    Amount = 100000,
                    Zone = "Clover Field"
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Honey",
                    Amount = 75000
                } }
        },
        Start = {
            Say = { "I\'m a busy bear with places to be.", "People to see. That\'s why I\'m always on the road.", "To get places fast, I use my RV.", "You people here, well, an RV is a little out of your league.", "When you need to go fast, you rely on Haste Ability Tokens from your bees.", "Each one makes you move 10% faster for 20 seconds, and stacks up to 10 times.", "At 10 stacks you\'re moving twice as fast - easy math.", "Hope you have bees with Haste, because we need to make it hasty.", "I\'ve got to get those Bean Bugs to Orlando before that timer runs out.", "If you want to get paid, you better hurry!", "Collect 100 Haste Tokens, 100 tokens from Bean Bugs, and 100,000 pollen from the Clover Field.", "I want some of that while I\'m here, can\'t get it anywhere else." }
        },
        Ongoing = {
            Say = { "Hey, I\'m not paying you to chit chat!", "Collect 100 Haste Tokens, 100 tokens from Bean Bugs, and 100,000 pollen from the Clover Field." }
        },
        Finish = {
            Say = { "Haste is cool and all, but you know what\'s cooler? My kicks.", "These boots make me move faster permanently.", "They\'re pretty expensive, but for a busy bear like me, they pay for themselves.", "You can find a pair like these up in the shop behind the 25 Bee Gate.", "But we don\'t have time for shopping, those Bean Bugs are getting into trouble.", "6 more quests to go before you get your big paycheck.", "For now, take some of these [Field Dice].", "Use one of those to grant +100% Pollen from a random field for 15 minutes.", "Yeah, they\'re pretty awesome. Pretty generous of me, huh?" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Total Focus",
            Expiration = 1572242400,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Bean Bug",
                    Amount = 200,
                    DisplayAsFrom = "Bean Bugs"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Focus",
                    Amount = 200
                }, {
                    Type = "Match Pairs",
                    Amount = 5
                }, {
                    Type = "Collect Pollen",
                    Amount = 250000,
                    Zone = "Pineapple Patch"
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Honey",
                    Amount = 150000
                } },

            OnStart = function(p2) -- Line: 323, Name: OnStart
                require(game.ServerStorage.MemoryMatchServer).ValidateGame(p2, "SunBear");
            end,

            ClientOnStart = function() -- Line: 327, Name: ClientOnStart
                require(game.ReplicatedStorage.Gui.MinigameGui).StartGame("MemoryMatch", {
                    GameType = "SunBear"
                });
            end
        },
        Start = {
            Say = { "I spend days at a time on the road.", "It\'s a pretty tough job, trucking exotic things around in my RV.", "Takes a lot of focus.", "You know what else takes a lot of focus?", "Memory Match. It\'s a minigame. I\'ve seen it around here.", "Pay some honey then try to match cards to win the items on them.", "You can find one near the shop in the 10 Bee Zone.", "You know what else takes a lot of focus?", "Critical hits. Those multiply the pollen you collect.", "And how do you get focus? Focus Ability Tokens.", "And you know what else takes even MORE focus?", "Rounding up those Bean Bugs.", "So go out there and collect 200 Focus Tokens,", "Collect 250,000 pollen from the Pineapple Patch,", "Collect 200 tokens from Bean Bugs, and match 5 pairs in Memory Match.", "Here, I\'ll give you a free trial." }
        },
        Ongoing = {
            Say = { "You know what else gives me focus?", "Honey. Yeah, nothing like it.", "And the honey from this place packs a special punch!", "That\'s why I stop by every now and then.", "But that\'s not why I\'m here this time.", "I need to get those Bean Bugs to Orlando.", "Collect 250,000 pollen from the Pineapple Patch,", "Collect 200 tokens from Bean Bugs, and match 5 pairs in Memory Match." }
        },
        Finish = {
            Say = { "Yeah, that\'s what I\'m talking about.", "Pure focus. One track mind.", "Keep your eyes on the road at all times!", "That\'s rule number one.", "Rule number 2:", "Get those Bean Bugs to Orlando or neither of us get paid.", "OK, half way there but we\'ve still got 5 more to go.", "To make this quicker, take these [Micro-Converters].", "Use one and it\'ll instantly convert all pollen in your bag to honey." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "On Your Marks",
            Expiration = 1572242400,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Bean Bug",
                    Amount = 250,
                    DisplayAsFrom = "Bean Bugs"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Mark",
                    Amount = 200
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ladybug",
                    Amount = 30,
                    DisplayAsFrom = "Ladybugs"
                }, {
                    Type = "Collect Pollen",
                    Amount = 500000,
                    Color = "Red"
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "CloudVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 50
                }, {
                    Category = "Honey",
                    Amount = 250000
                } }
        },
        Start = {
            Say = { "Man, those Bean Bugs are getting everywhere...", "Can\'t keep track of them if they keep moving around.", "You know what would help us track them? Leaving marks.", "\"Mark\" Ability Tokens that is. Yeah, can\'t forget those ones.", "\"Mark\" Abilities create sign-looking things around the fields.", "If you stand near them you get various buffs.", "Marks can chain together, to give you SUPER buffs.", "How will that help us get these Bean Bugs into my RV?", "I don\'t know, that\'s what I\'m paying you to figure out.", "Collect 250 tokens from Bean Bugs,", "Collect 200 \"Mark\" Ability Tokens,", "Collect 30 tokens from Ladybugs,", "And collect 500,000 red pollen." }
        },
        Ongoing = {
            Say = { "When I first came here, \"Mark\" Abilities didn\'t even exist.", "That was only 2 years ago. How did the bees evolve so fast?", "Collect 250 tokens from Bean Bugs,", "Collect 200 \"Mark\" Ability Tokens,", "Collect 30 tokens from Ladybugs,", "And collect 500,000 red pollen." }
        },
        Finish = {
            Say = { "Man, those \"Mark\" Abilities didn\'t help track down those Bean Bugs at all.", "They fade away way too fast. What were we even thinking with that plan?", "Well we better come up with something soon.", "I\'ve got a deadline to meet - and people are depending on those Bean Bugs.", "You\'ll need to figure something out soon because there\'s just 4 more quests.", "After that, I\'ll give you your paycheck. 250 [Tickets]." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Look In The Leaves",
            Expiration = 1572242400,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Bean Bug",
                    Amount = 300,
                    DisplayAsFrom = "Bean Bugs"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Leaves",
                    Amount = 25,
                    DisplayAsFrom = true
                }, {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 1000000
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Honey",
                    Amount = 500000
                } }
        },
        Start = {
            Say = { "Where could those Bean Bugs be hiding?", "They\'re pretty big. This doesn\'t make sense.", "Wait a sec - you see that over there?", "Those leaves popping out of the flowers?", "Maybe that\'s them. Yeah, that\'s got to be them.", "If you see leaves popping out of a flower, try collecting from it.", "You might find what we\'re looking for.", "Worst case scenario, you\'ll just get some items.", "And if that\'s not them, well, maybe they\'re in the Cactus Field.", "I don\'t know, just listing places I haven\'t checked yet.", "Go out there and collect 300 tokens from Bean Bugs,", "25 tokens from Leaves,", "And 1,000,000 pollen from the Cactus Field." }
        },
        Ongoing = {
            Say = { "You can find lots of stuff in leaves.", "I found some [Glue] in some leaves one time.", "Nobody believes me. It really happened.", "Collect 300 tokens from Bean Bugs, 25 tokens from Leaves,", "And 1,000,000 pollen from the Cactus Field." }
        },
        Finish = {
            Say = { "Really? They weren\'t in there?", "Are you sure you looked close enough?", "Whatever. Let\'s just move on. We\'re running out of time.", "We\'ve gotten most of the Bean Bugs, but it\'s all or nothing.", "And they\'re supposed to be in Orlando in just a few days.", "Best case scenario, if I drive non-stop, it\'ll take me 48 hours to get there from here.", "Well, we\'ve got 3 quests to go. There\'s still hope." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "What About Sprouts",
            Expiration = 1572242400,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Bean Bug",
                    Amount = 400,
                    DisplayAsFrom = "Bean Bugs"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 1000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 250,
                    DisplayAsFrom = "Sprouts"
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 100
                }, {
                    Category = "Honey",
                    Amount = 1000000
                } }
        },
        Start = {
            Say = { "Hey, I just thought of something.", "Maybe we can lure those Bean Bugs out with a Sprout.", "Nobody can resit a Sprout.", "When people hear those things popping, they all come running.", "Lucky for you I\'ve got a bunch of [Magic Beans] in my RV.", "I\'ll let you have one to test this out.", "Collect 400 tokens from Bean Bugs, 1000 Ability Tokens,", "And 250 tokens from Sprouts." }
        },
        Ongoing = {
            Say = { "Plant that [Magic Bean] to grow a sprout.", "I\'ve heard if you wait until night time, it might turn into a Moon Sprout.", "But we don\'t have time to wait. We need to get those Bean Bugs back in my RV.", "Collect 400 tokens from Bean Bugs, 1000 Ability Tokens,", "And 250 tokens from Sprouts." }
        },
        Finish = {
            Say = { "Guess Bean Bugs don\'t care about Sprouts.", "Probably don\'t even eat regular [Treats].", "I should have known. Should have known.", "Anyways, you\'re still doing a pretty good job.", "Most of the Bean Bugs are back in my RV.", "Yeah, that\'s right.", "You don\'t see it, but every time you collect 100 of those Jelly Beans,", "One of the Bean Bugs gets put back in there. Just trust me.", "2 more quests to go." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Bean Bug Beat Down",
            Expiration = 1572242400,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Bean Bug",
                    Amount = 500,
                    DisplayAsFrom = "Bean Bugs"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Werewolf",
                    Amount = 25,
                    DisplayAsFrom = "Werewolves"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Spider",
                    Amount = 50,
                    DisplayAsFrom = "Spiders"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Mantis",
                    Amount = 100,
                    DisplayAsFrom = "Mantises"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Scorpion",
                    Amount = 100,
                    DisplayAsFrom = "Scorpions"
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Honey",
                    Amount = 2500000
                } }
        },
        Start = {
            Say = { "I figured it out. Where the rest of those Bean Bugs are.", "The monsters are probably hiding them.", "Makes sense, they want to keep them here forever so they always have Jelly Beans.", "I don\'t blame them, but it ain\'t meant to be.", "Those Bean Bugs, they\'ve got jobs, they\'ve got places they need to be.", "Orlando. Not here, this place is meant for bees.", "But we can\'t reason with those monsters out there.", "They only speak one language, if you catch my drift.", "Get out there and collect a bunch of tokens from monsters.", "We don\'t have time for me to list it all so I\'ll just put the tasks in your Quest Menu." }
        },
        Ongoing = {
            Say = { "Hey - make sure you don\'t hurt those Bean Bugs while youre giving the other monsters a brusing.", "My job is to get them to Orlando in one piece, you hear me?", "If I see one bump on those Bean Bugs you ain\'t gettin paid." }
        },
        Finish = {
            Say = { "So the monsters weren\'t hiding the Bean Bugs after all.", "Shoulda known. They ain\'t that clever.", "Well it doesn\'t matter now. We\'ve almost got them all rounded up.", "I can hear the road calling my name already.", "But it\'s all or nothing. Each one of those Bean Bugs needs to make it to Orlando.", "Complete this last quest, and they will.", "And you\'ll be bathing in moolah." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Bean Bug Blackout",
            Expiration = 1572242400,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Bean Bug",
                    Amount = 2000,
                    DisplayAsFrom = "Bean Bugs"
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 250
                }, {
                    Category = "Honey",
                    Amount = 5000000
                } }
        },
        Start = {
            Say = { "Look. I like hanging out here. I really do.", "But I can\'t stick around much longer.", "Those people in Orlando need me. They need those Bean Bugs.", "I\'d love to watch your bees use their crazy abilities all day,", "But we just don\'t have time now.", "All we have time left for is rounding up the rest of those Bean Bugs.", "So complete this quest, and we\'ll both get paid big time.", "All you have to do is collect 2000 tokens from Bean Bugs.", "That\'s right. And by doing that, the last of the Bean Bugs will get put into my RV.", "That\'s how it works. So get out there." }
        },
        Ongoing = {
            Say = { "What do they need the Bean Bugs for?", "I don\'t know. I don\'t ask questions, OK?", "All I know is they\'ll pay me big time once I get them there.", "And so will you. So hurry up!" }
        },
        Finish = {
            Say = { "Now that\'s what I\'m talking about!", "You got them all! Each and every one of those bad boys!", "Knew I could count on you. You beekeepers here are always reliable.", "Well, wish I could stick around and enjoy myself a bit.", "But these Bean Bugs have a place they need to be.", "Orlando, FLA.", "So I\'ll just tie everything down in my RV and head out.", "And of course, I\'m a bear of my word, so these are for you.", "250 [Tickets]! Oh yeah baby!", "Don\'t spend them all in one place.", "OK. I\'m heading out. Thanks for your help.", "I\'ll try to stop by again when I\'m not working.", "Until then, take it easy." }
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "My RV doesn\'t look too flashy, but it\'s top-of-the-line.", "I\'ve had it for years, but I\'m always fixing it up.", "Had a little trouble on my way in here though...", "Once I figure out how to get it unstuck I\'ll hit the road.", "Don\'t worry. I don\'t need any help." }
        }
    });
end;