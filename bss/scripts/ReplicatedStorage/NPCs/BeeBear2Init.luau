-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2, Name: init
    local Value = game.ReplicatedStorage.Xmas2019Deadline.Value;
    p1.DisplayName = "Bee Bear";
    p1.Expiration = Value;
    p1:AddEvent({
        Quest = {
            Name = "Beautify The Beesmas Tree",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 2000
                }, {
                    Type = "Have Ornaments",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 1,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = {
                "Ho ho ho ho ho!",
                "It\'s beginning to look a lot like Beesmas!",
                "That\'s right, it\'s the most wonderful time of the year!",
                {
                    Otherwise = "I\'m Bee Bear! The magical mascot of Beesmas (within the context of Bee Swarm).",
                    IfHasQuest = {
                        Quest = "Beesmas Begins",
                        Say = "And I\'m back! Can you believe it\'s been a whole year since we first met?"
                    }
                },
                "It\'s my duty each winter to flood the world with festive honeyday cheer!",
                "It\'s a huge responsibility and a lot of work, but thankfully I don\'t work alone.",
                "My Festive Bees do most of strenuous stuff, oh yes!",
                "But even they\'re not able to keep up with the global demand for Beesmas festivity.",
                "That\'s why this year I\'ve brought along some extra special little helpers...",
                "The [Cub Buddies]!",
                "These adorable cubs are actually stuffed toys brought to life by pure Beesmas magic!",
                "And I\'ve brought them here to help make this year\'s Beesmas truly special.",
                "If you work to spread Beesmas cheer, you may be able to bring a [Cub Buddy] of your own to life!",
                "Behind you I\'ve set up a Beesmas Tree.",
                "But it\'s not complete yet - oh no. It need [Ornaments]!",
                "Work with the bears around the map to make [Ornaments] to decorate the tree.",
                "Once you\'ve put enough [Ornaments] on the tree, you\'ll be able to open presents!",
                "I\'ve hidden presents just for you all over the mountain!",
                "But they can only be opened through the power of a well-dressed Beesmas Tree.",
                "Those presents are worth it though! Ho ho ho!",
                "I\'ve put a [Festive Bee Egg] in one of them, can you guess which?",
                "And there\'s even the possibility of a [Mythic Egg] in one of the more difficult presents...",
                "[Mythic Eggs] always hatch into Mythic Bees - the newest, rarest, and most ostentatious bees yet!",
                "I won\'t spoil all the surprises! But here\'s something you can know for sure:",
                "If you help decorate the Beesmas Tree and complete 10 of my quests...",
                "I\'ll help you bring to life a Black Bear [Cub Buddy] of your own!",
                "That little munchkin will help keep the wonder of Beesmas alive in your heart all year long!",
                "It will also help you collect Tokens! And even occasionally give you gifts!",
                "But we need to make haste. Beesmas day is approaching fast!",
                "To begin, here\'s what you\'ll need to do:",
                "Collect 1,000 Red Pollen and put 1 [Ornament] on the Beesmas Tree!"
            }
        },
        Ongoing = {
            Say = { "If we don\'t decorate the tree before Beesmas ends, the world will fall into eternal gloom!", "Ho ho ho! Or not, but let\'s not risk it.", "Collect 1,000 Red pollen and put 1 [Ornament] on the Beesmas Tree!" }
        },
        Finish = {
            Say = { "🎵 It\'s beginning to look a lot like Beesmas 🎵", "🎵 Everywhere you goooo 🎵", "🎵 Take a look at the Beesmas Tree 🎵", "🎵 Then turn around and look at me 🎵", "🎵 That\'s hoooow yoooou knooow! (that it\'s Beesmas in Bee Swarm) 🎵", "Ho ho ho! 9 more quests to go until you receive a [Cub Buddy]!", "And before you ask, if you purchased the Cub Buddy pack already...", "I\'ll give you 250 Tickets in it\'s place (you can\'t have 2 Cub Buddies equipped at once, ho ho!)" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Slay Bells Jingling",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 10000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 4
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 2
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 20000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 3,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Ho ho ho! We\'re getting jolly already!", "But something\'s just not right... listen here:", "There are scruges out there actively working to disrupt our festivities.", "Naughty beetles and spiders want to destroy our tree and ruin the mood!", "It\'s a war on Beesmas! We have to fight back!", "Get ready to jingle some SLAY bells, cause it\'s time for a good old-fashioned Beesmas beat-down!", "Collect 10,000 White pollen, defeat 4 Rhino Beetles, and defeat 2 Spiders." }
        },
        Ongoing = {
            Say = { "Naughty bugs deserve EXTRA firm hugs!", "Collect 10,000 White pollen, defeat 4 Rhino Beetles, and defeat 2 Spiders." }
        },
        Finish = {
            Say = { "Oh ho ho! Splendid work out there, an quite persuasive!", "The bugs will certainly learn to appreciate Beesmas after that.", "Yes, there\'s nothing more jolly than spreading Beesmas cheer by force!", "Ho ho! 8 more quests to go until we bring your Black Bear [Cub Buddy] to life!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Blue Beesmas",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 50000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 20000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 25
                }, {
                    Type = "Use Items",
                    Item = "Blueberry",
                    Amount = 25
                }, {
                    Type = "Have Ornaments",
                    Amount = 3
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
                    Type = "RoyalJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlueExtract",
                    Amount = 1,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "My Festive Bees are perfectly cheery little helpers!", "All year long they work in my workshop, creating gifts and [Cub Buddies]!", "But they\'re no help when it comes to collecting Blue pollen.", "Ho ho, oh yes. Their Red Bombs are worthless out there in the Blue fields!", "But if we\'re going to make this Beesmas truly special, we\'ll need pollen of all colors.", "Won\'t you and your bees help where my Festive Bees can\'t?", "Wonderful! Your go-get-em attitude warms a Bee Bear\'s heart.", "Collect 50,000 Blue pollen, 20,000 pollen from the Blue Flower Field,", "Collect 25 [Blueberry] tokens", "Feed 25 [Blueberries] to your bees (they deserve it!)", "And make sure you\'ve put 3 [Ornaments] on the Beesmas Tree!" }
        },
        Ongoing = {
            Say = { "Festive Bees work all year long, non stop, with smiles on their faces!", "They\'re purely motivated by the joy of others. No need for a paycheck. Ho ho!", "Collect 50,000 Blue pollen, 20,000 pollen from the Blue Flower Field,", "Collect 25 [Blueberry] tokens, feed 25 [Blueberries] to your bees", "And put 3 [Ornaments] on the Beesmas Tree!" }
        },
        Finish = {
            Say = { "🎵 I\'ll have a bluuuuuue... Beesmas... without Blue 🎵", "🎵 I\'ll be so bluuuue... thinking... about Blue (pollen) 🎵", "🎵 We\'ll be doing alright... sticking to Red and White 🎵", "🎵 But I\'llll have a bluuue bluuuue Beesmas ~ 🎵", "Ho ho ho, crisis averted! This\'ll be plenty of Blue pollen!", "7 more quests to go until you receive your [Cub Buddy]!", "(Or 250 Tickets if you already bought one)" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Beesmas Blitz",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 150000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Haste",
                    Amount = 100
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 10,
                    DisplayAsFrom = "Sprouts"
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "HastyBeeJelly",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 1,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "The spirit of Beesmas animates the [Cub Buddies], motivates the Festive Bees,", "And it also gives me the power to fly all around the world in less than 24 hours!", "Ho ho ho! I move so fast hyped up on Beesmas bliss that I can\'t even be seen with human eyes!", "You\'ll need to move fast too if we\'re going to save this Beesmas.", "Here\'s a free [Hasty Bee Jelly] to get things moving! Merry Beesmas!!!", "Collect 150,000 Pollen, 100 Haste Tokens and 10 Tokens from Sprouts." }
        },
        Ongoing = {
            Say = { "Oh ho ho! I move so fast sometimes my bees can\'t catch up!", "But my [Cub Buddies] - oh those little ones are so clever!", "They just teleport right behind me, no matter where I go.", "It can be rather startling! And sometimes quite awkward, depending on what I\'m doing. Ho ho!", "Collect 150,000 Pollen, 100 Haste Tokens and 10 Tokens from Sprouts." }
        },
        Finish = {
            Say = { "You completed that quest faster than a rabid reindeer! Wonderful!", "This Beesmas is shaping up to be a marvelous one indeed.", "Your [Cub Buddy] is already starting to twitch - look!", "It\'s still just a doll, but I think it\'s on its way to becoming a real cub!", "All through the magic of Beesmas! Ho ho ho!", "6 more quests and that should do it." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "A Time For Sharing",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 300000
                }, {
                    Type = "Share Jelly Beans",
                    Amount = 10
                }, {
                    Type = "Use Items",
                    Item = "SunflowerSeed",
                    Amount = 50
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 2
                }, {
                    Type = "Have Ornaments",
                    Amount = 5
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 3,
                    IgnoreCap = true
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 250000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Bitterberry",
                    Amount = 10,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Beesmas is a time for giving! A time for sharing!", "A time for loving! A time for snowing!", "A time for eating! A time for shopping!", "A time for bees! A time for bears!", "A time for people of all ages on to play Bee Swarm Simulator on ROBLOX!", "A time for completing Bee Bear\'s quests to spread honeyday cheer!", "A time for putting [Ornaments] on the Beesmas Tree - at least 5 of them!", "A time for collecting 300,000 Red pollen!", "A time for sharing 10 Jelly Bean tokens with other players!", "(Use the [Jelly Beans] item on a flower field and have other players pick them up)", "A time for receiving [Jelly Beans] from Bee Bear so you can do that!", "A time for feeding 50 [Sunflower Seeds] to your bees!", "A time for defeating 2 Spiders!", "A time for waiting until Spiders respawn so you don\'t speed through this quest line!", "A time for joy! A time for festive family fun and so much more!" }
        },
        Ongoing = {
            Say = { "Beesmas is a time for questing!", "A time for looking at your Quest Menu to see what I already told you to do!" }
        },
        Finish = {
            Say = { "🎵 The boosts are right 🎵", "🎵 The buffs are up 🎵", "🎵 We\'re farming fast 🎵", "🎵 And that\'s enough 🎵", "🎵 Simply, having, a wonderful Beesmastime! 🎵", "🎵 ~ Simply, having, a wonderful Beesmastime! ~ 🎵", "Ho ho ho ho! I do prefer Paul\'s solo stuff.", "A wonderful Beesmastime indeed - we\'re halfway through your quests!", "The Beesmas Tree is coming together marvelously! Just look at all those [Ornaments].", "If you complete just 5 more quests, there should be enough Beesmas magic radiating off that tree", "To bring your [Cub Buddy] to life! Yes, pure Beesmas radiation will animate your cub!!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Naughty Or Nice",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 400000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 400000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 1
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Windy Bee",
                    Amount = 1
                }, {
                    Type = "Defeat Monsters",
                    Amount = 1,
                    MonsterType = "Vicious Bee",
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 100,
                    DisplayAsFrom = "Sprouts"
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 2,
                    IgnoreCap = true
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 500000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 2,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 5,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = {
                "There\'s nothing more exciting and satisfying than opening a present!",
                "The joy of suprise, mixed with the joy of knowing someone cares about you -",
                "Oh ho ho, it warms a Bee Bear\'s heart just thinking about it!",
                "That\'s why each year I bring gifts to every good boy and girl and cub!",
                "Everyone deserves to know the joy of opening a present on Beesmas day!",
                "EXCEPT for those who have been naughty...",
                "The only suprise the naughty ones deserve is the shameful suprise of coal in their stocking!",
                "Yes, that\'s something that really happens. It\'s not just an old wives\' tale.",
                "I\'ve got an entire mining operation just to keep up with the coal demand!",
                "Ho ho ho. Yes, the naughty list is outrageously long!",
                "But you and your bees, you\'ve been good all year, haven\'t you?",
                "That\'s why I\'m giving you these [Magic Beans]!",
                "Popping open a Sprout is just like opening a Beesmas Present!",
                "Except it takes more work, and it\'s mandatory for completing this quest.",
                "Collect 400,000 pollen from the Strawberry Field...",
                "Collect 400,000 pollen from the Pineapple Patch...",
                "Defeat 1 Werewolf, 1 Windy Bee, and 1 Vicious Bee..",
                "And collect 100 Tokens from Sprouts! Ho ho ho!"
            }
        },
        Ongoing = {
            Say = { "The Werewolf has been VERY naughty.", "Attacking innocent beekeepers, that\'s not nice! But what\'s worse,", "His appearance completely clashes with the childish aesthetic of this game", "It breaks the immersion!", "Collect 400,000 pollen from the Strawberry Field...", "Collect 400,000 pollen from the Pineapple Patch...", "Defeat 1 Werewolf, 1 Windy Bee, and 1 Vicious Bee..", "And collect 100 Tokens from Sprouts!" }
        },
        Finish = {
            Say = { "Ho ho ho! Well done little one, well done!", "You and your bees are certified nice!", "Not like those rascals Vicious and Windy Bee. Oh no no.", "Those trouble makers have earned themselves spots on my naughty-for-life list!", "Just 4 more quests until you receive your Black Bear [Cub Buddy]." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Unsilent Night",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 1000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Bomb",
                    Amount = 250
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 1000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Moon Charm",
                    Amount = 25
                }, {
                    Type = "Use Toy",
                    Toy = "Moon Amulet Generator",
                    Amount = 1
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 2
                }, {
                    Type = "Have Ornaments",
                    Amount = 6
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 750000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 2,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 3,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "The [Ornaments] on the Beesmas Tree twinkle and glow...", "Ho ho ho! It pleases me so!", "Festive decorations light up the night and bring a wholesome warmth to otherwise scary places!", "They glow just like [Moon Charms] and Fireflies - nature\'s Beesmas Lights!", "Let\'s light up the night with pure Beesmas brilliance!", "Collect 1,000,000 White pollen...", "Collect 250 \"Bomb\" Ability Tokens...", "Collect 1,000 Honey Tokens...", "Collect 25 Moon Charms...", "Use the Moon Amulet Generator 1 time...", "Defeat 2 Werewolves...", "And put 6 [Ornaments] on the Beesmas Tree!" }
        },
        Ongoing = {
            Say = { "I\'m using new magical light sources in this year\'s Beesmas Decorations.", "They\'re cutting edge and purportedly \"not proven to be consumer safe\".", "But as long as we believe in the spirit Beesmas, nothing can harm us!", "Collect 1,000,000 White pollen...", "Collect 250 \"Bomb\" Ability Tokens...", "Collect 1,000 Honey Tokens...", "Collect 25 Moon Charms...", "Use the Moon Amulet Generator 1 time...", "Defeat 2 Werewolves...", "And put 6 [Ornaments] on the Beesmas Tree!" }
        },
        Finish = {
            Say = { "🎵 Siiiilent night.. 🎵", "🎵 Hooooney night... 🎵", "🎵 Bees make great friends alright... 🎵 ", "🎵 Round yon honeycomb, bear, bee and child 🎵 ", "🎵 Make some honey, so tasty and mild 🎵", "🎵 Watch that honey increee-EEease 🎵", "🎵 Wah-atch our hoooney increase 🎵", "What a splendid spectacle that was indeed!", "I can feel the Beesmas spirit illuminating from those Bomb Abilities!", "And the ever-increasing fluorescent glow of the Beesmas Tree! Ho ho ho!", "It\'s getting so bright I can practically feel it!", "I can sense your [Cub Buddy] is nearly ready...", "Just 3 more quests to go!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Presents For Polar Bear",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 1000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Amount = 1000000
                }, {
                    Type = "Complete Quests",
                    Pool = "Polar Bear",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 5,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Want to know the secret ingredient to Beesmas magic?", "It\'s not honey! Ho ho no no - it\'s FAMILY!", "The ones you love most and who love you in return bring Beesmas magic life!", "We\'re all one big happy family here, but there\'s one bear here whose even MORE family to me!", "Polar Bear - my beloved cousin and the greatest chef I know, ho ho!", "Help me make his Beesmas truly magical by completing 5 of his quests!", "And collect 1,000,000 Pollen from the Cactus Field and Rose Field." }
        },
        Ongoing = {
            Say = { "I remember when Polar Bear was just a Cub not unlike these [Cub Buddies]!", "But not nearly as cute. He was quite an ugly baby!", "Thankfully there\'s no Polar Bear Cub skin for the [Cub Buddies]! Ho ho ho!", "Complete 5 quests for Polar Bear,", "And collect 1,000,000 Pollen from the Cactus Field and Rose Field." }
        },
        Finish = {
            Say = { "Oh, splendid! Polar Bear must be simply glowing with Beesmas cheer!", "Did you know that Polar Bear is my YOUNGER cousin?", "He\'s only in his 30s - but I\'m over 250 years old!", "How can that be? Ho ho ho! That\'s a Bee Bear\'s secret.", "Just 2 more quests until your [Cub Buddy] is brought to life!", "(Or if you already bought [Cub Buddy], until 250 Tickets are brought to your wallet!)" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "All I Want For Beesmas Is Goo",
            Xmas = true,
            Tasks = {
                {
                    Type = "Collect Tokens",
                    Tag = "Gumdrops",
                    Amount = 10
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 3
                },
                {
                    Type = "Craft Ingredients",
                    Amount = 20
                },
                {
                    Type = "Collect Goo",
                    Zone = "Sunflower Field",
                    Amount = 50000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Dandelion Field",
                    Amount = 50000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Clover Field",
                    Amount = 50000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Mushroom Field",
                    Amount = 50000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Blue Flower Field",
                    Amount = 50000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Strawberry Field",
                    Amount = 50000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Spider Field",
                    Amount = 50000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Bamboo Field",
                    Amount = 50000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Pineapple Patch",
                    Amount = 50000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Pumpkin Patch",
                    Amount = 50000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Cactus Field",
                    Amount = 50000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Pine Tree Forest",
                    Amount = 50000
                },
                {
                    Type = "Collect Goo",
                    Zone = "Rose Field",
                    Amount = 50000
                }
            },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 10,
                    IgnoreCap = true
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 3500000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 3,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "🎵 I don\'t want a lot for Beesmas 🎵", "🎵 There is just one thing I need 🎵", "🎵 I don\'t care about the tokens 🎵", "🎵 Hidden in the Beesmas Tree 🎵 ", "🎵 I just want this to be real: 🎵", "🎵 Fields covered in pink and teal 🎵", "🎵 Make my wish come truuUUUE 🎵", "🎵 All I want for Beesmas... 🎵", "🎵 Is Goooooooo 🎵", "🎵 gOOOOOooooo 🎵", "🎵 Goooooo-oo-ooooo baaaaabyyyy ~ 🎵", "Ho ho ho ho ho!! Nobody takes it higher than Mariah!", "That\'s right - it\'s time for some Beesmas GOO.", "How do you think I keep all these Festive Bees and [Cub Buddies] together?", "And how do you think we\'re keeping those [Ornaments] on the tree?", "Ho ho! It\'s 50% magic and 50% GOO!", "Gather up those [Gumdrops]. I\'ll give you 10 to start!", "Craft some [Gumdrops] in the Blender at the Badge Bearer\'s Guild.", "And start gathering that GOO to save Beesmas and earn your [Cub Buddy]!", "(There\'s just too many tasks to list, so be a good helper and read your Quest Menu)" }
        },
        Ongoing = {
            Say = { "My Festive Bees and I use goo to help spread Beesmas cheer.", "The Gummy Bear uses goo to subjugate weaker civilizations to his authoritative rule!", "Naughty naughty! Goo should be used for good." }
        },
        Finish = {
            Say = { "Marvelous! You and your bees are some of the best helpers Bee Bear has ever seen!", "And there\'s just 1 more quest now before we\'ll have enough Beesmas spirit", "To bring your [Cub Buddy] to life!", "This mountain is truly beginning to radiate pure Beesmas cheer!", "It\'s getting quite hot - all this radiation - ho ho! But that\'s good!", "The Beesmas Tree is glowing because the magic is becoming REAL!", "It\'s perfectly safe to stand around!", "Ho ho ho! Just one quest to go!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "A Beemas Miracle",
            DisplayName = "A Beesmas Miracle",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 5000000
                }, {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 5000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 250,
                    DisplayAsFrom = "Sprouts"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Moon Charm",
                    Amount = 50
                }, {
                    Type = "Collect Tokens",
                    Tag = "Boost",
                    Amount = 500
                }, {
                    Type = "Collect Tokens",
                    Tag = "Windy Bee",
                    Amount = 50,
                    DisplayAsFrom = "Wild Windy Bee"
                }, {
                    Type = "Share Jelly Beans",
                    Amount = 50
                }, {
                    Type = "Use Items",
                    Item = "SunflowerSeed",
                    Amount = 200
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 5
                }, {
                    Type = "Have Ornaments",
                    Amount = 7
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 10,
                    IgnoreCap = true
                } },

            Rewards = function(p2) -- Line: 746, Name: Rewards
                local v3 = { {
                        Category = "Honey",
                        Amount = 10000000
                    }, {
                        Category = "Eggs",
                        Type = "AtomicTreat",
                        Amount = 1
                    }, {
                        Category = "Eggs",
                        Type = "MagicBean",
                        Amount = 3
                    }, {
                        Category = "Eggs",
                        Type = "FieldDice",
                        Amount = 3,
                        IgnoreCap = true
                    }, {
                        Category = "Eggs",
                        Type = "Micro-Converter",
                        Amount = 3,
                        IgnoreCap = true
                    }, {
                        Category = "Eggs",
                        Type = "JellyBeans",
                        Amount = 3,
                        IgnoreCap = true
                    } };

                if require(game.ReplicatedStorage.ItemPackages).PlayerHas({
                    Category = "CubBuddy",
                    Type = "Black"
                }, p2) then
                    table.insert(v3, {
                        Category = "Eggs",
                        Type = "Ticket",
                        Amount = 250
                    });

                    return v3;
                end;

                table.insert(v3, {
                    Category = "CubBuddy",
                    Type = "Black",
                    Amount = 1
                });

                return v3;
            end,

            Expiration = Value
        },
        Start = {
            Say = { "It warms my heart to see the Beesmas Tree spring to life with [Ornaments]!", "You and your swarm have done a splendid job - my Festive Bees are most impressed!", "And your [Cub Buddy] is nearly ready to spring to life, powered by pure Beesmas Magic!", "Ho ho ho! One more [Ornament] should do it!", "Just one more glowing [Ornament] on that appropriately-sized artificial tree!", "That ought to do it! Beesmas will be saved and your [Cub Buddy] will be real!", "Oh, and just a few other minor tasks we\'ve got to wrap up:", "Collect 5,000,000 Red and White pollen...", "Collect 250 Tokens from Sprouts...", "Collect 50 Moon Charm Tokens...", "Collect 500 \"Boost\" Ability Tokens...", "Collect 50 Tokens from Wild Windy Bee...", "Share 50 Jelly Bean Tokens...", "Feed 200 Sunflower Seeds to your bees...", "Defeat 5 Werewolves...", "And put 7 [Ornaments] on the Beesmas tree!", "Ho ho ho! You\'re practically done!" }
        },
        Ongoing = {
            Say = { "The [Cub Buddies] to my right are my personal helpers!", "It\'s their full time job to look cute, and entice beekeepers to continue on with their quests.", "Collect 5,000,000 Red and White pollen...", "Collect 250 Tokens from Sprouts...", "Collect 50 Moon Charm Tokens...", "Collect 500 \"Boost\" Ability Tokens...", "Collect 50 Tokens from Wild Windy Bee...", "Share 50 Jelly Bean Tokens...", "Feed 200 Sunflower Seeds to your bees...", "Defeat 5 Werewolves...", "And put 7 [Ornaments] on the Beesmas tree!" }
        },
        Finish = {
            Say = {
                "Ooooh! Look, Festive Bees!",
                "Look at the tree! Look at what our friends have accomplished!",
                "By working together with the people of this mountain, you\'ve made Beesmas truly spectacular!",
                "Ho ho ho! This whole mountain is practically covered in a thick layer of Beesmas smog!",
                "It warms our hearts, brings us closer together, and tastes a bit like peppermint!",
                "And it might even do a little something more - like MUTATE YOUR BEES!",
                "THE BEESMAS TREE IS FULLY POWERED!",
                "THE REAL GIFT OF BEE MUTATION HAS BEEN BROUGHT TO THE MOUNTAIN, THANKS TO YOU! HO HO!",
                "Yes - the Beesmas Tree will bombard your bees with radiation",
                "And hopefully cause some merry mutations!",
                "And that\'s not all - look!",
                "Your [Cub Buddy] is alive! It\'s a Beesmas Miracle!",
                "You and your bees are truly special. This [Cub Buddy] (or 250 Tickets) will be in good hands!",
                "Take a look at the Cub Console in your System Menu to see more about it.",
                "Go on and get acquainted with your new friend, then come pay Bee Bear another visit.",
                "If you\'re willing to take this Beesmas to the next level, I\'ve got another reward for you! Ho ho ho!"
            }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Bee Cub Workshop 1",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 10000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 5000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 5000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Royal Jelly",
                    Amount = 10
                }, {
                    Type = "Use Items",
                    Item = "Bitterberry",
                    Amount = 10
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Scorpion",
                    Amount = 8
                }, {
                    Type = "Collect Tokens",
                    Tag = "Cub Buddy",
                    Amount = 100,
                    DisplayAsFrom = "Cub Buddy"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Bitterberry",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 3
                } },
            Expiration = Value
        },
        Start = {
            Say = {
                "Ho ho ho! Your [Cub Buddy] seems to adore you already!",
                "Just look at how it can\'t stand to be apart from your side.",
                "What a precious little tot! Although...",
                "I do believe we could make it even even MORE precious. How?",
                "Oh ho ho, with a little Beesmas flair of course!",
                "If you\'re willing to work overtime during the honeydays...",
                "You can earn yourself a [Cub Buddy Skin] made in the image of yours truly!",
                "That\'s right! A [Bee Cub Buddy Skin]!",
                "I\'m already adorable - can you imagine how cute I was as a baby?",
                "But to make such something that cute takes tremendous effort,",
                "And nearly incomprehensible levels of Beesmas magic!",
                "We\'re already on our way to making this the most festive Beesmas yet.",
                "Why stop now? HO HO!",
                "What\'s more important? Spending time with your real family, or your [Cub Buddy]?",
                "Ho ho ho ho ho. We both know the answer to that.",
                "Complete these next 5 quests, and you\'ll earn this event\'s exclusive skin.",
                "It won\'t be easy though! Meeerrry Beesmas!",
                "Collect 10,000,000 Blue pollen...",
                "Collect 5,000,000 pollen from the Clover Field and Pumpkin Patch...",
                "Collect 10 Royal Jelly Tokens...",
                "Feed 10 Bitterberries to your bees...",
                "Defeat 8 naughty naughty Scorpions...",
                "And collect 100 Tokens from your [Cub Buddy]!"
            }
        },
        Ongoing = {
            Say = { "Cub Buddy skins are purely cosmetic! Ho ho.", "Unless you count the psychological advantage you have over the plebs who missed out on your exclusive skin.", "That\'s something truly magical!", "Collect 10,000,000 Blue pollen...", "Collect 5,000,000 pollen from the Clover Field and Pumpkin Patch...", "Collect 10 Royal Jelly Tokens...", "Feed 10 Bitterberries to your bees...", "Defeat 8 Scorpions...", "And collect 100 Tokens from your [Cub Buddy]!" }
        },
        Finish = {
            Say = { "🎵 Laaaast Beesmas, I gave you some quests 🎵", "🎵 But the very next day, you went AFK... 🎵", "🎵 Thiiiis year, to keep you right here 🎵", "🎵 I\'m giving you something special ~ 🎵", "A [Bee Cub Skin], after you complete 4 more quests! HO ho ho!", "You can have some of these goodies for now though." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Bee Cub Workshop 2",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 25000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mountain Top Field",
                    Amount = 10000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 10000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Treat",
                    Amount = 100
                }, {
                    Type = "Use Items",
                    Item = "Pineapple",
                    Amount = 100
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 10
                }, {
                    Type = "Defeat Monsters",
                    Amount = 4,
                    MonsterType = "Vicious Bee",
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                }, {
                    Type = "Craft Ingredients",
                    Amount = 25
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 25000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "TropicalDrink",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 5,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Ho ho ho! Everything is going so splendidly this Beesmas!", "We\'ve been truly blessed by Bubble Bee Man this year.", "But we musn\'t let up yet - the whole world is depending on us!", "And more importantly - your [Cub Buddy] is depending on you to get that skin!", "Oh, just look at it look at me... so longingly...", "It wants to be a Bee Bear too!", "Your cub\'s been good to you - it deserves a special gift this Beesmas.", "Just 3 more quests and my Festive Bees and I will be able to help you make that a reality!", "Collect 25,000,000 Red pollen...", "Collect 10,000,000 pollen from the Mountain Top Field and Pineapple Patch...", "Collect 100 Treat tokens...", "Feed 100 Pineapples to your bees...", "Defeat 10 Rhino Beetles...", "Defeat 4 Vicious Bees...", "And craft 25 ingredients in the blender!" }
        },
        Ongoing = {
            Say = { "A special [Cub Buddy] deserves a special name.", "You can rename yours at any time in the Cub Console.", "But keep it PG, or you\'ll go straight on the naughty list!", "Collect 25,000,000 Red pollen...", "Collect 10,000,000 pollen from the Mountain Top Field and Pineapple Patch...", "Collect 100 Treat tokens...", "Feed 100 Pineapples to your bees...", "Defeat 10 Rhino Beetles...", "Defeat 4 Vicious Bees...", "And craft 25 ingredients in the blender!" }
        },
        Finish = {
            Say = { "You\'re quite possibly my greatest little helper yet!", "The honeyday cheer you and your bees are spreading over the mountain makes me stronger and stronger!", "I can feel pure untamed Beesmas magic running through my veins!", "No one bear should have all this power! And yet I HAVE IT!", "So much power that I can even bring toys to life! Ho ho ho ho ho!", "Good thing I\'m a benevolent Bee Bear whose only ambition is to spread festive cheer.", "3 more quests to go until you obtain the [Bee Cub Skin]!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Bee Cub Workshop 3",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 50000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Amount = 25000000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 3
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 3
                }, {
                    Type = "Collect Tokens",
                    Tag = "Bean Bug",
                    Amount = 50,
                    DisplayAsFrom = "Bean Bugs"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sparkles",
                    Amount = 200,
                    DisplayAsFrom = true
                }, {
                    Type = "Collect Tokens",
                    Tag = "Cub Buddy",
                    Amount = 200,
                    DisplayAsFrom = "Cub Buddy"
                }, {
                    Type = "Have Ornaments",
                    Amount = 8
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Neonberry",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 5,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Oh golly, don\'t tell me you\'re starting to feel wary of Beemas!", "You can NEVER have too much Beesmas, ho ho! Oh no.", "If it were up to me, the mountain would stay this way all year long!", "Beesmas songs should start playing in shops and restaurants around early August", "And not stop until late April at the soonest. Let\'s push the lesser honeydays aside for good!", "Ho ho ho! Hold that Beesmas magic in your heart for just 3 more quests.", "Collect 50,000,000 White pollen...", "Collect 25,000,000 pollen from the Rose Field...", "Defeat 3 Spiders and 3 Werewolves...", "Collect 50 Tokens from Bean Bugs...", "Collect 200 Tokens from Sparkles...", "Collect 200 Tokens from Cub Buddy...", "And put 8 [Ornaments] on the Beesmas Tree!" }
        },
        Ongoing = {
            Say = { "Ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho", "ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho", "ho ho ho ho ho ho ho", "ho ho ho ho ho ho ho ho ho ho ho ho ho ho", "ho ho ho ho ho ho hoh hoh ho ohoho ho ho ho ho", "ho ho ho ho ho hoh ho o ho ho hoho oho ho ho", "ho ho ho hoh hoh ohoho ho ho ho hho", "ho ho ho ho ho ho ho ho ho ho ho ho", "ho ho ho ho ho ho ho ho ho", "ho ho ho-w are you doing on the quest so far?", "Collect 50,000,000 White pollen...", "Collect 25,000,000 pollen from the Rose Field...", "Defeat 3 Spiders and 3 Werewolves...", "Collect 50 Tokens from Bean Bugs...", "Collect 200 Tokens from Sparkles...", "Collect 200 Tokens from Cub Buddy...", "And put 8 [Ornaments] on the Beesmas Tree!" }
        },
        Finish = {
            Say = { "🎵 Joy to ROBLOX, Bee Swarm has come 🎵", "🎵 Let kids receive their bees 🎵", "🎵 Let every hive, prepare some room 🎵", "🎵 So people can hatch those bees 🎵", "🎵 So you people can hatch those bees 🎵", "🎵 So people, so peeeople, can hatch those bees! 🎵", "Ho ho ho! Just 2 more to go!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Bee Cub Workshop 4",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 200000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Strawberry",
                    Amount = 250
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 250
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sunflower Seed",
                    Amount = 250
                }, {
                    Type = "Use Items",
                    Item = "Neonberry",
                    Amount = 1
                }, {
                    Type = "Use Items",
                    Item = "Treat",
                    Amount = 1000
                }, {
                    Type = "Use Items",
                    Item = "Strawberry",
                    Amount = 250
                }, {
                    Type = "Use Items",
                    Item = "Blueberry",
                    Amount = 250
                }, {
                    Type = "Use Items",
                    Item = "SunflowerSeed",
                    Amount = 250
                }, {
                    Type = "Use Items",
                    Item = "MoonCharm",
                    Amount = 5
                }, {
                    Type = "Complete Quests",
                    Pool = "Polar Bear",
                    Amount = 10
                }, {
                    Type = "Share Jelly Beans",
                    Amount = 100
                }, {
                    Type = "Craft Ingredients",
                    Amount = 30
                }, {
                    Type = "Have Ornaments",
                    Amount = 9
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Bitterberry",
                    Amount = 50
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "CloudVial",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 5,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = {
                "So often nowadays people forget the real meaning of Beesmas!",
                "All they care about it buying this and receiving that. Oh it\'s terrible!",
                "Beesmas is about the BEES. And Bubble Bee Man. And other strange and esoteric ROBLOX memes.",
                "But in Bee Swarm Simulator it\'s about appreciating our BEES, and all they do for us.",
                "If we\'re going to conjur up enough Beesmas magic to make your [Bee Cub Buddy Skin]...",
                "We\'ll need to return to the real heart of Beesmas. It\'s time to give back to your bees!",
                "And time for all of these other things too, ho ho:",
                "Collect 200,000,000 pollen...",
                "Collect 250 [Strawberry], [Blueberry], and [Sunflower Seed] tokens...",
                "Feed 1 [Neonberry] to your bees...",
                "Feed 1,000 [Treats] and 250 [Strawberries], [Blueberries], and [Sunflower Seeds] to your bees...",
                "Complete 10 quests for Polar Bear (he\'s important too!)...",
                "Share 100 Jelly Bean tokens with other players (yes, even they\'re important)...",
                "Craft 30 ingredients in the Blender...",
                "And put 9 [Ornaments] on the Beesmas Tree!"
            }
        },
        Ongoing = {
            Say = { "The [Cub Buddies] give all sorts of gifts all year long!", "In that way they\'re a lot like the Festive Bees who made them.", "Those cubs can give [Jelly Beans], [Micro-Converters], [Bitterberries] and more!", "Where do they find them? That\'s a [Cub Buddies\'] secret!", "Collect 200,000,000 pollen...", "Collect 500 [Strawberry], [Blueberry], and [Sunflower Seed] tokens...", "Feed 1 [Neonberry] to your bees...", "Feed 1,000 [Treats] and 250 [Strawberries], [Blueberries], and [Sunflower Seeds] to your bees...", "Complete 10 quests for Polar Bear...", "Share 100 Jelly Bean tokens with other players...", "And put 9 [Ornaments] on the Beesmas Tree!" }
        },
        Finish = {
            Say = { "Ho ho ho! We\'re nearly through!", "To be honest, I feel like I have enough Beesmas magic to finish the [Cub Buddy Skin] already!", "But my Festive Bees insist we end on a nice, even number.", "9 [Ornaments] on the tree... why not make it 10?", "One more quest will appease my Festive Bees and grant your [Cub Buddy] the most wonderful gift!", "The gift of being me, Bee Bear! Ho hO!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Bee Cub Workshop 5",
            Xmas = true,
            Tasks = {
                {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Amount = 150000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 150000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Spider Field",
                    Amount = 150000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Pepper Patch",
                    Amount = 150000000
                },
                {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 150000000
                },
                {
                    Type = "Collect Goo",
                    Color = "White",
                    Amount = 10000000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 5000
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Fireflies",
                    Amount = 50,
                    DisplayAsFrom = "Fireflies"
                },
                {
                    Type = "Use Toy",
                    Toy = "Moon Amulet Generator",
                    Amount = 3
                },
                {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 5
                },
                {
                    Type = "Defeat Monsters",
                    Amount = 5,
                    MonsterType = "Vicious Bee",
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                },
                {
                    Type = "Craft Ingredients",
                    Amount = 60
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Festive Gift",
                    Amount = 200,
                    DisplayAsFrom = "Festive Gifts"
                },
                {
                    Type = "Collect Tokens",
                    Tag = "Cub Buddy",
                    Amount = 250,
                    DisplayAsFrom = "Cub Buddy"
                },
                {
                    Type = "Have Ornaments",
                    Amount = 10
                }
            },
            Rewards = { {
                    Category = "Honey",
                    Amount = 250000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "AtomicTreat",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "NightBell",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "CubBuddy",
                    Type = "Bee",
                    Amount = 1
                } },
            Expiration = Value
        },
        Start = {
            Say = { "This is the last quest before we make your exclusive event skin!", "Looks like your [Cub Buddy] can hardly hold its excitement in!", "Ho ho ho! Don\'t get ahead of yourself little one.", "Bee Bear saved the best and most festively fun quest for last!", "And by festively fun, I mean impossible to speed through for people with even the most overpowered hives.", "It\'s time to give it all you\'ve got! Beesmas\'s end approaches fast!", "So fast I don\'t have time to list the task required in this quest!", "Go! Go! Make Beesmas truly wonderful with this final quest!", "Do it for the children! Do it for your [Cub Buddy]!" }
        },
        Ongoing = {
            Say = { "Festive Bees are the fastest converters the world has ever known.", "They convert 150 honey in just 1 second!", "How do they do it? Ho ho, through the magic of Beesmas of course!", "You can use it too to help you finish the final [Bee Cub Buddy Skin] quest!" }
        },
        Finish = {
            Say = { "Ooooh splendid work indeed! A frighteningly festive show of effort.", "Ho ho! You did it! You devoted your precious winter break towards unlocking an item with purely cosmetic value!", "And it was so worth it! Look at how excited your [Cub Buddy] is getting.", "Finally there\'s enough Honeyday Cheer in the air for my Festive Bees to make something so adorable", "So, so preciously cute as this: your [Bee Cub Buddy Skin]!", "Ho ho ho ho! You\'ve done it! You\'ve made this Beesmas truly, truly, truly special!", "And just in time - Bee Bear\'s got to start moving if he\'s going to spread festive cheer to the entire world", "This isn\'t the only place with bears and beekeepers that need gifts you know.", "Come, Festive Bees! Our jolly work here is done, thanks to this amazing beekeeper and their bees!", "So long my good friend! Until next year, Merrrrrrrry Beesmas!!!!!" }
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "My Festive Bees and I can move so fast, that it appears like we\'re still standing here when we\'re actually not.", "We\'re just popping in every other millisecond to keep things looking festive!", "Ho ho ho! I\'m delivering thousands of gifts as we speak.", "That\'s the power of Beesmas! As long as you beelieve." }
        }
    });
end;