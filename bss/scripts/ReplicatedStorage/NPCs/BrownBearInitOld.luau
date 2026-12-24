-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2, Name: init
    p1:AddEvent({
        Type = "Dialogue",
        Ongoing = {
            Say = { "Hey there! I\'m Brown Bear.", "You ever heard of [Royal Jelly]?", "It\'s a special food that changes a bee\'s type!", "Apply it to a bee\'s honeycomb cell, and it\'ll instantly transform!", "The great thing is the new type will always be Rare, Epic, or Legendary.", "Well, I happen to have a LOT of [Royal Jelly]...", "Don\'t ask me how I got it.", "And if you complete my quests I\'ll give you some.", "I\'ll only give you 1 quest every 4 hours, though.", "Come talk to me again whenever you\'re ready for a quest!" }
        }
    });
    p1:AddEvent({
        Type = "Repeat Quest",
        QuestPool = "Brown Bear",
        Unready = {
            Say = { "Hmm..." }
        },
        Cooldown = {
            Say = { "Remember, I\'ll only give you 1 quest every 4 hours.", "I need some time to prepare your next reward!" }
        },
        Start = {
            Say = { "Welcome back! You ready for a new quest?", "Complete it and I\'ll give you a jar of [Royal Jelly] and a [Ticket]!", "Check your Quest menu to see your next task." }
        },
        Ongoing = {
            Say = { "Looks like you haven\'t quite finished my quest.", "Check the quest menu, then collect pollen from the field I\'ve written down.", "Come back when the meter is filled all the way up." }
        },
        Finish = {
            Say = { "Great job bud! Here\'s some [Royal Jelly].", "Apply it to a bee\'s honeycomb cell and the bee will transform into a new type.", "In 4 hours, I\'ll have another quest ready for you." }
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "That\'s all I\'ve got for now!" }
        }
    });
end;