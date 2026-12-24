-- Decompiled with Potassium's decompiler.

local function pushQuests(u1) -- Line: 7
    local IsServer = require(game.ReplicatedStorage.IsServer);
    local u2 = 0;

    local function pushQuest(p3) -- Line: 13
        -- upvalues: u1 (copy), u2 (ref), IsServer (copy)
        local Quest = p3.Quest;

        if not Quest then
            u1:AddEvent(p3);

            return;
        end;

        local v4 = u2 + 1;
        u2 = v4;
        Quest.Name = "DBQuest" .. v4;

        if IsServer then
            if u2 % 2 == 0 then
                local u5 = math.floor(u2 / 2 + 0.5) + 5;
                local Rewards = Quest.Rewards;

                function Quest.Rewards(p6) -- Line: 44
                    -- upvalues: Rewards (copy), u5 (copy)
                    if not p6 then
                        return Rewards;
                    end;

                    if p6.Beequips.CaseSize < u5 then
                        return Rewards;
                    end;

                    local v7 = {
                        Rewards[1],
                        {
                            Category = "Eggs",
                            Type = "TicketPlanter",
                            Amount = 1,
                            IgnoreCap = true
                        }
                    };

                    for i = 3, #Rewards do
                        table.insert(v7, Rewards[i]);
                        local _ = i;
                    end;

                    return v7;
                end;
            end;

            local function u9(p8) -- Line: 95
                require(game.ServerStorage.PlayerTools).IncrementTotal(p8, "DBQuests", 1, true);
            end;

            if Quest.OnComplete then
                local OnComplete = Quest.OnComplete;

                u9 = function(p10) -- Line: 105
                    -- upvalues: u9 (copy), OnComplete (copy)
                    u9(p10);
                    OnComplete(p10);
                end;
            end;

            Quest.OnComplete = u9;
        end;

        u1:AddEvent(p3);
    end;

    local v11 = {};
    local v12 = 0;

    for _, child in ipairs(script.Quests:GetChildren()) do
        local v13 = require(child);
        v11[child.Name] = v13;
        v12 = v12 + 1;
    end;

    for i = 1, 16 do
        pushQuest(v11["DapperQuest" .. i]());
        local _ = i;
    end;
end;

