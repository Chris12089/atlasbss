-- Decompiled with Potassium's decompiler.

local u1 = false;
local u2 = nil;

return function() -- Line: 14, Name: get
    -- upvalues: u2 (ref), u1 (ref)
    if u2 then
        return u2;
    end;

    u2 = {
        Haste = {
            Description = "Grants +10% player movespeed for 20 seconds. Stacks up to 10 times.",
            UseCooldown = 4.5,
            TryCooldown = 4.5,
            Success = 0.3333333333333333,
            Collectible = {
                Buff = "Haste",
                Dur = 4,
                Tags = { "Battle" }
            }
        },
        ["Haste+"] = {
            Description = "Grants +200% player movespeed for 30 seconds.",
            UseCooldown = 60,
            TryCooldown = 30,
            Success = 0.25,
            Collectible = {
                Buff = "Haste+",
                Dur = 4
            }
        },
        Focus = {
            Description = "Grants +3% Critical Chance for 20 seconds. Stacks up to 10 times. Critical hits increase pollen and damage by 100%.",
            UseCooldown = 4.5,
            TryCooldown = 4.5,
            Success = 0.3333333333333333,
            Contexts = { "Gather", "Battle" },
            Collectible = {
                Dur = 4,
                Tags = { "Battle" },
                Buff = {
                    Dur = 20,
                    Stack = "Combo",
                    MaxCombo = 10,
                    StacksTracked = true,
                    SoundId = "rbxassetid://1629678616",
                    SoundPlaybackSpeed = 1.25,
                    BeeSparkles = true,
                    Color = Color3.fromRGB(40, 255, 9),
                    SparkleColor = Color3.fromRGB(40, 255, 9),
                    IconColor = Color3.fromRGB(20, 20, 20),
                    Mods = { {
                            Type = "CriticalChance",
                            Value = 0.03,
                            Op = "Add"
                        } }
                }
            }
        },
        Rage = {
            Context = "Battle",
            Description = "Grants your bees +1 Attack 45s. Stacks up to 4 times.",
            UseCooldown = 50,
            TryCooldown = 3,
            Success = 0.5,
            Collectible = {
                Buff = "Rage",
                Dur = 24,
                Tags = { "Red", "Red Ability", "Battle" }
            }
        },
        ["Rage+"] = {
            Context = "Battle",
            Description = "Grants your bees +2 attack for 30s.",
            UseCooldown = 60,
            TryCooldown = 15,
            Success = 1,
            Collectible = {
                Buff = "Rage+",
                Dur = 4,
                Tags = { "Battle" }
            }
        },
        ["Token Link"] = {
            Description = "Collects all other ability tokens, granting 25 Honey (+10 per lvl) per token collected.",
            UseCooldown = 5,
            TryCooldown = 5,
            Success = 0.3333333333333333,
            Collectible = {
                Type = "Token Link",
                Dur = 4,
                Tags = { "Battle" }
            },
            Contexts = { "Gather", "Battle" }
        },
        Beamstorm = {
            Description = "Fires 25 (+2 per lvl) beams from the sky which collect and double ALL pollen from flowers.\n\n• If Gifted, the pollen is instantly converted, and any White pollen collected is tripled instead.",
            UseCooldown = 20,
            TryCooldown = 10,
            Success = 0.3333333333333333,
            Collectible = {
                Type = "Beamstorm",
                Dur = 12
            },
            Contexts = { "Gather" }
        },
        Scratch = {
            Description = "Collects 7 (+1 per lvl) pollen from 3 lines of 4 flowers. If Gifted, Scratch always critical hits.",
            UseCooldown = 12,
            TryCooldown = 6,
            Success = 0.25,
            Collectible = {
                Type = "Scratch",
                SourcePart = true
            },
            Contexts = { "Gather" }
        },
        Fetch = {
            Description = "Creates a ball which collects tokens and pollen (increased by 100% + 15% per lvl) as you and Puppy Bee kick it to each other. Collection increases per kick. Combo hits to win Treats.",
            UseCooldown = 140,
            TryCooldown = 5,
            Success = 0.5,
            Collectible = {
                Type = "Fetch",
                Dur = 8
            },
            Contexts = { "Gather" }
        },
        ["Puppy Love"] = {
            Description = "Increases your bond with up to 10 nearby bees by 60 (+20 per lvl). Grants +10% Bee Movespeed and +50% Bee Gather Amount for 10 seconds (+1s per lvl).",
            UseCooldown = 80,
            TryCooldown = 10,
            Success = 0.2,
            Collectible = {
                Type = "Puppy Love",
                Dur = 8
            },
            Contexts = { "Gather", "Idle" }
        },
        ["Test Station"] = {
            Description = "test",
            UseCooldown = 60,
            TryCooldown = 5,
            Success = 0.2,
            Collectible = {
                Type = "Test Station",
                Dur = 8
            },
            Contexts = { "Gather" }
        },
        ["Pollen Mark"] = {
            UseCooldown = 20,
            TryCooldown = 5,
            Success = 0.25,
            Collectible = {
                Type = "Mark",
                Dur = 8,
                MarkParams = {
                    Buff = "Pollen Mark",
                    Radius = 14,
                    Count = 1,
                    Dur = 7,
                    DurPerLvl = 0.2
                },
                Tags = { "Mark" }
            },
            Contexts = { "Gather" },
            Description = "Marks a random area on the field for " .. 7 .. " seconds (+" .. 0.2 .. "s per lvl) that increases all pollen by 50% while you stand in it. Stacks up to 3 times."
        },
        ["Pollen Mark+"] = {
            UseCooldown = 20,
            TryCooldown = 5,
            Success = 0.25,
            Collectible = {
                Type = "Mark",
                Dur = 8,
                MarkParams = {
                    Buff = "Pollen Mark",
                    Radius = 18,
                    Count = 1,
                    Dur = 8,
                    DurPerLvl = 0.25
                },
                Tags = { "Pollen Mark", "Mark" }
            },
            Contexts = { "Gather" },
            Description = "Marks a large random area on the field for " .. 8 .. " seconds (+" .. 0.25 .. "s per lvl) that increases all pollen by 50% while you stand in it. Stacks up to 3 times."
        },
        ["Honey Mark"] = {
            UseCooldown = 20,
            TryCooldown = 5,
            Success = 0.25,
            Collectible = {
                Type = "Mark",
                Dur = 8,
                MarkParams = {
                    Buff = "Honey Mark",
                    Radius = 14,
                    Count = 1,
                    Dur = 7,
                    DurPerLvl = 0.2
                },
                Tags = { "Mark" }
            },
            Contexts = { "Gather" },
            Description = "Marks a random area on the field for " .. 7 .. " seconds (+" .. 0.2 .. "s per lvl) that grants 2 Conversion Links and x1.25 Convert Rate while you stand in it. Stacks up to 3 times."
        },
        ["Honey Mark+"] = {
            UseCooldown = 20,
            TryCooldown = 5,
            Success = 0.25,
            Collectible = {
                Type = "Mark",
                Dur = 8,
                MarkParams = {
                    Buff = "Honey Mark",
                    Radius = 18,
                    Count = 1,
                    Dur = 8,
                    DurPerLvl = 0.25
                },
                Tags = { "Mark", "Honey Mark" }
            },
            Contexts = { "Gather" },
            Description = "Marks a large random area on the field for " .. 8 .. " seconds (+" .. 0.25 .. "s per lvl) that grants 2 Conversion Links and x1.25 Convert Rate while you stand in it. Stacks up to 3 times."
        },
        ["Mark Surge"] = {
            Description = "Causes all your active Marks to collect 7 pollen (+10% per lvl) from all flowers in their radius. Extends the duration of your active Marks by 1s (+0.1s per lvl). Each Mark can perform up to 5 Surges.\n\n• When a Honey Mark or Festive Mark surges, the pollen is instantly converted.\n\n• When a Precise Mark surges, it always critical hits.",
            UseCooldown = 24,
            TryCooldown = 6,
            Success = 0.25,
            Collectible = {
                Type = "Mark Surge",
                Dur = 4,
                Tags = { "Mark" }
            },
            Contexts = { "Gather" }
        },
        ["Festive Mark"] = {
            StartWithFullCooldown = true,
            UseCooldown = 300,
            TryCooldown = 30,
            Success = 0.16666666666666666,
            Collectible = {
                Type = "Festive Mark",
                Dur = 16,
                Tags = { "Mark", "Festive Mark", "Red", "Red Ability" }
            },
            Contexts = { "Gather" },
            Description = "Marks a very large random area on the field for " .. 12 .. " seconds (+" .. 0.5 .. "s per lvl) that grants +10% Honey Per Pollen, x1.4 Bomb Pollen, x1.4 Red Bomb Pollen, 100% Instant Bomb Conversion, and 5 Conversion Links to all players who stand in it. While active, it summons Red Boosts and random gifts within its radius. Rarer gifts grow more likely with bee lvl, and certain gifts are only possible if the bee is Gifted. This mark can link with marks from all players."
        },
        Triangulate = {
            Description = "Draws a triangle between you, the bee, and the token. After 3s, it collects ability tokens and 10 pollen (+2 per lvl) from all flowers inside. All Marks within the triangle increase the pollen by 50%.\n\n• If the triangle contains a Pollen Mark, it gains x2 White pollen.\n\n• If the triangle contains a Honey Mark or Festive Mark, it gains 50% instant conversion.\n\n• If the triangle contains a Precise Mark, it always critical hits.",
            UseCooldown = 20,
            TryCooldown = 10,
            Success = 0.3333333333333333,
            Collectible = {
                Type = "Triangulate",
                Dur = 4
            },
            Contexts = { "Gather" }
        },
        ["Fuzz Bombs"] = {
            Description = "Spawns 2 (+1 every 5 lvls) fuzz balls that wander the field for 8 seconds. Catching them collects pollen and may pollinate nearby flowers. The amount of pollen collected scales with Buzz Bomb multipliers and bee lvl.",
            UseCooldown = 20,
            TryCooldown = 10,
            Success = 0.3333333333333333,
            Collectible = {
                Type = "Fuzz Bombs",
                Dur = 4
            },
            Contexts = { "Gather" }
        },
        ["Pollen Haze"] = {
            Description = "Summons a haze over the field for 30s that pollinates up to 30 random flowers every second, and improves flower growth rate. Bomb Tokens within the haze are automatically collected and may pollinate flowers. If there has been a Pollen Haze over the field within the last 3 minutes, this summons Fuzz Bombs instead.",
            UseCooldown = 75,
            TryCooldown = 15,
            Success = 0.16666666666666666,
            Collectible = {
                Type = "Pollen Haze",
                Dur = 8
            },
            Contexts = { "Gather" }
        },
        Inferno = {
            Description = "Summons a ring of 6 Flames, then summons 2 Fire Bees that last for 15s (+1s per lvl) with levels equal to 2 less than this bees level. If Gifted, each Fire Bee has a 10% (+1% per lvl) chance of being Gifted as well.",
            UseCooldown = 30,
            TryCooldown = 5,
            Success = 0.16666666666666666,
            Collectible = {
                Type = "Inferno",
                Dur = 4,
                Tags = { "Red", "Red Ability", "Battle" }
            },
            Contexts = { "Gather", "Battle" }
        },
        ["Flame Fuel"] = {
            Description = "For 15 seconds, tosses oil into any Flames that spawn, causing them to last 50% longer and instantly convert 50k pollen + 10% of your hive\'s total convert amount (+5% per Field Boost Stack).",
            UseCooldown = 45,
            TryCooldown = 15,
            Success = 0.3333333333333333,
            Contexts = { "Gather", "Battle" },
            Collectible = {
                Dur = 8,
                Buff = {
                    Dur = 15,
                    Stack = "Refresh",
                    BeeSparkles = true,
                    SoundId = "rbxassetid://4528223589",
                    SoundPlaybackSpeed = 1,
                    SoundVolume = 1,
                    Icon = "http://www.roblox.com/asset/?id=4528208186",
                    Color = Color3.fromRGB(183, 42, 24),
                    SparkleColor = Color3.fromRGB(183, 42, 24),
                    IconColor = Color3.fromRGB(20, 20, 20),
                    Mods = { {
                            Type = "FlameDurationMultiplier",
                            Value = 1.5,
                            Op = "Mul"
                        }, {
                            Type = "FlameGlobs",
                            Value = 1,
                            Op = "Add"
                        } }
                },
                Tags = { "Gather", "Battle", "Red", "Red Ability" }
            }
        },
        ["Summon Frog"] = {
            Description = "Summons a frog that lasts for 20s (+2s per lvl). Frogs create Bubbles when they hop and use their tongues to collect tokens. They also attack nearby enemies with attack equal to 5x this bee\'s attack.\n\n• If Gifted, this has a 10% (+2% per lvl) chance to summon a Gifted Frog instead, which has increased tongue range, Token gathering and attack speed, 50% more attack, has a chance to summon Gold Bubbles, and can hit Balloons with its tongue to convert pollen to Honey Tokens.",
            UseCooldown = 50,
            TryCooldown = 10,
            Success = 0.25,
            Collectible = {
                Type = "Summon Frog",
                Dur = 8,
                Tags = { "Blue", "Blue Ability", "Battle" }
            },
            Contexts = { "Gather", "Battle" }
        },
        ["Inflate Balloons"] = {
            Description = "Increases the pollen in Balloons on your field by 5% (+0.01% per lvl), then spawns a Blue Balloon for 20s (+2s per lvl) with capacity that scales with your capacity and the bee\'s level.\n\n• Pollen collected from flowers near the balloon is added to the balloon instead of your container. Upon filling up or timing out, the balloon floats back to your hive. Converting from a balloon at your hive grants bonus Capacity and Honey at Hive for 1 hour.\n\n• Standing near a balloon grants a bonus to Pollen and Honey from Tokens which stacks up to 10 times. Balloon capacity and inflation scales with number of field boosts. \n\n• If Gifted, this has a 5% chance (+0.5% per lvl, doubled when the field is boosted) to summon a Gold Balloon instead, which has x2 capacity and an additional x1.25 pollen.",
            UseCooldown = 28,
            TryCooldown = 8,
            Success = 0.25,
            Collectible = {
                Type = "Blue Balloon",
                Dur = 4,
                Tags = { "Balloon", "Blue", "Blue Ability" }
            },
            Contexts = { "Gather" }
        },
        ["Surprise Party"] = {
            Description = "Summons a Gold Balloon (+1 every 5 lvls) for all players, then causes all Balloons to spawn random ability tokens for a few seconds. Gold Balloons gain bonus pollen (increases with bee lvl) and transform nearby Bubbles into Gold Bubbles, which are Instantly Converted and gain x2 Pollen (+100% per Field Boost Stack), and have a 10% chance to spawn a Honey Token equal the amount collected. If you have triggered a Surprise Party within the last 8 minutes, performs \"Inflate Balloons\" instead (always spawns a Gold Balloon).",
            StartWithFullCooldown = true,
            UseCooldown = 360,
            TryCooldown = 15,
            Success = 0.125,
            Contexts = { "Gather" },
            Collectible = {
                Type = "Surprise Party",
                Dur = 24,
                Tags = { "Balloon", "Blue", "Blue Ability" }
            }
        },
        ["Target Practice"] = {
            Description = "Causes the bee to fly into the air and project 3 targets on the field for a few seconds. Running on a target activates it.\n\n• When all 3 targets are activated, this collects all ability tokens and grants a stack of Precision, which grants +2% Super-Crit chance for 60s and stacks up to 10 times. Super-Crits can only occur for Critical hits, and gain x2 power and 100% instant conversion.\n\n• After a few seconds, any target activated will generate a Focus token and be shot, collecting pollen equal to double this bee\'s attack (+10% per lvl) from 29 flowers. With Flame Heat, the shots gain up to x4 Pollen and up to 50% instant conversion. Any unactivated target spawns a Red Boost token instead.\n\n• If you are shot while standing on a target, this collects all ability tokens and consumes your Flame Heat to instantly convert Pollen in your bag, with half turning into Honey Tokens. The amount converted is equal to 50% of your Convert Total + 10x this bee\'s convert amount, and scales up to x10 with the Flame Heat consumed and up to x3 with your current field\'s boost stacks.\n\n• If Gifted: When only the farthest target is activated, it will summon a Precise Mark which grants +7% Critical Chance and Super-Crit Chance and stacks up to 3 times.",
            UseCooldown = 24,
            TryCooldown = 6,
            Success = 0.25,
            Collectible = {
                Type = "Target Practice",
                Dur = 8,
                Tags = { "Battle", "Red", "Red Ability" }
            },
            Contexts = { "Battle", "Gather" }
        },
        Glitch = {
            Description = "Corrupts the field you\'re in for 20s (+1s per lvl), granting collected Ability Tokens a chance to be duplicated (or \"Duped\").\n\n• Duped Tokens hover over the field for a duration equal to the lifespan of the original Ability Token x2 (+5% per Digital Bee lvl). <stroke color=\"#29241d\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">Standing beneath</font></stroke> a Duped Token for 1s causes it to activate.\n\n• Increasing a field\'s Corruption increases the chance for abilities to be duplicated and boosts the pollen collection and instant conversion of Duped Abilities. <stroke color=\"#29241d\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">Enhancing Digital Bee with Drives causes this ability to grant more Corruption</font></stroke>: Colored Drives increase Corruption of fields with matching flowers while Glitched Drives increase Corruption of all fields.\n\n• While this is active, Digital Bee will occasionally spawn <stroke color=\"#29241d\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">☺ tokens</font></stroke>. Activating a ☺ token temporarily increases the field\'s Corruption, causes all Duped Tokens to be activated, hacks a nearby non-boss enemy, and collects pollen equal to 50% of Digital Bee\'s gather amount (boosted by +50% per Duped Token activated) from a random arrangement of flowers, with 50% being instantly converted. The flowers collected are stamped for 10s, granting them a x2 pollen multiplier. The frequency of ☺ tokens increases with the number of Glitched Drives Digital Bee has been enhanced with.",
            UseCooldown = 60,
            TryCooldown = 10,
            Success = 0.3333333333333333,
            Contexts = { "Gather", "Battle" },
            Collectible = {
                Undupeable = true,
                Type = "Glitch",
                Dur = 12,
                Tags = { "Battle" }
            }
        },
        ["Mind Hack"] = {
            Description = "Hacks the minds of up to 3 nearby enemies (+1 every 3 lvls), stunning them for 3s (+0.1s per lvl). While hacked, the enemies take 25% more damage (+0.1% per Glitched Drive Digital Bee has been enhanced with). Hacking is only half as effective against bosses.\n\n• If in a field, this spawns a ☺ token as well.",
            StartWithFullCooldown = true,
            UseCooldown = 90,
            TryCooldown = 2,
            Success = 0.3333333333333333,
            Contexts = { "Battle" },
            Collectible = {
                Undupeable = true,
                Type = "Mind Hack",
                Dur = 16,
                Tags = { "Battle" }
            }
        },
        ["Map Corruption"] = {
            Description = "Digital Bee corrupts a random field by a small amount for all players in the server for 3 minutes (+15s per lvl). The amount of Corruption is increased by the number of Drives Digital Bee has been enhanced with.\n\n• Fields with more flowers matching the color of the most recent colored Drive you\'ve used are more likely to be selected. If your most recent Drive is a Glitched Drive, the field is completely random but gains 25% more Corruption.",
            StartWithFullCooldown = true,
            UseCooldown = 360,
            TryCooldown = 15,
            Success = 0.125,
            Contexts = { "Gather" },
            Collectible = {
                Undupeable = true,
                Type = "Map Corruption",
                Dur = 24,
                Tags = { "Battle" }
            }
        },
        ["Smile Token"] = {
            Description = "",
            StartWithFullCooldown = true,
            UseCooldown = 360,
            TryCooldown = 15,
            Success = 0,
            Contexts = { "Gather", "Bather" },
            Collectible = {
                Undupeable = true,
                Unlinkable = true,
                Type = "Smile Token",
                Dur = 4,
                Tags = { "Battle" }
            }
        },
        Impale = {
            Description = "Summons spikes (1 per lvl) to damage enemies equal to 5% of their current health (Increased by attack. Damage reduced past 1000.). Creates a honey token per enemy hit. Multiple spikes on the same target deal less damage.\n\n• If Gifted, the spikes have +1 level of accuracy.",
            UseCooldown = 30,
            TryCooldown = 1,
            Success = 1,
            Collectible = {
                Type = "Impale",
                Dur = 24,
                Tags = { "Blue", "Blue Ability", "Battle" }
            },
            Contexts = { "Battle" }
        },
        Glob = {
            Description = "Covers 49 surrounding flowers in goo. If Gifted, covers 81 flowers instead.",
            UseCooldown = 6,
            TryCooldown = 3,
            Success = 0.3333333333333333,
            Collectible = {
                Type = "Glob",
                Stamp = "Circle4",
                Dur = 4,
                Tags = { "Gummy Ability" }
            },
            Contexts = { "Gather" }
        },
        ["Gumdrop Barrage"] = {
            Description = "Launches gumdrops in a large area, covering the field in goo. Flowers covered in goo grant bonus Honey that increases with the size of the goo puddle.",
            UseCooldown = 9,
            TryCooldown = 4,
            Success = 0.25,
            Collectible = {
                Type = "Gummy Storm",
                Dur = 4,
                Tags = { "Gummy Ability" }
            },
            Contexts = { "Gather" }
        },
        ["Honey Gift"] = {
            Description = "Sometimes spawns a Honey Token worth 100 honey. The amount of honey increases exponentially with bee level.",
            StartWithFullCooldown = true,
            UseCooldown = 120,
            TryCooldown = 60,
            Success = 0.25,
            Collectible = {
                ItemMultiplyByBeeLevel = true,
                Dur = 10,
                Item = {
                    Category = "Honey",
                    Amount = 100,
                    Source = "Honey Gift"
                },
                Tags = { "Honey", "Honey Gift" }
            }
        },
        ["Honey Gift+"] = {
            Description = "Sometimes spawns a Honey Token worth 250 honey. The amount of honey increases exponentially with bee level.",
            StartWithFullCooldown = true,
            UseCooldown = 120,
            TryCooldown = 60,
            Success = 0.25,
            Collectible = {
                ItemMultiplyByBeeLevel = true,
                Dur = 10,
                Item = {
                    Category = "Honey",
                    Amount = 250,
                    Source = "Honey Gift+"
                },
                Tags = { "Honey Gift", "Honey" }
            }
        },
        ["Honey Gift++"] = {
            Description = "Sometimes gives you a token worth 100,000 Honey per lvl.",
            StartWithFullCooldown = true,
            UseCooldown = 120,
            TryCooldown = 60,
            Success = 0.25,
            Collectible = {
                ItemMultiplyByBeeLevel = true,
                Dur = 10,
                Item = {
                    Category = "Honey",
                    Amount = 100000,
                    Source = "Honey Gift+"
                },
                Tags = { "Honey Gift", "Honey" }
            }
        },
        ["Blueberry Gift"] = {
            Description = "Sometimes gives you a Blueberry (+1 Blueberry per lvl).",
            StartWithFullCooldown = true,
            UseCooldown = 120,
            TryCooldown = 60,
            Success = 0.25,
            Collectible = {
                ItemMultiplyByBeeLevel = true,
                Dur = 10,
                Item = {
                    Category = "Eggs",
                    Type = "Blueberry Gift",
                    Amount = 1,
                    Source = "Blueberry Gift"
                },
                Tags = { "Blueberry Gift", "Blueberry" }
            }
        },
        ["Pollen Boost"] = {
            Description = "",
            Context = "Gather",
            UseCooldown = 20,
            TryCooldown = 10,
            Success = 0.3333333333333333,
            Collectible = {
                Buff = "Pollen Boost",
                Dur = 4,
                Tags = { "Boost" }
            }
        },
        ["Red Boost"] = {
            Description = "Grants +20% pollen from Red flowers for 15s.  Stacks up to 10 times.",
            Context = "Gather",
            UseCooldown = 4.5,
            TryCooldown = 4.5,
            Success = 0.3333333333333333,
            Collectible = {
                Buff = "Red Boost",
                Dur = 4,
                Tags = { "Boost", "Red", "Red Ability" }
            }
        },
        ["Blue Boost"] = {
            Description = "Grants +20% pollen from Blue flowers for 15s. Stacks up to 10 times.",
            Context = "Gather",
            UseCooldown = 4.5,
            TryCooldown = 4.5,
            Success = 0.3333333333333333,
            Collectible = {
                Buff = "Blue Boost",
                Dur = 4,
                Tags = { "Boost", "Blue", "Blue Ability" }
            }
        },
        ["White Boost"] = {
            Description = "Grants +20% pollen from White flowers for 15s. Stacks up to 10 times.",
            Context = "Gather",
            UseCooldown = 4.5,
            TryCooldown = 4.5,
            Success = 0.3333333333333333,
            Collectible = {
                Buff = "White Boost",
                Dur = 4,
                Tags = { "Boost", "White", "White Ability" }
            }
        },
        Inspire = {
            Description = "Grants +100% pollen for 5s. Stacks up to 50 times.",
            Context = "Gather",
            UseCooldown = 60,
            TryCooldown = 5,
            Success = 0.01,
            Collectible = {
                Type = "Inspire",
                Dur = 8
            }
        },
        ["Baby Love"] = {
            Description = "Grants x2 pollen and +50% Loot Luck for 30 seconds. Loot Luck increases your chance of obtaining prizes from defeating enemies.",
            UseCooldown = 60,
            TryCooldown = 5,
            Success = 0.1111111111111111,
            Contexts = { "Gather", "Idle", "Battle" },
            Collectible = {
                Buff = "Baby Love",
                Dur = 8,
                Tags = { "Battle" }
            }
        },
        Melody = {
            Description = "Grants +100% Critical Power for 30 seconds. Critical Power increases the pollen and damage of critical hits.",
            UseCooldown = 45,
            TryCooldown = 15,
            Success = 0.3333333333333333,
            Contexts = { "Gather", "Battle" },
            Collectible = {
                Dur = 8,
                Buff = {
                    Dur = 30,
                    Stack = "Refresh",
                    BeeSparkles = true,
                    SoundId = "rbxassetid://1676100990",
                    SoundPlaybackSpeed = 1,
                    SoundVolume = 1.25,
                    Icon = "http://www.roblox.com/asset/?id=253828517",
                    Color = Color3.fromRGB(240, 240, 240),
                    SparkleColor = Color3.fromRGB(20, 20, 20),
                    IconColor = Color3.fromRGB(20, 20, 20),
                    Mods = { {
                            Type = "CriticalPower",
                            Value = 1,
                            Op = "Add"
                        } }
                },
                Tags = { "Battle" }
            }
        },
        ["Tabby Love"] = {
            Description = "Permanently grants Tabby Bee +1% Gather Amount, Convert Amount, and pollen from Scratch. Stacks up to 1,000 times.\n\n• If at max stacks, Tabby Love grants +1% Critical Chance and +25% Critical Power for 20 seconds (+2s per lvl). If Gifted, grants +1% Super-Crit Chance as well.",
            StartWithFullCooldown = true,
            UseCooldown = 120,
            TryCooldown = 60,
            Success = 0.2,
            Contexts = { "Gather", "Battle" },
            Collectible = {
                Dur = 16,
                Buff = {
                    Stack = "Combo",
                    MaxCombo = 1000,
                    ConstantSoundSpeed = true,
                    SoundId = "rbxassetid://1726028228",
                    SoundPlaybackSpeed = 0.9,
                    SoundVolume = 1.5,
                    Icon = "rbxassetid://1753904608",
                    Color = Color3.fromRGB(249, 157, 39),
                    SparkleColor = Color3.fromRGB(249, 157, 39),
                    IconColor = Color3.fromRGB(0, 0, 0),
                    Mods = { {
                            Type = "TabbyPower",
                            Value = 0.01,
                            Op = "Add"
                        } }
                },

                OnCollect = function(p3, p4) -- Line: 1385, Name: OnCollect
                    return require(game.ServerStorage.TabbyLoveActivate)(p3, p4);
                end
            }
        },
        ["Blue Pulse"] = {
            Description = "Fires a pulse thats hops between your Blue Bees, collecting pollen around them (+10% per lvl). Power increases with each hop. If you own Crimson Bee, fires a Red Pulse as well.\n\n• If Gifted, the pulse also causes bees to instantly convert Pollen equal to 25% of their Convert Amount when it hops to them (+25% per Field Boost stack).",
            StartWithFullCooldown = true,
            UseCooldown = 12,
            TryCooldown = 6,
            Success = 0.25,
            Contexts = { "Gather" },
            Collectible = {
                Type = "Pulse",
                ColorType = "Blue",
                Dur = 12,
                Tags = { "Blue", "Blue Ability" }
            }
        },
        ["Red Pulse"] = {
            Description = "Fires a pulse thats hops between your Red Bees, collecting pollen around them (+10% per lvl). Power increase with each hop. If you own Cobalt Bee, fires a Blue Pulse as well.\n\n• If Gifted, the pulse also causes bees to instantly convert Pollen equal to 25% of their Convert Amount when it hops to them (+25% per Field Boost stack).",
            StartWithFullCooldown = true,
            UseCooldown = 12,
            TryCooldown = 6,
            Success = 0.25,
            Contexts = { "Gather" },
            Collectible = {
                Type = "Pulse",
                ColorType = "Red",
                Dur = 12,
                Tags = { "Red", "Red Ability" }
            }
        },
        ["Blue Bomb Sync"] = {
            Description = "Grants +10% Blue Pollen and Instant Blue Conversion and allows Blue Bombs to collect from White flowers for 30s. If Red Bomb Sync is active, applies to Red flowers as well.",
            StartWithFullCooldown = true,
            UseCooldown = 30,
            TryCooldown = 15,
            Success = 0.3333333333333333,
            Contexts = { "Gather" },
            Collectible = {
                Dur = 24,
                Buff = {
                    Dur = 30,
                    Stack = "Refresh",
                    BeeSparkles = true,
                    SoundId = "rbxassetid://1874648740",
                    SoundPlaybackSpeed = 1,
                    SoundVolume = 1.2,
                    Color = Color3.fromRGB(5, 5, 5),
                    SparkleColor = Color3.fromRGB(0, 33, 251),
                    Icon = script.BlueBombSyncDecal.Texture,
                    IconColor = Color3.fromRGB(255, 255, 255),
                    Mods = { {
                            Type = "PollenBonus",
                            Value = 0.1,
                            Op = "Add",
                            Params = {
                                Color = "Blue"
                            }
                        }, {
                            Type = "PollenConversion",
                            Value = 0.1,
                            Op = "Add",
                            Params = {
                                Color = "Blue"
                            }
                        }, {
                            Type = "BombColorSync",
                            Value = 1,
                            Op = "Add",
                            Params = {
                                Color = "Blue"
                            }
                        } }
                },
                Tags = { "Blue", "Blue Ability" }
            }
        },
        ["Red Bomb Sync"] = {
            Description = "Grants +10% Red Pollen and Instant Red Conversion and allows Red Bombs to collect from White flowers for 30s. If Blue Bomb Sync is active, applies to Blue flowers as well.",
            StartWithFullCooldown = true,
            UseCooldown = 30,
            TryCooldown = 15,
            Success = 0.3333333333333333,
            Contexts = { "Gather" },
            Collectible = {
                Dur = 24,
                Buff = {
                    Dur = 30,
                    Stack = "Refresh",
                    BeeSparkles = true,
                    SoundId = "rbxassetid://1874648740",
                    SoundPlaybackSpeed = 1,
                    SoundVolume = 1.2,
                    Color = Color3.fromRGB(5, 5, 5),
                    SparkleColor = Color3.fromRGB(250, 0, 0),
                    Icon = script.RedBombSyncDecal.Texture,
                    IconColor = Color3.fromRGB(255, 255, 255),
                    Mods = { {
                            Type = "PollenBonus",
                            Value = 0.1,
                            Op = "Add",
                            Params = {
                                Color = "Red"
                            }
                        }, {
                            Type = "PollenConversion",
                            Value = 0.1,
                            Op = "Add",
                            Params = {
                                Color = "Red"
                            }
                        }, {
                            Type = "BombColorSync",
                            Value = 1,
                            Op = "Add",
                            Params = {
                                Color = "Red"
                            }
                        } }
                },
                Tags = { "Red", "Red Ability" }
            }
        },
        ["Festive Gift"] = {
            Description = "Grants random gifts including treats, honey, and \"Festive Blessing\" to all players on the server. Gifts are improved with lvl. If Gifted, can grant rarer gifts and \"Beesmas Cheer\".",
            StartWithFullCooldown = true,
            UseCooldown = 480,
            TryCooldown = 30,
            Success = 0.125,
            Contexts = { "Gather" },
            Collectible = {
                Type = "Festive Gift",
                Dur = 24
            }
        },
        Tornado = {
            Description = "Spends your Haste stacks to summon a Tornado which damages enemies and collects Tokens and Pollen. Lifespan, speed, and damage are increased by number of Haste stacks spent and bee level.",
            RequireField = true,
            StartWithFullCooldown = true,
            UseCooldown = 80,
            TryCooldown = 10,
            Success = 0.3333333333333333,
            Contexts = { "Gather", "Battle" },
            Collectible = {
                Type = "Tornado",
                Dur = 24,
                Tags = { "Battle" }
            }
        },
        ["Rain Cloud"] = {
            Description = "Summons a Cloud in a different field which lasts for 60s (+10s per lvl). Clouds make flowers grow and grant +25% Pollen and +10% Unique Instant Conversion to nearby players.",
            UseCooldown = 45,
            TryCooldown = 20,
            Success = 0.5,
            Contexts = { "Gather" },
            Collectible = {
                Type = "Rain Call",
                Dur = 24
            }
        },
        ["Buzz Bomb"] = {
            Context = "Gather",
            UseCooldown = 8,
            TryCooldown = 4,
            Success = 0.25,
            Description = "Collects " .. 7 .. " pollen from 13 surrounding flowers (+10% pollen per lvl). Combo with other bombs to increase power.",
            Collectible = {
                Dur = 4,
                Bomb = {
                    Color = "Buzz",
                    Stamp = "Circle2",
                    Powers = {
                        Red = 7,
                        White = 7,
                        Blue = 7
                    }
                },
                Tags = { "Bomb", "Buzz Bomb" }
            }
        },
        ["Blue Bomb"] = {
            Context = "Gather",
            UseCooldown = 8,
            TryCooldown = 4,
            Success = 0.25,
            Description = "Collects " .. 10 .. " pollen from 13 surrounding Blue flowers (+10% pollen per lvl). Combo with other bombs to increase power.",
            Collectible = {
                Dur = 4,
                Bomb = {
                    Color = "Blue",
                    Stamp = "Circle2",
                    Powers = {
                        Red = 0,
                        White = 0,
                        Blue = 10
                    }
                },
                Tags = { "Bomb", "Blue", "Blue Ability" }
            }
        },
        ["Red Bomb"] = {
            Context = "Gather",
            UseCooldown = 8,
            TryCooldown = 4,
            Success = 0.25,
            Description = "Collects " .. 10 .. " pollen from 13 surrounding Red flowers (+10% pollen per lvl). Combo with other bombs to increase power.",
            Collectible = {
                Dur = 4,
                Bomb = {
                    Color = "Red",
                    Stamp = "Circle2",
                    Powers = {
                        Red = 10,
                        White = 0,
                        Blue = 0
                    }
                },
                Tags = { "Bomb", "Red", "Red Ability" }
            }
        },
        ["Buzz Bomb+"] = {
            Context = "Gather",
            UseCooldown = 8,
            TryCooldown = 4,
            Success = 0.25,
            Description = "Collects " .. 7 .. " pollen from 29 surrounding flowers (+10% pollen per lvl). Combo with other bombs to increase power.",
            Collectible = {
                Dur = 4,
                Bomb = {
                    Color = "Buzz",
                    Plus = true,
                    Stamp = "Circle3",
                    Powers = {
                        Red = 7,
                        White = 7,
                        Blue = 7
                    }
                },
                Tags = { "Bomb", "Buzz Bomb" }
            }
        },
        ["Blue Bomb+"] = {
            Context = "Gather",
            UseCooldown = 8,
            TryCooldown = 4,
            Success = 0.25,
            Description = "Collects " .. 10 .. " pollen from 29 surrounding Blue flowers (+10% pollen per lvl). Combo with other bombs to increase power.",
            Collectible = {
                Dur = 4,
                Bomb = {
                    Color = "Blue",
                    Plus = true,
                    Stamp = "Circle3",
                    Powers = {
                        Red = 0,
                        White = 0,
                        Blue = 10
                    }
                },
                Tags = { "Bomb", "Blue Bomb", "Blue", "Blue Ability" }
            }
        },
        ["Red Bomb+"] = {
            Context = "Gather",
            UseCooldown = 8,
            TryCooldown = 4,
            Success = 0.25,
            Description = "Collects " .. 10 .. " pollen from 29 surrounding Red flowers (+10% pollen per lvl). Combo with other bombs to increase power.",
            Collectible = {
                Dur = 4,
                Bomb = {
                    Color = "Red",
                    Plus = true,
                    Stamp = "Circle3",
                    Powers = {
                        Red = 10,
                        White = 0,
                        Blue = 0
                    }
                },
                Tags = { "Bomb", "Red Bomb", "Red", "Red Ability" }
            }
        },
        ["Bear Morph"] = {
            Description = "Transforms you into a random bear! Grants x2 pollen and boosts speed and jump power. If Gifted, has a 20% chance to transform you into a rare bear that gives special boosts.",
            UseCooldown = 45,
            TryCooldown = 15,
            Success = 0.5,

            Collectible = function(p5) -- Line: 1856, Name: Collectible
                if not p5 then
                    return {
                        Buff = "Black Bear Morph",
                        Dur = 15
                    };
                end;

                local v6 = require(game.ReplicatedStorage.BeeStats).HasTrait(p5.File, "Gifted") and math.random() < 0.2 and { {
                        Buff = "Mother Bear Morph",
                        Dur = 15
                    }, {
                        Buff = "Science Bear Morph",
                        Dur = 15
                    } } or { {
                        Buff = "Brown Bear Morph",
                        Dur = 15
                    }, {
                        Buff = "Polar Bear Morph",
                        Dur = 15
                    }, {
                        Buff = "Panda Bear Morph",
                        Dur = 15
                    }, {
                        Buff = "Black Bear Morph",
                        Dur = 15
                    } };

                return v6[math.random(#v6)];
            end
        },
        Bond = {
            Description = "Increases the Bond level of the bee by 1.",
            StartWithFullCooldown = true,
            HideInfo = true,
            UseCooldown = 1,
            TryCooldown = 1,
            Success = 1,
            Contexts = { "Gather" },
            Collectible = {
                Type = "BondToken",
                Dur = 16
            }
        },
        Bond = {
            Description = "Increases the Bond level of the bee by 1.",
            StartWithFullCooldown = true,
            HideInfo = true,
            UseCooldown = 1,
            TryCooldown = 1,
            Success = 1,
            Contexts = { "Gather" },
            Collectible = {
                Type = "BondToken",
                Dur = 16
            }
        },
        ["Snowglobe Shake"] = {
            Description = "Sends a cool, soothing breeze to all players on the server. This gives the same buff as the \"Snowflake\" item, which grants x1.25 Capacity and other minor boosts for 20s. Duration stacks up to 15 minutes, and the boosts increase with each stack.",
            StartWithFullCooldown = true,
            UseCooldown = 300,
            TryCooldown = 30,
            Success = 0.16666666666666666,
            Collectible = {
                Type = "Snowglobe Shake",
                Dur = 8
            }
        },
        ["Reindeer Fetch"] = {
            Description = "Enhances Puppy Bee\'s \"Fetch\" ability. Puppy\'s ball will glow bright red, and every 3rd time Puppy hits it you\'ll receive \"Reindeer Guidance\", which grants x1.01 Capacity for 15 minutes and stacks up to 10 times. Additionally, the ball has a small chance to spawn Gingerbread Bears at high combos (max 1 per day). The chance is increased during Beesmas Events.",
            StartWithFullCooldown = true,
            UseCooldown = 31104000,
            TryCooldown = 31104000,
            Success = 0,
            Collectible = {
                Type = "Snowglobe Shake",
                Dur = 8
            }
        }
    };

    for i, v in pairs(u2) do
        if v.LuckDependent then
            v.Description = v.Description .. " Luck increases the frequency of this ability.";
        end;

        if v.Collectible then
            local Collectible = v.Collectible;

            if typeof(Collectible) ~= "function" then
                if not Collectible.Tags then
                    Collectible.Tags = {};
                end;

                table.insert(Collectible.Tags, "Ability");
                table.insert(Collectible.Tags, i);
            end;
        end;
    end;

    if not u1 then
        u1 = true;
        local Buffs = require(game.ReplicatedStorage.Buffs);

        for i, v in pairs(u2) do
            if v.Collectible then
                local Collectible = v.Collectible;

                if typeof(Collectible) ~= "function" then
                    local Buff = Collectible.Buff;

                    if Buff and type(Buff) ~= "string" then
                        if not Buff.Name then
                            Buff.Name = i;
                        end;

                        Buffs.AddType(Buff);
                        Collectible.Buff = i;
                    end;
                end;
            end;
        end;
    end;

    return u2;
end;