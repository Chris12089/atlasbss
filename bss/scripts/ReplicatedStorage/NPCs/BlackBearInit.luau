-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 2, Name: init
    require(game.ReplicatedStorage.Quests.Beesmas2026Quests).InitBlackBear(u1);
    local Value = game.ReplicatedStorage.EggHunt2020Deadline.Value;
    u1:AddOverrideEvent({
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "Sunflower Corral",
            Theme = "EggHunt",
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Sunflower Field",
                    Amount = 300
                }, {
                    Type = "Capture Chicks",
                    MonsterType = "Chick",
                    Amount = 2,
                    Zone = "Sunflower Field"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 5000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "SunflowerSeed",
                    Amount = 10
                } },

            OnStart = function(p2) -- Line: 45, Name: OnStart
                require(game.ServerStorage.PlayerAbilitiesManager).Add(p2, "BlackBearEH2020");
            end,

            OnComplete = function(p3) -- Line: 51, Name: OnComplete
                require(game.ServerStorage.PlayerAbilitiesManager).Remove(p3, "BlackBearEH2020");
                require(game.ServerStorage.PlayerTools).IncrementTotal(p3, "ChickQuests", 1, true);
            end,

            Expiration = Value
        },
        Start = {
            Say = { "Spring is my favorite season, and the Egg Hunt is my favorite holiday.", "This year, Sun Bear was supposed to supply the eggs for the hunt...", "And he ruined everything! Thanks a lot, Sun Bear!", "His eggs hatched into invasive Chicks 🐣. They\'re causing havoc all over the place!", "I saw a bunch of them run into the Sunflower Field. They\'re pecking at the flowers!", "Only your bees can stop them! Collect pollen and eventually the Chicks 🐣 will pop out.", "Your bees will attack them until they\'re tired enough to be caught.", "Collect 300 pollen from the Sunflower Field...", "And capture 2 Chicks 🐣 from the Sunflower Field!" }
        },
        Ongoing = {
            Say = { "To capture the Chicks 🐣, first collect pollen from the Sunflower Field.", "After a while, a Chick 🐣 will pop out of the flowers!", "Your bees will work to calm it down - don\'t worry, they won\'t hurt it.", "When their HP reaches 0, the Chick 🐣 is captured!" }
        },
        Finish = {
            Say = { "You saved the Sunflower Field! You\'re a hero!", "Unlike irresponsible Sun Bear. He\'s a zero.", "But at least he\'s giving out a [Star Jelly] as compensation.", "When you\'ve helped 2 other bears capture Chicks 🐣, go talk to him.", "But for now, here\'s some rewards! You\'ve earned them." }
        }
    });
    local Value2 = game.ReplicatedStorage.Xmas2019Deadline.Value;
    u1:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value2
            }
        },
        Quest = {
            Name = "Black Bear\'s Ornament",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 500
                }, {
                    Type = "Collect Pollen",
                    Zone = "Mushroom Field",
                    Amount = 200
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honey",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Ornament",
                    Type = "Honey Jar"
                } },
            Expiration = Value2
        },
        Start = {
            Say = { "Brrrrr. The whole mountain is covered in snow!", "It\'s Winter! Not the best season for flowers or bees.", "But the perfect opportunity to decorate a Beesmas Tree!", "Each [Ornament] you put on the tree will grant boosts that last all winter.", "And each bear will help you make one!", "I\'ve got an idea for the best [Ornament] ever.", "But I\'ll need your help to make it:", "Collect 500 Pollen from White flowers...", "Collect 200 Pollen from the Mushroom Field...", "And collect 10 Honey Tokens!" }
        },
        Finish = {
            Say = { "Oh yes! This [Ornament] is going to turn out great!", "Just give me a second...", "...(Snip snip snip)...", "...(Glue glue glue)...", "All done, look! We\'ve made a [Honey Jar Ornament]!", "The is a replica of the most exquisite honey brand I\'ve ever tried.", "With this on the Beesmas Tree, you\'ll receive the following boosts:", "+10% Capacity", "+5% Honey Per Pollen", "And x1.25 Pollen from the Sunflower Field!", "Those boosts will last for the entire winter event!", "Keep making [Ornaments] to get more boosts.", "Oh, and once you\'ve made enough of them...", "You may be able to open gift boxes you find around the map!", "Goodluck, and Happy Beesmas!" }
        }
    });

    local function push(p4) -- Line: 177
        -- upvalues: u1 (copy)
        for _, v in ipairs(p4.Tasks) do
            if not v.Type then
                v.Type = "Collect Pollen";
            end;

            if v.Zone then
                if not game.Workspace.FlowerZones:FindFirstChild(v.Zone) then
                    print("no zone named " .. v.Zone .. " quest: " .. p4.Name);
                end;
            elseif v.Color and (v.Color ~= "White" and (v.Color ~= "Blue" and v.Color ~= "Red")) then
                print("invalid color in quest " .. p4.Name);
            end;
        end;

        local v5 = {
            Name = p4.Name,
            Tasks = p4.Tasks
        };

        if p4.DisplayName then
            v5.DisplayName = p4.DisplayName;
        end;

        if p4.Rewards then
            v5.Rewards = p4.Rewards;
        else
            v5.Rewards = {};
        end;

        for _, v in ipairs(v5.Rewards) do
            v.IgnoreCap = true;
        end;

        if p4.Honey then
            table.insert(v5.Rewards, {
                Category = "Honey",
                Amount = p4.Honey
            });
        end;

        if p4.RoyalJelly then
            table.insert(v5.Rewards, {
                Category = "Eggs",
                Type = "RoyalJelly",
                Amount = p4.RoyalJelly
            });
        end;

        u1:AddEvent({
            Quest = v5,
            Start = {
                Say = p4.Start
            },
            Ongoing = {
                Say = p4.Ongoing
            },
            Finish = {
                Say = p4.Finish
            }
        });
    end;

    push({
        Name = "Sunflower Start",
        Honey = 200,
        Tasks = { {
                Zone = "Sunflower Field",
                Amount = 100
            } },
        Start = { "Hi, I\'m Black Bear.", "You look like a promising new honey maker!", "I happen to be a honey connoisseur.", "That means I know a lot about honey.", "And if you\'re willing to go through my training, you\'ll be making tons of honey in no time!", "First off: Collect 100 pollen from the Sunflower Field!" },
        Ongoing = { "In the real world, bees make honey out of nectar, not pollen.", "But this is Roblox! Anything goes!", "Come back when you\'ve collected 100 pollen from the Sunflower Field." },
        Finish = { "Nice job! Here\'s a reward.", "Come talk to me again when you\'re ready for another quest." }
    });
    push({
        Name = "Dandelion Deed",
        Honey = 400,
        Tasks = { {
                Zone = "Dandelion Field",
                Amount = 250
            } },
        Start = { "The pollen from each field produces slightly different honey.", "Most people can\'t tell the difference, but I can.", "That\'s why I love it here, there\'s such a variety of flower patches!", "Each field is different. Sunflowers, mushrooms, clovers...", "But today I\'ve got a hankering for Dandelion-flavored honey.", "Why don\'t you collect some pollen from the Dandelion Field?", "250 should be enough!" },
        Ongoing = { "The bears on this mountain are all friendly, like me.", "But the same can\'t be said for the bugs...", "And you don\'t even want to know what rude creatures live further up!", "Anyways, come back when you\'ve collected 250 pollen from the Dandelion Field." },
        Finish = { "Those dandelions have grown out of control, haven\'t they?", "It\'s kind of hard to tackle the weeds without hurting the flowers.", "I figure it\'s best to just leave them be.", "Come talk to me again when you\'re ready for another quest." }
    });
    push({
        Name = "Pollen Fetcher",
        Honey = 500,
        Tasks = { {
                Amount = 500
            } },
        Start = { "Aren\'t bees amazing!", "They collect pollen, make honey, and even defend you from attackers.", "But did you know some bees are even more amazing than others?", "There are 4 classes of bees: Basic, Rare, Epic, and Legendary", "Basic bees all look and act the same, but there are different types of Rares, Epics, and Legendaries.", "And those all have special abilities! Some of them are faster or stronger.", "Some of them even create tokens that give you special boosts!", "Those bees are pretty hard to get in Basic Eggs...", "But a [Silver Egg] has a guaranteed chance of being at least a Rare.", "If you complete my next few quests, I\'ll give you a [Silver Egg]!", "But don\'t expect it to be easy", "First: Collect 500 pollen." },
        Ongoing = { "[Silver Eggs] usually hatch into Rare bees, but sometimes Epic or Legendary.", "[Gold Eggs] usually hatch into Epic bees, but sometimes Legendary.", "[Diamond Eggs] usually hatch into Legendary bees, but sometimes Mythic!", "Anyways, come back when you\'ve collected 500 pollen." },
        Finish = { "Nice job! Here\'s a reward to hold you over. A few more quests and the [Silver Egg] is yours!", "That\'s right, no egg yet! You\'ve gotta work for it!" }
    });
    push({
        Name = "Red Request",
        Honey = 650,
        Tasks = { {
                Color = "Red",
                Amount = 600
            } },
        Start = { "There are 3 colors of flowers on this mountain, red, white and blue.", "If a bee is red, it collects twice as much pollen from red flowers.", "And if a bee is blue, it collects twice as much from blue flowers.", "Working in fields that match the color of your bees helps you collect pollen faster!", "For my next request, I want you to collect 600 pollen from red flowers." },
        Ongoing = { "There are tokens which boost the amount of pollen you get from colored flowers.", "You can get them from special bees, or if you\'re lucky you might find one in the flowers.", "Anyways, come back when you\'ve collected 600 pollen from red flowers." },
        Finish = { "If you\'re lucky, you might run across a [Strawberry] while gathering in the fields with mostly red flowers.", "If you see leaves popping out of the flowers, you should collect pollen near that area.", "That\'s where you\'re most likely to find [Strawberries] and other treats.", "Ok, here\'s a reward to hold you over. Two more quests and the [Silver Egg] is yours!" }
    });
    push({
        Name = "Into The Blue",
        Honey = 750,
        Tasks = { {
                Color = "Blue",
                Amount = 1000
            } },
        Start = { "Pollen from blue flowers has always tasted slightly minty to me.", "Brown Bear tells me it\'s all in my head...", "He just doesn\'t have a refined taste pallet like I do.", "Speaking of blue flowers, could you collect 1000 pollen from blue flowers for me?" },
        Ongoing = { "Blue is minty. Red is spicy.", "That\'s why there\'s a Blue bee made of snow and a Red bee made of fire!", "If you\'re lucky, you may get one of them in the [Silver Egg] I give you.", "Come back when you\'ve collected 1000 pollen from blue flowers." },
        Finish = { "Nice job! Say, did you find any [Blueberries] out there?", "Fields with mostly blue flowers occasionally produce [Blueberries] you can feed to your bees.", "Here\'s a reward to hold you over. One more quest and the [Silver Egg] is yours!" }
    });
    push({
        Name = "Variety Fetcher",
        Honey = 1000,
        Tasks = { {
                Zone = "Mushroom Field",
                Amount = 1000
            }, {
                Zone = "Clover Field",
                Amount = 1000
            }, {
                Zone = "Blue Flower Field",
                Amount = 1000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Silver",
                Amount = 1
            } },
        Start = { "Variety is the spice of life!", "It\'s also the spice of honey.", "If you collect me pollen from a variety of flower fields, I\'ll give you my [Silver Egg]!", "I\'ll take 1000 pollen from the Mushroom Field, the Clover Field, and the Blue Flower Field." },
        Ongoing = { "Some people believe eating honey made from local flowers helps combat allergies.", "I eat honey from everywhere! Maybe that\'s why I never get the sniffles?", "Anyways, come back when you\'ve collected 1000 pollen from...", "...the Mushroom Field, the Clover Field, and the Blue Flower Field." },
        Finish = { "Impressive!", "With your dedication, I trust the bee that hatches from this [Silver Egg] will go on to become a fine honey maker.", "Here you go!" }
    });
    push({
        Name = "Bamboo Boogie",
        Honey = 2000,
        Tasks = { {
                Zone = "Bamboo Field",
                Amount = 4000
            } },
        Start = { "You\'ve proven yourself to be a fine beekeeper!", "From here on out, I\'ll give you much harder tasks to complete.", "If you complete 10 of them, I\'ll give you a [Gold Egg]!", "A [Gold Egg] always hatches into an Epic or Legendary bee.", "So, you ready for a real challenge?", "Collect 4000 pollen from the Bamboo Field." },
        Ongoing = { "I may be a bear, but I\'m a lover, not a fighter.", "That\'s why I stay down here, away from all the aggresive monsters in the fields.", "Anyways, come back when you\'ve collected 4000 pollen from the Bamboo Field." },
        Finish = { "Isn\'t the bamboo field pretty?", "Bamboo may appear elegant, but it\'s surprisingly resilient and grows fast!", "Good thing Panda Bear eats that stuff - otherwise it would probably take over all the fields.", "Anyways, here\'s a reward to hold you over. 9 more quests and the [Gold Egg] is yours!" }
    });
    push({
        Name = "Red Request 2",
        Honey = 2500,
        Tasks = { {
                Color = "Red",
                Amount = 5000
            } },
        Start = { "Some bees have special abilities, for example...", "The ability Red Boost increases the amount of pollen you get from red flowers by 15% for 15 seconds.", "That ability can stack up to 10 times, boosting pollen from red flowers by 150%.", "A bee with a \"Bomb\" skill collects pollen from all flowers around it.", "If you activate multiple bombs in a row, you get bonus pollen!", "Hatching lots of bees allows you to combo their skills for maximum effect!", "Next up, collect 5000 Red pollen." },
        Ongoing = { "Panda Bear is so intimidating!", "I thought pandas were supposed to be gentle creatures.", "Anyways, come back when you\'ve collected 5000 Red pollen." },
        Finish = { "From my experience, red bees tend to be feisty.", "Rascal Bee is a little mischevious - it produces bombs that collect red pollen, and it\'s a good fighter too!", "And Rage Bee is always upset and angry! But it\'s great for firing up your other bees in battle.", "Well, here\'s a reward to hold you over. 8 more quests and the [Gold Egg] is yours!" }
    });
    push({
        Name = "Cobweb Sweeper",
        Honey = 3200,
        Tasks = { {
                Zone = "Spider Field",
                Amount = 6000
            } },
        Start = { "Arachnophobia is a big word that means fear of spiders.", "I\'ve probably got that...", "Then again I\'m afraid of most things.", "Hopefully you\'re braver than me!", "Collect 6000 pollen from the Spider Field." },
        Ongoing = { "Come back when you\'ve collected 6000 pollen from the Spider Field." },
        Finish = { "Wow - you really are brave!", "What was fighting the spider like? Did you get bit?", "Actually, I don\'t think I want to know...", "Anyways, here\'s a reward to hold you over.", "7 more quests and the [Gold Egg] is yours!" }
    });
    push({
        Name = "Leisure Loot",
        Honey = 10000,
        Tasks = { {
                Zone = "Sunflower Field",
                Amount = 3000
            }, {
                Zone = "Dandelion Field",
                Amount = 3000
            }, {
                Zone = "Mushroom Field",
                Amount = 3000
            }, {
                Zone = "Blue Flower Field",
                Amount = 3000
            } },
        Start = { "How about some leisurely gathering?", "You know, down here where it\'s safe.", "Collect 3000 pollen from the Sunflower, Dandelion, Mushroom, and Blue Flower fields." },
        Ongoing = { "Come back when you\'ve collected 3000 pollen from the Sunflower, Dandelion, Mushroom, and Blue Flower fields." },
        Finish = { "While it may be peaceful, the fields down here aren\'t very good for collecting pollen fast.", "They contain mostly small flowers, which don\'t provide you with any bonus pollen.", "As you travel further up the mountain, the fields tend to have larger and larger flowers.", "Those fields can let you collect pollen twice, or even three times as fast!", "Anyways, here\'s a reward to hold you over.", "6 more quests and the [Gold Egg] is yours!" }
    });
    push({
        Name = "White Pollen Wrangler",
        Honey = 7500,
        Tasks = { {
                Color = "White",
                Amount = 10000
            } },
        Start = { "White pollen produces honey with a rather neutral flavor, I\'d say.", "But that makes it a great blank slate when mixing up artisinal honey blends!", "The worst thing about white pollen is collecting it.", "Why? Because without the benefits of Red or Blue Boosts...", "And without the colored-matching bee collection bonus...", "It can take far far longer to gather!", "That may not affect you much now, but it\'s a big deal when you\'ve got more colored bees.", "Next up, collect 10,000 White pollen!" },
        Ongoing = { "Come back when you\'ve collected 10,000 White pollen." },
        Finish = { "Wow, that\'s a lot of white pollen!", "Looks like you and your bees are covered in snow!", "Anyways, good job! Here\'s a reward to hold you over.", "5 more quests and the [Gold Egg] is yours!" }
    });
    push({
        Name = "Pineapple Picking",
        Honey = 10500,
        Tasks = { {
                Zone = "Pineapple Patch",
                Amount = 13000
            } },
        Start = { "I read pineapple contains enzymes that help you digest proteins.", "That doesn\'t affect me, though... I only eat honey.", "Another cool fact about pineapple:", "In most languages, they\'re known as Ananas.", "I wonder why English is different?", "All this talk about pineapple gives me an idea!", "Collect 13,000 pollen from the Pineapple Patch." },
        Ongoing = { "Come back when you\'ve collected 13,000 pollen from the Pineapple Patch." },
        Finish = { "Nice job! Here\'s a reward to hold you over.", "4 more quests and the [Gold Egg] is yours!" }
    });
    push({
        Name = "Pollen Fetcher 2",
        Honey = 12000,
        Tasks = { {
                Amount = 16000
            } },
        Start = { "I\'m not feeling picky! I just want to eat.", "Why don\'t you collect 16,000 pollen. I don\'t care where you get it." },
        Ongoing = { "Come back when you\'ve collected 16,000 pollen." },
        Finish = { "That wasn\'t too bad, was it?", "Oh - here\'s a tip. Make sure you try to accept as many quests at once time as possible.", "Two different bears may want pollen that overlaps - so you can complete both quests at the same time!", "Ok. Here\'s a reward to hold you over.", "3 more quests and the [Gold Egg] is yours!" }
    });
    push({
        Name = "Weed Wacker",
        Honey = 25000,
        Tasks = { {
                Zone = "Strawberry Field",
                Amount = 10000
            }, {
                Zone = "Bamboo Field",
                Amount = 10000
            }, {
                Zone = "Clover Field",
                Amount = 10000
            } },
        Start = { "Ever wonder why some of the plants here are so big?", "Some of the flowers are tiny, but some of them are as big as a house!", "I mean, what\'s up with the roses over there?", "I learned to stop asking questions about this place ages ago...", "Anyways, collect 10,000 pollen from the Strawberry, Bamboo, and Clover fields." },
        Ongoing = { "It\'s not just the plants. I mean... think about the bugs.", "Ladybugs are 10 times larger than the bees!", "Nothing makes sense!", "Come back when you\'ve collected 10,000 pollen from the Strawberry, Bamboo, and Clover fields." },
        Finish = { "Nice job! Here\'s a reward to hold you over.", "1 more quests and the [Gold Egg] is yours!" }
    });
    push({
        Name = "Red + Blue = Gold",
        Honey = 25000,
        Tasks = { {
                Color = "Red",
                Amount = 25000
            }, {
                Color = "Blue",
                Amount = 25000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Gold",
                Amount = 1
            } },
        Start = { "If you complete this final quest, I\'ll give you the [Gold Egg]!", "You ready?", "Collect 25,000 Red pollen, and 25,000 Blue pollen." },
        Ongoing = { "Come back when you\'ve collect 25,000 Red pollen and 25,000 Blue pollen." },
        Finish = { "Nice job! You\'ve earned this [Gold Egg] for sure!", "But I\'ve got even better stuff to give you, if you put in just a bit more work!", "Hatch the egg and report back. The fun\'s just begun!" }
    });
    push({
        Name = "Colorless Collection",
        Honey = 35000,
        Tasks = { {
                Color = "White",
                Amount = 50000
            } },
        Start = { "By now I bet you feel pretty at home here.", "That means you\'re finally ready for some real-deal honeymaking!", "My upcoming requests are for top-beekeepers only.", "I believe you\'ve got what it takes!", "Complete my next 20 quests, and I\'ll give you my most valuable possession:", "A [Diamond Egg]!", "[Diamond Eggs] always hatch into Legendary or Mythic bees. They\'re the best of the best.", "Oh, and to help you out,", "I\'ll give you a [Royal Jelly] for every 4 quests you complete before then.", "Let\'s kick things off with something simple.", "Collect 50,000 White pollen!" },
        Ongoing = { "Collecting White pollen can be hard because your colored bees don\'t get any bonuses.", "Although Red and Blue bombs don\'t collect White pollen, you should still collect them:", "They boost the power of your other bombs for a few seconds, which can really add up!", "Come back when you\'ve collected 50,000 White pollen." },
        Finish = { "Nice job! That wasn\'t too hard.", "3 more quests and I\'ll give you a [Royal Jelly].", "19 more quests and I\'ll give you my [Diamond Egg]!" }
    });
    push({
        Name = "Spirit Of Springtime",
        Honey = 44000,
        Tasks = { {
                Zone = "Strawberry Field",
                Amount = 30000
            }, {
                Zone = "Sunflower Field",
                Amount = 30000
            } },
        Start = { "It\'s always nice here, cause it\'s always spring!", "Not too hot or cold for me, it\'s juuust right.", "Flowers always in bloom, bees always buzzing...", "I couldn\'t ask for a better home!", "Let\'s do something in the spirit of springtime:", "Collect 30,000 pollen from the Strawberry and Sunflower Fields." },
        Ongoing = { "I wonder why it\'s always spring?", "Science Bear says it might have something to do with where we are on the globe.", "I didn\'t even know we were on a globe!", "Don\'t globes spin? The sky rarely seems to move...", "Too tricky for me to think about.", "Anyways, come back when you\'ve collected 30,000 pollen from the Strawberry and Sunflower Fields." },
        Finish = { "Nice job! I bet it smells good in those fields!", "2 more quests and I\'ll give you a [Royal Jelly].", "18 more quests and I\'ll give you my [Diamond Egg]!" }
    });
    push({
        Name = "Weed Wacker 2",
        Honey = 50000,
        Tasks = { {
                Zone = "Bamboo Field",
                Amount = 40000
            }, {
                Zone = "Dandelion Field",
                Amount = 40000
            } },
        Start = { "I wonder what the mountain would look like without the bees.", "Do you think the flowers would just grow taller and taller?", "That would be a big mess, I wouldn\'t be able to stand it.", "I guess I\'d have to clean things up myself. Oh no...", "Thankfully I can count on you and your bees!", "Here\'s the next lesson in your quest to becoming the top honeymaker:", "Collect 40,000 pollen from the Dandelion and Bamboo Fields.", "...", "What? I promise it\'s a lesson!", "I\'m not just trying to get you to do my dirty work...", "Who would do such a thing?" },
        Ongoing = { "I know a lot about honeymaking, but I\'m not actually a honeymaker.", "It takes a special type of person to work with bees.", "Someone like you!", "Come back when you\'ve collected 40,000 pollen from the Dandelion and Bamboo Fields." },
        Finish = { "Nice job! Don\'t you feel smarter now?", "1 more quest and I\'ll give you a [Royal Jelly].", "17 more quests and I\'ll give you my [Diamond Egg]!" }
    });
    push({
        Name = "Pollen Fetcher 3",
        RoyalJelly = 1,
        Honey = 50000,
        Tasks = { {
                Amount = 100000
            } },
        Start = { "As you become a better and better beekeeper, the types of your bees becomes more important.", "Top honeymakers depend on special combinations of bees for maximum effect!", "You can specialize in bees of a certain color, or bees that make bombs for huge combos.", "Thinking of the composition of your swarm will take your honeymaking to the next level!", "Next up, collect 100,000 pollen." },
        Ongoing = { "Finish this quest, and I\'ll give you a [Royal Jelly]!", "Come back when you\'ve collected 100,000 pollen." },
        Finish = { "Nice job! That was a pretty tough stretch of quests.", "To help you out, here\'s a [Royal Jelly]!", "16 more quests and I\'ll give you my [Diamond Egg]!" }
    });
    push({
        Name = "Lucky Landscaping",
        Honey = 75000,
        Tasks = { {
                Zone = "Clover Field",
                Amount = 100000
            } },
        Start = { "Do you believe in luck? I do!", "At the very least, I know this for a fact:", "The \"Loot Luck\" stat in the game makes you more likely to get special prizes from defeating enemies.", "I\'m convinced you can increase your luck by farming certain fields.", "Science Bear tells me I\'m just being superstitious...", "It can\'t hurt to try though, can it?", "Collect 100,000 pollen from the Clover Field." },
        Ongoing = { "I know deep down that Science Bear is right,", "But I just can\'t help but feel like the Clover Field is lucky!", "I mean, why else would people fixate on four leaf clovers?", "Come back when you\'ve collected 100,000 pollen from the Clover Field." },
        Finish = { "Nice job! Do you feel any luckier?", "3 more quests and I\'ll give you a [Royal Jelly].", "15 more quests and I\'ll give you my [Diamond Egg]!" }
    });
    push({
        Name = "Azure Adventure",
        Honey = 100000,
        Tasks = { {
                Color = "Blue",
                Amount = 150000
            } },
        Start = { "Blue bees are calm, cool and collected.", "If you discover 4 types of Blue bees, you can enter their clubhouse.", "Inside you\'ll find a portal that teleports you to yours truly!", "This next lessons specifically for your Blue bees.", "Collect 150,000 Blue pollen." },
        Ongoing = { "The leader of the Blue bees is Bucko Bee.", "I wonder who put him in charge?", "If it was up to me, I\'d make Ninja Bee the leader.", "Anyways, come back when you\'ve collected 150,000 Blue pollen." },
        Finish = { "Nice job!", "2 more quests and I\'ll give you a [Royal Jelly].", "14 more quests and I\'ll give you my [Diamond Egg]!" }
    });
    push({
        Name = "Pink Pineapples",
        Honey = 122000,
        Tasks = { {
                Zone = "Pineapple Patch",
                Amount = 80000
            }, {
                Color = "Red",
                Amount = 80000
            } },
        Start = { "I never get tired of honey made from White pollen.", "It\'s got a neutral but distinct flavor that pairs well with everything.", "Mixing and matching pollen of different colors and fields, now that\'s where it\'s at!", "Let\'s give it a try now!", "Collect 80,000 pollen from the Pineapple Patch and 80,000 Red pollen." },
        Ongoing = { "I can\'t stand going to the Pineapple Patch myself.", "The mantis gives me the heeby jeebies...", "That\'s not a problem for you, though. You\'re the bravest beekeeper I know!", "Come back when you\'ve collected 80,000 pollen from the Pineapple Patch...", "And 80,000 Red pollen." },
        Finish = { "Nice job! I\'m gonna make some Pink Pineapple honey.", "1 more quests and I\'ll give you a [Royal Jelly].", "13 more quests and I\'ll give you my [Diamond Egg]!" }
    });
    push({
        Name = "Blue Mushrooms",
        RoyalJelly = 1,
        Honey = 150000,
        Tasks = { {
                Zone = "Blue Flower Field",
                Amount = 100000
            }, {
                Zone = "Mushroom Field",
                Amount = 100000
            } },
        Start = { "By now I\'m sure you\'ve noticed you collect pollen much faster from fields higher up.", "That\'s because they have a higher ratio of large flowers.", "But the best honeymakers can\'t just farm those!", "Some of the best honey comes from the most basic fields.", "That\'s why I\'ll be needing this:", "Collect 100,000 pollen from the Blue Flower and Mushroom Fields" },
        Ongoing = { "Finish this quest, and I\'ll give you a [Royal Jelly]!", "Come back when you\'ve collected 100,000 pollen from the Blue Flower and Mushroom Fields" },
        Finish = { "Nice job! That was a pretty tough stretch of quests.", "To help you out, here\'s a [Royal Jelly]!", "12 more quests and I\'ll give you my [Diamond Egg]!" }
    });
    push({
        Name = "Cobweb Sweeper 2",
        Honey = 185000,
        Tasks = { {
                Zone = "Spider Field",
                Amount = 250000
            } },
        Start = { "I hardly ever venture past the 5 Bee gate...", "Why does that spider have to be right there?", "To top that off, it sits on one of my favorite fields!", "I guess it\'s not that bad, though, now that I\'ve got you!", "Collect 250,000 pollen from the Spider Field." },
        Ongoing = { "Panda Bear calls me a wimp because I\'m scared to walk past the spider.", "Whatever! At least I have better tastes.", "Come back when you\'ve collected 250,000 pollen from the Spider Field." },
        Finish = { "Nice job, you make it look so easy!", "3 more quests and I\'ll give you a [Royal Jelly].", "11 more quests and I\'ll give you my [Diamond Egg]!" }
    });
    push({
        Name = "Rojo-A-Go-Go",
        Honey = 200000,
        Tasks = { {
                Color = "Red",
                Amount = 300000
            }, {
                Zone = "Cactus Field",
                Amount = 8
            } },
        Start = { "It\'s not always quantity that matters when it comes to honey.", "A dash of pollen from a specific field can make all the difference!", "Brown Bear thinks it\'s a waste of time... So unrefined.", "I\'ll show you what a dash of pollen can do.", "Collect 300,000 Red pollen and 8 pollen from the Cactus Field.", "That\'s right! Just 8." },
        Ongoing = { "Even a little bit of pollen can take time, cause you still gotta travel up the mountain.", "It\'s worth it though.", "Collect 300,000 Red pollen and 8 pollen from the Cactus Field." },
        Finish = { "Nice job! A dash of cactus pollen adds a distinct zing to your honey!", "2 more quests and I\'ll give you a [Royal Jelly].", "10 more quests and I\'ll give you my [Diamond Egg]! Half way there!" }
    });
    push({
        Name = "Pumpkin Plower",
        Honey = 225000,
        Tasks = { {
                Zone = "Pumpkin Patch",
                Amount = 315000
            } },
        Start = { "I know it\'s not fall, but I\'ve got a craving for pumpkin!", "Pumpkin honey has a toasty, savory flavor that can\'t be beat.", "I don\'t get to enjoy it often though...", "Cause of the you know what that lives in the cave up there. What a bully!", "Can\'t bully a beekeeper as tough as you though!", "Could you go up there and collect 315,000 pollen from the Pumpkin Patch?" },
        Ongoing = { "Brown Bear told me there\'s a Royal Jelly behind a pumpkin up there.", "Brown Bear seems to know where all the Royal Jelly is, and then some...", "I wonder how he got all that jelly?", "Anyways, come back when you\'ve collected 315,000 pollen from the Pumpkin Field." },
        Finish = { "Nice job! This\'ll make enough pumpkin honey to last me all year!", "1 more quests and I\'ll give you a [Royal Jelly].", "9 more quests and I\'ll give you my [Diamond Egg]!" }
    });
    push({
        Name = "Pollen Fetcher 4",
        RoyalJelly = 1,
        Honey = 250000,
        Tasks = { {
                Amount = 375000
            } },
        Start = { "I know these quests have been tough.", "Specific colors and fields, those can get pretty tedious.", "So for this next quest, I\'ll let you do whatever you want!", "Collect 375,000 pollen." },
        Ongoing = { "Finish this quest, and I\'ll give you a [Royal Jelly]!", "Come back when you\'ve collected 375,000 pollen from the Blue Flower and Mushroom Fields" },
        Finish = { "Nice job! You\'re doing great.", "To help you out, here\'s a [Royal Jelly]!", "8 more quests and I\'ll give you my [Diamond Egg]!" }
    });
    push({
        Name = "Bouncing Around Biomes",
        Honey = 275000,
        Tasks = { {
                Zone = "Pine Tree Forest",
                Amount = 180000
            }, {
                Zone = "Cactus Field",
                Amount = 180000
            } },
        Start = { "That whole area behind the 15 Bee gate is too intense for me.", "Mantises, scorpions, werewolves...", "It\'s straight out of a horror movie!", "You seem to be making yourself at home up there, though.", "So why don\'t you collect 180,000 pollen from the Cactus Field and Pine Tree Forest?" },
        Ongoing = { "Theres a [Royal Jelly] on top of one of the trees in the Pine Tree Forest.", "I wonder how you get up there?", "Come back when you\'ve collected 180,000 pollen from the Cactus Field and Pine Tree Forest?" },
        Finish = { "Nice job!", "3 more quests and I\'ll give you a [Royal Jelly].", "7 more quests and I\'ll give you my [Diamond Egg]!" }
    });
    push({
        Name = "Blue Pineapples",
        Honey = 300000,
        Tasks = { {
                Color = "Blue",
                Amount = 200000
            }, {
                Zone = "Pineapple Patch",
                Amount = 200000
            } },
        Start = { "Some pieces of equipment give you passive bonuses that help you out.", "For example, some hats give you instant pollen to honey conversion!", "That lets you stay out in fields longer before you have to return to your hive.", "As you become a more advanced beekeeper, those sort of bonuses become more important.", "Anyways, if you thought pink pineapple honey was good, just wait until you try this.", "Collect 200,000 Blue pollen and 200,000 pollen from the Pineapple Patch." },
        Ongoing = { "There\'s always new stuff being added to the shops around here.", "You should check them again whenever the game updates.", "But for now, let\'s make Blue Pineapple honey!", "Collect 200,000 Blue pollen and 200,000 pollen from the Pineapple patch." },
        Finish = { "Nice job! Did you use any accessories to help you out?", "2 more quests and I\'ll give you a [Royal Jelly].", "6 more quests and I\'ll give you my [Diamond Egg]!" }
    });
    push({
        Name = "Rose Request",
        Honey = 320000,
        Tasks = { {
                Zone = "Rose Field",
                Amount = 450000
            } },
        Start = { "I\'ve heard that some top beekeepers prefer to collect pollen from the Rose Field.", "Why? Well a couple of reasons...", "For one, you can specialize your hive with all Red bees for maximum combos!", "On top of that, it\'s actually pretty close to the hives", "For your bees at least - they don\'t have to fly very far to go to sleep!", "Why don\'t you test it out?", "Collect 450,000 pollen from the Rose Field." },
        Ongoing = { "Theres many fields to focus on, and may ways to construct your hive.", "I wonder which strategies are better?", "How\'s the Rose Field strategy going?", "Come back when you\'ve collected 450,000 pollen from the Rose Field." },
        Finish = { "Nice job! That seemed pretty effective.", "1 more quests and I\'ll give you a [Royal Jelly].", "5 more quests and I\'ll give you my [Diamond Egg]!" }
    });
    push({
        Name = "Search For The White Clover",
        RoyalJelly = 1,
        Honey = 350000,
        Tasks = { {
                Color = "White",
                Amount = 300000
            }, {
                Zone = "Clover Field",
                Amount = 200000
            } },
        Start = { "I can\'t get over the Clover Field! I just know theres something special about it.", "Maybe the reason it hasn\'t been making us lucky is cause we\'re not collecting from the right type of clover.", "I bet we need a special type of clover - a White Clover!", "The other bears assure me those don\'t exist...", "To be honest, I don\'t really trust them anyhow.", "Let\'s find one and prove them all wrong!", "Collect 300,000 White pollen and 200,000 pollen from the Clover Field." },
        Ongoing = { "Brown Bear spends all his time near the Clover Field.", "He\'s never explained why, but I think it has something to do with his [Royal Jelly] stockpile.", "Maybe theres something over there that gives you lots of [Royal Jelly]?", "Maybe he\'s actually hiding all the White Clovers for himself!", "Hurry, collect 300,000 White pollen and 200,000 pollen from the Clover Field." },
        Finish = { "Well, any luck? Did you find a White Clover?", "...", "No? Dang...", "That\'s ok, you still deserve this, a [Royal Jelly]!", "Just 4 more quests and I\'ll give you my [Diamond Egg]!" }
    });
    push({
        Name = "Stomping Grounds",
        RoyalJelly = 1,
        Honey = 400000,
        Tasks = { {
                Zone = "Sunflower Field",
                Amount = 100000
            }, {
                Zone = "Dandelion Field",
                Amount = 100000
            }, {
                Zone = "Mushroom Field",
                Amount = 100000
            }, {
                Zone = "Blue Flower Field",
                Amount = 100000
            } },
        Start = { "You can\'t go forward without looking back.", "Well, you probably can, but then you\'ll forget stuff.", "And remembering things is really important for becoming a top honeymaker.", "So for your next lesson, let\'s revisit some of the first fields you ever worked in.", "Collect 100,000 pollen from the Sunflower, Dandelion, Mushroom, and Blue Flower Fields." },
        Ongoing = { "Just cause they\'re easiest to access, that doesn\'t mean the pollen is any lower quality.", "To me, honey from the pollen in the small flower fields is a delicacy!", "It takes longer to collect, and all that work gives it more flavor.", "Come back when you\'ve collected 100,000 pollen...", "...from the Sunflower, Dandelion, Mushroom, and Blue Flower Fields." },
        Finish = { "Nice job! I know it takes a while, but it\'s worth it.", "Just 3 more quests and I\'ll give you my [Diamond Egg]!" }
    });
    push({
        Name = "Collecting Cliffside",
        RoyalJelly = 2,
        Honey = 450000,
        Tasks = { {
                Zone = "Strawberry Field",
                Amount = 250000
            }, {
                Zone = "Spider Field",
                Amount = 250000
            }, {
                Zone = "Bamboo Field",
                Amount = 250000
            } },
        Start = { "A top beekeeper needs to know the whole mountain like the back of their hand!", "And the only way to do that is to spend ages getting to know each and every field.", "For this next lesson, let\'s revisit the area behind the 5 Bee gate!", "Collect 250,000 pollen from the Strawberry, Spider, and Bamboo fields." },
        Ongoing = { "Even though he\'s tough, we owe a lot to Panda Bear.", "He\'s the strongest of us all, and he keeps the bugs and baddies in check!", "Well, along with you and your bees of course.", "Come back when you\'ve collected 250,000 pollen from the Strawberry, Spider, and Bamboo fields." },
        Finish = { "Nice job! Your bees made quick work of those fields!", "Just 3 more quests and I\'ll give you my [Diamond Egg]!" }
    });
    push({
        Name = "Mountain Meandering",
        RoyalJelly = 3,
        Honey = 500000,
        Tasks = { {
                Zone = "Rose Field",
                Amount = 275000
            }, {
                Zone = "Pine Tree Forest",
                Amount = 275000
            }, {
                Zone = "Pumpkin Patch",
                Amount = 275000
            }, {
                Zone = "Cactus Field",
                Amount = 275000
            }, {
                Zone = "Pineapple Patch",
                Amount = 275000
            } },
        Start = { "You really are the most impressive beekeeper I\'ve seen yet!", "And I\'ve seen a lot of beekeepers while standing here by the hives...", "But before I\'ll give you my [Diamond Egg], you\'ve got to pass my final tests", "And they\'re the toughest of all!", "This first test will take you on a bit of a trip:", "Collect 275,000 pollen from the Rose Field, Pine Tree Forest, Pumpkin Patch...", "Cactus Field, and Pineapple Patch." },
        Ongoing = { "Collect 275,000 pollen from the Rose Field, Pine Tree Forest, Pumpkin Patch...", "Cactus Field, and Pineapple Patch.", "You\'ve never failed me before, so I know you\'ll be able to do it!" },
        Finish = { "Amazing! You\'re some kind of honey hero!", "Just 1 more quest and I\'ll give you my [Diamond Egg]!" }
    });
    push({
        Name = "Quest Of Legends",
        Honey = 1000000,
        Tasks = { {
                Color = "White",
                Amount = 500000
            }, {
                Color = "Red",
                Amount = 500000
            }, {
                Color = "Blue",
                Amount = 500000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Diamond",
                Amount = 1
            } },
        Start = { "This mountain isn\'t very big, but it can seem pretty complex.", "Do you remember the first day you came here?", "It\'s funny how much smaller it feels once you\'ve worked all over it.", "You and your bees probably know this place better than anyone else!", "Complete this last quest, and I\'ll give you my [Diamond Egg].", "As you probably know, it hatches into a Legendary Bee or better!", "A Legendary Bee deserves a Legendary Beekeeper.", "Collect 500,000 White, Red, and Blue pollen to prove that\'s you!" },
        Ongoing = { "This place changes over time.", "Sometimes in surprising ways!", "You have to check in on us every once in a while, even if you think you\'ve seen it all.", "You might find something new that draws you back in!", "But for now, let\'s finish up these lessons.", "Collect 500,000 White, Red, and Blue pollen." },
        Finish = { "I knew you had it in you from the start!", "Just look at you and your bees now, a real sight to behold.", "You probably know more about honey than I do at this point.", "I can\'t think of anyone better to have this, my [Diamond Egg]!", "It always hatches into a Legendary or Mythic bee!", "Oh... but I\'m not done yet.", "Talk to me again when you\'re ready for some extreme honeymaking!" }
    });
    push({
        Name = "High Altitude",
        RoyalJelly = 1,
        Honey = 650000,
        Tasks = { {
                Zone = "Clover Field",
                Amount = 500000
            }, {
                Zone = "Mountain Top Field",
                Amount = 750000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "FieldDice",
                Amount = 1
            } },
        Start = { "If you couldn\'t tell already, I\'m not the bravest bear.", "Lots of things spook me, but nothing spooks me quite as much as heights!", "That\'s part of why I hang around down here by the hives.", "Just thinking about walking along a steep cliff gives me the chills!", "This is a bit of a problem, cause some of the best pollen...", "Can only be obtained from the flower field on the mountain top.", "Why don\'t you help me out, since you\'re so brave and all?", "If you complete these next 20 quests, I\'ll have something very special for you.", "And for each one, I\'ll also throw in 5 [Tickets] and a [Royal Jelly]!", "Collect 500,000 pollen from the Clover Field and 750,000 pollen from the Mountain Top Field." },
        Ongoing = { "Oh no, I\'m never going up there.", "Come back after you\'ve collected 500,000 pollen from the Clover Field and 750,000 pollen from the Mountain Top Field." },
        Finish = { "Oh boy, I got dizzy just watching you hike up there!", "Great work! Ok, now let me tell you more about that special prize I have in store for you.", "Have you heard about Gifted Bees? They\'re a lot like regular bees, but they\'re special.", "Any type of bee can become Gifted.", "You know they\'re gifted because they\'ve got unique colors and they\'re covered in stars.", "They\'ve got enhansed powers - they collect 50% more pollen, convert 50% more, and attack 50% harder!", "But most importantly, they grant bonuses to your entire swarm!", "Well, I just happen to have a special item that always grants you a Gifted Bee.", "It\'s called a [Star Jelly]! And If you complete 19 more quests, it\'s all yours.", "For now, why not try out this [Field Dice]? Give it a roll and it\'ll boost a random field!" }
    });
    push({
        Name = "Blissfully Blue",
        RoyalJelly = 1,
        Honey = 700000,
        Tasks = { {
                Color = "Blue",
                Amount = 1400000
            }, {
                Zone = "Bamboo Field",
                Amount = 800000
            }, {
                Zone = "Blue Flower Field",
                Amount = 500000
            }, {
                Zone = "Pineapple Patch",
                Color = "Blue",
                Amount = 50000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Blueberry",
                Amount = 30
            } },
        Start = { "Honey is my absolute favorite food.", "But every once in a while, I enjoy some fresh, ripe [Blueberries]!", "Luckily for us, they\'re pretty easy to come by out here.", "Just collect pollen from fields with mostly blue flowers, and you\'ll be buried in [Blueberries] in no time.", "Collect 1,400,000 blue pollen...", "Collect 800,000 pollen from the Bamboo Field...", "Collect 500,000 pollen from the Blue Flower Field...", "Oh, and collect 50,000 blue pollen from the Pineapple Patch.", "Just to make things a little more exciting." },
        Ongoing = { "The Pineapple Patch is almost all white pollen.", "That 50,000 blue pollen might just be the most difficult part of this lesson!", "Collect 1,400,000 blue pollen...", "Collect 800,000 pollen from the Bamboo Field...", "Collect 500,000 pollen from the Blue Flower Field...", "And collect 50,000 blue pollen from the Pineapple Patch." },
        Finish = { "Nice job! How many [Blueberries] did you gather?", "Hmm... probably not enough. Take these [Blueberries] too!", "And after 18 more quests, and I\'ll give you my [Star Jelly]." }
    });
    push({
        Name = "Rouge Round-up",
        RoyalJelly = 1,
        Honey = 750000,
        Tasks = { {
                Color = "Red",
                Amount = 1600000
            }, {
                Zone = "Rose Field",
                Amount = 900000
            }, {
                Zone = "Strawberry Field",
                Amount = 700000
            }, {
                Zone = "Cactus Field",
                Color = "Red",
                Amount = 400000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Strawberry",
                Amount = 30
            } },
        Start = { "All that blue pollen is making me feel blue.", "Let\'s heat things up with a bit of red!", "Collect 1,600,000 red pollen...", "Collect 900,000 pollen from the Rose Field...", "Collect 700,000 pollen from the Strawberry Field...", "And collect 400,000 pollen from the Cactus Field!" },
        Ongoing = { "All things in moderation, except for honey.", "You can\'t have too much honey!", "That\'s what a wise bear once said.", "Collect 1,600,000 red pollen...", "Collect 900,000 pollen from the Rose Field...", "Collect 700,000 pollen from the Strawberry Field...", "And collect 400,000 pollen from the Cactus Field!" },
        Finish = { "That was some spicey hot pollen gathering!", "Oh, too spicey! Here\'s a nice batch of [Strawberries] to help cool you off.", "Nice work! Just 17 more quests and the [Star Jelly] is yours!" }
    });
    push({
        Name = "White As Snow",
        RoyalJelly = 1,
        Honey = 800000,
        Tasks = { {
                Color = "White",
                Amount = 1500000
            }, {
                Zone = "Pineapple Patch",
                Amount = 700000
            }, {
                Zone = "Spider Field",
                Amount = 400000
            }, {
                Zone = "Dandelion Field",
                Amount = 300000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Pineapple",
                Amount = 30
            } },
        Start = { "Fields full of white flowers can be so serene!", "Like a silent plain covered in a thick sheet of fresh snow.", "Snow that has to get collected, and turned into honey.", "Not real cold snow, I don\'t like that stuff at all...", "Polar Bear does. What a weirdo!", "Anyways, collect 1,400,000 White pollen...", "Collect 700,000 pollen from the Pineapple Patch...", "Collect 400,000 pollen from the Spider Field...", "And collect 300,000 pollen from the Dandelion Field!" },
        Ongoing = { "Why would anyone ever like the cold?", "You can\'t grow flowers if it\'s snowing.", "And you can\'t make honey without flowers.", "Anyways collect 1,500,000 White pollen...", "Collect 700,000 pollen from the Pineapple Patch...", "Collect 400,000 pollen from the Spider Field...", "And collect 300,000 pollen from the Dandelion Field!" },
        Finish = { "You and your bees make it look so easy!", "We\'d probably run out of honey in just a few days, if not for you.", "Here\'s a bunch of [Pineapple], to show how much I appreciate it.", "Just 16 more quest, and I\'ll give you a [Star Jelly]!" }
    });
    push({
        Name = "Solo On The Stump",
        RoyalJelly = 1,
        Honey = 825000,
        Tasks = { {
                Zone = "Stump Field",
                Amount = 1000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 10
            }, {
                Category = "Eggs",
                Type = "Gumdrops",
                Amount = 30
            } },
        Start = { "A long time ago, there used to be a big tree on the mountain.", "It was just way too big - it blocked the sun and everything!", "Nothing could grow below it, not even flowers. It was terrible.", "Until at some point, a giant bear came and cut it down.", "After that, all the other plants could flourish! As you can see.", "At least this is what I\'ve heard, makes sense to me.", "Anyways, you can still see the stump the tree left behind.", "And on top of the stump is a great flower field!", "At least it would be great, if not for the big snail that lives there.", "It distracts any bee who enters the field, so they\'re no help at collecting.", "If you want pollen from the Stump Field, you\'ve got to do it by hand!", "Since I\'ve only got paws, I\'ll need you to do it.", "Collect 1,000,000 pollen from the Stump Field!", "It\'ll be tricky, so if you complete this quest, I\'ll give you 10 [Tickets]!" },
        Ongoing = { "I wish I could have seen the bear that cut down that tree.", "Maybe one day it\'ll come back.", "That would be nice cause it could probably defeat the [Stump Snail].", "Anyways, collect 1,000,000 pollen from the Stump Field." },
        Finish = { "Why doesn\'t the snail just go away!", "It\'s probably looking for those [Gumdrops] scattered around the field.", "Anyways, for completing that extra difficult quest, here\'s 10 [Tickets], and 30 [Gumdrops]!", "Complete 15 more, and you\'ll also earn a [Star Jelly]!" }
    });
    push({
        Name = "Colorful Craving",
        RoyalJelly = 1,
        Honey = 850000,
        Tasks = { {
                Color = "Red",
                Amount = 1500000
            }, {
                Color = "Blue",
                Amount = 1500000
            }, {
                Zone = "Pine Tree Forest",
                Amount = 1000000
            }, {
                Zone = "Mushroom Field",
                Amount = 600000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "FieldDice",
                Amount = 3
            } },
        Start = { "Have you earned any amulets?", "There\'s many types of amulets, and they all help you make honey faster in some way.", "They\'re similar to gear you buy from the shops, but they\'re earned from different challenges.", "They look like little trinkets that hover around your head - almost like a bee.", "And each one is a bit different, offering different boosts.", "A [Moon Amulet] is earned by collecting 100 [Moon Charms].", "An [Ant Amulet] is earned by playing the Ant Challenge.", "And [Star Amulets] can be generated after you\'ve collected enough different types of Gifted Bees!", "Anyways, you should really check them out.", "After you check out some red and blue pollen, of course.", "Collect 1,500,000 Red pollen...", "Collect 1,500,000 Blue pollen...", "Collect 1,000,000 pollen from the Pine Tree Forest...", "And collect 600,000 pollen from the Mushroom Field!" },
        Ongoing = { "I can\'t decide which color I\'d prefer. They both sound so good!", "Collect 1,500,000 Red pollen...", "Collect 1,500,000 Blue pollen...", "Collect 1,000,000 pollen from the Pine Tree Forest...", "And collect 600,000 pollen from the Mushroom Field!" },
        Finish = { "Nice job! You and your bees are so versatile.", "Here\'s some [Field Dice] for a bit of fun!", "Just 14 more quests, and I\'ll give you my [Star Jelly]!" }
    });
    push({
        Name = "Pumpkins, Please!",
        RoyalJelly = 1,
        Honey = 875000,
        Tasks = { {
                Zone = "Pumpkin Patch",
                Amount = 2000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "MagicBean",
                Amount = 1
            } },
        Start = { "I try to cycle through pollen sources to keep my diet well rounded.", "As well rounded as a honey-based diet can be, that is.", "It feels like it\'s been ages since I\'ve had some pumpkin-flavored honey.", "And you\'ve got to eat pumpkin honey if you want to grow as strong as a pumpkin.", "Collect 2,000,000 pollen from the Pumpkin Field! It\'ll be healthy!" },
        Ongoing = { "I would never eat a pumpkin. No way.", "My palette is tuned to the delicacies of honey and honey only!", "Pumpkin-flavored honey, that\'s a whole different story.", "Collect 2,000,000 pollen from the Pumpkin Field." },
        Finish = { "Pumpkin honey makes you strong, clover honey makes you lucky, and so on.", "Science Bear says there\'s very little difference between the types of honey, nutrition wise.", "Won\'t he look silly in a few years when I\'m as strong as a pumpkin and he\'s still puny.", "Nice job! To celebrate, I\'ve got a [Magic Bean] for you!", "Plant it a field to summon a Sprout. Collect pollen to make it grow.", "Eventually, it\'ll scatter prizes all over the field!", "Just 13 more quests and I\'ll give you that [Star Jelly] as well!" }
    });
    push({
        Name = "Smorgasbord",
        RoyalJelly = 1,
        Honey = 1000000,
        Tasks = { {
                Zone = "Sunflower Field",
                Amount = 500000
            }, {
                Zone = "Clover Field",
                Amount = 500000
            }, {
                Zone = "Bamboo Field",
                Amount = 500000
            }, {
                Zone = "Pineapple Patch",
                Amount = 500000
            }, {
                Zone = "Cactus Field",
                Amount = 500000
            }, {
                Zone = "Rose Field",
                Amount = 500000
            }, {
                Zone = "Mountain Top Field",
                Amount = 500000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "FieldDice",
                Amount = 3
            } },
        Start = { "A little of this, a little of that, that\'s the only way for me.", "Variety isn\'t only delicious, it\'s also smart!", "By collecting from each of the different flower fields, you can earn a variety of badges.", "Each field has it\'s own badge in the Badge Menu, as I\'m sure you\'ve noticed by now.", "It\'s important to obtain many badges to maximize your honeymaking stats!", "For that reason, you should try to spend time in each and every field.", "Collect 500,000 pollen from each of the following:", "Sunflower Field, Clover Field, Bamboo Field, Pineapple Patch, Cactus Field, Rose Field, and Mountain Top Field!" },
        Ongoing = { "Sometimes I feel full when eating one thing, but suddenly hungry when I start eating another thing.", "I wonder how that works.", "Anyways, collect 500,000 pollen from each of the following:", "Sunflower Field, Clover Field, Bamboo Field, Pineapple Patch, Cactus Field, Rose Field, and Mountain Top Field." },
        Finish = { "Now that\'s what I call a smorgasboard of pollen!", "Great job! Here\'s some more [Field Dice].", "Just 12 more quests and I\'ll give you my [Star Jelly]!" }
    });
    push({
        Name = "Pollen Fetcher 5",
        RoyalJelly = 1,
        Honey = 1150000,
        Tasks = { {
                Amount = 6000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Micro-Converter",
                Amount = 5
            } },
        Start = { "As your hive grows bigger, you can eat through a field\'s pollen faster and faster.", "This can become a problem when the flowers stop growing fast enough to keep up!", "Luckily, there are [Sprinklers] for sale in the Badge Bearer\'s Guild to help fix this.", "Stick a [Sprinkler] in a field, and it was cause nearby flowers to grow faster.", "You may want to look into one soon! Cause I\'ll only be asking for more and more!", "Collect 6,000,000 pollen!" },
        Ongoing = { "6,000,000 pollen seems like a lot...", "But when you can collect from anywhere, it\'s really not so bad!" },
        Finish = { "By earning a variety of different badges, you unlock better [Sprinklers] in the shop.", "As you progress, this will become important!", "Good job by the way, here\'s 5 [Micro-Converters]. They\'re a real time saver.", "Complete 11 more quests, and I\'ll give you that [Star Jelly]!" }
    });
    push({
        Name = "White Clover Redux",
        RoyalJelly = 5,
        Honey = 1250000,
        Tasks = { {
                Color = "White",
                Amount = 3000000
            }, {
                Zone = "Clover Field",
                Amount = 3000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            } },
        Start = { "I still keep thinking about it. It even keeps me awake at night.", "The White Clover, where is it? And how lucky would we be if we could only find it!", "I bet that thing gives +1000% Loot Luck, maybe more.", "Loot Luck increases your chances of obtaining items when defeating bugs and monsters.", "With enough Loot Luck, you\'d probably get a billion [Tickets] from every ladybug!", "That\'s probably why Brown Bear is hiding all the White Clovers...", "Doesn\'t want to ruin the [Ticket] economy and devalue [Royal Jellies].", "You can\'t stop us, Brown Bear.", "Collect 3,000,000 White Pollen and 3,000,000 pollen from the Clover Field." },
        Ongoing = { "You know, when you think about it, finding anything rare is probably lucky.", "I mean what are the odds you would find it, if it were so rare?", "Hmm... well I guess it doesn\'t really make sense.", "Anyways, collect 3,000,000 White Pollen and 3,000,000 pollen from the Clover Field." },
        Finish = { "Still nothing? Well gosh...", "Ok Brown Bear. You win this time.", "For your efforts, here\'s extra [Royal Jellies]!", "Just 10 more quests until the [Star Jelly] is yours!" }
    });
    push({
        Name = "Strawberry Field Forever",
        RoyalJelly = 1,
        Honey = 1500000,
        Tasks = { {
                Zone = "Strawberry Field",
                Amount = 6000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Strawberry",
                Amount = 60
            } },
        Start = { "Collecting pollen can be a bit hypnotizing.", "You can fall into a trance, running around collecting tokens.", "It\'s relaxing, but also a little alarming!", "What if you fell into a loop of collecting pollen forever?", "Well, at least you would get a whole lot of honey.", "And that\'s good, I think - well maybe not SO much,", "Er, I mean, well yes, hm...", "Anyways, it\'s nothing to get hung about.", "Collect 6,000,000 pollen from the Strawberry Field." },
        Ongoing = { "I don\'t have to worry about how I spend my time.", "Cause I\'m a virtual bear! I\'ll be here forever, I think.", "Come back when you\'ve collect 6,000,000 pollen from the Strawberry Field." },
        Finish = { "Oh, you\'re back! I thought I lost you.", "Nice job! Here\'s even more [Strawberries] for you!", "Just 9 more quests and I\'ll give you my [Star Jelly]." }
    });
    push({
        Name = "Tasting The Sky",
        RoyalJelly = 1,
        Honey = 2000000,
        Tasks = { {
                Color = "Blue",
                Amount = 6000000
            }, {
                Zone = "Mountain Top Field",
                Amount = 3000000
            }, {
                Zone = "Sunflower Field",
                Amount = 1000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "SunflowerSeed",
                Amount = 60
            } },
        Start = { "I have an idea for a special honey blend, inspired by: the big blue sky!", "With just the right blend, I hope to evoke the sensation of flying free in the air with a single spoonful.", "It\'s a tall task, but I think I can pull it off.", "Collect 6,000,000 Blue pollen...", "Collect 3,000,000 pollen from the Mountain Top Field...", "And collect 1,000,000 pollen from the Sunflower Field." },
        Ongoing = { "I impress myself sometimes with my honey concoctions.", "Collect 6,000,000 Blue pollen...", "Collect 3,000,000 pollen from the Mountain Top Field...", "And collect 1,000,000 pollen from the Sunflower Field." },
        Finish = { "You see, the blue pollen represents the sky itself.", "The Mountain Top pollen, well that gives up the height factor.", "And the Sunflower Field pollen - that\'s the secret ingredient. It represents the sun.", "Great job! Here\'s some [Sunflower Seeds] to keep with the theme.", "Only 8 more quests and I\'ll give you a [Star Jelly]!" }
    });
    push({
        Name = "Whispy And Crispy",
        RoyalJelly = 1,
        Honey = 2200000,
        Tasks = { {
                Zone = "Cactus Field",
                Amount = 4750000
            }, {
                Zone = "Dandelion Field",
                Amount = 1500000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Micro-Converter",
                Amount = 5
            } },
        Start = { "Honey made from Dandelion Field pollen feels more light and airy to me.", "It makes sense, given how dandelions are known to be blown around.", "Textures are very important when it comes to how we experience food.", "At least for a civilized bear like me!", "Collect 4,750,000 pollen from the Cactus Field...", "And 1,500,000 pollen from the Dandelion Field." },
        Ongoing = { "Polar Bear and I both share an appreciation for food.", "Brown Bear will eat any old meal, and Panda Bear just eats bamboo.", "They don\'t know what they\'re missing!", "Collect 4,750,000 pollen from the Cactus Field...", "And 1,500,000 pollen from the Dandelion Field." },
        Finish = { "That Cactus Field pollen will add a zesty bit of crunch I bet!", "Nice job! Here\'s some [Micro-Converters] to help speed things up.", "Just 7 more quest and I\'ll give you my [Star Jelly]!" }
    });
    push({
        Name = "Walk Through The Woods",
        RoyalJelly = 1,
        Honey = 2500000,
        Tasks = { {
                Zone = "Pine Tree Forest",
                Amount = 8000000
            }, {
                Zone = "Bamboo Field",
                Amount = 5000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "BlueExtract",
                Amount = 1
            } },
        Start = { "You\'re really close to getting that [Star Jelly], so how about I tell you more about Gifted Bees?", "The Gifted Hive Bonuses they offer can be seen in the Bee Menu.", "For example, you can see that a Gifted Basic Bee offers x1.2 pollen to your entire hive!", "Gifted Hive Bonuses can only be obtained once per type, so 2 Gifted Basic Bees will still only give x1.2 pollen.", "But duplicate Gifted Bees are still useful! They have 50% higher gather amount, convert rate, and attack damage!", "They also produce \"Inspire\" ability tokens that double your pollen for 5 seconds.", "Ok, enough reading. How about a peaceful stroll through the woods?", "Make sure you take your bees though, it can be dangerous out there.", "Collect 8,000,000 pollen from the Pine Tree Forest...", "And 5,000,000 pollen from the Bamboo Field." },
        Ongoing = { "Gifted Bees can be obtained in a variety of ways.", "[Star Jellies] and certain eggs always give Gifted Bees.", "[Royal Jellies] have a 1 in 250 chance of transforming a bee into a gifted bee.", "By feeding bees their favorite type of treat, there is a tiny chance they become Gifted.", "And by feeding bees a [Star Treat], they\'ll always become gifted!", "Come back when you\'ve collected 8,000,000 pollen from the Pine Tree Forest...", "And 5,000,000 pollen from the Bamboo Field." },
        Finish = { "How was your walk?", "Nice job! Here\'s a [Blue Extract].", "Just 6 more quest and the [Star Jelly] is yours!" }
    });
    push({
        Name = "Get Red-y",
        RoyalJelly = 2,
        Honey = 2800000,
        Tasks = { {
                Color = "Red",
                Amount = 10000000
            }, {
                Zone = "Clover Field",
                Amount = 4000000
            }, {
                Zone = "Stump Field",
                Amount = 1500000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 100
            }, {
                Category = "Eggs",
                Type = "RedExtract",
                Amount = 1
            } },
        Start = { "I\'m not necesarilly a fashionable bear, but I recognize the importance of a good outfit.", "Especially for beekeepers like you!", "The accessories you can buy in the shops are crucial for improving your honeymaking abilities.", "For example, the shoulder guards you can find in the Red and Blue HQs...", "Offer tons of benefits, like increased container space, and colored pollen boosts!", "Make sure you\'re upgrading your gear - it\'s worth the investment.", "For this next quest, an [Elite Red Guard] would do wonders!", "Collect 10,000,000 Red pollen...", "Collect 4,000,000 pollen from the Clover Field...", "And collect 1,500,000 pollen from the Stump Field." },
        Ongoing = { "Equipment and amulets are what separate good beekeepers from master beekeepers!", "Collect 10,000,000 Red pollen...", "Collect 4,000,000 pollen from the Clover Field...", "And collect 1,500,000 pollen from the Stump Field." },
        Finish = { "That Stump Snail really slows things down, doesn\'t it!", "Imagine if your bees were so strong that you could defeat it.", "Anyways, nice job! Here\'s a [Red Extract] to help you put that wardrobe together.", "Just 5 more quests until I give you my [Star Jelly]!" }
    });
    push({
        Name = "One Stop On The Tip Top",
        RoyalJelly = 2,
        Honey = 3000000,
        Tasks = { {
                Zone = "Mountain Top Field",
                Amount = 15000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 200
            }, {
                Category = "Eggs",
                Type = "FieldDice",
                Amount = 5
            } },
        Start = { "When you\'re out of field boosts, and you just need honey fast...", "The Mountain Top Field is the place to be!", "It contains only large colored flowers so you can collect extremely fast.", "Why don\'t you give it a shot?", "Collect 15,000,000 pollen from the Mountain Top Field - easy peasy!" },
        Ongoing = { "Remember, you\'ve still got to collect from the other fields to earn your badges.", "But for now, collect 15,000,000 pollen from the Mountain Top Field." },
        Finish = { "See what I mean? That field is fast!", "But remember, you should collect from the other fields to earn your badges.", "These [Field Dice] ought to help!", "Ok, just 4 more quests until the [Star Jelly] is yours!" }
    });
    push({
        Name = "Blue Mushrooms 2",
        RoyalJelly = 2,
        Honey = 3500000,
        Tasks = { {
                Zone = "Blue Flower Field",
                Amount = 6000000
            }, {
                Zone = "Mushroom Field",
                Amount = 6000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 300
            }, {
                Category = "Eggs",
                Type = "Micro-Converter",
                Amount = 5
            } },
        Start = { "As you may have noticed by now, I like to keep things straight forward.", "When it comes to quests, collecting pollen is all I\'m about!", "But as you progress as a honeymaker, you\'ll be faced with more types of tasks than that.", "If you really want to improve, you should be doing Science Bear\'s quests as well!", "His quests can be tricky, requiring stuff like collecting tokens.", "But his rewards are great! I hear he\'s even working on some sort of [Translator] device.", "Anyways, let\'s get back to business!", "Collect 6,000,000 pollen from the Blue Flower Field...", "And collect 6,000,000 pollen from the Mushroom Field." },
        Ongoing = { "Come back when you\'ve collected 6,000,000 pollen from the Blue Flower Field...", "And collect 6,000,000 pollen from the Mushroom Field." },
        Finish = { "A [Translator], huh...", "I wonder who you could talk to with one of those?", "Aliens? Ghosts? Maybe even the bees!", "Anyways, nice job! Here\'s some [Micro-Converters].", "Only 3 quests to go until the [Star Jelly]!" }
    });
    push({
        Name = "Pretty Pumpkins",
        RoyalJelly = 2,
        Honey = 4000000,
        Tasks = { {
                Zone = "Pumpkin Patch",
                Amount = 10000000
            }, {
                Zone = "Rose Field",
                Amount = 12500000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 400
            }, {
                Category = "Eggs",
                Type = "Glitter",
                Amount = 1
            } },
        Start = { "As you know, I eat pumpkin-flavored honey to make me strong.", "But that\'s not all I do to take care of myself.", "I don\'t like to brag, but I\'m proud of my fine coat of fur.", "Nobody says anything, but I can tell the other bears are jealous.", "What\'s my secret? Rose-flavored honey!", "Collect 10,000,000 pollen from the Pumpkin Patch...", "And collect 12,500,000 pollen from the Rose Field." },
        Ongoing = { "It\'s hard work looking this good.", "Come back when you\'ve collected 10,000,000 pollen from the Pumpkin Patch...", "And collected 12,500,000 pollen from the Rose Field." },
        Finish = { "Everyone else says that if you want to look good and be strong, you\'ve got to exercise.", "To each their own!", "Nice job! Here\'s something pretty to go with that rose-flavored honey: some [Glitter]!", "Just 2 more quests to go until the [Star Jelly] is yours! I wonder which Gifted Bee you\'ll get?" }
    });
    push({
        Name = "Black Bear, Why?",
        RoyalJelly = 2,
        Honey = 4500000,
        Tasks = { {
                Color = "Red",
                Amount = 15000000
            }, {
                Color = "Blue",
                Amount = 15000000
            }, {
                Zone = "Cactus Field",
                Amount = 10000000
            }, {
                Zone = "Spider Field",
                Amount = 6000000
            }, {
                Zone = "Clover Field",
                Amount = 4000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 500
            }, {
                Category = "Eggs",
                Type = "Stinger",
                Amount = 15
            } },
        Start = { "The bees are our best friends! Well, most of them anyways.", "There are a few that tend to cause a bit of trouble.", "The worst one is Vicious Bee! What a bad bug.", "This bully of a bee tends to go rogue and attack innocent beekeepers.", "But if you can manage to collect 250 [Stingers] - you can win one over!", "It\'s a great bee to have for taking down big baddies due to it\'s \"Impale\" ability.", "And it\'s essential if you want to excell at the Ant Challenge or Stick Bug Challenge.", "From what I\'ve heard, it tends to hang out in certain fields. Why don\'t you check them out?", "Collect 15,000,000 Red and Blue Pollen...", "Collect 10,000,000 pollen from the Cactus Field...", "Collect 6,000,000 pollen from the Spider Field...", "And collect 4,000,000 pollen from the Clover Field.", "...", "What? I know it sounds hard, but you can do it!" },
        Ongoing = { "Vicious Bee isn\'t the only bee that causes trouble!", "One time, I saw a strange bee destroy a whole field with powerful gusts of wind!", "I wonder if there are any other mysterious bees roaming free out there?", "Anyways, collect 15,000,000 Red and Blue Pollen...", "Collect 10,000,000 pollen from the Cactus Field...", "Collect 6,000,000 pollen from the Spider Field...", "And collect 3,000,000 pollen from the Clover Field." },
        Finish = { "Vicious Bee is scarily strong!", "If any bee could take down the Stump Snail, I bet it would be Vicious.", "Anyways, nice job! Here\'s 15 [Stingers] that\'ll help you claim a Vicious Bee of your own.", "Just 1 more quest to go and my [Star Jelly] is all yours!" }
    });
    push({
        Name = "Bee A Star",
        Honey = 5000000,
        Tasks = { {
                Color = "White",
                Amount = 20000000
            }, {
                Zone = "Mountain Top Field",
                Amount = 15000000
            }, {
                Zone = "Pine Tree Forest",
                Amount = 8000000
            }, {
                Zone = "Rose Field",
                Amount = 8000000
            }, {
                Zone = "Stump Field",
                Amount = 3000000
            }, {
                Zone = "Pineapple Patch",
                Amount = 3000000
            }, {
                Zone = "Sunflower Field",
                Amount = 3000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 1000
            }, {
                Category = "Eggs",
                Type = "StarJelly",
                Amount = 1
            } },
        Start = { "You\'ve proven yourself to be a truly spectacular honeymaker!", "In my mind, you\'re a star!", "And it\'s only fitting that a star should receive my [Star Jelly].", "Complete this final quest, and it\'s yours!", "It\'s a doozy, though.", "Collect 20,000,000 White pollen...", "Collect 15,000,000 pollen from the Mountain Top Field...", "Collect 8,000,000 pollen from the Pine Tree Forest...", "Collect 8,000,000 pollen from the Rose Field...", "Collect 3,000,000 pollen from the Pineapple Patch...", "And collect 3,000,000 pollen from the Sunflower Field!" },
        Ongoing = { "The quest for Gifted Bees is where your honeymaking journey truly begins.", "And my [Star Jelly] will kick things off!", "Collect 20,000,000 White pollen...", "Collect 15,000,000 pollen from the Mountain Top Field...", "Collect 8,000,000 pollen from the Pine Tree Forest...", "Collect 8,000,000 pollen from the Rose Field...", "Collect 3,000,000 pollen from the Pineapple Patch...", "And collect 3,000,000 pollen from the Sunflower Field!" },
        Finish = { "You never let me down! A true beekeeping superstar.", "So this is for you - my [Star Jelly]!", "This is where your journey to becoming a top honeymaker really begins.", "Keep making honey, keep discovering bees, and try to discover as many Gifted Bees as possible!", "Each one improves your hive, and makes obtaining the next Gifted Bee easier.", "With a bit of dedication, you\'ll have a hive full of Gifted Bees before you know it!", "That\'s all the main quests I\'ve got for you for now.", "Science Bear ought to keep you busy, though!" }
    });
    push({
        Name = "BB2:BB",
        DisplayName = "Bamboo Boogie 2: Bamboo Boogaloo",
        RoyalJelly = 3,
        Honey = 10000000,
        Tasks = { {
                Zone = "Bamboo Field",
                Amount = 30000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 2000
            }, {
                Category = "Eggs",
                Type = "FieldDice",
                Amount = 3
            }, {
                Category = "Eggs",
                Type = "BlueExtract",
                Amount = 1
            } },
        Start = { "Guess what? While you were working for that [Star Jelly], I found something even rarer...", "A [Mythic Egg]! A special egg that always hatches into a Mythic Bee.", "Mythic Bees are even rarer than Gifted Legendary Bees! Can you believe that?", "On average, only 1 in 25,000 [Royal Jellies] transforms a bee into a Mythic Bee.", "They\'re so rare, we thought they were just myths for the longest time. But they\'re not!", "If you complete 20 more quests, I\'ll give you the [Mythic Egg]!", "I hope you\'re ready, cause I\'m excited to see which bee is inside.", "Playtime is over - now the real quests begin:", "First up, collect 30,000,000 pollen from the Bamboo Field." },
        Ongoing = { "All Mythic Bees have special unique abilities.", "I\'ve also heard that each one unlocks another ability when they become Gifted.", "But can you imagine how hard it would be to obtain a Gifted Mythic Bee?", "Collect 30,000,000 pollen from the Bamboo Field." },
        Finish = { "Nice job! Have you had enough bamboo? I don\'t blame you!", "Let\'s move on and leave the rest of that bamboo for Panda Bear.", "Complete 4 more quests, and I\'ll give you another [Star Jelly].", "Complete 19 more quests, and I\'ll give you the [Mythic Egg]!" }
    });
    push({
        Name = "Rocky Red Mountain",
        RoyalJelly = 4,
        Honey = 12500000,
        Tasks = { {
                Color = "Red",
                Amount = 30000000
            }, {
                Zone = "Mountain Top Field",
                Amount = 20000000
            }, {
                Zone = "Dandelion Field",
                Amount = 10000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 2500
            }, {
                Category = "Eggs",
                Type = "MagicBean",
                Amount = 1
            }, {
                Category = "Eggs",
                Type = "SunflowerSeed",
                Amount = 25
            }, {
                Category = "Eggs",
                Type = "RedExtract",
                Amount = 1
            } },
        Start = { "Up on the Mountain Top, it can get pretty chilly.", "A spoonful of honey made from Red pollen will warm you right up.", "And so will the Flames produced by Fire Bee and Demon Bee when they gather!", "Stand near the Flames, and you\'ll charge up your Flame Heat.", "Flame Heat grants bonus Red pollen, Red Instant Conversion, and Bee Attack!", "That could help you out in this next quest:", "Collect 30,000,000 Red pollen...", "Collect 20,000,000 pollen from the Mountain Top Field...", "And collect 10,000,000 pollen from the Dandelion Field!" },
        Ongoing = { "The Fire Mask and Demon Mask can also produce Flames!", "Combining those masks with many Red bees helps provide Flame Heat consistently.", "Collect 30,000,000 Red pollen...", "Collect 20,000,000 pollen from the Mountain Top Field...", "And collect 10,000,000 pollen from the Dandelion Field!" },
        Finish = { "The Flames produced by Fire Bee, Demon Bee, and Spicy Bee can\'t actually be real fire.", "I mean, if they were, this place would have burned down ages ago!", "Complete 3 more quests, and I\'ll give you a [Star Jelly].", "Complete 18 more quests, and I\'ll give you a [Mythic Egg]!" }
    });
    push({
        Name = "Can\'t Without Ants",
        RoyalJelly = 5,
        Honey = 15000000,
        Tasks = { {
                Amount = 50000000
            }, {
                Zone = "Ant Field",
                Amount = 2500000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 2500
            }, {
                Category = "Eggs",
                Type = "JellyBeans",
                Amount = 3
            }, {
                Category = "Eggs",
                Type = "AntPass",
                Amount = 3
            } },
        Start = { "The pesky ants of the Ant Challenge used to be a real problem.", "Before they got locked away in that case, they made ant hills all over the place.", "If we didn\'t have beekeepers like you to keep their population in check, we\'d probably be overrun again.", "For this next quest, you\'ll need to take part in an Ant Challenge.", "Why? Because pollen from the Ant Field produces a zesty honey that can\'t be beat!", "Collect 50,000,000 pollen and 2,500,000 pollen from the Ant Field." },
        Ongoing = { "The [Ant Amulet] from the Ant Challenge provides a bunch of useful stats.", "In fact, all Amulets are useful and essential to top-tier beekeeping.", "Collect 50,000,000 pollen and 2,500,000 pollen from the Ant Field." },
        Finish = { "Nice job! You made quick work of the ants.", "Say, what\'s your highscore in the Ant Challenge?", "Mines 0. I would never set foot in there!", "Complete 2 more quests, and I\'ll give you a [Star Jelly].", "Complete 17 more quests, and I\'ll give you a [Mythic Egg]!" }
    });
    push({
        Name = "The 15 Bee Zone",
        RoyalJelly = 6,
        Honey = 20000000,
        Tasks = { {
                Zone = "Cactus Field",
                Amount = 15000000
            }, {
                Zone = "Pumpkin Patch",
                Amount = 15000000
            }, {
                Zone = "Pine Tree Forest",
                Amount = 15000000
            }, {
                Zone = "Rose Field",
                Amount = 15000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 3000
            }, {
                Category = "Eggs",
                Type = "Micro-Converter",
                Amount = 3
            }, {
                Category = "Eggs",
                Type = "Enzymes",
                Amount = 1
            } },
        Start = { "The flower fields in the 15 Bee Zone are all pretty good.", "Not as good as others, like the Mountain Top Field or Coconut Field, but not bad.", "Honey-wise, however, they\'re top notch fields. Such a variety of exotic flavors!", "Collect 15,000,000 pollen from every field in the 15 Bee Zone." },
        Ongoing = { "You\'ve got to be careful with honey made from the Cactus Field.", "Every once in a while, a [Stinger] slips through!", "Collect 15,000,000 pollen from every field in the 15 Bee Zone." },
        Finish = { "After that, your badges for the 15 Bee Zone should be coming along nicely.", "Make sure you claim them, cause the rewards are great. Here\'s an example", "The Pumpkin Badge really speeds up the time it takes to convert pollen into honey at the hive.", "But it only works at the hive! Why does that matter?", "Well, some abilities like Honey Mark, Coin Scatter, and Diamond Drain improve with convert rate.", "The Pumpkin Badge only increases convert rate at the hive, so it won\'t affect those abilities in the fields.", "Complete just 1 more quest, and I\'ll give you a [Star Jelly].", "And complete 16 more quests, and I\'ll give you a [Mythic Egg]!" }
    });
    push({
        Name = "Bubble Trouble",
        Honey = 25000000,
        Tasks = { {
                Color = "Blue",
                Amount = 80000000
            }, {
                Zone = "Stump Field",
                Amount = 10000000
            }, {
                Zone = "Blue Flower Field",
                Amount = 10000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 3500
            }, {
                Category = "Eggs",
                Type = "Blueberry",
                Amount = 75
            }, {
                Category = "Eggs",
                Type = "Box-O-Frogs",
                Amount = 1
            }, {
                Category = "Eggs",
                Type = "StarJelly",
                Amount = 1
            } },
        Start = { "How much do you know about Bubbles?", "They\'re produced by Bubble Bee, Tadpole Bee, the Bubble Mask, and Frogs.", "When you pop them, they collect pollen - mostly Blue pollen - and replenish the flowers.", "For every Blue bee in your hive, and every Gifted Blue bee type in your hive, the Bubbles collect more!", "In a hive full of Blue bees, Bubbles can become your main source of pollen, believe it or not!", "Collect 80,000,000 Blue pollen...", "Collect 10,000,000 pollen from the Stump Field...", "And collect 10,000,000 pollen from the Blue Flower Field." },
        Ongoing = { "Any player can pop your Bubbles for you, but don\'t worry", "The pollen collected by the Bubble is yours, no matter who pops it.", "Collect 80,000,000 Blue pollen...", "Collect 10,000,000 pollen from the Stump Field...", "And collect 10,000,000 pollen from the Blue Flower Field." },
        Finish = { "Nice job! How many Bubbles did you pop out there?", "Well, I know that quest was quite a doozy, so I\'ve got a special reward for you:", "A [Star Jelly]! That\'s right, I found a few more of them!", "Complete 15 more quests, and the [Mythic Egg] is yours too!" }
    });
    push({
        Name = "Sweet And Sour",
        RoyalJelly = 8,
        Honey = 30000000,
        Tasks = { {
                Zone = "Pineapple Patch",
                Amount = 60000000
            }, {
                Zone = "Mushroom Field",
                Amount = 30000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 4000
            }, {
                Category = "Eggs",
                Type = "Gumdrops",
                Amount = 25
            }, {
                Category = "Eggs",
                Type = "Bitterberry",
                Amount = 25
            } },
        Start = { "Of all of our senses, taste is my favorite.", "Blending flavors adds variety to our lives.", "In fact, yummy tastes are the meaning of life, at least for me!", "Imagine eating the same boring meal every day...", "Well, I guess as a bear that only eats honey, I\'m one to talk.", "But let me tell you: there\'s TONS of different flavors in honey, as long as it comes from the right sources.", "I\'ve got a hankering for a specific blend that\'s both sweet and sour.", "Collect 60,000,000 pollen from the Pineapple Patch...", "And 30,000,000 pollen from the Mushroom Field." },
        Ongoing = { "You know who else is both sweet and sour? Spirit Bear.", "She\'s the nicest old bear most of the time, but sometimes she\'s just grumpy and mean!", "Collect 60,000,000 pollen from the Pineapple Patch...", "And 30,000,000 pollen from the Mushroom Field." },
        Finish = { "You and your swarm make all quests look easy!", "But there\'s always room for improvement.", "Make sure you\'re leveling up your bees with the [Treats] you\'re earning in these quests.", "Choose the bees you want to level up wisely: some give more bang for your buck.", "Event Bees like Tabby Bee and Vicious Bee are great choices for leveling.", "Complete 4 more quests, and I\'ll give you a [Star Jelly].", "Complete 14 more quests, and I\'ll give you a [Mythic Egg]!" }
    });
    push({
        Name = "Rare Red Clover",
        RoyalJelly = 9,
        Honey = 40000000,
        Tasks = { {
                Color = "Red",
                Amount = 120000000
            }, {
                Zone = "Clover Field",
                Amount = 40000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 4500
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
                Type = "Strawberry",
                Amount = 75
            } },
        Start = { "I\'ve figured out more about the mysterious Clover Field.", "I was right! Farming in that field raises your Loot Luck. How?", "Through the Clover Field badges! They permanently increase your chance of obtaining prizes from enemies.", "But I\'ve also heard that if you find one very special clover, you can get even more Loot Luck.", "The Red Clover, a clover 1000 times rarer than the White Clover! We\'ve got to find it.", "Collect 120,000,000 Red pollen and 40,000,000 pollen from the Clover Field." },
        Ongoing = { "Later in your beekeeping career, other resources, like Glitter and Glue, become just as important as honey.", "You\'ll need them to craft the most powerful gear available.", "That\'s why Loot Luck is so important! Farming crafting materials from enemies is much faster with Loot Luck.", "Collect 120,000,000 Red pollen and 40,000,000 pollen from the Clover Field." },
        Finish = { "You mean to tell me after all that, you didn\'t find a single Red Clover?", "Were you even looking? Maybe we need to get you some glasses.", "That\'s ok though. At least we\'re making progress on your Clover Field badges.", "Complete 3 more quests, and I\'ll give you a [Star Jelly].", "Complete 13 more quests, and I\'ll give you a [Mythic Egg]!" }
    });
    push({
        Name = "Low Tier Treck",
        RoyalJelly = 10,
        Honey = 50000000,
        Tasks = { {
                Zone = "Strawberry Field",
                Amount = 12000000
            }, {
                Zone = "Spider Field",
                Amount = 12000000
            }, {
                Zone = "Bamboo Field",
                Amount = 12000000
            }, {
                Zone = "Clover Field",
                Amount = 12000000
            }, {
                Zone = "Blue Flower Field",
                Amount = 12000000
            }, {
                Zone = "Mushroom Field",
                Amount = 12000000
            }, {
                Zone = "Dandelion Field",
                Amount = 12000000
            }, {
                Zone = "Sunflower Field",
                Amount = 12000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 5000
            }, {
                Category = "Eggs",
                Type = "FieldDice",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Pineapple",
                Amount = 75
            }, {
                Category = "Eggs",
                Type = "JellyBeans",
                Amount = 3
            } },
        Start = { "Now that you\'re a real deal professional beekeeper, you\'ve probably gotten used to triple-flowers.", "Those flowers grow in the more advanced fields unlocked when you\'ve got 25+ bees.", "Triple-flowers grant x3 Pollen, making fields full of triple-flowers great for honeymaking.", "But the single and double flowers are important too! Important to my taste buds, at least.", "The honey from those flowers is nuanced, subtle, and not overly sweet.", "Let\'s collect a ton of pollen from all the worst fields in the game!", "Collect 12,000,000 pollen from the Strawberry Field, Spider Field, Bamboo Field...", "Blue Flower Field, Mushroom Field, Dandelion Field, and Sunflower Field!" },
        Ongoing = { "You and your bees are out in the fields all day, while I just stand around.", "You know these fields way better than I do! This quest ought to be easy.", "Collect 12,000,000 pollen from the Strawberry Field, Spider Field, Bamboo Field...", "Blue Flower Field, Mushroom Field, Dandelion Field, and Sunflower Field!" },
        Finish = { "Nice job! Hope you aren\'t too tired - that was a lot of walking around.", "Complete 2 more quests, and I\'ll give you a [Star Jelly].", "Complete 12 more quests, and I\'ll give you a [Mythic Egg]!" }
    });
    push({
        Name = "Okey-Pokey",
        RoyalJelly = 10,
        Honey = 60000000,
        Tasks = { {
                Color = "White",
                Amount = 150000000
            }, {
                Zone = "Rose Field",
                Amount = 50000000
            }, {
                Zone = "Cactus Field",
                Amount = 50000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 6000
            }, {
                Category = "Eggs",
                Type = "Stinger",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "MagicBean",
                Amount = 1
            }, {
                Category = "Eggs",
                Type = "Coconut",
                Amount = 10
            } },
        Start = { "I admit that I\'m a delicate bear.", "That\'s why I could never farm in the Cactus or Rose Fields myself.", "The thorns would go right through my fur. They\'d prick up my paws!", "Good thing you and your bees are so thick-skinned. You\'re super tough!", "Collect 150,000,000 White pollen...", "And collect 50,000,000 pollen from the Rose Field and Cactus Field!" },
        Ongoing = { "As if the Rose thorns weren\'t bad enough, you\'ve also got Scorpions to deal with!", "But I suppose those are no problem for you anymore - not with that many bees.", "Collect 150,000,000 White pollen...", "And collect 50,000,000 pollen from the Rose Field and Cactus Field!" },
        Finish = { "Okey-pokey! Moving right along!", "Just 1 more quests until I give you a [Star Jelly].", "And 11 more quests until I give you the [Mythic Egg]!" }
    });
    push({
        Name = "Pollen Fetcher 6",
        Honey = 75000000,
        Tasks = { {
                Amount = 250000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 7500
            }, {
                Category = "Eggs",
                Type = "SunflowerSeed",
                Amount = 75
            }, {
                Category = "Eggs",
                Type = "Pineapple",
                Amount = 75
            }, {
                Category = "Eggs",
                Type = "StarJelly",
                Amount = 1
            } },
        Start = { "I\'ve been a bit picky lately, haven\'t I?", "How about we let you call the shots for this one?", "Collect 250,000,000 Pollen from wherever you want!", "Sounds like a lot, but when you combine your boosts, it\'s not that bad.", "Just let the [Field Dice] and Wind Shrine winds take you whereever\'s best.", "After that, I\'ll give you a [Star Jelly]!" },
        Ongoing = { "Quests like this are the best!", "You can finish them at the same time as doing other quests or working towards your badges.", "Collect 250,000,000 Pollen! Any pollen will do." },
        Finish = { "Nice job! See? It\'s not that hard when you use your boosts!", "By combining field boosts, consumable items like [Extracts], [Glitter] and [Glue]...", "And if you\'re lucky, maybe even a promo-code...", "Leads to hundreds of millions of pollen in no time!", "And with that, here\'s another [Star Jelly]!", "Complete 10 more quests, and I\'ll give you a [Mythic Egg]!" }
    });
    push({
        Name = "Capsaicin Collector",
        RoyalJelly = 10,
        Honey = 80000000,
        Tasks = { {
                Zone = "Pepper Patch",
                Amount = 120000000
            }, {
                Zone = "Spider Field",
                Amount = 50000000
            }, {
                Zone = "Dandelion Field",
                Amount = 20000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 8000
            }, {
                Category = "Eggs",
                Type = "MagicBean",
                Amount = 1
            }, {
                Category = "Eggs",
                Type = "Micro-Converter",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "RedExtract",
                Amount = 1
            } },
        Start = { "I never thought I\'d say this, but honey\'s gotten just a bit... boring.", "Don\'t get me wrong! It\'s still the love of my life!", "But it needs a little kick, a little pazazz. Let\'s spice things up!", "The Pepper Patch is the ultimate source for smokin\' hot honey.", "Whip me up a scorching blend to rekindle my love of honey!", "Collect 120,000,000 pollen from the Pepper Patch...", "Collect 50,000,000 pollen from the Spider Field...", "And collect 20,000,000 pollen from the Dandelion Field." },
        Ongoing = { "I like things spicy, but not SPICY spicy.", "That\'s why we\'ll need a little Dandelion Field pollen. It\'ll mellow things out.", "Collect 120,000,000 pollen from the Pepper Patch...", "Collect 50,000,000 pollen from the Spider Field...", "And collect 20,000,000 pollen from the Dandelion Field." },
        Finish = { "Oh yeah, now that\'s hot!", "You know who else is hot? Spicy Bee.", "Spicy bee is a Mythic Bee that\'s all about Flames and fighting.", "It summons Flames and Fire Bees. Both of those help out a ton in combat!", "Maybe your [Mythic Egg] contains a Spicy Bee? Let\'s keep going to find out.", "Complete 4 more quests, and I\'ll give you a [Gifted Silver Egg].", "Complete 9 more quests, and I\'ll give you a [Mythic Egg]!" }
    });
    push({
        Name = "Mountain Mix",
        RoyalJelly = 10,
        Honey = 90000000,
        Tasks = { {
                Color = "Red",
                Amount = 200000000
            }, {
                Color = "Blue",
                Amount = 200000000
            }, {
                Zone = "Mountain Top Field",
                Amount = 200000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 9000
            }, {
                Category = "Eggs",
                Type = "MagicBean",
                Amount = 1
            }, {
                Category = "Eggs",
                Type = "JellyBeans",
                Amount = 3
            }, {
                Category = "Eggs",
                Type = "PurplePotion",
                Amount = 1
            } },
        Start = { "A perfect balance of red and blue pollen results in perfectly rounded honey.", "And hives mixed with red and blue bees are more versatile. Capable of using more fields!", "But mixed hives aren\'t always the best. Going full red or blue can result in faster honeymaking.", "It all depends on your playstyle, and most importantly, the current balance of the game.", "Let\'s do a little bit of mixed gathering for now.", "Collect 200,000,000 Red pollen, 200,000,000 Blue pollen...", "And 200,000,000 pollen from the Mountain Top Field!" },
        Ongoing = { "As you progress, you\'ll have to make some big decisions.", "Which items should you buy? Which bees should you use? Which color should you focus on?", "There\'s no perfect answer, and as the game changes you\'ll probably want to change too.", "Collect 200,000,000 Red pollen, 200,000,000 Blue pollen...", "And 200,000,000 pollen from the Mountain Top Field!" },
        Finish = { "Good work! Did either of the colors give you trouble?", "Hives specialized in 1 color are usually better for farming lots of honey,", "But they can really struggle at quests that require the opposite color.", "Complete 3 more quests, and I\'ll give you a [Gifted Silver Egg].", "Complete 8 more quests, and I\'ll give you a [Mythic Egg]!" }
    });
    push({
        Name = "You Blue It",
        RoyalJelly = 10,
        Honey = 100000000,
        Tasks = { {
                Color = "Blue",
                Amount = 350000000
            }, {
                Zone = "Blue Flower Field",
                Amount = 50000000
            }, {
                Zone = "Ant Field",
                Amount = 10000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 10000
            }, {
                Category = "Eggs",
                Type = "JellyBeans",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Blueberry",
                Amount = 25
            }, {
                Category = "Eggs",
                Type = "BlueExtract",
                Amount = 1
            } },
        Start = { "There are some high-pressure moments in the life of a beekeeper!", "Like when you\'re pushing for a new best amulet in a challenge.", "Or when you\'re trying to line everything up just right during a boost.", "Early on, honeymaking is way more relaxed. Now things are more intense.", "During high-pressure moments, stay focused or you might blow it!", "Collect 350,000,000 Blue pollen...", "Collect 50,000,000 pollen from the Blue Flower Field...", "And collect 10,000,000 pollen from the Ant Field!" },
        Ongoing = { "Collecting pollen in the Ant Field can be a pain, but at least you don\'t have to convert in there!", "Collect 350,000,000 Blue pollen...", "Collect 50,000,000 pollen from the Blue Flower Field...", "And collect 10,000,000 pollen from the Ant Field!" },
        Finish = { "Nice job! You came out clutch!", "Complete 2 more quests, and I\'ll give you a [Gifted Silver Egg].", "Complete 7 more quests, and I\'ll give you a [Mythic Egg]!" }
    });
    push({
        Name = "Variety Fetcher 2",
        RoyalJelly = 10,
        Honey = 125000000,
        Tasks = { {
                Zone = "Pepper Patch",
                Amount = 100000000
            }, {
                Zone = "Pineapple Patch",
                Amount = 100000000
            }, {
                Zone = "Strawberry Field",
                Amount = 100000000
            }, {
                Zone = "Pine Tree Forest",
                Amount = 100000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 10000
            }, {
                Category = "Eggs",
                Type = "MagicBean",
                Amount = 1
            }, {
                Category = "Eggs",
                Type = "FieldDice",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Pineapple",
                Amount = 75
            } },
        Start = { "A little bit of this, a little bit of that.", "You know me by now! I like a little bit of everything.", "Collect 100,000,000 pollen from the Pepper Patch...", "Collect 100,000,000 pollen from the Pineapple Patch...", "Collect 100,000,000 pollen from the Strawberry Field...", "And collect 100,000,000 pollen from the Pine Tree Forest!" },
        Ongoing = { "My quests are just about the pollen, nothing extra like Ability Tokens.", "Brown Bear and I know what\'s up. Pollen is the most important!", "Collect 100,000,000 pollen from the Pepper Patch...", "Collect 100,000,000 pollen from the Pineapple Patch...", "Collect 100,000,000 pollen from the Strawberry Field...", "And collect 100,000,000 pollen from the Pine Tree Forest!" },
        Finish = { "Nice job! That was some good old-fashioned pollen collecting!", "I like to keep things simple with my quests. Unlike Science Bear and Spirit Bear.", "In my opinion, their quests are too confusing.", "Just 1 more quest, and I\'ll give you a [Gifted Silver Egg].", "Complete 6 more quests, and I\'ll give you the [Mythic Egg]!" }
    });
    push({
        Name = "Getting Stumped",
        Honey = 150000000,
        Tasks = { {
                Amount = 500000000
            }, {
                Zone = "Stump Field",
                Amount = 300000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 10000
            }, {
                Category = "Eggs",
                Type = "Gumdrops",
                Amount = 50
            }, {
                Category = "Eggs",
                Type = "JellyBeans",
                Amount = 10
            }, {
                Category = "Eggs",
                Type = "GiftedSilver",
                Amount = 1
            } },
        Start = { "The Stump Snail stumps even the best beekeepers every once in a while.", "You\'ve got to defeat it if you want to do any real farming on the Stump Field.", "Or you could just use a hive full of Baby Bees. They ignore the Stump Snail because they\'re too dumb to notice.", "Collect 500,000,000 pollen and 300,000,000 pollen from the Stump Field!" },
        Ongoing = { "Although bee attack is useless for pollen collecting, it\'s important for taking down the Stump Snail.", "Collect 500,000,000 pollen and 300,000,000 pollen from the Stump Field!" },
        Finish = { "Did you stump the Stump Snail? Did it give you nice rewards?", "It\'s a great source of [Glue], and other stuff like [Star Jelly].", "But you know what\'s even better than [Star Jelly]? This [Gifted Silver Egg]!", "Here\'s a secret tip: hatching the egg works, but donating it to the Wind Shrine might be even better.", "The Wind Shrine tends to give the biggest and best boosts when people donate rare eggs!", "Sometimes the honey you make from those boosts is worth way more than the egg you donated.", "But you never know with the Wind Shrine! That thing is hard to understand.", "Complete 5 more quests, and I\'ll give you a [Mythic Egg]!" }
    });
    push({
        Name = "Weed Wacker 3",
        RoyalJelly = 20,
        Honey = 175000000,
        Tasks = { {
                Zone = "Pepper Patch",
                Amount = 400000000
            }, {
                Zone = "Bamboo Field",
                Amount = 200000000
            }, {
                Zone = "Clover Field",
                Amount = 100000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 11000
            }, {
                Category = "Eggs",
                Type = "MagicBean",
                Amount = 3
            }, {
                Category = "Eggs",
                Type = "Gumdrops",
                Amount = 25
            }, {
                Category = "Eggs",
                Type = "Bitterberry",
                Amount = 25
            } },
        Start = {
            "You\'re a legitimate professional now!",
            "But even professionals forget things sometimes.",
            "As you move into the late game, make sure you\'re keeping up with all the fundamentals:",
            "Are you leveling up your bees?",
            "Are you crafting quality equipment?",
            "Are you earning all your badges?",
            "Are you making sure you have many Gifted Bee Types in your hive?",
            "Are you using [Neonberries] and [Bitterberries] to give your bees the right mutations?",
            "Are you using your Field Boosters? The Wind Shrine? And gathering Nectar?",
            "Are you stocking up on items like [Micro-Converters], [Field Dice], and [Jelly Beans]...",
            "And using them together to get the most out of your boosts?",
            "Being a beekeeper requires a ton of preparation and resource management.",
            "The Global Top Honeymakers don\'t just mindlessly grind all day long,",
            "They plan ahead and use all their resources wisely!",
            "Oh boy... I don\'t think I could handle all that stress!",
            "That\'s ok though. I\'m good at what I do (eating honey).",
            "Collect 400,000,000 pollen from the Pepper Patch...",
            "Collect 200,000,000 pollen from the Bamboo Field...",
            "And collect 100,000,000 pollen from the Clover Field."
        },
        Ongoing = { "I hate [Bitterberries]! They\'re just foul!", "But the bees seem to love them. They haven\'t got refined palettes like we do.", "Thank goodness, too, because [Bitterberries] are the best way to give bees beneficial mutations.", "Collect 400,000,000 pollen from the Pepper Patch...", "Collect 200,000,000 pollen from the Bamboo Field...", "And collect 100,000,000 pollen from the Clover Field." },
        Finish = { "Nice job! You cleared up all those weeds real fast!", "Your bees are like an awesome army of lawnkeepers that work non-stop without pay.", "Complete 4 more quests, and I\'ll give you the [Mythic Egg]!" }
    });
    push({
        Name = "All-Whitey Then",
        RoyalJelly = 25,
        Honey = 200000000,
        Tasks = { {
                Color = "White",
                Amount = 600000000
            }, {
                Zone = "Spider Field",
                Amount = 60000000
            }, {
                Zone = "Dandelion Field",
                Amount = 40000000
            }, {
                Color = "White",
                Zone = "Cactus Field",
                Amount = 10000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 12500
            }, {
                Category = "Eggs",
                Type = "Glue",
                Amount = 1
            }, {
                Category = "Eggs",
                Type = "Glitter",
                Amount = 1
            } },
        Start = { "Have you met Spirit Bear? She\'s the oldest bear I know.", "She\'s also the sleepiest bear, and the richest bear...", "And definitely the most talkative. She just won\'t stop talking!", "But she knows a thing or two about honey for sure. Especially honey from White pollen.", "If you\'re interested in fine White honey and tons of [Glitter], be sure to do her quests!", "Collect 500,000,000 White pollen...", "Collect 60,000,000 White pollen from the Spider Field...", "Collect 40,000,000 White pollen from the Dandelion Field...", "And collect 10,000,000 White pollen from the Cactus Field.", "There\'s not a lot of White pollen on the Cactus Field, but it\'s there, and it\'s worth it!" },
        Ongoing = { "Spirit Bear is so old, I\'m surprised she even has the energy to talk that much.", "Collect 600,000,000 White pollen...", "Collect 60,000,000 White pollen from the Spider Field...", "Collect 40,000,000 White pollen from the Dandelion Field...", "And collect 10,000,000 White pollen from the Cactus Field." },
        Finish = { "Nice job! When it comes to collecting White pollen, your swarm does quite all-white!", "Complete 3 more quests, and I\'ll give you the [Mythic Egg]!" }
    });
    push({
        Name = "Red Delicacy",
        RoyalJelly = 30,
        Honey = 250000000,
        Tasks = { {
                Color = "Red",
                Amount = 700000000
            }, {
                Zone = "Strawberry Field",
                Color = "Red",
                Amount = 150000000
            }, {
                Zone = "Pumpkin Patch",
                Color = "Red",
                Amount = 50000000
            }, {
                Zone = "Coconut Field",
                Color = "Red",
                Amount = 25000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 15000
            }, {
                Category = "Eggs",
                Type = "JellyBeans",
                Amount = 3
            }, {
                Category = "Eggs",
                Type = "MoonCharm",
                Amount = 50
            }, {
                Category = "Eggs",
                Type = "Strawberry",
                Amount = 75
            } },
        Start = { "Gifted Riley Bee knows a secret method for making the most delicious red honey.", "The trick is you\'ve got to use red pollen from mostly white fields!", "The pollen\'s rarity, and the effort put into collecting it, makes it a true delicacy.", "Sounds crazy, right? Well, lets try it ourselves and find out!", "Collect 700,000,000 Red pollen...", "Collect 150,000,000 Red pollen from the Strawberry Field...", "Collect 50,000,000 Red pollen from the Pumpkin Patch...", "And collect 25,000,000 Red pollen from the Coconut Field!" },
        Ongoing = { "Collect 700,000,000 Red pollen...", "Collect 150,000,000 Red pollen from the Strawberry Field...", "Collect 50,000,000 Red pollen from the Pumpkin Patch...", "And collect 25,000,000 Red pollen from the Coconut Field!" },
        Finish = { "Nice job! That looked like it took some extra effort.", "But the honey will be worth it, surely. At least I hope so!", "Complete just 2 more quests, and I\'ll give you the [Mythic Egg]!" }
    });
    push({
        Name = "Boss Battles",
        RoyalJelly = 50,
        Honey = 300000000,
        Tasks = { {
                Zone = "Coconut Field",
                Amount = 600000000
            }, {
                Zone = "Stump Field",
                Amount = 600000000
            }, {
                Zone = "Ant Field",
                Amount = 25000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 20000
            }, {
                Category = "Eggs",
                Type = "Box-O-Frogs",
                Amount = 3
            }, {
                Category = "Eggs",
                Type = "MagicBean",
                Amount = 3
            }, {
                Category = "Eggs",
                Type = "TropicalDrink",
                Amount = 3
            } },
        Start = { "Take a look at your swarm now. It sure looks strong!", "You\'ve come a long way. Remember when your hive was just a bunch of Basic and Rare Bees?", "Look at how much they\'ve leveled, too! Stuff like the Werewolf is no match for you anymore.", "But no matter how tough you get, there always seems to be someone tougher.", "To truly be a top honeymaker, you\'ve got to keep on fighting your way to the top!", "Collect 600,000,000 pollen from the Coconut Field...", "Collect 600,000,000 pollen from the Stump Field...", "And collect 25,000,000 pollen from the Ant Field!" },
        Ongoing = { "If you think the bosses we know now are tough, you don\'t even know!", "This mountain has seen all kinds of big baddies, and it will surely see more.", "Collect 600,000,000 pollen from the Coconut Field...", "Collect 600,000,000 pollen from the Stump Field...", "And collect 25,000,000 pollen from the Ant Field!" },
        Finish = { "Oh good, you\'re done! Those fields are way too intense for me. I couldn\'t even watch!", "A hive as strong as yours is perfectly suited for a Mythic Bee.", "Just 1 more quests and the [Mythic Egg] is yours!" }
    });
    push({
        Name = "MythITM",
        DisplayName = "Myth In The Making",
        Honey = 500000000,
        Tasks = { {
                Color = "Red",
                Amount = 1000000000
            }, {
                Color = "Blue",
                Amount = 1000000000
            }, {
                Zone = "Sunflower Field",
                Amount = 50000000
            }, {
                Zone = "Dandelion Field",
                Amount = 50000000
            }, {
                Zone = "Mushroom Field",
                Amount = 50000000
            }, {
                Zone = "Blue Flower Field",
                Amount = 50000000
            }, {
                Zone = "Clover Field",
                Amount = 50000000
            }, {
                Zone = "Strawberry Field",
                Amount = 50000000
            }, {
                Zone = "Spider Field",
                Amount = 50000000
            }, {
                Zone = "Bamboo Field",
                Amount = 50000000
            }, {
                Zone = "Pineapple Patch",
                Amount = 50000000
            }, {
                Zone = "Stump Field",
                Amount = 50000000
            }, {
                Zone = "Cactus Field",
                Amount = 50000000
            }, {
                Zone = "Pumpkin Patch",
                Amount = 50000000
            }, {
                Zone = "Pine Tree Forest",
                Amount = 50000000
            }, {
                Zone = "Rose Field",
                Amount = 50000000
            }, {
                Zone = "Mountain Top Field",
                Amount = 50000000
            }, {
                Zone = "Pepper Patch",
                Amount = 50000000
            }, {
                Zone = "Coconut Field",
                Amount = 50000000
            } },
        Rewards = { {
                Category = "Eggs",
                Type = "Ticket",
                Amount = 5
            }, {
                Category = "Eggs",
                Type = "Treat",
                Amount = 50000
            }, {
                Category = "Eggs",
                Type = "Mythic",
                Amount = 1
            } },
        Start = { "There are all sorts of myths, but they all have something in common.", "Each one starts as a story so great and fantastic, that it lasts for eons and eons!", "With your talent as a beekeeper, your story is sure to go down as a great myth as well!", "Bears all over will rave about your bees and your honey for ages to come!", "Let\'s prove it right now, with my most challenging quest yet.", "After this final test, you\'ll be ready to hatch a Mythic Bee!", "Collect 1,000,000,000 Red pollen, 1,000,000,000 Blue pollen...", "And 50,000,000 pollen from EVERY field! (Except the Ant Field)" },
        Ongoing = { "Every time I talk to her, Mother Bear can\'t stop gushing over you and your bees!", "You\'ve made all of us bears so proud. I know you\'ll be able to complete this quest in no time!", "Collect 1,000,000,000 Red pollen, 1,000,000,000 Blue pollen...", "And 50,000,000 pollen from EVERY field! (Except the Ant Field)" },
        Finish = { "You\'ve done it again! You truly are a legend!", "Your swarm is the pride of the mountain. At least in my mind!", "I can\'t think of anyone else who more deserves this:", "My [Mythic Egg]!", "Let\'s see what Mythic Bee destiny has in store for you.", "You\'ve completed the last of my main quests. They seemed to go by so fast!", "But from here on out, I\'ll still give you random quests to keep you busy.", "Maybe some day I\'ll find something even rarer to give to you.", "Until then, keep making honey!" }
    });
    u1:AddEvent({
        Type = "Repeat Quest",
        QuestPool = "Black Bear 2",
        Unready = {
            Say = { "Hmm..." }
        },
        Cooldown = {
            Say = { "I can give you 1 quest an hour! Check back with me later." }
        },
        Start = {
            Say = { "I can keep you busy with some good, old fashioned questing if you like!", "These quest may be repetitive, but at least they give you something to do while we both wait for an update.", "I\'ve written down your next refresher course in the Quest Menu!" }
        },
        Ongoing = {
            Say = { "Hatch bees, collect pollen, make honey!", "Come talk to me when you\'ve finished the \"collect pollen\" part I\'ve written in the Quest Menu." }
        },
        Finish = {
            Say = { "You never let me down!", "Here\'s a little something as a thank you. I can give you a quest once an hour, so check with me again later!" }
        }
    });
    u1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "That\'s all I\'ve got for now!", "Come back after the game updates and I\'ll have more for you to do." }
        }
    });
end;