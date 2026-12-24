-- Decompiled with Potassium's decompiler.

local BrownBearPrizes = require(game.ReplicatedStorage.Utils.BrownBearPrizes);

return function(p1) -- Line: 4, Name: init
    -- upvalues: BrownBearPrizes (copy)
    require(game.ReplicatedStorage.Quests.Beesmas2026Quests).InitBrownBear(p1);
    local Value = game.ReplicatedStorage.EggHunt2020Deadline.Value;
    p1:AddOverrideEvent({
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "Commando Chick\'s Hideout",
            Theme = "EggHunt",
            Tasks = { {
                    Type = "Have Flags",
                    Flag = "CutVines",
                    Description = "Cut the Vines.",
                    UnitName = ""
                }, {
                    Type = "Capture Chicks",
                    MonsterType = "Commando Chick",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "FieldDice",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 25
                } },
            GiveOnStart = { {
                    Category = "Eggs",
                    Type = "RageBeeJelly",
                    Amount = 1,
                    VisibleSource = "Brown Bear"
                }, {
                    Category = "Eggs",
                    Type = "Stinger",
                    Amount = 5,
                    VisibleSource = "Brown Bear"
                } },

            OnComplete = function(p2) -- Line: 44, Name: OnComplete
                require(game.ServerStorage.PlayerTools).IncrementTotal(p2, "ChickQuests", 1, true);
            end,

            Expiration = Value
        },
        Start = {
            Say = { "These Chicks 🐣 are really getting out of hand...", "The longer we wait, the more dangerous they become!", "I saw one that look totally mad! It had glowing red eyes, and looked up to no good.", "Tried to catch it, but it was too fast.", "It ran away behind the vines near the Wealth Clock.", "We\'ve got to catch it, but be careful. This is no ordinary Chick 🐣...", "I think it could be armed and dangerous.", "Here, I\'ll give you a [Rage Bee Jelly] and some [Stingers] to help in the fight." }
        },
        Ongoing = {
            Say = { "The strange Chick 🐣 is hiding behind the vines near the Wealth Clock.", "You\'ll need to equip a certain tool to cut through...", "I think a pair of Clippers should do the trick. You can buy them for 2200 Honey in Noob Bear\'s Shop." }
        },
        Finish = {
            Say = { "Phew, that looked intense!", "Thanks to you, that crazy Chick 🐣 is back in a basket where it belongs.", "I think we just might be able to get this Chick 🐣 infestation under control after all.", "Great job bud! Here\'s some rewards for your effort!" }
        }
    });
    local Value2 = game.ReplicatedStorage.Xmas2019Deadline.Value;
    p1:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value2
            }
        },
        Quest = {
            Name = "Brown Bear\'s Ornament",
            Xmas = true,
            Tasks = { {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 25000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Ability",
                    Amount = 50
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Ladybug",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 30000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                }, {
                    Category = "Ornament",
                    Type = "Royal Jelly"
                } },
            Expiration = Value2
        },
        Start = {
            Say = { "Ho ho ho! Merry Beesmas bud!", "Can you believe another year has gone by already?", "They seem to be getting faster and faster.", "But the year\'s not complete until the Beesmas Tree is decorated!", "And I\'ve got a royal idea for an [Ornament]...", "I\'ll start working on it while you finish these tasks:", "Collect 25,000 Pollen from the Clover Field...", "Collect 50 Ability Tokens...", "And defeat 5 Ladybugs!" }
        },
        Finish = {
            Say = { "That was fast! Ok then, let me just finish up.", "...(Snip snip snip)...", "...(Glue glue glue)...", "Oh... didn\'t quite turn out as I expected.", "But it\'ll work! It\'s a [Royal Jelly Ornament]!", "It represents the thousands of [Royal Jellies] I give out every day!", "See, I even drew my face on it.", "With this on the Beesmas Tree, you\'ll receive the following boosts:", "+10% Capacity", "x1.15 Pollen from \"Bomb\" Bee Abilities", "And x1.25 Pollen from the Clover Field!", "Don\'t forget to keep an eye out for gift boxes hidden around the map.", "Once you\'ve put enough [Ornaments] on the tree, they\'re yours to open!", "Good luck, and Happy Honeydays!" }
        }
    });
    local Value3 = game.ReplicatedStorage.EggHuntDeadline.Value;
    p1:AddOverrideEvent({
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value3
            }
        },
        Quest = {
            Name = "Egg Hunt: Brown Bear",
            Tasks = { {
                    Type = "Have Items",
                    Item = "PlasticEgg",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 1500
                }, {
                    Category = "Eggs",
                    Type = "MarshmallowBee",
                    Amount = 1
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 3
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                } },
            Expiration = Value3,

            OnComplete = function(p3) -- Line: 189, Name: OnComplete
                require(game.ServerStorage.PlayerTools).TakeItem(p3, {
                    Category = "Eggs",
                    Type = "PlasticEgg",
                    Amount = 3
                });
            end
        },
        Start = {
            Say = { "Hey there bud! You here for the Egg Hunt?", "Well then, let\'s get right to it!", "When it comes to Egg Hunts, I like to keep things traditional.", "I\'ve gone ahead and hidden 3 [Plastic Eggs] around the map for you to hunt down!", "Snoop around and check all the nooks and crannys. Some of them are pretty sneaky.", "Return all 3 to me, and I\'ll give you a tasty [Marshmallow Bee].", "You\'ll need 3 of those if you want to earn Bee Swarm\'s Egg Hunt Egg!", "Got it? Great! Happy hunting." }
        },
        Ongoing = {
            Say = { "Having trouble? Here\'s a hint.", "All 3 of the [Plastic Eggs] are hidden right here in the starting zone!", "No need to search behind any of the bee gates. That should save you time." }
        },
        Finish = {
            Say = { "Great work! I thought I had you with the one in the maze.", "I\'ll just take those [Plastic Eggs] and reuse them next year...", "And in return - here\'s one delicious [Marshmallow Bee]!", "But don\'t eat it!! You\'ll need to turn in 3 for the Egg Hunt Egg." }
        }
    });
    p1:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = { {
                Type = "Completed Quests",
                Quests = { "SunBearWait2" }
            } },
        Quest = {
            DisplayName = "⌛ Waiting With Sun Bear (3/6): And Brown Bear",
            Theme = "TheGames",
            Name = "SunBearWait3",
            Expiration = 0,
            Tasks = { {
                    Type = "Earn Badges",
                    Set = "Clover",
                    Amount = 3
                }, {
                    Type = "Use Items",
                    Item = "RoyalJelly",
                    Amount = 25
                }, {
                    Type = "Collect Pollen",
                    Zone = "Clover Field",
                    Amount = 12500000
                }, {
                    Type = "Collect Pollen",
                    Tag = "Vacuum",
                    Amount = 5000000,
                    Desc = "Collect 5,000,000 Pollen with the Vacuum."
                }, {
                    Type = "Collect Tokens",
                    Tag = "Honeystorm",
                    Amount = 250,
                    DisplayAsFrom = "Honeystorms"
                }, {
                    Type = "Collect Items",
                    Item = "Stinger",
                    Amount = 10
                }, {
                    Type = "Collect Items",
                    Item = "HardWax",
                    Amount = 5
                }, {
                    Type = "Collect Items",
                    Item = "RedExtract",
                    Amount = 5
                }, {
                    Type = "Collect Items",
                    Item = "BlueExtract",
                    Amount = 5
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "Clover Field Boost BuffStacks",
                    Amount = 10,
                    Description = "Apply 10 Stacks of Clover Field Boost."
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Rhino Beetle",
                    Amount = 25
                }, {
                    Type = "Defeat Monsters",
                    MonsterType = "Giant Ant",
                    Amount = 10
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 20,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RedBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = { "Hey there bud! Mother Bear sent you, right?", "No need to explain. Sun Bear told me the whole spiel.", "Us bears are giving you quests to buy more time for the developer of this game.", "Well, let\'s get right into it! I\'m not gonna ask questions.", "This quest out to keep you busy for a while!" }
        },
        Finish = {
            Say = { "Guess that quest was too easy!", "Either that, or Onett is just WAY slower than we thought.", "Nah. He\'s always been slow!", "He\'s been trying to open some lid up there for over 6 years. Everything lines up!", "Three more quests to go to earn that [Stranded Sun Bear Sticker].", "I think Polar Bear\'s got the next one for you." }
        }
    });
    p1:AddEvent({
        Type = "Dialogue",
        Ongoing = {
            Say = { "Hey there! I\'m Brown Bear.", "You ever heard of [Royal Jelly]?", "It\'s a special food that changes a bee\'s type!", "Apply it to a bee\'s honeycomb cell, and it\'ll instantly transform!", "The great thing is the new type will always be Rare, Epic, or Legendary.", "Well, I happen to have a LOT of [Royal Jelly]...", "Don\'t ask me how I got it.", "And if you complete my quests I\'ll give you some.", "I\'ll only give you 1 quest every hour, though.", "Talk to me again whenever you\'re ready for a quest!" }
        }
    });
    p1:AddEvent({
        Type = "Repeat Quest",
        QuestPool = "Brown Bear 2",
        Unready = {
            Say = { "Hmm..." }
        },
        Cooldown = {
            Say = function() -- Line: 337, Name: Say
                local v4 = {};
                local RepeatQuests = require(game.ReplicatedStorage.RepeatQuests);
                local Quests = require(game.ReplicatedStorage.Quests);
                local v5 = require(game.ReplicatedStorage.ClientStatCache):Get();

                if not v5 then
                    return "Hmm, check back with me later.";
                end;

                local v6 = Quests:GetPoolTimer("Brown Bear 2", v5) + RepeatQuests.GetPoolCooldown("Brown Bear 2") - require(game.ReplicatedStorage.OsTime)();
                local TimeString = require(game.ReplicatedStorage.TimeString);
                table.insert(v4, "Remember, I can only give a quest once an hour.");
                table.insert(v4, "I need a bit more time to finish preparing your next reward.");
                local v7 = "Check back with me in ";
                local v8 = TimeString(v6);
                local v9;

                if string.len(v8) <= 0 then
                    v9 = v7 .. " a little while";
                else
                    v9 = v7 .. v8;
                end;

                table.insert(v4, v9 .. ", and we\'ll be good to go!");

                return v4;
            end
        },
        Start = {
            Say = function() -- Line: 386, Name: Say
                local v10 = require(game.ReplicatedStorage.ClientStatCache):Get();

                if not v10 then
                    return "Hmm, looks like you haven\'t finished loading. Check back in a bit.";
                end;

                require(game.ReplicatedStorage.NumberCommas);

                if (v10.Totals.QuestPoolCounts["Brown Bear 2"] or 0) <= 0 then
                    return { "Hey there bud! Ready to get started?", "The road to an awesome hive is paved in [Royal Jelly]!", "If you want to unlock Epic, Legendary, and even Mythic Bees, you\'ll need [Royal Jelly] for sure.", "I\'ve got plenty to share. And not just [Royal Jelly]...", "After certain milestones, I\'ll give all sorts of cool rewards, including Gold, Diamond, and even Mythic [Eggs]!", "But those\'ll come way down the road. For now, let\'s keep it simple.", "Check out the quest I\'ve put in your Quest Menu, and report back when you\'ve collected all the pollen." };
                end;

                local v11 = { "Welcome back! You ready for a new quest?", "Complete it and I\'ll give you some [Royal Jelly] - and a [Ticket]!" };
                local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
                local v12 = v10.Totals.QuestPoolCounts["Brown Bear 2"] or 0;

                if v12 == 1 then
                    table.insert(v11, "You\'ve completed 1 of my quests so far.");
                else
                    local v13 = "You\'ve completed " .. NumberCommas(v12) .. " of my quests so far.";
                    table.insert(v11, v13);
                end;

                table.insert(v11, "And every new quest becomes a bit more challenging.");
                table.insert(v11, "Check your Quest Menu to see what\'s up next!");

                return v11;
            end
        },
        Ongoing = {
            Say = { "Looks like you haven\'t quite finished my quest.", "Check the quest menu, then collect all of the requested pollen.", "Come back when the meters are filled all the way up, and I\'ll give you your prize!" }
        },
        Finish = {
            Say = function() -- Line: 449, Name: Say
                -- upvalues: BrownBearPrizes (ref)
                local v14 = { "Great job bud! Here\'s some [Royal Jelly]." };
                local v15 = require(game.ReplicatedStorage.ClientStatCache):Get();

                if not v15 then
                    return "And a [Ticket] to boot!";
                end;

                local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
                local v16 = (v15.Totals.QuestPoolCounts["Brown Bear 2"] or 0) + 1;
                local v17 = BrownBearPrizes[v16];
                local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

                if v17 then
                    local v18 = v17.BrownBearNotify and "And, more importantly," or "And as a bonus:";
                    local v19;

                    if v17.Amount > 1 then
                        v19 = v18 .. " ";
                    else
                        v19 = v18 .. " a";
                    end;

                    local v20 = v19 .. " [" .. ItemPackages.Title(v17) .. "]!";
                    table.insert(v14, v20);
                end;

                local v21 = "You\'ve completed " .. NumberCommas(v16) .. " of my quests so far.";
                table.insert(v14, v21);
                local v22 = (1 / 0);
                local v23 = (1 / 0);
                local v24 = nil;
                local v25 = nil;

                for i, v in pairs(BrownBearPrizes) do
                    if v16 < i then
                        if i < v22 then
                            v24 = v;
                            v22 = i;
                        end;

                        if v.BrownBearNotify and i < v23 then
                            v25 = v;
                            v23 = i;
                        end;
                    end;
                end;

                if v24 then
                    local v26 = "Complete " .. v22 - v16 .. " more, and I\'ll give you";
                    local v27;

                    if v24.Amount > 1 then
                        v27 = v26 .. " ";
                    elseif v24.An then
                        v27 = v26 .. " an ";
                    else
                        v27 = v26 .. " a ";
                    end;

                    local v28 = v27 .. "[" .. ItemPackages.Title(v24, v15) .. "]";

                    if v25 and v24 ~= v25 then
                        table.insert(v14, v28 .. ".");
                        local v29 = "And if you complete " .. v23 - v16 .. " more, I\'ll give you";
                        local v30;

                        if v25.Amount > 1 then
                            v30 = v29 .. " ";
                        elseif v17 and (v25.Type == v17.Type or v25.Type == v24.Type) then
                            v30 = v29 .. " another ";
                        elseif v25.An then
                            v30 = v29 .. " an ";
                        else
                            v30 = v29 .. " a ";
                        end;

                        local v31 = v30 .. "[" .. ItemPackages.Title(v25, v15) .. "]!";
                        table.insert(v14, v31);
                    else
                        table.insert(v14, v28 .. "!");
                    end;
                end;

                local RepeatQuests = require(game.ReplicatedStorage.RepeatQuests);
                local v32 = require(game.ReplicatedStorage.Quests):GetPoolTimer("Brown Bear 2", v15) + RepeatQuests.GetPoolCooldown("Brown Bear 2") - require(game.ReplicatedStorage.OsTime)();

                if v32 <= 0 then
                    table.insert(v14, "Looks like it\'s been over an hour since I gave you the last quest.");
                    table.insert(v14, "Talk to me again whenever you\'re ready for the next one.");

                    return v14;
                end;

                local TimeString = require(game.ReplicatedStorage.TimeString);
                table.insert(v14, "I haven\'t quite finished preparing the next quest for you.");
                local v33 = TimeString(v32);
                local v34 = string.len(v33) <= 0 and "a bit later" or "in " .. v33;
                table.insert(v14, "Check back in with me " .. v34 .. ", and we\'ll be ready to roll.");

                return v14;
            end
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "That\'s all I\'ve got for now!" }
        }
    });
end;