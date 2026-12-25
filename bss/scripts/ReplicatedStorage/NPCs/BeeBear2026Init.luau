-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 18, Name: init
    local Value = game.ReplicatedStorage.Xmas2026Deadline.Value;
    u1.DisplayName = "Bee Bear";
    u1.Expiration = Value;
    local u2 = 0;

    local function pushEvent(p3) -- Line: 30
        -- upvalues: u2 (ref), Value (copy), u1 (copy)
        if p3.Quest then
            u2 = u2 + 1;
            p3.Quest.Name = "BeeBear26_" .. u2;
            p3.Quest.Expiration = Value;
            p3.Quest.Theme = "Xmas";
        end;

        u1:AddEvent(p3);
    end;

    local v4 = {
        Quest = {
            DisplayName = "Beesmas Begins",
            Tasks = { {
                    Type = "Make Honey",
                    Amount = 1000
                }, {
                    Type = "Collect Pollen",
                    Color = "White",
                    Amount = 250
                }, {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 250
                }, {
                    Type = "Collect Items",
                    Item = "Snowflake",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Whirligig",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "Ho ho ho ho hoooo!! Yes, it\'s me! Bee Bear, here to spread festivity.", "Don\'t you know this time of year is one us bees and bears hold dear?", "It\'s BEESMAS you silly! It\'s time to get jolly!", "To worship our bees and all of their folly.", "Come Festive Bee, Puppy Bee, Cub Buddy too...", "Cause we\'ve got soooo so much jolly junk to do!", "We\'ll catch all those [Snowflakes], deliver those [Presents]...", "And while we\'re at it we\'ll dress things up pleasant!", "So get your butt out there and start spreading cheer.", "Because it\'s FINALLY THE MOST WONDERFUL TIME OF YEAR!!!!!!!" }
        },
        Ongoing = {
            Say = { "Beesmas is a blessing to every bear, bee and beekeeper.", "With all the buffs the Beesmas tree provides, honey flows abundantly! NO ONE has to go lacking!", "But to get those buffs, we\'ve got to spread some cheer with these quests.", "Don\'t worry though, it\'ll pay dividends!" }
        },
        Finish = {
            Say = { "🎵 It\'s beginning to look a lot like Beesmas 🎵", "🎵 Everywhere you goooo 🎵", "🎵 Honey glistens before your eyes 🎵", "🎵 And the player counts will rise 🎵", "🎵 As we plaaaay in snooooow! 🎵", "Ho ho, yes, it\'s starting!", "For completing this quest, I bestow on you this: a [Gingerbread Bear]!", "Save up enough of these bad boys and you might be able to buy something nice in my catalog.", "Ok, let\'s keep going. Beesmas has only just begun!" }
        }
    };

    if v4.Quest then
        u2 = u2 + 1;
        v4.Quest.Name = "BeeBear26_" .. u2;
        v4.Quest.Expiration = Value;
        v4.Quest.Theme = "Xmas";
    end;

    u1:AddEvent(v4);
    local v5 = {
        Quest = {
            DisplayName = "The Basics of Beesmas",
            Tasks = { {
                    Type = "Collect Pollen",
                    Amount = 5000
                }, {
                    Type = "Collect Tokens",
                    Tag = "In Clover Field",
                    Amount = 25,
                    Description = "Collect 25 Tokens in the Clover Field."
                }, {
                    Type = "Collect Tokens",
                    Tag = "In Mushroom Field",
                    Amount = 25,
                    Description = "Collect 25 Tokens in the Mushroom Field."
                }, {
                    Type = "Use Items",
                    Item = "RoyalJelly",
                    Amount = 1,
                    DescriptionOverride = "Use a Royal Jelly."
                }, {
                    Type = "Feed Treats",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 20000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Present",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "The Honeydays are a time of giving. Giving to your bees.", "These little creatures are too precious for this world, and deserve EVERYTHING.", "Like [Royal Jellies] to transform them into magical, cooler versions of themselves.", "And [Treats] to make them nice and plump so their chubby bodies have more surface area (collects more pollen).", "Yes -- the Honeydays are for using items on your bees to make them happy, and to make us HONEY.", "Those are the basics of Beesmas! Ho hoooo!!!" }
        },
        Ongoing = {
            Say = { "What are Tokens, you ask? Ho ho ho, you little noob.", "Tokens are MAGIC INCARNATE. They\'re little discs that can hold pretty much anything.", "Some Tokens are full of Honey, or [Treats]!", "Others, like the ones made by Bees, activate powerful pollen-collecting abilities.", "In time you will know Tokens quite well." }
        },
        Finish = {
            Say = { "OH! What\'s this? Ooooh, splendid.", "While you were busy stuffing your bees with treats, my Festive Bee was hard at work on something very special...", "A [Present]! For you! To give to someone else.", "Yes, choose an NPC you like the most, and deliver this [Present] to them with haste.", "It\'s our duty to cheer every bear up with [Presents] -- that\'s how we\'ll save Beesmas!" }
        }
    };

    if v5.Quest then
        u2 = u2 + 1;
        v5.Quest.Name = "BeeBear26_" .. u2;
        v5.Quest.Expiration = Value;
        v5.Quest.Theme = "Xmas";
    end;

    u1:AddEvent(v5);
    local v6 = {
        Quest = {
            DisplayName = "Our First Delivery",
            Tasks = { {
                    Type = "Collect Pollen",
                    Color = "Red",
                    Amount = 25000
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 50,
                    Description = "Collect 50 Bloom Petals.",
                    Tag = { "Petals", "Caught", "Any" }
                }, {
                    Type = "Collect Items",
                    Item = "Snowflake",
                    Amount = 50
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 5
                }, {
                    Type = "Give Presents",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 100000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Slot-Swapper",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "GingerbreadBear",
                    Amount = 1,
                    IgnoreCap = true
                } },
            Expiration = Value
        },
        Start = {
            Say = { "So far so good, little one. We\'ve made a [Present], and it\'s time to deliver it!", "And while you\'re at it, I need you to deliver some justice to the naughty Ladybugs.", "Those bad bugs bully new beekeepers out of the fields. It\'s awful!", "That\'s not what Beesmas is about, now is it?", "So let\'s get out there and serve up everyone\'s just desserts.", "And then maybe I\'ll give YOU some dessert. I\'m talking about a [Gingerbread Bear]. Yum yum." }
        },
        Ongoing = {
            Say = { "So far so good, little one. We\'ve made a [Present], and it\'s time to deliver it!", "And while you\'re at it, I need you to deliver some justice to the naughty Ladybugs.", "Those bad bugs bully new beekeepers out of the fields. It\'s awful!", "That\'s not what Beesmas is about, now is it?", "So let\'s get out there and serve up everyone\'s just desserts.", "And then maybe I\'ll give YOU some dessert. I\'m talking about a [Gingerbread Bear]. Yum yum." }
        },
        Finish = {
            Say = { "🎵 You better watch out 🎵", "🎵 You better not fight 🎵", "🎵 We\'re delivering justice with all of our might 🎵", "🎵 Beekeepers are coming, TO TOWWWWN 🎵", "Ho ho ho! Good show, good show.", "Say, how did it feel to deliver that [Present]?", "Did it bring you joy knowing you brightened up someone\'s day?", "And if you don\'t care about all that, did it bring you joy to receive that [Ornament]?", "Because each one of those makes the Beesmas Tree more powerful!", "Yes, as we deliver more [Presents], we get more [Ornaments] that grant more and more buffs!!", "And more buffs means more honey, which means more bees, which means more quests, etc", "It\'s a never ending cycle of JOY! Let\'s keep at it.", "That is, after Onett adds the rest of my quests..." }
        }
    };

    if v6.Quest then
        u2 = u2 + 1;
        v6.Quest.Name = "BeeBear26_" .. u2;
        v6.Quest.Expiration = Value;
        v6.Quest.Theme = "Xmas";
    end;

    u1:AddEvent(v6);
    u1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "Silly ol\' Onett is running behind. But worry not -- the rest of my quests are coming soon!", "For now, why not continue helping the rest of the bears decorate the map?", "Before you know it, I\'ll be back with more for you." }
        }
    });
end;