-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1, Name: init
    require(game.ReplicatedStorage.Quests.Beesmas2026Quests).InitHoneyBee(p1);
    p1:AddEvent({
        Type = "Repeat Quest",
        QuestPool = "Honey Bee",
        Unready = {
            Say = { "Honey honey honey honey!" }
        },
        Cooldown = {
            Say = { "What\'s going on here!!", "Whys there a cooldown huh?" }
        },
        Start = {
            Say = { "BuzzzUh zz zz.. buzz buzz!", "(Honey Bee stares deeply into your eyes)", "(It\'s trying to tell you something)", "(If you complete its quests, it\'ll boost your convert rate for a while!)", "Bzz bzz buzz bz!!!", "(It smiles in agreement, it can sense that you understand)" }
        },
        Ongoing = {
            Say = { "BuzzzZZZzz zzz zz z z z z z z z z", "(You can see the rabid desire for Honey Tokens in its eyes)", "(It\'s contagious - you want those Honey Tokens too!)" }
        },
        Finish = {
            Say = { "Buzz zz buzz zz buzz zz", "BUZZZZZZZZ!!", "(Honey Bee will now bless you with 30 minutes of x2 Conversion Rate)" }
        }
    });
end;