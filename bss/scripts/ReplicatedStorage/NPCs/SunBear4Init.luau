-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2, Name: init
    local Value = game.ReplicatedStorage.EggHunt2020Deadline.Value;
    p1.DisplayName = "Sun Bear";
    p1.Expiration = Value;
    p1:AddEvent({
        Quest = {
            Name = "Egg Hunt: Chick Invasion",
            Theme = "EggHunt",
            Tasks = { {
                    Type = "Have Total",
                    Tag = "ChickQuests",
                    Amount = 3,
                    Description = "Help 3 Bears capture Chicks.",
                    UnitName = "Chicks"
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 10000
                }, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 5,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MarshmallowBee",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MagicBean",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 3,
                    IgnoreCap = true
                } },
            GiveOnStart = { {
                    Category = "Honey",
                    Amount = 2500,
                    Alert = true,
                    Logged = true,
                    VisibleSource = "Sun Bear"
                } },
            Expiration = Value,

            OnComplete = function(p2) -- Line: 42, Name: OnComplete
                require(game.ServerStorage.PlayerTools).Alert(p2, "🥚 You captured the Chicks 🐣! 🥚", "TaDah");
            end
        },
        Start = {
            Say = {
                "(Sigh) That\'s right, it\'s me. Sun Bear.",
                "Stopped by in my RV to check out this years Egg Hunt. Thought it\'d be quaint.",
                "Told the bears here if they\'d invite me, I\'d provide some exotic eggs for the occasion.",
                "Well, I did just that. Rounded up eggs from all over the country and hid them around the map.",
                "Only problem now is... they\'ve hatched!",
                "Now invasive Chicks 🐣 are roaming all over, and I\'m getting a lot of heat from the locals.",
                "Look - they never told me the eggs couldn\'t be live chicken eggs! What did they expect?",
                "Anyways, the other bears won\'t let me leave until I clean up this mess... I need to capture these Chicks 🐣.",
                "But there\'s no way I can do it alone. Lucky for you, I\'ve got something special if you\'ll help out:",
                "A [Star Jelly]! These babies always transform a bee into a Gifted Bee!",
                "What do you say? Help me and the bears capture the Chicks 🐣 and it\'s yours.",
                "As you can see, I\'ve caught some of them already. Don\'t worry, these ones are well behaved.",
                "But I\'m not sure where the other Chicks 🐣 ran off too...",
                "If you talk to the other bears, they\'ll probably have leads.",
                "Help 3 other bears capture Chicks 🐣, then report back for your [Star Jelly]!",
                "Here, I\'ll even pay you some honey up front to get you motivated."
            }
        },
        Ongoing = {
            Say = { "I didn\'t see where the rest of the Chicks 🐣 went. My sunglasses are a little foggy...", "Try talking to the other bears, I think they\'ll know where to look.", "Black Bear, Mother Bear, and Brown Bear all look like they could use help.", "Give them a hand and then report back to me." }
        },
        Finish = {
            Say = { "You already helped 3 bears catch Chicks 🐣? Right on!", "You\'ve earned yourself one of these bad boys:", "A [Star Jelly]! [Star Jellies] always transform a bee into a Gifted bee, with boosted stats!", "Anyways, I don\'t think your lazy mayor Onett\'s ever going to add the rest of the Chick 🐣 quests.", "But if you want some more Chick  🐣 challenges, why not continue capturing Commando Chick?", "At 50 captures, it\'ll give you a [Mythic Egg], and at 100 it\'ll give you a [Star Treat].", "It won\'t be easy though, that thing gets tougher every time." }
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "I\'ve got a feeling we haven\'t caught all of the Chicks 🐣 just yet...", "But Onett hasn\'t added the other quests...", "Doesn\'t look like he\'s planning to either.", "Hey, don\'t blame me - I tried to help!", "Guess there\'s nothing we can do then, the Chicks 🐣 win.", "So I\'ll just hang out over here a while and enjoy the view before I go." }
        }
    });
end;