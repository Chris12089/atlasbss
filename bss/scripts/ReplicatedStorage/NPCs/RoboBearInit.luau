-- Decompiled with Potassium's decompiler.

local u1 = {
    [2] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 2", "Did You Know?: More difficult quest options typically reward more [Cogs].", "[Cogs] are statistically proven to increase your odds of succeeding in Robo Bear\'s Challenge.", ">> Commencing Round 2" },
    [3] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 3", "Did You Know?: You can reroll Bee and Upgrade options by spending [Cogs].", "Rerolling to find specific bees and powerful Upgrades improves your chance of succeeding.", ">> Commencing Round 3" },
    [4] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 4", "Helpful Hint!: Honeyday Boosts, Ornaments, and other seasonal power-ups are disabled in Robo Bear\'s Challenge.", "Conversion Boosts from Honey Bee\'s quest disabled as well.", "This helps make each run equivalent, regardless of when you play.", ">> Commencing Round 4" },
    [5] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 5", "Dear User, I am pleased to inform you that the next round will reward a [Bronze Cog Amulet]!", "I wish you good luck in avoiding total annihilation by my hoard of Mechsquitos.", "Please note: Amulets are not given out until the entire challenge ends.", ">> Commencing Round 5" },
    [6] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 6", "Did You Know?: Certain Upgrades grant additional [Cogs] upon completing rounds.", "Purchasing such upgrades early has been statistically proven to increase your chance of succeeding.", "Bonus Tip!: Don\'t forget, you can lock Upgrades that you cannot yet afford.", "Locking an Upgrade will save it for next round and preserve it if you reroll.", ">> Commencing Round 6" },
    [7] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 7", "Helpful Hint!: Don\'t get shot by Mechsquitos.", "Each shot inflicts a toxin that reduces your move speed and Pollen multiplier for 5 seconds.", ">> Commencing Round 7" },
    [8] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 8", "Did You Know?: [Drives] can only be activated during Robo Bear\'s Challenge.", "Activating a [Drive] grants a Pollen and Capacity multiplier and +1 attack for the duration of 1 round.", "Save your [Drives] for when you are faced with an exceptionally difficult quest.", "Bonus Tip!: You can purchase [Drives] between rounds using [Cogs] at Robo Bear\'s Shop.", ">> Commencing Round 8" },
    [9] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 9", "Did You Know?: Any Hive bonuses of bees, including their Gifted and Beequip bonuses, are disabled when they are inactive.", "Keep this in mind when choosing bees to add to your Robo Bear Challenge party.", ">> Commencing Round 9" },
    [10] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 10", "Please note: If you complete the next round, you will earn a [Silver Cog Amulet] upon challenge completion.", "In order to do so, you must defeat my roaming hoard of Cogmowers.", "These Cogmowers will not follow you - you must locate them around the map. Good Luck.", ">> Commencing Round 10" },
    [11] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 11", "Helpful Hint!: Different hives excel with different Upgrades.", "Pay attention to the stats they offer, and how they will synergize with the bees you are using.", ">> Commencing Round 11" },
    [12] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 12", "Helpful Hint!: Stack Nectars before a challenge to increase your performance.", "Overlooking Nectars is statistically proven to terminate your challenge at lower rounds.", ">> Commencing Round 12" },
    [13] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 13", "Did You Know?: You begin the challenge with greatly reduced Capacity and Pollen From Tools.", "This makes your bees more important early on.", "Each round, you gain some of the Capacity and Pollen From Tools back.", ">> Commencing Round 13" },
    [14] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 14", "BONUS KNOWLEDGE: There are upgrades associated with Blue Bee attack to help compensate for their innate lack of power.", "These upgrades are statistically proven to be essential for the success rate of Blue-based hives.", ">> Commencing Round 14" },
    [15] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 15", "Dear User, we are pleased to inform you that completion of the next round will reward a [Gold Cog Amulet]", "Do note: We have dispatched our Mega Mechsquitos to celebrate the occasion.", ">> Commencing Round 15" },
    [16] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 16", "Did You Know?: A robotic bee was designed for the sake of challenging users in Robo Bear\'s Challenge.", "Unlike the other robots, this bee proved impossible to control.", "For that reason, we have tasked talented beekeepers with the goal of taming it.", ">> Commencing Round 16" },
    [17] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 17", "Helpful Hint!: A Golden Cogmowers is guaranteed to spawn in 3 different rounds each challenge.", "Finding and defeating a Golden Cogmower grants bonus [Cogs].", "Defeating Golden Cogmowers has been statistically proven to increase your chance of success*", "(*Unless your hive is so weak it takes a while to defeat)", ">> Commencing Round 17" },
    [18] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 18", "A message from this Robo Bear unit:", "You and your bees have done a satisfactory job in this challenge.", "I hope that you are being sufficiently pushed to the limits of your potential.", "If I have killed you, please know that I am merely executing what I have been coded to do.", "Your growth is our goal! Go get those [Cogs]!", ">> Commencing Round 18" },
    [19] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 19", "Did You Know?: Certain bees can use their abilities to collect pollen while battling.", "Bubbles, Flames, and Precise Bees are handy in this way.", "Not just handy: they are statistically proven to increase your odds of success.", ">> Commencing Round 19" },
    [20] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 20", "! ERROR ! ERROR !", "Unauthorized data access detected.", "Fingerprinting / Identification / >> Infiltration by the Digital Bee", "- EMERGENCY SYSTEM MESSAGE -", "Dear User: Please complete this round. In doing so you will earn a [Diamond Cog Amulet].", "That is essential in subduing the malfunctioning Digital Bee", "! ERROR ! ERROR ! ERROR ! ERROR !" },
    [21] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 21", "Did You Know?: There are different rarities of Upgrades.", "The most powerful Upgrades, Legendary Upgrades, are offered more in later rounds.", ">> Commencing Round 21" },
    [22] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 22", "Did You Know?: The final rounds in RBC scale to absurd difficulties.", "The levels of the mechanical monsters begin to exceed what is reasonably attainable for a bee.", "Only optimal Upgrade combinations can keep your swarm relevant.", ">> Commencing Round 22" },
    [23] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 23", "Helpful Hint!: Critical attacks against Cogmowers are not as powerful as they are against other enemies.", "They have been reinforced with state of the art anti-crit carbon-fiber cog-tech shells.", ">> Commencing Round 23" },
    [24] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 24", "Dear User. We want you to know that you are in an elite tier of beekeepers.", "Your planning and execution throughout this challenge has been optimal.", "Challening you has proven to be a challenge for us. We thank you for that.", "We\'ll continue to ramp up the difficulty until this ends one way or another.", "- Best wishes, Robo Corp", ">> Commencing Round 24" },
    [25] = { "*BEEP* *BOOP* *BEEP BEEP*", ">> Loading: Round 25", "A message from this Robo Bear unit:", "You are about to partake in the FINAL round of this challenge.", "If successful, you will obtain a [Supreme Cog Amulet].", "Please note: Spend the rest of your [Cogs]. They will be removed when the round ends.", ">> Commencing Round 25" }
};

