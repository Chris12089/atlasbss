-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2, Name: init
    p1.DisplayName = "Sun Bear";
    p1.Expiration = 1539046800;
    p1:AddEvent({
        Quest = {
            Name = "Activating Abilities",
            Expiration = 1539046800,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 15
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Honey",
                    Amount = 2000
                } }
        },
        Start = {
            Say = {
                {
                    Otherwise = "Don\'t think we\'ve met.",
                    IfHasQuest = {
                        Quest = "Token Teaser",
                        Say = "Long time no see."
                    }
                },
                {
                    Otherwise = "I\'m Sun Bear, and I\'m back at the mountain for some more action.",
                    IfHasQuest = {
                        Quest = "Token Teaser",
                        Say = "That\'s right, I\'m back again for some more action."
                    }
                },
                "Last time I visited, the bees really blew my mind!",
                "And in return I jazzed up the place with my awesome [Belt Bags].",
                "Well, this time I\'ve brought something even cooler.",
                "These bad boys: my [Beekeeper\'s Boots]!",
                "Listen up: Shoes are in. They\'re a global sensation.",
                "I\'ve been all over, and everywhere I go they\'re wearing shoes!",
                "You baldfooted folk at the mountain need to get with the times.",
                "I\'m here to help - if you show me a good time of course.",
                {
                    Otherwise = "I\'m here to see those world famous Ability Tokens.",
                    IfHasQuest = {
                        Quest = "Token Teaser",
                        Say = "You know me: I\'m all about those Ability Tokens."
                    }
                },
                "Ability Tokens are created by many types of bees.",
                "Some bees make them all the time, some only make them while you gather pollen from flowers...",
                "And others only make them when they\'re defending you from attackers.",
                "Collecting Ability Tokens causes a bee\'s special ability to activate!",
                "Now let\'s get this party started.",
                "Collect 15 Ability Tokens."
            }
        },
        Ongoing = {
            Say = { "Basic Bees don\'t create abilities, but almost all other bees do.", "You\'ll need to spice up your hive with [Royal Jellies] to start generating Ability Tokens.", "I think I saw one sitting on top of the Ticket Tent as I pulled in...", "You\'ll find that to the right of the hives.", "Come back when you\'ve collected 15 Ability Tokens." }
        },
        Finish = {
            Say = { "Oh yeah, that\'s what I came to see!", "Ok. So I\'m going to be up front with you.", "These aren\'t the only types boots I\'ve got in my RV.", "If you complete 4 more quests, I\'ll give you a pair of boots...", "But you\'ll need to complete way more than that if I\'m going to give you a pair as fine as mine.", "For now, I\'ll give you these: some [Tickets]!", "Save those up and trade them in for something cool.", "For 6 [Tickets], you can get a [Royal Jelly] from the dispenser near the Clover Field.", "Personally, I\'d save them up for an Event Bee in the Ticket Tent.", "Come back when you\'re ready for round two.", "But don\'t take too long - I\'ll hit the road when the timer behinds me runs out." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Sticking To The Staples",
            Expiration = 1539046800,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Bomb",
                    Amount = 20
                }, {
                    Type = "Collect Tokens",
                    Tag = "Boost",
                    Amount = 20
                }, {
                    Type = "Collect Pollen",
                    Amount = 5000
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Honey",
                    Amount = 6000
                } }
        },
        Start = {
            Say = { "There are two kinds of Ability Tokens that make up the core of any hive.", "\"Boost\" and \"Bomb\" Ability Tokens.", "Red and Blue \"Boost\" Tokens increase the pollen you receive from colored flowers for 15 seconds.", "\"Bomb\" Tokens collect pollen from many flowers at once!", "Together, these tokens let you collect tons of pollen in no time.", "Why don\'t you and your bees put on a demonstration?", "Collect 20 \"Bomb\" Tokens, 20 \"Boost\" Tokens, and 5000 pollen." }
        },
        Ongoing = {
            Say = { "If you don\'t have a bee that can make those tokens, you\'ll need to transform your bees.", "Try searching for [Royal Jellies] around the map.", "You can also get them from Brown Bear near the Clover Field.", "Another way to get them is from promo codes...", "Click on the cog icon and redeem the code \"SunSample\" to see what I mean.", "Come back when you\'ve collected 20 \"Bomb\" Tokens, 20 \"Boost\" Tokens, and 5000 pollen." }
        },
        Finish = {
            Say = { "Whoa! With combos like that it\'s no wonder this place produces so much honey.", "Keep it up and you\'ll earn yourself that pair of sweet kicks.", "Believe me, shoe life is awesome.", "With shoes on your feet, you can run faster, jump higher...", "And you even collect pollen just by walking through the flowers!", "If you want to experience it for yourself, you\'ll need to complete 3 more quests.", "But for now, here\'s a little something special..." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Token Treck",
            Expiration = 1539046800,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 100
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 25
                }, {
                    Type = "Collect Tokens",
                    Tag = "Treat",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 25
                }, {
                    Category = "Honey",
                    Amount = 10000
                } }
        },
        Start = {
            Say = { "Bee Ability Tokens are awesome, don\'t get me wrong...", "But tokens come in tons of forms. And they\'re all really cool.", "Every once in a while, tokens will even pop out of the flowers around here.", "Collect those for free honey, or if you\'re lucky, a [Treat].", "In the short time I\'ve been here, I\'ve seen some people find [Treat] Tokens right in that Dandelion Field.", "I want to see some more of that!", "Collect 100 Ability Tokens...", "25 Honey Tokens...", "And 5 [Treat] Tokens..." }
        },
        Ongoing = {
            Say = { "I know for a fact you can find [Treat] Tokens in the Dandelion Field.", "But I\'ve also heard rumors of them popping up in the Spider Field and Pumpkin Patch.", "Come back when you\'ve collected 100 Ability Tokens...", "25 Honey Tokens...", "And 5 [Treat] Tokens..." }
        },
        Finish = {
            Say = { "Nothing more satisfying than collecting tokens, am I right?", "Don\'t think I\'d want to eat a [Treat] found just laying around outside like that though.", "Bees don\'t seem so picky...", "But I\'ll give you some clean [Treats] to feed them too, just cause I\'m nice.", "Complete 2 more quests and I\'ll also give you that pair of boots." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Quick Feet, Sharp Mind",
            Expiration = 1539046800,
            Tasks = { {
                    Type = "Collect Tokens",
                    Amount = 25,
                    Tag = "Haste"
                }, {
                    Type = "Collect Tokens",
                    Amount = 25,
                    Tag = "Focus"
                }, {
                    Type = "Collect Pollen",
                    Amount = 25000,
                    Color = "Blue"
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Honey",
                    Amount = 20000
                } }
        },
        Start = {
            Say = { "My boots are all I need to be a certified speed demon.", "But for a shoeless person like yourself, \"Haste\" Tokens are the way to go.", "Get yourself a Hasty Bee and it\'ll hype you up to get you moving faster!", "My sunglasses block out glare and keep my vision sharp...", "But your only hope is to collect \"Focus\" Tokens.", "A Looker Bee will keep you focused and unlock the potential of critical hits!", "Use those tokens to take yourself to the next level.", "Collect 25 \"Haste\" Tokens and \"Focus\" Tokens each.", "Oh, and 25,000 Blue pollen. Just to mix things up." }
        },
        Ongoing = {
            Say = { "Whats up? Having trouble?", "Psst, try using the promo code \"HasteHelper\".", "Come back when you\'ve collected 25 \"Haste\" Tokens...", "25 \"Focus\" Tokens...", "And 25,000 Blue pollen." }
        },
        Finish = {
            Say = { "Looks like I\'m not the only speed demon in town.", "Imagine how fast you\'ll be moving with \"Haste\" AND boots.", "You\'re getting really close - just 1 more quest and we\'ll finally cover up those feet of yours." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Boot Lootin",
            Expiration = 1539046800,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 250
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 10
                }, {
                    Type = "Collect Tokens",
                    Tag = "Strawberry",
                    Amount = 10
                }, {
                    Type = "Collect Tokens",
                    Tag = "Treat",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Accessory",
                    Type = "Basic Boots"
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Honey",
                    Amount = 50000
                } }
        },
        Start = {
            Say = { "I just came back from the desert.", "The vast arid landscape is awesome in it\'s own way, but it really makes you appreciate places like this.", "Flowers and fruits as far as the eye can see. You and your bees live in a land of plenty.", "Take some time to appreciate it. Go out there and take it all in.", "Collect 10 [Blueberry], [Strawberry], and [Treat] Tokens.", "And 250 Ability Tokens to keep things exciting while I watch." }
        },
        Ongoing = {
            Say = { "I remember what it was like to be shoeless.", "Walking around in the grass all day barefooted, stepping on dirt and bugs.", "Haha, man it was just awful.", "Finish this quest and you\'ll see how much better life gets with boots.", "Collect 10 [Blueberry], [Strawberry], and [Treat] Tokens...", "And 250 Ability Tokens." }
        },
        Finish = {
            Say = { "Good stuff, good stuff!", "Now these are yours: a pair of [Basic Boots]", "To match the basic effort you\'ve put into entertaining me so far.", "Hah, nah you\'re doing great. But I\'m just getting started.", "I\'m only here for a short time and I want to see it all!", "Complete 5 more quests, and we\'ll swap those boots out with something a bit more durable.", "For now, go break those [Basic Boots] in. You\'ll get around faster now.", "Oh, and try walking through the flowers - you\'ll collect pollen just from moving around!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Sprouts For Sun Bear\'s Sanity",
            Expiration = 1539046800,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Boost",
                    Amount = 100
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 20
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Honey",
                    Amount = 60000
                } }
        },
        Start = {
            Say = { "Somethings going on here.", "I swear I saw a huge plant sprout right in the middle of the Sunflower Field.", "I don\'t know what it was, but it wasn\'t a sunflower...", "After a while, it grew so large that it exploded or something, and scattered tokens everywhere!", "You\'ve seen them too, right? I swear I\'m not crazy!", "Before I go any further, I\'ll need your help solving this mystery.", "Go out there and collect 20 tokens from... magic sprouts? Whatever those things are.", "Oh, and 100 \"Boost\" Tokens.", "It could take a while for a sprout to show up so I\'ll need something to keep me entertained." }
        },
        Ongoing = {
            Say = { "What the heck are those things?", "They weren\'t around the last time I visted.", "Help me figure this out...", "Collect 20 Tokens from Sprouts, and 100 \"Boost\" Tokens." }
        },
        Finish = {
            Say = { "So I\'m not goin crazy. That\'s a relief.", "So these things pop up in the middle of a field...", "And they grow as you and your bees collect pollen from that field.", "Once they\'re done growing they pop, scattering tokens all over the place.", "Now THAT\'s awesome.", "Anyways, how you liking those [Basic Boots]?", "They\'re nice, but I\'ve got something even nicer.", "Complete 4 more quests, and we\'ll give you an upgrade." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Thinking About Those Links",
            Expiration = 1539046800,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Token Link",
                    Amount = 100
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 4
                }, {
                    Type = "Collect Pollen",
                    Zone = "Spider Field",
                    Amount = 100000
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Honey",
                    Amount = 75000
                } }
        },
        Start = {
            Say = { "Once you\'ve tried shoes theres just no going back.", "As you hatch more bees, they\'ll produce more and more Ability Tokens.", "The speed boost you get from boots helps you keep up in collecting them all.", "But sometimes even that\'s not enough.", "That\'s where Token Link comes in.", "Collect a Token Link, and it\'ll collect all your other Ability Tokens as well.", "It looks pretty cool, too. It shoots out a bunch of white beams, looks sort of like a spider web.", "Speaking of spiders, let me see your bees defeat some.", "It\'s about time I\'ve seen a good bug-on-bug beatdown.", "Collect 100 \"Token Link\" Tokens and defeat 3 Spiders.", "Wait...", "Make it 4 Spiders.", "Oh, and collect 100,000 pollen from the Spider Field while you\'re out there." }
        },
        Ongoing = {
            Say = { "Only Rage Bee, Exhausted Bee, Shocked Bee, and Music Bee know Token Link.", "You\'ll need to transform your bees into one of those to complete this quest.", "Collect \"Token Link\" Tokens, 100,000 pollen from the Spider Field, and defeat 4 Spiders." }
        },
        Finish = {
            Say = { "Token Link is as cool as it is helpful.", "Did you notice how it gave you bonus honey for every token it collects as well?", "I\'ve heard that bonus honey goes up with the bee\'s level.", "Just a little tip.", "Ok, 3 more quests and will swap your boots out with something a little less basic." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Light Up The Night",
            Expiration = 1539046800,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Bomb",
                    Amount = 250
                }, {
                    Type = "Collect Tokens",
                    Tag = "Moon Charm",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 25
                }, {
                    Category = "Honey",
                    Amount = 100000
                } }
        },
        Start = {
            Say = { "I\'m a busy bear with lots of connections.", "I feel like I\'m always on call.", "That\'s why sometimes I just try to get away to places like this.", "Still, I can\'t help but check my phone all day, you know?", "That\'s why I like nighttime. It\'s the only time I get a break.", "Good thing you guys finally have night at the mountain.", "Here\'s a little tip from a nighttime expert:", "At night, you can see Fireflies wander around in packs.", "Chase them down and you might find yourself some [Moon Charm] Tokens.", "Next time it\'s night, why don\'t you look for some?", "Oh, and light up the night sky with 250 \"Bomb\" Tokens!", "That\'s gonna look pretty rad." }
        },
        Ongoing = {
            Say = { "I\'ve seen people feed [Moon Charms] to their bees.", "Apparently they go crazy for them.", "But I swear I\'ve also seen people use them for something else near that moon on the mountain.", "Anyways, come back when you\'ve collected 10 Moon Charm Tokens and 250 \"Bomb\" Tokens." }
        },
        Finish = {
            Say = { "The night really sooths the soul.", "Complete 2 more quests and I\'ll give you another pair of soothing soles.", "I\'m talking about the soles of shoes, get it?", "Whatever, here\'s some [Treats]." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Show Me The Honey",
            Expiration = 1539046800,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 250
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 500
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 8
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "SunflowerSeed",
                    Amount = 20
                }, {
                    Category = "Honey",
                    Amount = 150000
                } }
        },
        Start = {
            Say = { "Of course I love seeing Bee Abilities and taking in the sights of the mountain...", "But I\'d be lying if I said I didn\'t come here for the honey!", "Yeah, that\'s right. I may be cool, calm and collected. But I\'m still a bear.", "That\'s why Honey Tokens drive me wild! Free honey out of nowhere? Sign me up.", "Some bees even produce Honey Tokens for you.", "Honey Bee and Diamond Bee, from what I\'ve heard.", "Get out there and collect 250 \"Honey\" Tokens!", "And 500 Ability Tokens...", "And defeat 8 Mantises, those things are cool...", "And, hm what else.", "Eh thats enough." }
        },
        Ongoing = {
            Say = { "The \"Luck\" stat increases the honey you get from Honey Tokens that pop out of flowers.", "But that\'s not all - it also makes you more likely to receive rewards after defeating monsters!", "You can raise your Luck by wearing certain items, or by activating the Baby Bee\'s ability.", "Did you get all that?", "Listen, being a beekeeper is complicated stuff.", "You won\'t get very far if you can\'t keep track of your stats.", "If you want to see how much Luck you have, as well as other stats, they\'re listed in the System menu.", "Anyways, here\'s what I want to see:", "Collect 250 \"Honey\" Tokens...", "500 Ability Tokens...", "And defeat 8 Mantises" }
        },
        Finish = {
            Say = { "🎶 Honey honey honey honey! HONEYYYY. 🎶", "Hahaha. Ok, now that was neat.", "You\'re a pretty good host, you know that?", "And I\'m a bear who likes to keep things fair...", "If you entertain me with just 1 more quest, I\'ll give you a pair of boots you\'re gonna love.", "But for now, want some of these [Sunflower Seeds]?", "I could chew on these things all day." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Battle For Boots",
            Expiration = 1539046800,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Focus",
                    Amount = 500
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ant",
                    Amount = 50
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 4
                } },
            Rewards = { {
                    Category = "Accessory",
                    Type = "Hiking Boots"
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Honey",
                    Amount = 250000
                } }
        },
        Start = {
            Say = { "This place is pretty deceptive.", "Looks all colorful and peaceful when you first get here...", "But stick around and you realize things get a little crazy!", "That\'s part of what keeps me coming back.", "I want you and your bees to show me some of the thrills I came to see.", "I mean really WOW me with some intense combat action!", "Complete this quest, and I\'ll give you some boots that put yours to shame.", "Collect 500 \"Focus\" Tokens...", "Defeat 50 Ants...", "And defeat 4 Werewolves.", "It\'s a lot, I know. But trust me, the boots are worth it." }
        },
        Ongoing = {
            Say = { "Running low on [Ant Passes]?", "You can claim a free [Ant Pass] every 2 hours from the green machine behind the 20 Bee Gate.", "Only works if you have less than 10 passes already, though. It\'s for the people who really need them.", "I don\'t need the ones I\'ve been claiming, though. What am I gonna do, take on hundreds of ants all by myself?", "You can use the code \"ExtraPass\" if you want one of mine.", "Come back when you\'ve collected 500 \"Focus\" Tokens...", "Defeated 50 Ants...", "And defeated 4 Werewolves." }
        },
        Finish = {
            Say = { "Alright alright! All that action really picked me up.", "I\'ve got to say, your bees are pretty terrifying when they\'re in battle mode.", "I love it though. You\'ve kept me thoroughly entertained since I got here!", "So here you are, some [Hiking Boots]!", "Those are some well-crafted boots, let me tell you. Durable, but still comfortable.", "Perfect for getting around a place like this.", "These offer more speed and collection than [Basic Boots].", "But most importantly, they allow you to jump higher. Great for traversing rocks and cliffs.", "Happy? You\'re welcome. Go ahead and test them out." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Sun Bear\'s Scavenger Hunt",
            Expiration = 1539046800,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Sunflower Seed",
                    Amount = 50
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 50
                }, {
                    Type = "Collect Tokens",
                    Tag = "Strawberry",
                    Amount = 50
                }, {
                    Type = "Collect Tokens",
                    Tag = "Pineapple",
                    Amount = 50
                }, {
                    Type = "Collect Tokens",
                    Tag = "Treat",
                    Amount = 150
                }, {
                    Type = "Collect Tokens",
                    Tag = "Haste",
                    Amount = 250
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 100
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 500
                }, {
                    Category = "Honey",
                    Amount = 500000
                } }
        },
        Start = {
            Say = { "Tokens popping out of flowers is something you don\'t see just anywhere.", "And those big sprout things, let me tell you...", "I\'ve been all around the world, and I\'ve never seen ANYTHING like those before.", "Now, hear me out.", "I bet you\'re pretty happy with your [Hiking Boots], but I see you staring.", "You want [Beekeeper\'s Boots] like mine, dont you?", "These babies are top-of-the-line. They don\'t get any finer than this.", "So here\'s my proposal, complete just 3 more quests, and I\'ll give you a pair of your own.", "But these aren\'t just any quests.", "I want to see it all. I drove a long way to get here so I\'m going to make it worth my while.", "First up, those tokens I was talking about:", "Collect 50 Sunflower Seed Tokens...", "50 Blueberry Tokens...", "50 Strawberry Tokens...", "50 Pineapple Tokens...", "150 Treat Tokens...", "250 Haste Tokens...", "And, the main event: Collect 100 tokens from Sprouts." }
        },
        Ongoing = {
            Say = { "You know, when you think about it I\'m not even asking for that much.", "The sprouts seem to produce all those treats anyways.", "What? Yeah yeah yeah boo hoo.", "If you really want these boots then just get out there and show me what I want to see." }
        },
        Finish = {
            Say = { "Now THAT\'S a lot of tokens!", "Ok, I think I\'ve seen enough of those treat tokens though.", "Bet you\'re relieved to hear that, haha.", "But theres a few more things I want to see, and they aren\'t any easier.", "For now I\'ll give you the rest of the [Treats] I\'ve got in my RV.", "Someone has to use them before they go bad." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Sun Bear\'s Abili-Tour",
            Expiration = 1539046800,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Boost",
                    Amount = 2000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Bomb",
                    Amount = 2000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Token Link",
                    Amount = 1000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Focus",
                    Amount = 1000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey Gift",
                    Amount = 250
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 2
                }, {
                    Category = "Honey",
                    Amount = 1000000
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "This mountain is world famous for its bees.", "And its bees are world famous for their abilities.", "I\'m world famous for wanting to see world famous things.", "You see where this is going.", "Tell your bees to rev up their... spinning bee powers.", "Cause this time, I want to see the whole gamut.", "Collect 2000 \"Boost\" Tokens...", "2000 \"Bomb\" Tokens...", "1000 \"Token Link\" Tokens...", "1000 \"Focus\" Tokens...", "And 250 \"Honey Gift\" Tokens.", "\"Honey Gift\", not just Honey. I\'m talking about the ones that come from Honey and Diamond Bee.", "Here\'s 1 [Royal Jelly] to potentially give you a bee you might be missing. You\'re welcome.", "Ok start. I\'ll be watching from over here." }
        },
        Ongoing = {
            Say = { "See that clock behind me? Well it\'s ticking down.", "Every second you spend talking to me is another second I\'m not seeing what I came for.", "And once it hits 0, I\'m gone.", "I\'m just being real with you. You\'d get more of out these [Beekeeper\'s Boots] than I will.", "So hang in there and wrap up those Ability Tokens. You\'ve got this." }
        },
        Finish = {
            Say = { "Awww yeahhhh!!!!!", "Good work bees. And you too, but really, those bees though...", "I can\'t get over how those tiny, simple looking creatures are able to do so much.", "I need to start coming back here more often.", "Ok, just a few more quests. I know I\'m making you work for these boots but come on.", "Just look at them. They\'re gorgeous.", "And more importantly, they don\'t go on sale until probably after I leave, I\'m guessing.", "So looks like if you want them, working with me is your only option." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Vicious Bee Begone",
            Expiration = 1539046800,
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Vicious Bee",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 3
                }, {
                    Category = "Honey",
                    Amount = 2500000
                } }
        },
        Start = {
            Say = { "Things just keep getting freakier around here.", "I was just taking a little stroll over to Brown Bear.", "Wanted to catch up before I head out.", "Happened across this spike sticking out of the flower. Got closer to check it out.", "Then all of a sudden, a gosh dang bee popped out and ATTACKED me. I swear it happened!", "This wasn\'t your ordinary bee.", "It was... well, I don\'t know. Something mean.", "Anyways, I high-tailed it back to the campgrounds and haven\'t moved since.", "Look, I\'m here to relax. This place is supposed to be my getaway.", "I can\'t do that if I\'m worried about getting skewered by some bad bee gone rogue.", "If you want my boots, you need to take care of that thing.", "So before we get to your last quests, here\'s what you need to do:", "Defeat 10 Vicious Bees (that\'s what I\'m calling them).", "That\'s right, no Ability Tokens. We don\'t have time for those right now." }
        },
        Ongoing = {
            Say = { "No more quests until you get that thing out of here.", "I didn\'t come here to stress out.", "Defeat at least 10 of them, then we\'ll talk." }
        },
        Finish = {
            Say = { "Yikes! Man I was watching those fights, looked brutal.", "Good thing your bees are so tough.", "What the heck even was that thing??", "Whatever, now that it\'s gone I\'ll need to make the most of the rest of my trip.", "You know what that means.", "Impress me 1 more time, and the [Beekeeper\'s Boots] are yours." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Sun Bear Spectacular",
            Expiration = 1539046800,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 25000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Moon Charm",
                    Amount = 25
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 100
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Giant Ant",
                    Amount = 10
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Accessory",
                    Type = "Beekeeper\'s Boots"
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                }, {
                    Category = "Honey",
                    Amount = 5000000
                } }
        },
        Start = {
            Say = { "I\'m having a great time out here, let me tell you.", "And to be honest, even that mean bee spiced things up.", "But all good things must come to an end.", "That\'s right, it\'s almost time for me to head out.", "I can\'t leave this place with you looking like that, though.", "It would be just wrong.", "So if you show me one last good time, a grand finale to my trip...", "You\'ll be rocking a pair of [Beekeeper\'s Boots] just like yours truly.", "Here\'s what I want to see.", "You might want to sit down for this...", "Collect 25 Moon Charm Tokens.", "Collect 100 Tokens from Sprouts.", "Defeat 10 Spiders", "Defeat 10 Giant Ants", "And collect 25,000 Ability Tokens." }
        },
        Ongoing = {
            Say = { "What happened here while I was gone?", "I come back after 4 months and suddenly everythings gone loco.", "The bees have levels? Ants? Hostile spikey bees??", "Guess I was away for too long.", "Anyways, I\'ve got a lot to see, and can\'t stick around much longer.", "Let\'s wrap this show up and get you decked out in some [Beekeeper\'s Boots]." }
        },
        Finish = {
            Say = { "You guys have done it again.", "That\'s why everywhere I go, I rave about this place.", "This mountain is a must see for anyone who loves bees, honey...", "Or just rad stuff in general!", "I\'d definitely rank it in my top 10.", "But a bear like me isn\'t meant to be tied down.", "I\'ve got places to go, people to see.", "My home is on the road.", "So take these and I\'ll head out:", "Your very own pair of [Beekeeper\'s Boots].", "Thanks for the show, and good work bees. Until next time.", "Take it easy." }
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "My RV doesn\'t look too flashy, but it\'s top-of-the-line.", "I\'ve had it for years, but I\'m always fixing it up.", "Had a little trouble on my way in here though...", "Once I figure out how to get it unstuck I\'ll hit the road.", "Don\'t worry. I don\'t need any help." }
        }
    });
end;