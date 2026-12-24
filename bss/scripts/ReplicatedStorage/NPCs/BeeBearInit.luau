-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2, Name: init
    p1.DisplayName = "Bee Bear";
    p1.Expiration = 1549000800;
    p1:AddEvent({
        Quest = {
            Name = "Beesmas Begins",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 250
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 250
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 3
                }, {
                    Category = "Honey",
                    Amount = 500
                } }
        },
        Start = {
            Say = {
                "Ho ho ho! Merry Beesmas!!",
                "Happy Honeydays!!!",
                "That\'s right, it\'s the most wonderful time of the year!",
                "A time devoted to appreciating the bees, and everything they do for us.",
                "And also a time for sharing gifts!!!!",
                "I\'m Bee Bear, the magical mascot of Beesmas!",
                "(I\'m also Polar Bear\'s cousin)",
                "And I\'ve come to the mountain to spread the spirit of the season!",
                "As you can see, I\'ve brought along my Festive Bees to aid me.",
                "If you help me spread Honeyday Cheer throughout the mountain...",
                "I\'ll grant you a 1st Edition Festive Bee of your own, to keep that Beesmas spirit alive year round!",
                "(Or the market value equivalent of 500 [Tickets] if you happen to already own one!)",
                "I need you and your bees to be my little elves!",
                "Help me complete 3 quests, and I\'ll be able to make a [Present].",
                "Bring a [Present] to a bear, and they\'ll give you something in return!",
                "Once we\'ve built 6 [Presents], we\'ll build you one of your own:",
                "A Festive Bee (or 500 [Tickets])!",
                "I\'ll have you know it won\'t be easy - there\'s much much work to be done!",
                "So let\'s get started! Beesmas day is approaching fast!",
                "Here\'s what I need first:",
                "Collect 250 White pollen and 250 Red pollen."
            }
        },
        Ongoing = {
            Say = { "It\'s my job to make [Presents] for every bear in the world!", "The only way I can do that on time is with your help.", "Collect 250 White pollen and 250 Red pollen to help me finish this [Present]!" }
        },
        Finish = {
            Say = { "🎵 Oh Beesmas tree, oh Beesmas tree... 🎵", "🎵 You should be made of honeyyyy... 🎵", "🎵 Oh Beesmas tree, oh Beesmas tree... 🎵", "🎵 I\'d put you in my tummyy... 🎵", "Ho ho ho! 2 more quests and I\'ll be able to finish the first [Present]." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Beating Beetles on Beesmas",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 1000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Blueberry",
                    Amount = 3
                }, {
                    Category = "Honey",
                    Amount = 1000
                } }
        },
        Start = {
            Say = { "Beesmas is a time to spend with the ones you love most...", "Your bees!", "It\'s a time to reflect on all they do for us...", "Collecting pollen, making honey, defending us from attackers...", "Bees do it all! They\'re a true blessing!", "Without them, I\'d never be able to finish these [Presents].", "Next up, collect 1000 pollen from the Clover Field...", "And defeat 3 Rhino Beetles!" }
        },
        Ongoing = {
            Say = { "Beesmas is a wonderful time, but also the busiest time of the year!", "It\'s also very good for the economy, you know. Ho ho!", "Next up, collect 1000 pollen from the Clover Field...", "And defeat 3 Rhino Beetles!" }
        },
        Finish = {
            Say = { "That was quite a jolly beat down!", "Just 1 more quests and I\'ll be able to finish the first [Present]!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "BEElieve",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 2500
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 25
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 1
                }, {
                    Type = "Believe In Bubble Bee Man"
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Honey",
                    Amount = 3000
                } },

            OnComplete = function(p2) -- Line: 163, Name: OnComplete
                local PlayerTools = require(game.ServerStorage.PlayerTools);

                if require(game.ReplicatedStorage.OsTime)() >= 1546300800 then
                    PlayerTools.Alert(p2, "🎄 You made a [Present]! 🎄", "Festive");

                    return;
                end;

                game:GetService("BadgeService"):AwardBadge(p2.userId, 2124445684);
                PlayerTools.Alert(p2, "🎄 You earned the Beesmas Beeliever badge! 🎄", "Festive");
            end
        },
        Start = {
            Say = { "I\'m just one of the magical entities devoted to spreading Beesmas cheer!", "There is another... much older and much wiser.", "He goes by many names:", "Father Beesmas...", "Santa Buzz...", "But his proper name is Bubble Bee Man.", "This majestic creature is at once both a Bee, and a Man.", "It has no relation to Bubble Bee though, let\'s get that clear. Ho ho ho!", "If you bee-lieve in him, he can bring to you Beesmas cheer...", "Even in your darkest hour.", "Collect 2000 Blue pollen...", "Collect 25 Ability Tokens...", "Defeat 1 Spider....", "And, most importantly, you must BEElieve!!!" }
        },
        Ongoing = {
            Say = { "Bubble Bee Man isn\'t just the magic mythological icon of Beesmas...", "He\'s also famous for his astonishingly good looks. Ho ho ho!", "He\'s one of the rare examples of someone truly beautiful, both inside and out.", "By believe in him, it\'s said that his beauty shines through us as well.", "Collect 2000 Blue pollen...", "Collect 25 Ability Tokens...", "And defeat 1 Spider." }
        },
        Finish = {
            Say = { "🎵 He sees you when you\'re sleeping... 🎵", "🎵 He knows when you\'re awake... 🎵", "🎵 He knows if you\'ve used external programs to exploit in this game or not... 🎵 ", "🎵 So don\'t hack for Bubble Bee Man\'s sake!!! 🎵", "That\'s just one of the many little jingles we sing in praise of Bubble Bee Man.", "Ho ho ho ho ho ho ho ho ho ho ho ho!!!!!!!!!!", "And with that, the first [Present] is finished!", "Deliver it to a bear of your choice and exchange it for a surprise!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "White Beesmas",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Deliver Presents",
                    Amount = 1
                }, {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 10000
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "SunflowerSeed",
                    Amount = 5
                }, {
                    Category = "Honey",
                    Amount = 5000
                } }
        },
        Start = {
            Say = { "Where I\'m from, it snows all year long!", "It\'s a truly magical place! With very limited access to the outside world.", "As far as you can see, there\'s nothing but brilliant white snow!", "Oooh it\'s wonderful! Ho ho ho ho.", "For this next quest, I\'ll need you to collect 10,000 White pollen!", "To make it fun, pretend you\'re shoveling snow!", "Oh, and don\'t forget to deliver that [Present]!" }
        },
        Ongoing = {
            Say = { "Shoveling snow is an ancient pasttime.", "And there\'s a true art to it, you know.", "Ahhh, there\'s nothing more satisfying than clearing a sidewalk or driveway.", "Collect 10,000 White pollen. Just pretend you\'re shoveling snow! Ho ho!" }
        },
        Finish = {
            Say = { "🎵 Iiii\'m dreaming... 🎵", "🎵 Of a sweeeeeeeet, Beesmas... 🎵", "🎵 Just like the ones I\'ve heard about... 🎵", "🎵 Where the bees are merry... 🎵", "🎵 And the bugs aren\'t scary... 🎵", "🎵 And there\'s no cub that\'s left without! (honey) 🎵", "Great work! 2 more quests and the next [Present] will be complete!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "A Time For Giving",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Use Items",
                    Item = "Strawberry",
                    Amount = 10
                }, {
                    Type = "Use Items",
                    Item = "Blueberry",
                    Amount = 10
                }, {
                    Type = "Use Items",
                    Item = "SunflowerSeed",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Honey",
                    Amount = 6500
                } }
        },
        Start = {
            Say = { "This is the season for giving!", "And nobody deserves gifts more than our bees.", "Before we can do any more work, we should fill your bees up with tasty treats!", "You can find a variety of special treats in the fields and from Sprouts.", "For example, you can gather [Sunflower Seeds] in the Sunflower Field.", "Feed your bees [Sunflower Seeds], [Strawberries] and [Blueberries],", "10 of each - to show them that we care!" }
        },
        Ongoing = {
            Say = { "[Blueberries] can be found in most with a lot of blue flowers.", "[Strawberries] are found in the Strawberry Field, of course!", "Quickly gather those treats so your bees will have the energy they need to finish these presents.", "Feed 10 [Sunflower Seeds], [Strawberries], and [Blueberries] to your bees." }
        },
        Finish = {
            Say = { "Just look at those happy and fat little bees!", "Now they\'ll have all the energy they need to help me finish these [Presents]!", "Let\'s keep going, no time to spare!", "1 more quest and the next [Present] will be complete!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Beesmas Beatdown",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 4
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 3
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 2
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                }, {
                    Category = "Honey",
                    Amount = 10000
                } }
        },
        Start = {
            Say = { "Beesmas lights up the world with pure joy!", "Bubble Bee Man blesses us with his warm benevolence!", "It\'s just miraculous! Ho ho ho.", "But there are some scrooges who refuse to bee-lieve...", "And seek to destroy Beesmas!", "Oh, it\'s just awful, I\'ll have you know.", "But there are ways to persuade even the most stubborn folk into feeling Beesmas cheer...", "Go out there and defeat 4 [Ladybugs], 3 [Mantises], and 2 [Spiders]!" }
        },
        Ongoing = {
            Say = { "Anything is possible, when you bee-lieve!", "Why anyone would refuse is just beyond me. It fills my heart with sadness...", "But Beesmas spirit can overcome any obsticle!", "Defeat 4 [Ladybugs], 3 [Mantises], and 2 [Spiders]!" }
        },
        Finish = {
            Say = { "🎵 Deck the halls with [Royal Jelly] 🎵", "🎵 Fa la la la laaa, la laa laa laa 🎵", "🎵 Put it in Basic Bee\'s belly 🎵", "🎵 Fa la la la laaa, la laa laa laa 🎵", "Now everyones on the same page!", "And look, the next [Present] is complete!", "Deliver it to a friend to exchange it for a surprise.", "Then quickly head back, we\'ve got much more to do!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Beautiful Beesmas Lights",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Deliver Presents",
                    Amount = 2
                }, {
                    Type = "Collect Pollen",
                    Zone = "Bamboo Field",
                    Amount = 25000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 10000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Moon Charm",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "MoonCharm",
                    Amount = 5
                }, {
                    Category = "Honey",
                    Amount = 15000
                } }
        },
        Start = {
            Say = { "During Beesmas, we string up beautiful, colorful lights!", "They twinkle and glow, and fill us with a sense of wonder and awe!", "To get the full effect, it\'s best to go see them at night.", "As a small cub, before I became a magical Bee Bear...", "My parents would drive us through the rich neighborhoods every year just to see the lights!", "It\'s a most spectacular and cost-efficient form of entertainment.", "Ho ho ho ho ho ho ho ho ho ho!!", "The Fireflies that appear at night put on a similar show all year long!", "And if you chase them away, you can earn yourself some [Moon Charms]!", "Next up, collect 20,000 pollen from the Bamboo Field...", "10,000 pollen from the Blue Flower Field...", "Collect 5 [Moon Charm] Tokens...", "And deliver that [Present]!" }
        },
        Ongoing = {
            Say = { "If you plant a [Magic Bean] at night...", "It\'s most likely to grow into a Moon Sprout!", "These beautiful sprouts glow and grant [Moon Charms] when they pop!!", "Next up, collect 25,000 pollen from the Bamboo Field...", "10,000 pollen from the Blue Flower Field...", "Collect 5 [Moon Charm] Tokens...", "And deliver that [Present]!" }
        },
        Finish = {
            Say = { "Ho ho ho! Look at those [Moon Charms] glow!", "2 more quests and the next [Present] will be finished!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Festive Fruit Salad",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pineapple Patch",
                    Amount = 55000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Amount = 35000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blueberry",
                    Amount = 15
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Strawberry",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Pineapple",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Blueberry",
                    Amount = 5
                }, {
                    Category = "Honey",
                    Amount = 25000
                } }
        },
        Start = {
            Say = { "The Festive Bees just looove fruit!", "When you own one, they occasionally grant treats, including [Strawberries], [Blueberries], and [Pineapples]...", "To EVERYONE on your server! Including yourself!", "For that reason, fruit salad is a staple dessert of Beesmas!", "Oooh yes, put it all in a bowl and sprinkle it with honey!!!!", "Leave some out for me when you go to bed! Ho ho ho ho ho ho ho ho ho ho!", "For this next quest, collect 55,000 pollen from the Pineapple Patch...", "Collect 35,000 pollen from the Strawberry Field...", "And collect 15 [Blueberry] Tokens!" }
        },
        Ongoing = {
            Say = { "Sprouts growing in fields with mostly blue flowers produce many more [Blueberries]!", "You can use this to your advantage to collect many [Blueberry] Tokens at once!", "For this quest, collect 55,000 pollen from the Pineapple Patch...", "Collect 35,000 pollen from the Strawberry Field...", "And collect 15 [Blueberry] Tokens!" }
        },
        Finish = {
            Say = { "🎵 Oh the beetles outside are frightful... 🎵", "🎵 But the Sprouts are so delightful! 🎵", "🎵 And since we\'ve no place to go 🎵", "🎵 Let them grow, let them grow, let them grow!! 🎵", "1 more quest and the next [Present] will be complete!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Beesmas Tree Hunt",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Pine Tree Forest",
                    Amount = 100000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 2
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Honey",
                    Amount = 40000
                } }
        },
        Start = {
            Say = { "Each and every home needs a Beesmas Tree during Beesmas!", "We pick out a beautiful evergreen tree (or an artificial alternative)...", "Take it home, wrap it in lights, and decorate it with all sorts of delightful ornaments!!", "Ho ho ho! They\'re the centerpiece of Beesmas!", "To complete this [Present], I\'ll first need your help scouting out the perfect Beesmas tree!", "Collect 100,000 pollen from the Pine Tree Forest.", "And defeat 2 of those naughty naughty Werewolves!" }
        },
        Ongoing = {
            Say = { "As Bee Bear, I can always tell whose been naughty or nice.", "Those Werewolves don\'t have a nice bone in their body! Oh no no no!", "So collect 100,000 pollen from the Pine Tree Forest...", "And teach a lesson to 2 of those Werewolves!" }
        },
        Finish = {
            Say = { "Ooooh! You saw the perfect tree you say? Splendid!!!", "I don\'t need it anymore though - I\'ve decided to go with synthetic!", "Ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho!!!", "And with that, the 3rd [Present] is complete!", "Go exchange it with someone you hold dear to your heart.", "Then get back here fast with your bees - we have so much more Beesmas business to attend to!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Honeyday Harvest",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Deliver Presents",
                    Amount = 3
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 500
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 25
                }, {
                    Category = "Honey",
                    Amount = 60000
                } }
        },
        Start = {
            Say = { "The bees know best - they know what truly matters!", "Thats right, it\'s honey! Ho ho ho ho!", "We work all day to create honey from the flowers!", "And at times, the generous Bubble Bee Man blesses us with Honeystorms...", "To rain honey down onto the fields from the honey heavens above!", "Delicious and sweet, the fuel that powers bears and bees alike!", "To begin work on this next [Present], I\'ll need you to collect 500 Honey Tokens!", "To help you with this quest, seek out Honeystorms, Sprouts, and the Stick Bug.", "Each of those is a wonderful source of Honey Tokens!" }
        },
        Ongoing = {
            Say = { "Although Honey Tokens will often pop out of the flowers you\'re gathing from...", "The fastest way to obtain Honey Tokens is from special events!", "Honeystorms, Sprouts, and Stick Bug Challenges are all wonderful sources of Honey Tokens!", "Collect 500 so that we can continue work on the next [Present]!" }
        },
        Finish = {
            Say = { "🎵 Oooh honey night, the Fireflies are shiiining 🎵", "🎵 It is the niiight, that Bubble Bee Man is put back on sale in the ROBLOX catalog 🎵", "Just splendid! You\'re the hardest working elf I\'ve had in ages!", "2 more quests and the next [Present] will be complete." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Breaking In On Beesmas",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 80000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Spider Field",
                    Amount = 120000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 250000
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Scorpion",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 50
                }, {
                    Category = "Honey",
                    Amount = 100000
                } }
        },
        Start = {
            Say = { "How do I deliver gifts into the homes of every single bear on this sweet earth within a single night?", "That\'s a Bee Bear\'s secret! Ho ho ho ho ho!", "Let\'s just say it involves a lot of coffee and some clever lockpicking!", "Ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho!", "But I can\'t deliever anything until the gifts are built.", "So collect 80,000 pollen from the Clover Field...", "Collect 120,000 pollen from the Spider Field...", "Collect 250,000 pollen from the Pumpkin Patch...", "And defeat 5 Scorpions! Go on now, ho ho!" }
        },
        Ongoing = {
            Say = { "How does collecting pollen help me make [Presents]?", "Ho ho ho ho! Through the magic of Beesmas of course!", "Collect 80,000 pollen from the Clover Field...", "Collect 120,000 pollen from the Spider Field...", "Collect 250,000 pollen from the Pumpkin Patch...", "And defeat 5 Scorpions. Yes, that helps me make [Presents] too!" }
        },
        Finish = {
            Say = { "🎵 We\'re making a list, we\'re checking it twice 🎵", "🎵 GONNA FIND OUT WHOSE NAUGHTY OR NICE 🎵", "🎵 Buuuuuuubble Bee Man\'s coming to town!!!! 🎵", "🎵 Aaaand me, Bee Bear\'s, comin to town!!! 🎵", "🎵 Bubble Bee Man and Bee Bear are CominNNnnnn 🎵", "🎵 tOOOooOoo TooooooWWWWWWNNNnnnn 🎵", "Ho ho ho ho! I just love the Boss\'s rendition of that classic tune!", "1 more quest and we\'ll wrap up the next [Present]." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Quality Time With Polar Bear",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Complete Quests",
                    Pool = "Polar Bear",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Honey",
                    Amount = 150000
                } }
        },
        Start = {
            Say = { "My dear sweet cousin Polar Bear is the most remarkable chef!", "He lives here on the mountain, soo so far from home.", "Each year I take time out of my very busy magical Bee Bear schedule...", "To prepare something extra special, just for him! Ho ho!", "Won\'t you help me bring some Beesmas cheer to Polar Bear?", "Go keep him company and complete 5 of his quests while I finish up the next [Present]!" }
        },
        Ongoing = {
            Say = { "Polar Bear and I come from a huge family, and we\'re all magic in our own way!", "My magic is expressed through my supernatural level of Beesmas cheer.", "Polar Bear is magical in the kitchen!", "Go help him complete 5 quests and you\'ll see exactly what I mean." }
        },
        Finish = {
            Say = { "Yes, when you bee-lieve, YOU can unlock the magic within you as well!", "We\'re all magical in our own unique way!", "Praise be to Bubble Bee Man for bestowing each of us with our own unique gifts.", "And with that, voila - the 4th [Present] is complete!", "Deliver that with haste and make somebody very very happy!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "The Beesmas Rush",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Deliver Presents",
                    Amount = 4
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 600000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 400000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Haste",
                    Amount = 100
                }, {
                    Type = "Collect Tokens",
                    Tag = "Boost",
                    Amount = 100
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Oil",
                    Amount = 1
                }, {
                    Category = "Honey",
                    Amount = 250000
                } }
        },
        Start = {
            Say = { "Beesmas is almost here, and theres so much more to do!", "Hurry hurry, Bee Bear\'s little helpers - the happiness of millions is at stake!", "Gifted Festive Bee, send message to the workshop -", "Ramp up the factory\'s production speed or we\'ll never finish on time.", "The remaining quests will be much more difficult, I\'m warning you now!", "But by the power of Bubble Bee Man we WILL save Beesmas!!!!!!!", "For this next [Present], here\'s what I\'ll need first:", "Collect 600,000 Red pollen...", "Collect 400,000 pollen from the Clover Field...", "And Collect 100 Haste and 100 Boost Tokens!" }
        },
        Ongoing = {
            Say = { "I haven\'t missed a Beesmas deadline in over 250 years! Ho ho ho oh no, not one.", "The bees and bears depend on me!", "And their belief in me gives me the strength to always pull through.", "Collect 600,000 Red pollen...", "Collect 400,000 pollen from the Clover Field...", "And collect 100 Haste and 100 Boost Tokens!" }
        },
        Finish = {
            Say = { "By golly you\'ve done it again! Ho ho!", "Together, we will save Beesmas! There\'s no doubt in my mind.", "2 more quests and the 5th [Present] will be complete." }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Bee-liz Honey-dad",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Collect Goo",
                    Amount = 100000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sprout",
                    Amount = 100
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ant",
                    Amount = 100
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Mantis",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                }, {
                    Category = "Honey",
                    Amount = 300000
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "AntPass",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 10
                } }
        },
        Start = {
            Say = { "When I was just a tiny cub, he visited me in a dream on a silent winter night...", "\"Hey you, Bee Bear... yeah you...\"", "\"Yeah, hey. You there, little cub. Yes it\'s me.\"", "\"Me Bubble Bee Man. Listen up.\"", "From that point on, I knew my destiny...", "Oh ho ho. That was when my life truly began to have purpose.", "To fill the world with festive cheer!", "To celebrate the bees! To spread his word to each and every one!", "Oh but it wasn\'t so easy at first, I\'ll have you know.", "It took many years to become the magical Bee Bear you see today!", "And I had to overcome many trials - and the trials continue to this day.", "Now it\'s your turn, little one!", "Collect 100,000 Goo...", "Collect 100 Sprout Tokens...", "Defeat 100 Ants in the Ant Challenge...", "And defeat 10 Mantises.", "Here, take these to help you start." }
        },
        Ongoing = {
            Say = { "Beesmas magic is made real by those who work hard like you and me.", "Collect 100 Sprout Tokens...", "Defeat 100 Ants in the Ant Challenge...", "And collect 100,000 Goo." }
        },
        Finish = {
            Say = { "🎵 Bee-liz Honey-dad 🎵", "🎵 Bee-LIZ Honey-dad 🎵", "🎵 Bee-liz Honey-dad ~ 🎵", "🎵 Osos felices, esa es la verdad 🎵", "Ho ho! There\'s no obstacle that can get in your way!", "A merriest Beesmas awaits us!", "1 more quest and the 5th [Present] will be complete!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Joy To The Bees",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Dandelion Field",
                    Amount = 1000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Cactus Field",
                    Amount = 1000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Bomb",
                    Amount = 500
                }, {
                    Type = "Use Items",
                    Item = "Strawberry",
                    Amount = 100
                }, {
                    Type = "Use Items",
                    Item = "Blueberry",
                    Amount = 100
                }, {
                    Type = "Use Items",
                    Item = "Pineapple",
                    Amount = 100
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Honey",
                    Amount = 600000
                } }
        },
        Start = {
            Say = { "Visiting this mountain, seeing all the happy, hardworking bees...", "It fills me with so much joy! I can hardly contain it all!", "No matter how hard we work to celebrate them through Beesmas,", "We will never be able to match all that they have given us!", "Ho ho ho! And they seem to love nothing more than helping as well.", "Their selfless nature inspires me each year to make each Beesmas greater than the last!", "To complete this next [Present], you\'ll need to channel your inner bee.", "It\'s a doozy for certain! MEEEEEERRRRRY BEEESMAAAAAS!!!", "Ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho!" }
        },
        Ongoing = {
            Say = { "All bees are wonderful!", "No matter their color or classification, they always give their all.", "Each and every one of them has their own merits! Ho ho ho.", "Hurry now, complete the quest I\'ve written down in your quest menu.", "Beesmas is appoaching fast!" }
        },
        Finish = {
            Say = { "Merry bees buzzing all around...", "Huddling close to their beekeepers, in order to keep them warm!", "While the snow gently falls, and the Beesmas lights glow.", "In little moments like that, the magic of Beesmas truly comes alive!", "Here we are! The 5th [Present] is complete and ready to deliver.", "We\'re nearing the time for you to receive a very special Beesmas gift of your own!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "The Night Before Beesmas",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Deliver Presents",
                    Amount = 5
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mountain Top Field",
                    Amount = 4000000
                }, {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 2000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Treat",
                    Amount = 100
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Werewolf",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 3
                }, {
                    Category = "Honey",
                    Amount = 1000000
                } }
        },
        Start = {
            Say = { "We\'ve just one more gift to make for others.", "And after that, we\'ll make something special for you!", "That means there are just 6 quests remaining before you receive a very special Festive Bee*", "(*Or the market value equivalent of 500 [Tickets] if you happen to already own one)!", "But this is where the challenge truly begins! On the eve of Beesmas,", "When everyone else is resting and enjoying time with their families.", "We\'ll be at our busiest yet! Grinding away on a ROBLOX game, ignoring our families altogether!", "Ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho", "But it\'s for a good reason, you see.", "We\'re the only ones who can make Beesmas a reality!", "Do it for the bees! Do it for him!", "Collect 4,000,000 pollen from the Mountain Top Field...", "Collect 2,000,000 White pollen...", "Collect 100 [Treat] Tokens (the regular old [Treats])...", "And defeat 3 Werewolves!" }
        },
        Ongoing = {
            Say = { "Psst, when you need a little boost from a certain field...", "Sprinkle a little [Glitter] around and you\'ll gather twice as much pollen!", "Yes, sprinkle it all over like snow!!! Spread it all over the place like Beesmas cheer!", "Heres a free sample, use the magical code \"BeesmasCheer\"!", "You may want to hold onto that for the next quest! (wink wink)", "Collect 4,000,000 pollen from the Mountain Top Field...", "Collect 2,000,000 White pollen...", "Collect 100 [Treat] Tokens (the regular old [Treats])...", "And defeat 3 Werewolves!" }
        },
        Finish = {
            Say = { "🎵 O come, all Robloxians 🎵", "🎵 Joyful and triumphant 🎵", "🎵 O come ye, o comme ye to the mountain! 🎵", "🎵 Come to make honey 🎵", "🎵 And to hatch some neat bees 🎵", "🎵 O come play simulators. 🎵", "🎵 O come play simulators.. 🎵", "🎵 O come play simulators... 🎵", "🎵 When you are bored!! 🎵", "Ho ho ho! We\'ll be done in no time!", "2 more quests and the next [Present] will be complete!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "A Pinch Of Magic",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 1000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sparkles",
                    Amount = 200
                }, {
                    Type = "Use Items",
                    Item = "Glitter",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 1
                }, {
                    Category = "Honey",
                    Amount = 2500000
                } }
        },
        Start = {
            Say = { "The essence of twinkling, sparkling lights!", "That\'s what I\'ll need to make this next [Present] extra special!", "A little touch of dazzle! Some Beesmas bling!", "That good old gaudy glam factor! Ho ho ho ho ho ho ho!", "We\'ll need collect 200 Sparkles Tokens - what are those?", "They\'re any tokens gathered from patches of flowers that sparkle!", "Flowers sparkle when Fireflies land on them", "Or when certain inanimate objects come to life and blow bubbles at the fields!", "We\'ll also need to collect 1000 Honey Tokens! Those are shiny too, you see.", "And last but not least, we\'ll need to sprinkle a pouch of [Glitter] on a field of your choice!" }
        },
        Ongoing = {
            Say = { "I\'ve worn my Bee suit for so long that it feels like a part of me!", "Ho ho ho! It never comes off! Can\'t remember the last time I saw my own jolly belly.", "That\'s right, I sleep and shower in this suit as well!", "Ho ho ho ho! Yes it smells! That\'s the sweet smell of Beesmas!", "Collect 200 Sparkles Tokens, 1000 Honey Tokens, and use 1 pouch of [Glitter]!" }
        },
        Finish = {
            Say = { "Ooooh it\'s beautiful! Look at all that sparkling goodness!", "My Festive Bees just loooooove glitter!", "Try not to get it in your eyes, though! A friend of mine went blind that way!", "Ho ho ho ho ho! It was just awful!", "1 more quest and the next [Present] will be complete!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Jolly Labor Of Love",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 20000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Blue Flower Field",
                    Amount = 5000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Mark",
                    Amount = 300
                }, {
                    Type = "Collect Tokens",
                    Tag = "Focus",
                    Amount = 300
                }, {
                    Type = "Craft Ingredients",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Honey",
                    Amount = 8000000
                } }
        },
        Start = {
            Say = { "So many presents in so little time!", "It\'s through the magic of Beesmas that we\'re able to produce these absurd amounts of gifts!", "And by the magic of Beesmas, I mean the loving and cheritable labor of you beekeepers and bees!", "Ho ho ho ho ho ho! Unpaid Beesmas cheer!", "All the cubs and Baby Bees in the world depend on us.", "In order for them to believe in magic, we all must do our part!", "Collect 20,000,000 Blue pollen...", "Collect 5,000,000 pollen from the Blue Flower Field...", "Collect 300 \"Mark\" Tokens and 300 \"Focus\" Tokens...", "And craft 10 ingredients in the Blender!" }
        },
        Ongoing = {
            Say = { "Back in my workshop, there are thousands of Blenders running non-stop!", "It\'s very loud. Each of my Festive Bees is fitted with a pair of mandory earplugs!", "Collect 20,000,000 Blue pollen...", "Collect 5,000,000 pollen from the Blue Flower Field...", "Collect 300 \"Mark\" Tokens and 300 \"Focus\" Tokens...", "And craft 10 ingredients in the Blender!" }
        },
        Finish = {
            Say = { "By the light of Bubble Bee Man we\'ve done it!", "We\'ve finished the very last [Present]! Ho ho!", "Splendid work!! Beesmas is saved!", "Guess I\'ll be going now. Come along Festive Bees. Goodbye!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Festive Bee Workshop 1",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Deliver Presents",
                    Amount = 6
                }, {
                    Type = "Collect Pollen",
                    Zone = "Rose Field",
                    Amount = 25000000
                }, {
                    Type = "Collect Goo",
                    Zone = "Pumpkin Patch",
                    Amount = 2500000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sunflower Seed",
                    Amount = 250
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 25
                }, {
                    Type = "Craft Ingredients",
                    Amount = 25
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 50
                }, {
                    Category = "Honey",
                    Amount = 10000000
                } }
        },
        Start = {
            Say = { "Oh, of course! Someone very special has yet to receive their Beesmas gift.", "YOU, of course!!!", "You know, I\'ve been chatting with Bubble Bee Man to see if you\'ve been naughty or nice...", "And he\'s informed me that although you\'re only human,", "You\'re nice as ice! Ho ho ho ho!", "You\'ve helped this year\'s Beesmas become a truly magical one.", "But we\'ve got one more present to make! A Festive Bee!!!", "(Or 500 [Tickets] if you\'ve already purchased the Robux pack, lucky you)", "Making a Festive Bee isn\'t an easy feat, I\'ll have you know.", "But through the magic of Beesmas, ANYTHING is possible!", "To start, here\'s what we\'ll need:", "Collect 25,000,000 pollen from the Rose Field...", "Collect 2,500,000 goo from the Pumpkin Patch...", "Collect 250 [Sunflower Seed] Tokens...", "Defeat 25 Ladybugs...", "And craft 25 ingredients in the Blender!" }
        },
        Ongoing = {
            Say = { "Black Bear, Mother Bear, Brown Bear", "Nice, nice, nice!", "Tunnel Bear, Gummy Bear, Onett...", "Ooooh... naughty naughty naughty.", "Collect 25,000,000 pollen from the Rose Field...", "Collect 2,500,000 goo from the Pumpkin Patch...", "Collect 250 [Sunflower Seed] Tokens...", "Defeat 25 Ladybugs...", "And craft 25 ingredients in the Blender!" }
        },
        Finish = {
            Say = { "Oh ho ho! It\'s taking shape!", "A jolly little Festive Bee is manifesting right before our eyes!", "Don\'t watch, Festive Bees, this will get a little gruesome. Ho ho ho ho ho ho ho", "Ho ho ho ho ho ho!!!!! Just let me get out my toolbox.", "(snip snip snip. BANG BANG)", "Yes yes, it\'s coming together now! But I\'ll need some more help!", "2 more quests and your Festive Bee will be complete!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Festive Bee Workshop 2",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 40000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Strawberry Field",
                    Amount = 20000000
                }, {
                    Type = "Use Items",
                    Item = "Pineapple",
                    Amount = 200
                }, {
                    Type = "Use Items",
                    Item = "Blueberry",
                    Amount = 200
                }, {
                    Type = "Complete Quests",
                    Pool = "Polar Bear",
                    Amount = 10
                }, {
                    Type = "Complete Quests",
                    Pool = "Brown Bear",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "MoonCharm",
                    Amount = 25
                }, {
                    Category = "Eggs",
                    Type = "RedExtract",
                    Amount = 1
                }, {
                    Category = "Honey",
                    Amount = 25000000
                } }
        },
        Start = {
            Say = { "For the next step of the Festive Bee manufacturing process, I\'ll need something a little more ethereal.", "The spirit of giving and helpfulness itself! In quite a large quantity!", "For that, I\'ll need you to help some of the friendly bears of this mountain.", "Help them out in this season of giving! And help your bees, too, by feeding them scrumptious treats!", "Your generosity will transfer into your future Festive Bee!", "Ho ho ho ho ho ho! Wipe that confused and doubtful look of your face!", "Bubble Bee Man is watching - we\'ve no time to waste! No time to doubt!", "Not even enough time to list the quest requirements!" }
        },
        Ongoing = {
            Say = { "Oh yes, this Festive Bee is coming along nicely.", "Bubble Bee Man has blessed me with an extra dose inspiration this time around.", "I can just tell this little bee will go far!", "But first, we\'ll need some of that essense of generosity I was talking about!", "Go, go now and help those other bears! Their joy will enrich your Festive Bee." }
        },
        Finish = {
            Say = { "🎵 On the 12th day of Beesmas, Mother Bear gave to me 🎵", "🎵 10 Tickets and a Star Treat!! 🎵", "Oh, excuse me! Didn\'t see you there!", "Ah yes, and you\'ve brought with you the essense of generousity itself.", "Let me just spread some of this on your Festive Bee.", "...", "Splendid! Now your future Festive Bee will have a heart of gold!", "Just 1 more quest and we\'ll be all done!" }
        }
    });
    p1:AddEvent({
        Quest = {
            Name = "Festive Bee Workshop 3",
            Expiration = 1549000800,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Mountain Top Field",
                    Amount = 100000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 50000000
                }, {
                    Type = "Collect Goo",
                    Color = "White",
                    Amount = 5000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Strawberry",
                    Amount = 500
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sunflower Seed",
                    Amount = 500
                }, {
                    Type = "Collect Tokens",
                    Tag = "Sparkles",
                    Amount = 500
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Spider",
                    Amount = 10
                }, {
                    Type = "Complete Quests",
                    Pool = "Polar Bear",
                    Amount = 20
                }, {
                    Type = "Craft Ingredients",
                    Amount = 100
                } },

            Rewards = function(p3) -- Line: 1398, Name: Rewards
                local v4 = {};

                if require(game.ReplicatedStorage.StatTools).HasEventBee(p3, "Festive") then
                    table.insert(v4, {
                        Category = "Eggs",
                        Type = "Ticket",
                        Amount = 500
                    });
                else
                    table.insert(v4, {
                        Category = "Eggs",
                        Type = "FestiveBee",
                        Amount = 1
                    });
                end;

                table.insert(v4, {
                    Category = "Honey",
                    Amount = 50000000
                });

                return v4;
            end
        },
        Start = {
            Say = { "Here we are, surrounded by the ones we love...", "With Bubble Bee Man watching us from so so high above...", "It\'s a truly perfect Beesmas day! Ho ho!", "Theres just one thing left to do to make this Beesmas complete.", "Finish up this Festive Bee for you, my dear friend!", "(Unless you\'ve already purchased one, in which case I\'ll give you 500 [Tickets])", "(Which is the standard going rate for a Festive Bee)", "Gather your bees and prepare for the most magical Beesmas quest of all!", "And by magical I mean mercilessly challenging and tedious!", "Ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho", "ho ho ho ho ho ho ho ho ho ho ho ho ho! Yes yes!", "The spirit of Beesmas can get you through even the most soul-crushing obstacles.", "It\'s time to demonstrate that first hand!" }
        },
        Ongoing = {
            Say = { "When things look their bleakest...", "When you feel like theres just no hope left, and you\'ve no will to go on...", "That\'s when Bubble Bee Man lends you his strength!", "In your darkest hour, he\'ll be your light!", "Through the combined force of Bubble Bee Man and your loving bees, you can overcome anything!", "At least that\'s what you should tell yourself as you work on this quest.", "Ho ho ho ho!" }
        },
        Finish = {
            Say = {
                "Oh ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho ho!",
                "Ho HO HO Hoo ho! ho ho ho HO!",
                "Ho HO ho - By golly you\'ve done it!!!!!!",
                "Let me just apply the finishing touches...",
                "(BANG BANG BANG BANG)",
                "...",
                "(chainsaw roaring in the background)",
                "Oh ho ho HOOOOO!!!",
                "A little twist here and a screw there...",
                "...",
                "There we are! Your very own 1st Edition Festive Bee*!!!!!!!",
                "(*Or 500 [Tickets] if you\'ve already purchased one, you can\'t have 2, you understand)",
                "It\'s a Beesmas Miracle! Yes, this is truly the most wonderful time of the year!",
                "I can\'t thank you enough! Splendid work from you and your bees!",
                "With your help, I\'ve brought Beesmas cheer to all the inhabitants of the mountain!",
                "But I can\'t rest until every living creature on earth has received their gifts.",
                "Sadly that means I must be on my way...",
                "But don\'t frown, little one! I\'ll always be with you...",
                "Bubble Bee Man will always be with you too, always...",
                "Both of us, and my Festive Bees too, it\'s a whole party that\'s always with you!",
                "With you, as long as you BEElieve!!!!!!",
                "MEEEEEEEERRRRRRY BEEEEEESSMAAASSSS!!",
                "HAPPY HOOONEYDAAAYS!!!",
                "BLESS YOU ALL, AND ALL THE BEARS AND BEES ON THIS MOUNTAIN!",
                "Until next year, So looooong!",
                "Ho ho ho ho HOOO! Off we go!"
            }
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "It\'s me, the spirit of Bee Bear!!", "That\'s right, I\'m not actually here - I\'m far far away.", "Delivering gifts to well behaved beekeepers and cubs all over the world!!!", "Ho ho ho! Yes, as a magical Bee Bear I am capable of projecting my image...", "Anywhere on this sweet planet, at any time, just as I\'m doing now!", "Ho ho ho ho ho ho ho! It\'s physics-defyingly useful!", "Anyhow, I\'m here to tell you to seek out Bubble Bee Man once more...", "In your darkest hour, he will be your light!" }
        }
    });
end;