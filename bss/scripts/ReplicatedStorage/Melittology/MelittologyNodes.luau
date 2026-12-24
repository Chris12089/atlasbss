-- Decompiled with Potassium's decompiler.

local v1 = {};
local u50 = {
    ["Multi-Gather"] = {
        ResearchCost = 1,

        Desc = function(p2) -- Line: 10, Name: Desc
            return "Bees have a 2% chance of gathering from 5 flowers at once.";
        end,

        NodeDependencies = {}
    },
    ["Enhanced Abilities"] = {
        ResearchCost = 1,

        Desc = function(p3) -- Line: 25, Name: Desc
            return "Bee Abilities gather 10% more pollen.";
        end,

        NodeDependencies = {}
    },
    ["Swinging Speed"] = {
        ResearchCost = 1,

        Desc = function(p4) -- Line: 40, Name: Desc
            return "Your tool can collect 20% faster.";
        end,

        NodeDependencies = {}
    },
    ["Upgrade: Focus"] = {
        ResearchCost = 1,

        Desc = function(p5) -- Line: 55, Name: Desc
            return "Focus grant +1% more Critical Chance per stack, can stack up to 15 times, but runs out 5 seconds faster.";
        end,

        NodeDependencies = {}
    },
    ["Micro-Fertilizer"] = {
        ResearchCost = 1,

        Desc = function(p6) -- Line: 69, Name: Desc
            return "Small flowers grant +10% pollen.";
        end,

        NodeDependencies = {},
        StatModifiers = { {
                Type = "Pollen",
                Op = "Add",
                Value = 0.05,
                Params = {
                    FlowerSize = "Small"
                }
            } }
    },
    ["Questing Bonus"] = {
        Desc = function(p7) -- Line: 88, Name: Desc
            return "All Quests reward 25% more Honey.";
        end
    },
    ["Promote: Black Bear"] = {
        Desc = function(p8) -- Line: 95, Name: Desc
            return "Black Bear\'s repeatable quests are much more difficult, but grant better rewards.";
        end
    },
    ["Fast Metabolism"] = {
        Desc = function(p9) -- Line: 101, Name: Desc
            return "Bees use x10 Energy when gathering, but all Bee Abilities gather x2 Pollen.";
        end
    },
    ["Promote: Polar Bear"] = {
        Desc = function(p10) -- Line: 108, Name: Desc
            return "Polar Bear\'s repeatable quests are much more difficult, but grant better rewards.";
        end
    },
    ["Rare Rebellion"] = {
        Desc = function(p11) -- Line: 118, Name: Desc
            return "Your Rare Bees gather and convert +5% more per Gifted Rare Bee in your hive, and increases the Ability Rate of your Rare Bees by 10%.";
        end
    },
    ["Epic Might"] = {
        Desc = function(p12) -- Line: 125, Name: Desc
            return "Grants +5% Pollen from Bees per Gifted Epic Bee Type in your hive, and increases the attack of your Epic Bees by 5%.";
        end,

        NodeDependencies = { "Rare Rebellion" }
    },
    ["Legendary Liquidation"] = {
        Desc = function(p13) -- Line: 137, Name: Desc
            return "Grants +10% Convert Rate at Hive and +1% Honey Per Pollen for every Gifted Legendary Bee Type in your hive.";
        end,

        NodeDependencies = { "Epic Might" }
    },
    ["Mythic Mountain"] = {
        Desc = function(p14) -- Line: 148, Name: Desc
            return "Grants +25% Pollen and Capacity on the Mountain Top Field for each Mythic Bee Type in your hive.";
        end
    },
    ["Basic Uprising"] = {
        Desc = function(p15) -- Line: 154, Name: Desc
            return "Your Gifted Basic Bees can occasionally summon swarms of other Basic Bees.";
        end
    },
    ["Summoner\'s Secret"] = {
        Desc = function(p16) -- Line: 162, Name: Desc
            return "Creatures summoned by you or your bees last 25% longer.";
        end
    },
    ["Sticky Swarm"] = {
        Desc = function(p17) -- Line: 172, Name: Desc
            return "Your Colorless bees have a 10% chance to leave Goo on flowers when gathering.";
        end
    },
    ["Gumdrop Recycler"] = {
        Desc = function(p18) -- Line: 178, Name: Desc
            return "Using Gumdrops has a 10% chance to spawn a Gumdrops token on the field. (Does not work with Unlimited Gumdrops).";
        end
    },
    ["Giga-Gumdrops"] = {
        Desc = function(p19) -- Line: 184, Name: Desc
            return "Gumdrops cover a larger area, collect pollen, and damage enemies as they fall.";
        end
    },
    ["Gooey Sacrifice"] = {
        Desc = function(p20) -- Line: 190, Name: Desc
            return "Multiplies all Pollen by x0.75, but multiplies Goo by x2.";
        end
    },
    ["Global: Goo Expert"] = {
        Desc = function(p21) -- Line: 196, Name: Desc
            return "Grants x1.25 Goo and x1.1 Honey Per Pollen to all players in your server. ";
        end
    },
    ["Upgrade: Bomb Combo"] = {
        Desc = function(p22) -- Line: 206, Name: Desc
            return "Each stack of Bomb Combo grants 5% Instant Bomb Conversion. Bomb Combo can stack up to 15 times, but runs out 1 second faster.";
        end
    },
    ["Red Resolve"] = {
        Desc = function(p23) -- Line: 212, Name: Desc
            return "Your Red Bees can attack 5 times before having to move.";
        end
    },
    ["Strawberry Specialty"] = {
        Desc = function(p24) -- Line: 218, Name: Desc
            return "Doubles the bond granted by Strawberries, and doubles all Strawberries received from fields and monsters (doesn\'t apply to Sprouts).";
        end
    },
    ["Red Roamer"] = {
        Desc = function(p25) -- Line: 224, Name: Desc
            return "Once a day, grants a large capacity boost to a mostly Red field that lasts for 12 hours when you log on.";
        end
    },
    ["Steady Burn"] = {
        Desc = function(p26) -- Line: 230, Name: Desc
            return "Flames last 25% longer, and your Red bees have a +1% chance of spawning a Flame while gathering.";
        end
    },
    Flamethrower = {
        Desc = function(p27) -- Line: 237, Name: Desc
            return "Every 25th swing of your tool spawns 1 Flame per Gifted Red Bee Type in your hive.";
        end
    },
    Incinerator = {
        Desc = function(p28) -- Line: 245, Name: Desc
            return "Flames instantly convert all pollen.";
        end
    },
    ["Red Army"] = {
        Desc = function(p29) -- Line: 251, Name: Desc
            return "Grants +1% bee attack per Gifted Red Bee Type in your hive.";
        end
    },
    ["Red Realizations"] = {
        Desc = function(p30) -- Line: 257, Name: Desc
            return "Grants +5% Red pollen per Gifted Red Bee Type in your hive. (Unique multiplier)";
        end
    },
    ["Red Rule"] = {
        Desc = function(p31) -- Line: 264, Name: Desc
            return "Grants +1% Pollen per Red Bee in your hive, but -2% pollen per Blue Bee in your hive. (Unique multiplier)";
        end
    },
    ["Hot Bombs"] = {
        Desc = function(p32) -- Line: 270, Name: Desc
            return "All \"Bomb\" bee abilities have a 10% chance to summon a Flame when activated.";
        end
    },
    Wildfire = {
        Desc = function(p33) -- Line: 276, Name: Desc
            return "When entering a field with mostly Red flowers, spawns 1 Flame per Red Bee in your hive over 5 seconds. Resets when you return to your hive.";
        end
    },
    ["Upgrade: Red Bombs"] = {
        Desc = function(p34) -- Line: 283, Name: Desc
            return "Red Bombs generated by your bees are upgraded to Red Bomb+.";
        end
    },
    ["Forage: Mushroom Caps"] = {
        Desc = function(p35) -- Line: 290, Name: Desc
            return "Grants the Mushroom Field a very small chance to generate Mushroom Caps. Mushroom Caps can be activated to poison all nearby enemies for 10s. You can hold up to 5 at a time.";
        end
    },
    ["Item Effect: Rose Beauty"] = {
        Desc = function(p36) -- Line: 296, Name: Desc
            return "Using Glitter in the Rose Field grants x1.5 Pollen from Bombs and x2 Rose Field Capacity for 15 minutes. Cooldown: 2 Hours.";
        end
    },
    ["Item Effect: Capsaicin"] = {
        Desc = function(p37) -- Line: 303, Name: Desc
            return "Using Glue in the Pepper Patch grants +10% Capacity and +5% Pollen from Flames per Fire Bee or Spicy Bee in your hive. Cooldown: 2 Hours.";
        end
    },
    ["Upgrade: Red Boost"] = {
        Desc = function(p38) -- Line: 310, Name: Desc
            return "Red Boost grants +5% more pollen per stack, can stack up to 15 times, but runs out 5 seconds faster.";
        end
    },
    ["Red Nukes"] = {
        Desc = function(p39) -- Line: 317, Name: Desc
            return "Bees with Red Bomb+ have a 1% chance of spawning a Red Nuke instead. Red Nukes cover huge areas and instantly convert all pollen.";
        end,

        Dependencies = { "Upgrade: Red Bombs" }
    },
    ["Crimson Cinders"] = {
        Desc = function(p40) -- Line: 327, Name: Desc
            return "Red Pulses gather more pollen and have a chance to spawn Flames with every bounce. The chance increases with every bounce.";
        end
    },
    ["Global: Red Expert"] = {
        Desc = function(p41) -- Line: 333, Name: Desc
            return "Grants x1.25 Red Pollen and x1.1 Bee Attack to all players in your server (doesn\'t stack).";
        end
    },
    ["Bubble Team"] = {
        Desc = function(p42) -- Line: 342, Name: Desc
            return "All Blue Bees have +2% chance to summon a Bubble when gathering. Bees with \"Gathering Bubbles\" gain extra bonus chance.";
        end
    },
    ["Cobalt Burster"] = {
        Desc = function(p43) -- Line: 348, Name: Desc
            return "Blue Pulses can hop to Bubbles. When they do, they gather large amounts of bonus pollen.";
        end
    },
    ["Blue Business"] = {
        Desc = function(p44) -- Line: 354, Name: Desc
            return "Grants +1% Honey Per Pollen per Gifted Blue Bee Type in your hive.";
        end
    },
    ["Upgrade: Blue Boost"] = {
        Desc = function(p45) -- Line: 360, Name: Desc
            return "Blue Boost grants +5% more pollen per stack, can stack up to 15 times, but runs out 5 seconds faster.";
        end
    },
    ["Forage: Indigo Petals"] = {
        Desc = function(p46) -- Line: 368, Name: Desc
            return "Grants the Blue Flower Field a very small chance to generate Indigo Petal tokens. Indigo Petals grants x1.1 Blue Pollen to all nearby players for 30 minutes and stack up to 5 times. You can hold up to 5 at a time.";
        end
    },
    Lumberjack = {
        Desc = function(p47) -- Line: 374, Name: Desc
            return "Grants x1.25 Capacity in the Pine Tree Forest, Bamboo Field, and Stump Field.";
        end
    },
    ["Stump Slime"] = {
        Desc = function(p48) -- Line: 380, Name: Desc
            return "Using Glue in the Stump Field grants an additonal 10% Goo for every Gifted Blue Bee Type in your hive.";
        end
    },
    ["Blue Loyalty"] = {
        Desc = function(p49) -- Line: 386, Name: Desc
            return "Multiplies Red and White Pollen by x0.75, but multiplies Blue pollen by x1.5.";
        end
    }
};

function v1.GetNodes() -- Line: 395
    -- upvalues: u50 (copy)
    return u50;
end;

function v1.Get(p51) -- Line: 399
    -- upvalues: u50 (copy)
    return u50[p51];
end;

return v1;