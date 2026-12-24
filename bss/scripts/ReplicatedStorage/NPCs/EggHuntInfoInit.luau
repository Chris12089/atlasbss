-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1, Name: init
    local Value = game.ReplicatedStorage.EggHuntDeadline.Value;
    p1:AddOverrideEvent({
        StartReqs = {
            {
                Type = "Before Deadline",
                Deadline = Value
            }
        },
        Quest = {
            Name = "Egg Hunt 2019",
            TurnInMessage = "You have enough Marshmallow Bees to claim your Egg Hunt Egg!",
            Tasks = { {
                    Type = "Have Items",
                    Item = "MarshmallowBee",
                    Amount = 3
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 2500
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 10
                }, {
                    Category = "Eggs",
                    Type = "JellyBeans",
                    Amount = 5
                }, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 15
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1
                } },
            Expiration = Value,

            OnComplete = function(p2) -- Line: 31, Name: OnComplete
                require(game.ServerStorage.PlayerTools).TakeItem(p2, {
                    Category = "Eggs",
                    Type = "MarshmallowBee",
                    Amount = 3
                });
                require(game.ServerStorage.PlayerTools).Alert(p2, "🥚 You earned the Flight Of The Bumble Egg! 🥚", "TaDah");
            end
        },
        Start = {
            Say = { "Welcome Egg Hunters!", "Look at this one - egg-ceptionally bee-utiful.", "Meticulously molded out of the finest beeswax. And one just like it can be yours!", "Here\'s how: Each bear around the map has an Egg Hunt Quest for you.", "Every time you complete one, you\'ll be rewarded with a [Marshmallow Bee].", "(It\'s just a cute springtime treat - not a real bee)", "Return here with 3 [Marshmallow Bees] to trade them for the Egg Hunt Egg!", "If you\'re new here, you should talk to Black Bear and Mother Bear first.", "They\'ll keep things simple. You can find them near the Sunflower Field.", "Let\'s get to it! Happy Hunting!" }
        },
        Ongoing = {
            Say = { "Black Bear, Mother Bear, and Brown Bear have the simplest quests for you.", "If you\'re new to the game, be sure to talk to these 3 first.", "Black Bear can be found to the right of the hives near the Red Cannon.", "Mother Bear can be found near the Sunflower Field.", "Brown Bear can be found near the Clover Field.", "If you a [Marshmallow Bee], there are other bears on the mountain with more for you." }
        },
        Finish = {
            Say = { "1... 2... 3 [Marshmallow Bees]!", "You\'ve earned our Egg Hunt Egg, good work!", "It\'s proper name is \"Flight Of The Bumble Egg\".", "Wear this bad boy on your head to truly embody the concept of bee swarm simulation.", "Hopefully that didn\'t take too long - we do things a little slow around here.", "You\'re free to buzz off now!", "But there are many more [Marshmallow Bees] to earn during this Egg Hunt event!", "Work your way up the mountain and introduce yourself to all the bears.", "When you\'re out of bears, well, try talking to whoever else you run into.", "We\'ve got a lot to see here if you\'ve got the time and a taste for the grind.", "For now, you ought to collect the other Egg Hunt eggs.", "You\'re welcome back anytime!" }
        }
    });
    p1:AddEvent({
        Ongoing = {
            Say = { "You earned the Egg Hunt Egg, isn\'t it nice?", "Now you can bring a swarm of bees into whichever ROBLOX game you choose.", "Go, spread those bees, collect the rest of the eggs.", "But remember, there\'s more to do here during the Egg Hunt.", "Make sure you talk to all the bears!" }
        }
    });
end;