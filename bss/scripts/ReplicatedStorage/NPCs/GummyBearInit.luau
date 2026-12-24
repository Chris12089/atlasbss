-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2, Name: init
    p1:AddEvent({
        Quest = {
            Name = "Begin The Goo Invasion",
            Expiration = 1529298000,
            Tasks = { {
                    Type = "Collect Goo",
                    Amount = 500
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 750
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                } }
        },
        Start = {
            Say = {
                "BOOM! SPLAT!",
                "HAH... I am Gummy Bear!",
                "This is my bee, Gummy Bee.",
                "And that\'s my Gummy Cannon!",
                "I\'m on a mission to spread my sweet Gummy Bees all around the universe!",
                "I\'ll cover this whole mountain in GOO to claim it for my GUMMY EMPIRE!",
                "YOU will join my cause! Complete all 15 of my initiation quests and I\'ll give you a [Gummy Bee Egg]!",
                "First, Collect 500 goo.",
                "When I shoot gumdrops from my Gummy Cannon, they cover flowers in goo.",
                "Collect pollen from those flower to receive bonus honey, and GOO!",
                "The bigger the goo puddle, the more honey and goo you get!",
                "You can also create goo with [Gumdrops], I\'ve got some for you behind my cannon.",
                "Activate your [Gumdrops] while standing in a field to cover the flowers in goo!",
                "If you need more [Gumdrops], you can get them from defeating enemies.",
                "Try teaming up with your friends to share [Gumdrops] and create large puddles!",
                "I\'ll tell you when I\'m about to fire my cannon at a field. Let\'s get GOO-ing!"
            }
        },
        Ongoing = {
            Say = { "Flowers covered in goo give you bonus honey (and goo) when you collect from them.", "The bigger the goo puddle, the more you get!", "When I shoot gumdrops at a field, always look for the biggest puddle.", "You can even combine your own [Gumdrops] with existing puddles to create even larger ones!", "Go try it! Collect 500 goo." }
        },
        Finish = {
            Say = { "GOO-d job! HAH.", "Gummy Bee says it thinks you look promising.", "I\'m not convinced yet! Come back when you\'re ready for the next test." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Patient Plundering",
            Expiration = 1529298000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 5
                }, {
                    Type = "Collect Goo",
                    Amount = 2000
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 3000
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "Each place I invade offers something new to my Gummy Empire.", "I\'ve heard the flowers on this mountain produce rare Honey Tokens!", "I need you to collect some of those to help fund my mission.", "Collect 5 Honey Tokens while you gather 2,000 more GOO!", "Remember: Always collect from the largest goo puddle! It gives you the most goo.", "And if you need more [Gumdrops], you can get them from defeating bugs!" }
        },
        Ongoing = {
            Say = { "It takes dedication and patience to find  Honey Tokens.", "Those are only some of the virtues I require out of a Gummy Soldier.", "Go out there and prove you\'ve got what it take.", "Collect 5 Honey Tokens and gather 2,000 more goo!" }
        },
        Finish = {
            Say = { "With each quest you prove yourself more loyal to my GUMMY EMPIRE!", "I\'ll give you some [Gumdrops] each time so you can keep spreading the goo too.", "We won\'t stop until this entire mountain is PINK and TEAL." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Piecewise Invasion",
            Expiration = 1529298000,
            Tasks = { {
                    Type = "Collect Goo",
                    Amount = 3500,
                    Zone = "Clover Field"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 6000
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "I\'ve planned this invasion for months!", "I\'ve figured out the optimal method of gooing up this place field by field.", "Gummy Bee is my advisor. And it\'s telling me we need to tackle the Clover Field!", "Take my advice: work together with other Gummy Soldiers to share [Gumdrops].", "You\'ll both benefit from the goo. You will not complete my tests without teamwork.", "Collect 3,500 goo from the Clover Field!", "GO GO GO GO GO GO!" }
        },
        Ongoing = {
            Say = { "Why would anyone oppose the GUMMY CAUSE?", "My only objective is to make the universe sweeter.", "You are here to help me accomplish that!", "Collect 3,500 goo from the Clover Field." }
        },
        Finish = {
            Say = { "Gummy Bee says you did a fine job out in those clovers.", "I say you\'ve got a long way to go!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Colorful Conquest",
            Expiration = 1529298000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 10
                }, {
                    Type = "Collect Goo",
                    Amount = 2000,
                    Color = "White"
                }, {
                    Type = "Collect Goo",
                    Amount = 2000,
                    Color = "Red"
                }, {
                    Type = "Collect Goo",
                    Amount = 2000,
                    Color = "Blue"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 13000
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "Goo does not discriminate - white, red or blue, it doesn\'t matter.", "ALL flowers are GOO FLOWERS to me!", "Get out there and gunk them all until their colors are just a distant memory!", "Collect 2,000 goo from White, Red, and Blue flowers and collect 10 Honey Tokens." }
        },
        Ongoing = {
            Say = { "People think I\'m soft cause I\'m physically soft and squishy.", "I use this to my advantage to catch my adversaries off guard.", "Nobody expects my GUMMY INVASION!", "Collect 2,000 goo from White, Red, and Blue flowers and collect 10 Honey Tokens." }
        },
        Finish = {
            Say = { "I\'m starting to open your eyes to my gummy ways.", "You see it now: GOO is GREAT!", "Gummy Bee says we\'re making great progress.", "Let\'s not lose our momentum!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Stickier Than Spider Webs",
            Expiration = 1529298000,
            Tasks = { {
                    Type = "Collect Goo",
                    Amount = 20000,
                    Zone = "Spider Field"
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 2
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 26000
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "Spiders and their webs are nothing compared to Gummy Bees and their goo.", "Those puny arachnids guard those White flowers like their lives depend on it!", "Guess what SPIDERS, those belong to ME now.", "Collect 20,000 goo from the Spider Field." }
        },
        Ongoing = {
            Say = { "Nothing is good unless it\'s squishy and sweet.", "You look sort of squishy, probably not sweet though.", "You\'ll have to compensate for your lack of sweetness through hard work.", "Collect 20,000 goo from the Spider Field." }
        },
        Finish = {
            Say = { "Spiders are nothing before our gummy might!", "Gummy Bee says those fools should have stayed in their cave.", "Good work soldier, but we\'ve still got more to do." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Four Front Assault",
            Expiration = 1529298000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 20
                }, {
                    Type = "Collect Goo",
                    Amount = 30000
                }, {
                    Type = "Collect Goo",
                    Amount = 5000,
                    Zone = "Mushroom Field"
                }, {
                    Type = "Collect Goo",
                    Amount = 5000,
                    Zone = "Blue Flower Field"
                }, {
                    Type = "Collect Goo",
                    Amount = 5000,
                    Zone = "Strawberry Field"
                }, {
                    Type = "Collect Goo",
                    Amount = 5000,
                    Zone = "Bamboo Field"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 2
                } }
        },
        Start = {
            Say = { "Gummy Bee says let\'s stop playing games.", "I\'m inclined to agree!!!!!", "Each and every one of these fields will fall to my confectionary cannon. BOOM BOOOOM!", "No more chit chat, this is an invasion!", "Collect 30,000 goo..", "Collect 5,000 goo from the Mushroom, Blue Flower, Strawberry, and Bamboo Fields...", "And collect 20 Honey Tokens!" }
        },
        Ongoing = {
            Say = { "Get going soldier:", "Collect 30,000 goo..", "Collect 5,000 goo from the Mushroom, Blue Flower, Strawberry, and Bamboo Fields...", "And collect 20 Honey Tokens." }
        },
        Finish = {
            Say = { "What a mess - just how I like it!", "And it\'ll only get messier from here!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Total Gummification",
            Expiration = 1529298000,
            Tasks = { {
                    Type = "Collect Goo",
                    Amount = 60000
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 75000
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 2
                } }
        },
        Start = {
            Say = { "All around the universe, we\'re in the midst of war...", "A war between GOO and everything that\'s not GOO.", "All other conflicts are TRIVIAL DISTRACTIONS.", "Now collect 60,000 more GOO!" }
        },
        Ongoing = {
            Say = { "I ain\'t picky if the goo is sticky.", "Collect 60,000 goo." }
        },
        Finish = {
            Say = { "Gummy Bee says \"No flower will remain un-gummied!\"", "Just 8 more quests and I\'ll give you a [Gummy Bee Egg] of your own." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Artillery Lessons: Slingshot",
            Expiration = 1529298000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 30
                }, {
                    Type = "Use Toy",
                    Toy = "Slingshot",
                    Amount = 10
                }, {
                    Type = "Collect Goo",
                    Amount = 80000,
                    Zone = "Pineapple Patch"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 2
                } }
        },
        Start = {
            Say = { "A good Gummy Soldier must know how to use artillery.", "My Gummy Cannon takes years of experience to man, you\'re not ready for it.", "I\'ll start you off on something smaller - the SLINGSHOT. BOING BOING!", "Collect 80,000 goo from the Pineapple Patch...", "Collect 30 Honey Tokens...", "And use the Slingshot 10 times." }
        },
        Ongoing = {
            Say = { "You\'ll need to discover a certain number of bee types to use the Slingshot and Cannons.", "To discover more types, try transforming your bees with Royal Jelly.", "You can buy Royal Jelly for Honey at the shop near the Rose Field.", "You can also buy it for tickets from the dispenser near the Noob Bear\'s Shop.", "Now back to work: collect 80,000 goo from the Pineapple Patch...", "Collect 30 Honey Tokens...", "And use the Slingshot 10 times." }
        },
        Finish = {
            Say = { "My Gummy Cannon is used to shoot gumdrops, but the other cannons on the map are used to shoot YOU into the sky.", "They\'re the fastest way to move around the map.", "Just 7 more quests and I\'ll give you a [Gummy Bee Egg] of your own." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "GOO Away, Bugs",
            Expiration = 1529298000,
            Tasks = { {
                    Type = "Collect Goo",
                    Amount = 100000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 10
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 10
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 130000
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 2
                } }
        },
        Start = {
            Say = { "Look at all those bugs sipping up slime faster than I can spread it...", "These beetles have got to go!", "Gummy Bee says your swarm looks like it could make quick work of them.", "Collect 100,000 goo and defeat 10 Ladybugs, 10 Rhino Beetles, and 3 Spiders." }
        },
        Ongoing = {
            Say = { "Gummy Bee is a military mastermind, but it only has 1 attack.", "With GOOd strategy, even a lone Basic Bee can take down a Werewolf.", "Come back when you\'ve collected 100,000 goo and defeated 10 Ladybugs, 10 Rhino Beetles, and 3 Spiders." }
        },
        Finish = {
            Say = { "SPLISH SPLAT SPLAT! BUGS BE GONE JUST LIKE THAT!", "Just 6 more quests and I\'ll give you a [Gummy Bee Egg] of your own." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Colorful Conquest 2",
            Expiration = 1529298000,
            Tasks = { {
                    Type = "Use Toy",
                    Toy = "Slingshot",
                    Amount = 20
                }, {
                    Type = "Collect Goo",
                    Amount = 80000,
                    Color = "Red"
                }, {
                    Type = "Collect Goo",
                    Amount = 80000,
                    Color = "Blue"
                }, {
                    Type = "Collect Goo",
                    Amount = 80000,
                    Zone = "Clover Field"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 170000
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 2
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 2
                } }
        },
        Start = {
            Say = { "As you trudge your way through the goo, you get sweeter and sweeter...", "That\'s how it is with all things!", "I can tell you don\'t quite understand it yet.", "It\'ll seep in in due time.", "Collect 80,000 goo from Red and Blue flowers...", "Collect 80,000 goo from the Clover Field...", "And use the Slingshot 20 times..." }
        },
        Ongoing = {
            Say = { "I cycle through each of the 13 themed fields.", "Sure enough, I reach them all.", "Collect 80,000 goo from Red and Blue flowers...", "Collect 80,000 goo from the Clover Field.", "And use the Slingshot 20 times..." }
        },
        Finish = {
            Say = { "YES! HAHA! It\'s happening... the gooification is almost complete.", "Just 5 more quests and I\'ll give you a [Gummy Bee Egg]." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Artillery Lessons: Yellow Cannon",
            Expiration = 1529298000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 40
                }, {
                    Type = "Use Toy",
                    Toy = "Yellow Cannon",
                    Amount = 30
                }, {
                    Type = "Collect Goo",
                    Amount = 200000,
                    Color = "White"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 250000
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 3
                } }
        },
        Start = {
            Say = { "I love nothing more than firing endless barrages of Gumdrops at pristine fields of flowers.", "There\'s something so satisfying about the KABOOM of a cannon!", "You will come to know it too!", "Collect 200,000 white goo...", "Collect 40 Honey Tokens...", "And use the Yellow Cannon 30 times..." }
        },
        Ongoing = {
            Say = { "You may not be able to experience that joy of launch gumdrops with explosives, but at least you can still fire cannons.", "Collect 200,000 white goo...", "Collect 40 Honey Tokens...", "And use the Yellow Cannon 30 times." }
        },
        Finish = {
            Say = { "AHAH! Isn\'t it a rush?", "Just 4 more quests and I\'ll give you a [Gummy Bee Egg]." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Peace Through Goo-nity",
            Expiration = 1529298000,
            Tasks = { {
                    Type = "Collect Goo",
                    Amount = 200000,
                    Color = "Red"
                }, {
                    Type = "Collect Goo",
                    Amount = 200000,
                    Zone = "Pumpkin Patch"
                }, {
                    Type = "Collect Goo",
                    Amount = 200000,
                    Zone = "Cactus Field"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 400000
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 4
                } }
        },
        Start = {
            Say = { "Gummy Bee and I are made of the very same goo!", "We are practically one creature.", "I want to feel that same closeness with all other things.", "By GOO-IFYING the universe, I will unite us all!", "Help me in my mission of GOO-nity.", "Collect 200,000 from Red flowers...", "200,000 goo from the Pumpkin Patch...", "And 200,000 goo from the Cactus Field." }
        },
        Ongoing = {
            Say = { "If you need some more Gumdrops try using the code \"Tapioca\"", "Those\'ll help you finish this up:", "Collect 200,000 from Red flowers...", "200,000 goo from the Pumpkin Patch...", "And 200,000 goo from the Cactus Field." }
        },
        Finish = {
            Say = { "Gummy Bee says it\'s starting to feel close to you too!", "That means it\'s almost time...", "Just 3 more quests and I\'ll give you a [Gummy Bee Egg]." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Artillery Lessons: Blue Cannon",
            Expiration = 1529298000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 100
                }, {
                    Type = "Use Toy",
                    Toy = "Blue Cannon",
                    Amount = 40
                }, {
                    Type = "Collect Goo",
                    Amount = 300000,
                    Color = "Blue"
                }, {
                    Type = "Collect Goo",
                    Amount = 300000,
                    Zone = "Rose Field"
                }, {
                    Type = "Collect Goo",
                    Amount = 300000,
                    Zone = "Pine Tree Forest"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 650000
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 4
                } }
        },
        Start = {
            Say = { "My primary objective is to make everything SWEETER.", "It may not seem that way when I\'m being so strict, hahaha!", "I\'m someone who understands that to get anything done you\'ve got to be POWERFUL.", "I use the power of my Gummy Cannon to enforce my will on the universe!", "You are on your way to doing the same!", "Next up:", "Collect 100 Honey Tokens...", "Collect 300,000 goo from Blue flowers...", "Collect 300,000 goo from the Rose Field and Pine Tree Forest...", "And use the Blue Cannon 40 times!" }
        },
        Ongoing = {
            Say = { "There is no greater force in the universe than my Gummy Army.", "All things fall to the slow, viscous march of my gooey might.", "Keep working, you\'re part of my cause!", "Collect 100 Honey Tokens...", "Collect 300,000 goo from Blue flowers...", "Collect 300,000 goo from the Rose Field and Pine Tree Forest...", "And use the Blue Cannon 40 times!" }
        },
        Finish = {
            Say = { "Gelatinous judgement is upon us!!!", "All unsweet things must let my goo seep in or be banished from existence!", "What\'s that Gummy Bee? You see our glorious gooey victory approaching fast?", "I see it too!!!!", "Just 2 more quests..." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Goo-ing Goo-mmando",
            Expiration = 1529298000,
            Tasks = { {
                    Type = "Collect Goo",
                    Amount = 500000,
                    Color = "White"
                }, {
                    Type = "Use Toy",
                    Toy = "Blue Cannon",
                    Amount = 20
                }, {
                    Type = "Use Toy",
                    Toy = "Yellow Cannon",
                    Amount = 20
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 10
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Scorpion",
                    Amount = 10
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 880000
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                } }
        },
        Start = {
            Say = { "I like it sweet, the mobs like it SOUR!", "That will not do... oh no no.", "\"Put an end to the beasts once and for all!\" Gummy Bee whispers in my ear.", "My sweet little bee always knows best, HAH!", "You - my loyal recruit - are you ready for a sweet little bee of your own??", "PROVE YOURSELF TO ME, UNSWEET MEATY CREATURE!", "Collect 500,000 goo from White flowers...", "Use the Blue and Yellow Cannons 20 times each...", "And defeat 10 Mantises, 10 Scorpions, and 3 Werewolves." }
        },
        Ongoing = {
            Say = { "There\'s nothing squishy or sweet about those vile creatures!", "They work for the forces of SALT, SOUR, AND MEAT.", "Not in my GUMMY epoch... no sir...", "Collect 500,000 goo from White flowers...", "Use the Blue and Yellow Cannons 20 times each...", "And defeat 10 Mantises, 10 Scorpions, and 3 Werewolves." }
        },
        Finish = {
            Say = { "Gummy Bee! Look!", "Our soldier is beginning the final transformation!!!", "As you collect the GOO, the GOO also collects YOU!", "Just 1 more quests and I\'ll know your transformation is complete..." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Candy Conquest",
            Expiration = 1529298000,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 250
                }, {
                    Type = "Collect Goo",
                    Amount = 750000
                }, {
                    Type = "Collect Goo",
                    Amount = 75000,
                    Zone = "Sunflower Field"
                }, {
                    Type = "Collect Goo",
                    Amount = 75000,
                    Zone = "Dandelion Field"
                }, {
                    Type = "Collect Goo",
                    Amount = 75000,
                    Zone = "Spider Field"
                }, {
                    Type = "Collect Goo",
                    Amount = 75000,
                    Zone = "Pineapple Patch"
                }, {
                    Type = "Collect Goo",
                    Amount = 75000,
                    Zone = "Pumpkin Patch"
                }, {
                    Type = "Use Toy",
                    Toy = "Slingshot",
                    Amount = 30
                }, {
                    Type = "Use Toy",
                    Toy = "Yellow Cannon",
                    Amount = 30
                }, {
                    Type = "Use Toy",
                    Toy = "Blue Cannon",
                    Amount = 30
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "GummyBee",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "AHHAHAHAHAHAHAHAHA!", "Look Gummy Bee - it\'s almost ours!", "Not just the mountain, but the beekeepers too.", "Well trained soldiers of the Gummy Empire!", "There\'s only one thing left for YOU to do...", "Hatch a Gummy Bee of your own!", "Then, just like me, you\'ll never be alone. You\'ll never be lost.", "Gummy Bee will always guide you with it\'s gooey gifts!", "All you need to do is finally finish globulating this unGOO-dly mountain.", "Collect 750,000 goo...", "Collect 75,000 goo from the Strawberry Field, Dandelion Field, Spider Field...", "...Pineapple Patch, and Pumpkin Patch...", "Collect 250 Honey Tokens...", "And use the Slingshot, Yellow Cannon, and Blue Cannon 30 times each." }
        },
        Ongoing = {
            Say = { "BOOM! GLUGSPLUGGLUGLGLGOOL. SPLAT SPLAT SPLAAAAT.", "By now you ought to speak MY language!", "Collect 750,000 goo...", "Collect 75,000 goo from the Strawberry Field, Dandelion Field, Spider Field...", "...Pineapple Patch, and Pumpkin Patch...", "Collect 250 Honey Tokens...", "And use the Slingshot, Yellow Cannon, and Blue Cannon 30 times each." }
        },
        Finish = {
            Say = { "Gummy Bee says \"We are done here.\"", "Not so fast sweet little bee!", "YOU, beekeeper, answer me honestly...", "How sweet is your soul? How squishy is your mind???", "When you close your eyes, do you see the undulating waves of PINK and TEAL?", "Of course you do!!!!!!!!!", "So take it now, hatch it quick and let it lead you - this [Gummy Bee Egg]!", "The universe is big, and so much of it is still ungummied...", "So much left to absorb into my empire! HAH!", "I trust you will maintain the rule of goo here.", "GOO-DSPEED GUMMY SOLDIER!" }
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "Huh? Gummy Bee... what\'s gotten into you???", "...Yes I know this place is the perfect place for a Gummy Bee now...", "But we\'re not looking for a place to rest!", "You\'ve always told me the GOO MUST SPREAD!! It\'s time to go.", "OH. You, soldier, listen here:", "Why don\'t you and your Gummy Bee go help out the other recruits?", "The more Gummy Bees on the mountain, the more you help our cause." }
        }
    });
end;