return function(p14) -- Line: 151, Name: init
    -- upvalues: pushQuests (copy)
    p14.DisplayName = "Dapper Bear";
    require(game.ReplicatedStorage.Quests.Beesmas2026Quests).InitDapperBear(p14);
    p14:AddOverrideEvent({
        Type = "Dialogue",
        StartReqs = { {
                Type = "Have Flags",
                Negate = true,
                Flags = { "MetDapper" }
            } },
        FinishReqs = { {
                Type = "Have Flags",
                Flags = { "MetDapper" }
            } },
        Start = {
            ActionTag = "MeetDapper",

            Say = function() -- Line: 172, Name: Say
                local v15 = require(game.ReplicatedStorage.ClientStatCache):Get();

                if not v15 then
                    return "nil";
                end;

                local u16 = {};

                local function pushTxt(p17) -- Line: 179
                    -- upvalues: u16 (copy)
                    if type(p17) == "string" then
                        table.insert(u16, p17);

                        return;
                    end;

                    for _, v in ipairs(p17) do
                        table.insert(u16, v);
                    end;
                end;

                local v18 = { "Hi, I like your hat, and your boots too.", "I guess you could call me snooty, but that\'s the only reason you got in.", "Appearances are everything, and our attire is more than skin deep.", "I take pride in how I present myself and my shop, in my own way.", "So much pride that you could call me Dapper Bear.", "I\'ve set up shop here in hopes of meeting creative bears, beekeepers, and bees", "Who aren\'t afraid to be a little bold, in a subtle sort of way...", "Tending towards an aesthetic sense to unlock our, hm, unique potentials.", "The mission is a little vague, but it should come together in time." };

                if type(v18) == "string" then
                    table.insert(u16, v18);
                else
                    for _, v in ipairs(v18) do
                        table.insert(u16, v);
                    end;
                end;

                if v15.Beequips and v15.Beequips.CaseSize > 0 then
                    local v19 = { "I see you\'ve already got a [Beequip Case]. Aren\'t you lucky!", "Well then you\'ll definitely be ready for my quests.", "I believe that every bee no matter how small or unassuming has the potential to stand out with the right Beequip.", "But I\'ll explain more later." };

                    if type(v19) == "string" then
                        table.insert(u16, v19);
                    else
                        for _, v in ipairs(v19) do
                            table.insert(u16, v);
                        end;
                    end;
                else
                    local v20 = { "For now, take this:", "A [Beequip Case]. With this, you can equip Beequips to your bees.", "Beequips are accessories your bees can wear to improve their stats, and even teach them new abilities.", "Every bee no matter how small or unassuming has the potential to stand out with the right Beequip.", "But I\'ll teach you all about that later." };

                    if type(v20) == "string" then
                        table.insert(u16, v20);
                    else
                        for _, v in ipairs(v20) do
                            table.insert(u16, v);
                        end;
                    end;
                end;

                local v21 = {
                    "For now, I need to finish setting things up.",
                    "Feel free to take a look at my Planters, I\'ll teach you more about those later as well.",
                    "Just know that the gist is, they\'re as helpful as they are neat looking.",
                    "Sort of like me, and I\'m guessing sort of like you.",
                    "Place Planters on flower fields and they\'ll automatically grow over playtime.",
                    "If you leave the game, the Planter will pause growing, but it will stay on the field and still be there when you return.",
                    "As Planters grow, they store Pollen, prizes like Treats and crafting materials like Waxes,",
                    "And of course, Nectar. Nectar is a special substance that grants temporary boosts to the honeymaking of your hive.",
                    "By standing on a field with a Planter, your bees can visit it to sip Nectar.",
                    "When they do, they gather a little bit of Nectar and help speed up the growth of the Planter.",
                    "Placing Planters on different fields is essential to gathering materials and Nectar.",
                    "But I\'ll have many quests to help explain it more in depth.",
                    "For now, I\'ll also give you some [Ticket Planters] for you to test this out.",
                    "Some Planters, like those [Ticket Planters] can only be harvested once",
                    "But all the Planters for sale in my shop can be reused endlessly.",
                    "Now if you\'ll excuse me, I\'ve got to keep prepping.",
                    "Check in with you soon."
                };

                if type(v21) == "string" then
                    table.insert(u16, v21);

                    return u16;
                end;

                for _, v in ipairs(v21) do
                    table.insert(u16, v);
                end;

                return u16;
            end,

            Requirements = { {
                    Type = "Have Flags",
                    Negate = true,
                    Flags = { "MetDapper" }
                } },

            Action = function(p22) -- Line: 260, Name: Action
                local PlayerTools = require(game.ServerStorage.PlayerTools);
                local Stats = PlayerTools.GetStats(p22);

                if not Stats then
                    return;
                end;

                local StatTools = require(game.ReplicatedStorage.StatTools);

                if StatTools.HasFlag(Stats, "MetDapper") then
                    return;
                end;

                StatTools.SetFlag(Stats, "MetDapper");
                local v23 = {};

                if not Stats.Beequips or Stats.Beequips.CaseSize <= 0 then
                    table.insert(v23, {
                        Category = "Eggs",
                        Type = "BeequipCase",
                        Amount = 1
                    });
                end;

                table.insert(v23, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 3,
                    IgnoreCap = true
                });
                PlayerTools.GiveItems(p22, v23);
                PlayerTools.CacheReset(p22, Stats);
            end
        }
    });
    p14:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = { {
                Type = "Have Flags",
                Flags = { "MetDapper" }
            }, {
                Type = "Completed Quests",
                Quests = { "GetWhiteDrive" }
            } },
        Quest = {
            Name = "GetBlueDrive",
            DisplayName = "Barter For The Blue Drive",
            Tasks = { {
                    Type = "Have Total",
                    Amount = 500000000,
                    Description = "Reach 500,000,000 Total Blue Pollen Collected.",
                    Tag = { "Pollen", "Colors", "Blue" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Amount = 25000000,
                    Description = "Collect 25,000,000 Pollen with Planters.",
                    Tag = { "Pollen", "ByTag", "Planter" }
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "DBPurchases",
                    Amount = 5,
                    Description = "Purchase 5 Beequips from Dapper Bear\'s Shop."
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "DamageToPuffshrooms",
                    Amount = 5000000,
                    Description = "Deal 5,000,000 Damage to Puffshrooms."
                }, {
                    Type = "Deal Damage To A Single Puffshroom",
                    Amount = 1000000
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 50000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "SwirledWax",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "ComfortingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "BlueDrive",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = { "Hey there. What\'s that?", "Oh, a [White Drive]? What a coincidence. I\'ve got a [Blue Drive] just like it.", "Picked it up at an electronics shop in Akihabara a few years back.", "I suppose I could give it to you... if you\'re willing to give a little back.", "I\'m a business man after all, and that [Blue Drive] wasn\'t cheap.", "So why not partake in some of my Beequips?", "And while you\'re at it, help me harvest some Puffshrooms.", "That is, only if you reallly want this [Blue Drive].", "Cause I\'ll be honest, from the rumors I\'ve heard...", "I\'m not so sure you\'re ready for it any how." }
        },
        Finish = {
            Say = { "Well if it isn\'t my most loyal customer. Heh.", "As a token of appreciation for your recent purchases...", "The [Blue Drive] is all yours!", "When I bought this thing, the shopkeep tried to tell me something.", "My Japanese isn\'t great, but I think it was, hm, a warning or something.", "Basically, the Robot Bear is only for the most advanced beekeepers.", "So even if you manage to repair it, you might not get much out of it. At least not for a while.", "But it can\'t hurt to try, right?" }
        }
    });
    pushQuests(p14);
    p14:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "I\'m still setting up shop, but I\'ll have a lot more I want to talk with you about soon.", "For now, getting yourself aquainted with Beequips and Planters ought to be helpful.", "Here are a few pointers that ought to get you started:", "• Each Planter type is likely to give you a special reward the first time you harvest it, every once in a while", "• If you use [Glitter] on a field with a Planter, the Planter will grow 25% faster until you harvest it", "This lasts even after the field boost wears off.", "• Different types of Planters may give different rewards based on the Field you place them on.", "Feel free to browse my selection of Planters.", "I\'ll check in with you soon." }
        }
    });
end;