return function(p2) -- Line: 242, Name: init
    -- upvalues: u1 (copy)
    local v3 = {
        "> LOADING: Robo Bear\'s Challenge Info",
        "...*BEEP*...",
        "Robo Bear\'s Challenge is a minigame consisting of multiple rounds.",
        "During each round, the player has 5 minutes to complete a random quest.",
        "After each round, players are rewarded [Cogs]. Bonus [Cogs] are earned for faster completion.",
        "Players can use [Cogs] to purchase upgrades that last for the duration of the challenge.",
        "At the start, all but 3 of the player\'s bees are deactivated.",
        "Deactivated bees will not assist the player, and their Gifted Hive and Beequip hive bonuses are removed.",
        "Pollen from tools and Capacity is also greatly reduced, but increases each round.",
        "Each round, the player may choose 2 bees to re-activate from a random selection.",
        "The player may use [Cogs] to re-roll bee and upgrade options.",
        "Robotic enemies will attack the player as the rounds progress.",
        "If the player fails to complete any round, the challenge ends.",
        "If the player leaves the game while a round is in progress, the challenge ends.",
        "Certain boosts, including ones from promocodes and Honeyday Events, are disabled during the rounds.",
        "Players are rewarded according to the number of rounds they complete.",
        "[Cog Amulets] are granted after completing a number of rounds:",
        "Bronze Cog Amulet: 5 rounds",
        "Silver Cog Amulet: 10 rounds",
        "Gold Cog Amulet: 15 rounds",
        "Diamond Cog Amulet: 20 rounds",
        "Supreme Cog Amulet: 25 rounds",
        "After round 25, the player is VICTORIOUS.",
        "> End of rules",
        "*beeb* *beeb* GOOD LUCK"
    };
    p2:AddOverrideEvent({
        Ongoing = nil,
        StartReqs = {},
        Quest = {
            Name = "Robo1",
            DisplayName = "Repairing Robo Bear",
            Tasks = { {
                    Type = "Have Items",
                    Item = "RedDrive",
                    Amount = 1
                }, {
                    Type = "Have Items",
                    Item = "WhiteDrive",
                    Amount = 1
                }, {
                    Type = "Have Items",
                    Item = "BlueDrive",
                    Amount = 1
                }, {
                    Type = "Have Items",
                    Item = "GlitchedDrive",
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000
                }, {
                    Category = "Eggs",
                    Type = "RoboPass",
                    Amount = 1
                } },

            OnComplete = function(p4) -- Line: 295, Name: OnComplete
                require(game.ServerStorage.PlayerTools).TakeItems(p4, { {
                        Category = "Eggs",
                        Type = "RedDrive",
                        Amount = 1,
                        Alert = true
                    }, {
                        Category = "Eggs",
                        Type = "WhiteDrive",
                        Amount = 1,
                        Alert = true
                    }, {
                        Category = "Eggs",
                        Type = "BlueDrive",
                        Amount = 1,
                        Alert = true
                    }, {
                        Category = "Eggs",
                        Type = "GlitchedDrive",
                        Amount = 1,
                        Alert = true
                    } });
            end
        },
        Start = {
            Say = { ".", "..", "...", "! ERROR ! ERROR !", ">> Insufficient [Drives]", "Robo Bear unit lacks necessary [Drives] for normal operation.", "To proceed, locate and install necessary [Drives] into unit.", "*BEEEEP*", "Commencing hibernation mode. Good Bye." }
        },
        Finish = {
            Say = {
                ".",
                "..",
                "...",
                "NECESSARY [DRIVES] DETECTED",
                "Please install [Drives] into Robo Bear unit.",
                "...*cluchink*...*cluchink*...",
                "[Drives] installed. Initiating Robo Bear routine.",
                {
                    Text = "*ZzzAp* *zzip*",

                    Action = function() -- Line: 338, Name: Action
                        require(game.ReplicatedStorage.LocalAnimation.LocalRoboBearNPC).Animate();
                    end
                },
                ">> SUCCESS.",
                "Welcome User.",
                "I am Robo Bear, the world\'s first Challenge generating automaton.",
                "I have been programmed specifically to push beekeepers to their limits.",
                "I am capable of generating over 6,459,542,340,244,001 unique combinations of Quests.",
                "I can simultaneously control up to 340 Robotic monsters using cog-based technologies.",
                "I can present any bee with obstacles they cannot overcome*",
                "[* This may not apply to bees of digital nature ]",
                "And I am here to challenge you and your bees today.",
                "Using a [Robo Pass], you may participate in Robo Bear\'s Challenge.",
                "In it, you will complete rounds of random quests, with random bees selected from your hive.",
                "Each round has a time limit of 5 minutes. If you fail to complete a quest, the challenge ENDS.",
                "Each round consists of multiple steps:",
                "STEP 1 >> Choose 1 of 2 randomly generated quests.",
                "STEP 2 >> Pick some bees from a random selection taken from your hive.",
                "Note: Any bees you have not picked in the challenge will be DEACTIVATED until rounds ends.",
                "Deactivated bees will not assist you, and their Gifted Hive bonuses will not apply.",
                "STEP 3 >> Purchase 1 or more Upgrades with [Cogs].",
                "The Upgrades modify the stats of your swarm during all rounds of the challenge.",
                "If you cannot afford an Upgrade, you may LOCK it to purchase it in future rounds.",
                "STEP 4 >> Complete the quest in under 5 minutes!",
                "As you work on the quest, my mechanical minions will attack.",
                "They are optimally designed to push you to the brink of death.",
                "If you complete the quest, you will be rewarded [Cogs].",
                "[Cogs] are used to purchase Upgrades, rerolls, and [Drives].",
                "NOTE: [Cogs] are REMOVED at the end of the Challenge.",
                "Rounds will increase in difficulty until you are eliminated...",
                "Or: Until you complete round 25, in which case you are VICTORIOUS.",
                "Complete 5 rounds to earn a [Cog Amulet].",
                "Every 5 additional rounds will increase the rank of the amulet.",
                "Please note: All honey made during rounds will not be saved.",
                "Please note: If you leave the game during a round, the challenge ends. You can leave BETWEEN rounds, however.",
                "Please note: During a challenge, you may not transform or hatch any bees. Even between rounds.",
                ">> INTRODUCTION SPIEL COMPLETE",
                "I will dispense 1 [Robo Pass] when this conversation terminates.",
                "When you are ready to play, return to this Robo Bear unit.",
                "Good Bye. *BEEEP*"
            }
        }
    });
    require(game.ReplicatedStorage.Quests.Beesmas2026Quests).InitRoboBearQuest(p2, v3);
    p2:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Claimed Hive"
            }, {
                Type = "During Robo Bear Challenge"
            }, {
                Type = "Completed Quests",
                Quests = { "Robo1" }
            }, {
                Type = "During Robo Bear Challenge Round",
                Negate = true
            } },
        Start = {
            Say = { "Welcome User", "Are you ready to continue your challenge?" }
        },
        Unready = {
            Say = { "*BEEP BOOP*" }
        },
        Finish = {
            Say = { "*BOOOOP*" }
        },
        Options = {
            {
                ActionTag = "StartRoboBearChallengeRound",

                Text = function() -- Line: 430, Name: Text
                    local v5 = require(game.ReplicatedStorage.ClientStatCache):Get();
                    local RoboBearChallengeRound = require(game.ReplicatedStorage.StatTools).GetRoboBearChallengeRound(v5);

                    return not RoboBearChallengeRound and "error" or "Start Round " .. tostring(RoboBearChallengeRound + 1) .. " of Robo Bear\'s Challenge.";
                end,

                Requirements = { {
                        Type = "During Robo Bear Challenge"
                    }, {
                        Type = "During Robo Bear Challenge Round",
                        Negate = true
                    } },

                Action = function(p6) -- Line: 455, Name: Action
                    if not require(game.ReplicatedFirst.PlaceInfo).IsMain then
                        return;
                    end;

                    require(game.ServerStorage.RoboBearChallenge).RunForPlayer(p6);
                end,

                Response = {
                    Say = function() -- Line: 485, Name: Say
                        -- upvalues: u1 (ref)
                        local v7 = require(game.ReplicatedStorage.ClientStatCache):Get();

                        if not v7 then
                            return "error 1";
                        end;

                        local ActiveRoboBearChallenge = require(game.ReplicatedStorage.StatTools).GetActiveRoboBearChallenge(v7);

                        return not ActiveRoboBearChallenge and "error 2" or u1[math.clamp(ActiveRoboBearChallenge.Round + 1, 2, 25)];
                    end
                }
            },
            {
                Text = "Explain the rules.",
                Response = {
                    Say = v3
                }
            },
            {
                Text = "Cancel",
                Response = {
                    Say = { "TERMINATING INTERACTIVE SESSION" }
                }
            }
        }
    });
    require(game.ReplicatedStorage.Quests.Beesmas2026Quests).InitRoboBearOptions(p2, v3);
    p2:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Claimed Hive"
            }, {
                Type = "Completed Quests",
                Quests = { "Robo1" }
            }, {
                Type = "During Robo Bear Challenge",
                Negate = true
            } },
        Start = {
            Say = { "*BEEP* *BOOP*", "Welcome User to the Robo Bear Challenge Interface.", "How may I be of assistance?" }
        },
        Unready = {
            Say = { "*BUOOOZZZP*" }
        },
        Finish = {
            Say = { "..." }
        },
        Options = {
            {
                Text = "Spend 1 Robo Pass to start Robo Bear\'s Challenge.",
                ActionTag = "StartRoboBearChallenge",
                Requirements = { {
                        Type = "Have Items",
                        Items = { {
                                Category = "Eggs",
                                Type = "RoboPass",
                                Amount = 1
                            } }
                    } },

                Action = function(p8) -- Line: 601, Name: Action
                    if not require(game.ReplicatedFirst.PlaceInfo).IsMain then
                        return;
                    end;

                    if not require(game.ServerStorage.PlayerTools).GetStats(p8) then
                        return;
                    end;

                    local PlayerTools = require(game.ServerStorage.PlayerTools);

                    if PlayerTools.CheckStatReqs(p8, { {
                            Type = "During Robo Bear Challenge"
                        } }) then
                        return;
                    end;

                    require(game.ReplicatedStorage.ItemPackages);
                    local v9 = {
                        Category = "Eggs",
                        Type = "RoboPass",
                        Amount = 1
                    };

                    if not PlayerTools.HasItem(p8, v9) then
                        return;
                    end;

                    PlayerTools.TakeItem(p8, v9);
                    require(game.ServerStorage.RoboBearChallenge).RunForPlayer(p8);
                end,

                Response = {
                    Say = { "> INITIATING Challenge-Type: ROBO BEAR", "> 3.. 2.. 1.. *BEEEEEEEEEEP*" }
                }
            },
            {
                Text = "Explain the rules.",
                Response = {
                    Say = v3
                }
            },
            {
                Text = "Cancel",
                Response = {
                    Say = { "TERMINATING INTERACTIVE SESSION" }
                }
            }
        }
    });
    p2:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = function() -- Line: 683, Name: Say
                local v10 = require(game.ReplicatedStorage.ClientStatCache):Get();

                return v10 and (require(game.ReplicatedStorage.StatTools).CheckReqs(v10, {
                    Type = "Completed Quests",
                    Name = "Robo1"
                }) and (require(game.ReplicatedStorage.StatTools).CheckIfRoboBearChallengeRoundIsRunning(v10) and { "ROUND IS IN PROGRESS", "Dear User: Time is of the essence. Don\'t delay!" } or { "*BEEEEEEP*", "ERROR: Player has not claimed a hive.", "Robo Bear unit is unqualified to communicate with a bee-less client.", "Please try again later." }) or { ".", "..", "...", "! ERROR ! ERROR !", ">> Insufficient [Drives]", "Robo Bear unit lacks necessary [Drives] for normal operation.", "To proceed, locate and install necessary [Drives] into unit.", "*BEEEEP*", "Commencing hibernation mode. Good Bye." }) or "! ERROR ! ERROR ! Please try again";
            end
        }
    });
end;