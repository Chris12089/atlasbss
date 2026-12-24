-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 2
    return {
        Quest = {
            DisplayName = "Unintended Intimidation",
            Tasks = { {
                    Type = "Collect Nectar",
                    Amount = 86400
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pine Tree Forest",
                    Amount = 50000000
                }, {
                    Type = "Collect Pollen",
                    Zone = "Pumpkin Patch",
                    Amount = 50000000
                }, {
                    Type = "Collect Items",
                    Item = "SoftWax",
                    Amount = 25
                }, {
                    Type = "Collect Items",
                    Item = "Whirligig",
                    Amount = 10
                }, {
                    Type = "Spawn Flames",
                    Amount = 1000
                }, {
                    Type = "Use Items",
                    Item = "SmoothDice",
                    Amount = 5
                }, {
                    Type = "Defeat Monsters",
                    Amount = 10,
                    MonsterType = "Vicious Bee",
                    MonsterTypes = { "Vicious Bee", "Gifted Vicious Bee" }
                }, {
                    Type = "Defeat Puffshrooms",
                    Zone = "Cactus Field",
                    Rarity = "Rare",
                    Amount = 5
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 120000000
                }, {
                    Category = "Eggs",
                    Type = "TicketPlanter",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "InvigoratingVial",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Treat",
                    Amount = 2500,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 10,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "HardWax",
                    Amount = 3,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "Glitter",
                    Amount = 2,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 1,
                    IgnoreCap = true
                } }
        },
        Start = {
            Say = { "Over the years I\'ve gone through many different styles.", "For a while, I wanted nothing more than to look as tough as possible.", "I\'ve always been smaller than my peers, and I didn\'t want to be seen as weak.", "I figured wearing spikes might make me more intimidating. Sort of like a cactus.", "Did it work? Eh, in a way I suppose.", "People didn\'t find me tough. But they were put off enough to leave me alone.", "After a while my fear of being messed with faded away, and I grew bored of that look.", "But I still try to incorporate a sort of sharp, piercing edginess into everything I do.", "Maybe edgy is a strong word... Well, the lingering effect is subtle.", "For this next quest, let\'s reflect a little on that, hm, sharp aesthetic." }
        },
        Ongoing = {
            Say = { "[Whirligigs] can be obtained from Planters in the Pine Tree Forest.", "In a pinch, you can use a lot of [Paper Planters] to collect more tokens faster.", "But keep in mind, [Paper Planters] don\'t have any special loot assigned to them.", "Every other Planter type has bonus rewards that only it can give.", "For example, the [Blue Clay Planter] can give [Whirligigs] on any field." }
        },
        Finish = {
            Say = { "I really admire the Vicious Bee, even if it\'s a nuisance.", "It\'s dedicated to keeping others on their toes.", "Maybe it\'s easier to admire when I\'m not the one out there getting spiked.", "Thanks for taking those pokes for my sake.", "Help me with just one more quest and that [Diamond Egg] is all yours.", "But before you go, here\'s something to keep in mind:", "The potential of a Beequip plays a huge role in how beneficial it\'s stats will be.", "The higher the potential, the more likely it is to give increased stats, and rarer ones too.", "This applies to the base stats of the Beequip, but also to any bonuses applied by Waxes.", "Invest in Beequips with high potential, and save your rarer Waxes for those." }
        }
    };
end;