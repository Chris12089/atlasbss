-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "Wandering Ambition",
            Tasks = { {
                    Type = "Collect Nectar",
                    NectarType = "Motivating",
                    Amount = 57600
                }, {
                    Type = "Collect Pollen",
                    Color = "Blue",
                    Amount = 70000000
                }, {
                    Type = "Collect Tokens",
                    Tag = "Planter In Stump Field",
                    Amount = 30,
                    DisplayAsFrom = "Planters in the Stump Field"
                }, {
                    Type = "Collect Tokens",
                    Tag = "Planter In Rose Field",
                    Amount = 30,
                    DisplayAsFrom = "Planters in the Rose Field"
                }, {
                    Type = "Collect Tokens",
                    Amount = 5000,
                    Tag = "Boost"
                }, {
                    Type = "Collect Tokens",
                    Amount = 100,
                    Tag = "Inspire"
                }, {
                    Type = "Use Items",
                    Item = "FieldDice",
                    Amount = 25
                }, {
                    Type = "Collect Items",
                    Item = "Neonberry",
                    Amount = 20
                }, {
                    Type = "Have Total",
                    Temporary = true,
                    Tag = "NumBeeMutations",
                    Amount = 2,
                    Description = "Grant a Bee a Mutation 2 times."
                }, {
                    Type = "Defeat Puffshrooms",
                    Amount = 500
                }, {
                    Type = "Defeat Puffshrooms",
                    Level = 9,
                    Amount = 1
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 90000000
                }, {
                    Category = "Eggs",
                    Type = "BeequipCaseSlot",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "MotivatingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Honeysuckle",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 25,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Enzymes",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glue",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "WhiteBalloon",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = { "How do we broaden our minds? Is it all about learning new stuff?", "Hmm... I\'m not sure you can expand your mind through obtaining knowledge alone.", "I think you\'ve got to experience new stuff - feel new feelings.", "To step out of your own shoes and into some shoes you never imagined you\'d wear.", "But how do you do that, huh? Where do you even start?", "Throw a dart at a map and just go where it lands?", "Drop out of school? Quit your job? How far do you have to go?", "Questions like this have kept me wandering and searching", "Searching for what, exactly? I dunno.", "I want to break free and to carve my own path.", "To do something truly new. Something great and grand. Maybe that\'s too much to ask.", "But hopefully setting up this shop is a step in that journey." }
        },
        Ongoing = {
            Say = { "Here\'s a tip for farming [Neonberries]:", "Plant the [Pesticide Planter] on the Stump Field, Mountain Top Field, and Coconut Field in that order.", "That specific chain produces a larger yield of [Neonberries]. But you have to grow it fully each step.", "In general, the [Pesticide Planter] on those fields produces more [Neonberries].", "But once a week, if you collect it at full growth and in that specific order...", "It should yield at least 25 [Neonberries]." }
        },
        Finish = {
            Say = { "How was it out there? Did the quest spark any new ideas?", "Well, if you ever come up with something cool, feel free to share.", "Here\'s another [Beequip Case Slot] for all your efforts.", "And some tips regarding Planters:", "The amount of Nectar a bee sips from a Planter is based on the Gather Amount of the bee.", "Increasing the Gather Amount of your swarm through leveling, mutations, and Beequips...", "Also increases the rate at which you can collect Nectar.", "Ok. If you complete 2 more quests, I\'ve got a [Diamond Egg] ready for you.", "Check in with me again whenever you\'re ready for more." }
        }
    };
end;