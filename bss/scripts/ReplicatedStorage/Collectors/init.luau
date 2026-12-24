-- Decompiled with Potassium's decompiler.

local u1 = {};
local PlaceInfo = require(game.ReplicatedFirst.PlaceInfo);
local u17 = {
    Scooper = {
        Description = "Collects 2 pollen from 2 patches in front of you in 0.8 seconds.",
        Cost = 0,
        Cooldown = 0.8,
        Stamp = "Line2",
        Power = 2
    },
    Rake = {
        Description = "Collects 2 pollen from 3 patches in front of you in 0.7 seconds.",
        Cost = 800,
        Cooldown = 0.7,
        Stamp = "Line3",
        Power = 2
    },
    Clippers = {
        Description = "Collects 9 pollen from the patch in front of you in 0.6 seconds.",
        Cost = 2200,
        Cooldown = 0.6,
        Stamp = "PointOffset1",
        Power = 9
    },
    Magnet = {
        Description = "Collects 2 pollen from 9 surrounding patches in 0.8 seconds.",
        Cost = 5500,
        Cooldown = 0.8,
        Stamp = "Square3",
        Power = 2
    },
    Vacuum = {
        Description = "Collects 2 pollen from 13 surrounding patches in 0.8 second.",
        Cost = 14000,
        Cooldown = 0.8,
        Stamp = "Circle2",
        Power = 2
    },
    ["Super-Scooper"] = {
        Description = "Collects 4 pollen from the 5 patches in front of you in 0.5 seconds.",
        Cost = 40000,
        Cooldown = 0.5,
        Stamp = "Line5",
        Power = 4,
        StickerFieldChances = {
            All = 12,
            ["Hub Field"] = 4,
            ["Clover Field"] = 2
        }
    },
    Pulsar = {
        Description = "Collects 2 pollen from 29 surrounding patches in 1 second.",
        Cost = 125000,
        Cooldown = 1,
        Stamp = "Circle3",
        Power = 2
    },
    ["Electro-Magnet"] = {
        Description = "Collects 4 pollen from 9 surrounding patches in 0.5 seconds.",
        Cost = 300000,
        Cooldown = 0.5,
        Stamp = "Square3",
        Power = 4
    },
    Scissors = {
        Description = "Collects ALL pollen from patch in front of you in 0.5 seconds.",
        Cost = 850000,
        Cooldown = 0.5,
        Stamp = "PointOffset1",
        Power = 1000
    },
    ["Honey Dipper"] = {
        Description = "Collects 2 pollen from 49 surrounding patches in 0.9 seconds.",
        Cost = 1500000,
        Cooldown = 0.9,
        Stamp = "Circle4",
        Power = 2
    },
    Scythe = {
        Description = "Collects 7 pollen from a line 7 patches in 0.47 seconds. Collects x2 from Red flowers. Every 20th swing spawns a Flame.",
        Cost = 3500000,
        Cooldown = 0.47,
        Stamp = "Line7",
        Powers = {
            Red = 14,
            White = 7,
            Blue = 7
        },
        CycleEffects = {
            { 20, function(p2) -- Line: 154
                    local CFrame = require(game.ServerStorage.PlayerTools).GetCFrame(p2);

                    if not CFrame then
                        return;
                    end;

                    local v3 = {
                        Type = "FlameSpire",
                        Volume = 0.5,
                        Player = p2,
                        Pos = CFrame.Position + Vector3.new(0, -2, 0) + CFrame.LookVector * 10
                    };
                    require(game.ServerStorage.GameEffectsServer).Run(v3);
                end }
        }
    },
    ["Bubble Wand"] = {
        Description = "Collects 6 pollen from 16 patches in 0.75 seconds. Collects x2 from Blue flowers. Every 10th swing spawns a Bubble somewhere on the field.",
        Cost = 3500000,
        Cooldown = 0.75,
        Stamp = "Ring3",
        Powers = {
            Red = 6,
            White = 6,
            Blue = 12
        },
        CycleEffects = {
            { 10, function(p4) -- Line: 203
                    local v5 = require(game.ServerStorage.PlayerTools).PlayerToFlowerZone(p4);

                    if v5 then
                        local v6 = v5.RandomFlower(2, 2).Pos + Vector3.new(0, 3, 0);
                        require(game.ServerStorage.GameEffectsServer).Run({
                            Type = "Bubble",
                            Player = p4,
                            Pos = v6
                        });
                    end;
                end }
        }
    },
    ["Sticker-Seeker"] = {
        Description = "Collects 10 pollen from 13 patches in 1 second. Has a chance to find Stickers in fields, and unlocks the Sticker-Seeker quests!",
        Cost = 7000000,
        Cooldown = 1,
        Stamp = "Circle2",
        LookDirProjection = 10,
        Ingredients = { { "Glue", 1 }, { "Oil", 1 }, { "SoftWax", 5 }, { "Neonberry", 5 }, { "Micro-Converter", 10 } },
        Powers = {
            Red = 10,
            White = 10,
            Blue = 10
        },

        OnClientEquip = function() -- Line: 263, Name: OnClientEquip
            print("sticker-seeker equip: Show seeker stickers");
            require(game.ReplicatedStorage.Stickers.HiddenStickers).ShowSeekerStickers();
        end,

        OnClientUnequip = function() -- Line: 272, Name: OnClientUnequip
            print("sticker-seeker unequip: Hide seeker stickers");
            require(game.ReplicatedStorage.Stickers.HiddenStickers).HideSeekerStickers();
        end
    },
    ["Golden Rake"] = {
        Description = "Collects 7 pollen from 4 lines of 4 patches in 0.6 seconds.\n\nEvery 5th scoop is supercharged to reach farther and collect more!",
        Cost = 20000000,
        Cooldown = 0.6,
        Stamp = "Bow Rake",
        Power = 7,
        CycleEffects = {
            { 5, function(p7) -- Line: 301
                    require(game.ReplicatedStorage.GameEffects).PlayerRun(p7, {
                        Type = "GoldenRakeAbility"
                    });
                end }
        }
    },
    ["Spark Staff"] = {
        Description = "Collects ALL pollen from the 3 tallest nearby flowers in 0.5 seconds and increases it by 20%.",
        Cost = 60000000,
        Cooldown = 0.5,
        Stamp = "Point",
        Power = 0,
        Multipliers = {
            Red = 1.2,
            Blue = 1.2,
            White = 1.2
        },
        CycleEffects = {
            { 1, function(p8) -- Line: 337
                    require(game.ReplicatedStorage.GameEffects).PlayerRun(p8, {
                        Type = "SparkStaffAbility"
                    });
                end }
        }
    },
    ["Porcelain Dipper"] = {
        Description = "Collects 3 pollen from 49 patches in 0.7s, increasing white pollen by 50%.\n\nEvery 10th scoop summons a pillar of light that collects massive pollen!",
        Cost = 150000000,
        Cooldown = 0.7,
        Stamp = "Circle4",
        Powers = {
            Red = 3,
            White = 3,
            Blue = 3
        },
        Multipliers = {
            Red = 1,
            Blue = 1,
            White = 1.5
        },
        CycleEffects = {
            { 10, function(p9) -- Line: 378
                    require(game.ReplicatedStorage.GameEffects).PlayerRun(p9, {
                        Type = "PorcelainDipperAbility"
                    });
                end }
        }
    },
    ["Petal Wand"] = {
        Description = "Collects 6 pollen from 37 patches in 0.7s and boosts it by 100%.\n\nEvery 3rd swing fires a Petal Shuriken that causes bees to instantly convert pollen!",
        Cost = 1500000000,
        Cooldown = 0.7,
        Stamp = "Petal",
        Ingredients = { { "SpiritPetal", 1 }, { "StarJelly", 10 }, { "Glitter", 25 }, { "Enzymes", 75 } },
        Powers = {
            Red = 6,
            White = 6,
            Blue = 6
        },
        Multipliers = {
            Red = 2,
            Blue = 2,
            White = 2
        },
        CycleEffects = {
            { 3, function(p10) -- Line: 439
                    require(game.ReplicatedStorage.GameEffects).PlayerRun(p10, {
                        Type = "PetalShuriken"
                    });
                end }
        }
    },
    Gummyballer = {
        Description = "Conjures up a delectable arsenal of gummy wrecking balls. Bombard Marks and Honey Tokens for massive gooey gains.",
        Cost = 10000000000000,
        Cooldown = 1,
        Stamp = "Circle3",
        LookDirProjection = 16,
        Ingredients = { { "Glue", 1500 }, { "Gumdrops", 2000 }, { "CausticWax", 50 }, { "SuperSmoothie", 50 }, { "Turpentine", 5 }, { "SatisfyingVial", 3 } },
        BuffsToRemoveOnUnequip = { "Gummyball", "Gummyball Combo" },
        BuffsToRemoveOnEquip = { "Tide Blessing" },
        Powers = {
            Red = 9,
            White = 9,
            Blue = 9
        },
        Multipliers = {
            Red = 2.5,
            Blue = 2.5,
            White = 2.5
        },
        CycleEffects = {
            { 1, function(p11, p12, p13) -- Line: 503
                    require(game.ServerStorage.AbilityUtils.Gummyballer).GatherGoo(p11, p12);
                end }
        }
    },
    ["Dark Scythe"] = {
        Description = "Harvest flames to unlock their Dark potential. Tend a violent field of violet fire to enhance your Super-Crit power and Red Ability Conversion.",
        Cost = 2500000000000,
        Cooldown = 0.47,
        Stamp = nil,
        LookDirProjection = 16,
        Ingredients = { { "RedExtract", 1500 }, { "Stinger", 150 }, { "HardWax", 100 }, { "CausticWax", 50 }, { "SuperSmoothie", 50 }, { "InvigoratingVial", 3 } },
        BuffsToRemoveOnUnequip = { "Dark Heat" },
        BuffsToRemoveOnEquip = { "Tide Blessing" },
        Powers = {
            Red = 0,
            White = 0,
            Blue = 0
        },
        Multipliers = {
            Red = 1,
            Blue = 1,
            White = 1
        },
        CycleEffects = {
            { 1, function(p14, p15, p16) -- Line: 561
                    require(game.ServerStorage.GameEffectsServer).Run({
                        Type = "DarkScytheAbility",
                        Player = p14,
                        Flower = p15,
                        GatherPos = p16
                    });
                end }
        }
    }
};

if PlaceInfo.IsReleaseGame then
    u17["Dark Scythe"].Requirements = { {
            Type = "Completed Quests",
            Pool = "Riley Bee",
            Amount = 250
        } };
end;

u17["Tide Popper"] = {
    Description = "Pierce through flowers and bubbles with torrential waves. Ramps up the more you pop, then unleashes tidal waves in a violent surge. Splash Balloons with tall waves to earn Tide Blessing.",
    Cost = 2500000000000,
    Cooldown = 1,
    Stamp = "Lance",
    Ingredients = { { "BlueExtract", 1500 }, { "Stinger", 150 }, { "TropicalDrink", 150 }, { "SwirledWax", 75 }, { "SuperSmoothie", 50 }, { "ComfortingVial", 3 } },
    BuffsToRemoveOnUnequip = { "Tidal Surge", "Tide Power" },
    Powers = {
        Red = 5,
        White = 6,
        Blue = 10
    },
    Multipliers = {
        Red = 1,
        White = 1,
        Blue = 1.25
    },
    CycleEffects = {
        { 1, function(p18, p19) -- Line: 639
                require(game.ServerStorage.AbilityUtils.Aquapopper).Swing(p18);
            end }
    }
};

if PlaceInfo.IsReleaseGame then
    u17["Tide Popper"].Requirements = { {
            Type = "Completed Quests",
            Pool = "Bucko Bee",
            Amount = 250
        } };
end;

u17["Honey Hammer"] = {
    Description = "Collects 10 pollen from 26 patches in 1 second and boosts it by 25%.\n\nEvery 6th scoop slams a HUGE area, collecting massive amounts!\n\nBees hit will instantly convert pollen.",
    Cost = (1 / 0),
    Restricted = true,
    Cooldown = 1,
    Stamp = "Honey Hammer 1",
    Powers = {
        Red = 10,
        White = 10,
        Blue = 10
    },
    Multipliers = {
        Red = 0,
        Blue = 0,
        White = 0,
        1.25
    },
    CycleEffects = {
        { 1, function(p20) -- Line: 696
                require(game.ReplicatedStorage.GameEffects).PlayerRun(p20, {
                    Type = "HoneyHammerEffect"
                });
            end }
    }
};
u17["Elite Scythe"] = {
    Description = "Collects 8 pollen from a line 8 patches in 0.45 seconds, greatly enhanced on red flowers.\n\nEvery 12th swing creates pillars of fire that collect pollen and damage enemies!",
    Cost = 3500000,
    Cooldown = 0.45,
    Stamp = "Line8",
    Restricted = true,
    Powers = {
        Red = 2,
        White = 1,
        Blue = 1
    },
    Multipliers = {
        Red = 0,
        Blue = 0,
        White = 0
    },
    CycleEffects = {
        { 12, function(p21) -- Line: 738
            end }
    }
};
u17["Bow Rake"] = {
    Description = "Collects 6 pollen from 4 lines of 8 patches in 0.7 seconds. Every 5th scoop reaches much farther.",
    Cost = 12000000,
    Cooldown = 0.7,
    Stamp = "Bow Rake",
    Power = 0,
    Restricted = true,
    CycleEffects = {
        { 5, function(p22) -- Line: 785
            end }
    }
};
u17["Momentum Magnet"] = {
    Description = "Collects 6 pollen from 9 surrounding patches in 0.5 seconds. Each scoop boosts pollen from collectors by 5% for 30 seconds.",
    Cost = 35000000,
    Cooldown = 0.7,
    Stamp = "Square3",
    Power = 0,
    Restricted = true,
    Multipliers = {
        Red = 2,
        Blue = 2,
        White = 2
    },
    CycleEffects = {
        { 1, function(p23) -- Line: 818
            end }
    }
};
u17.ClassicSword = {
    Description = "Collects 7 pollen from a line 7 patches in 0.47 seconds. Collects x2 from Red flowers. Every 20th swing spawns a Flame.",
    Cost = (1 / 0),
    Restricted = true,
    Cooldown = 0.7,
    Stamp = "Line6",
    Powers = {
        Red = 8,
        White = 8,
        Blue = 8
    }
};
u17.ClassicFirebrand = {
    Description = "Collects 7 pollen from a line 7 patches in 0.47 seconds. Collects x2 from Red flowers. Every 20th swing spawns a Flame.",
    Cost = (1 / 0),
    Restricted = true,
    Cooldown = 0.7,
    Stamp = "Line7",
    Powers = {
        Red = 12,
        White = 12,
        Blue = 12
    },
    Multipliers = {
        Red = 2,
        Blue = 2,
        White = 2
    }
};
u17.ClassicIllumina = {
    Description = "Collects 7 pollen from a line 7 patches in 0.47 seconds. Collects x2 from Red flowers. Every 20th swing spawns a Flame.",
    Cost = (1 / 0),
    Restricted = true,
    Cooldown = 0.7,
    Stamp = "Line7",
    Powers = {
        Red = 15,
        White = 15,
        Blue = 15
    },
    Multipliers = {
        Red = 3,
        Blue = 3,
        White = 3
    }
};
PhysicalProperties.new(0.01, 0, 0, 0, 0);

local function unanchor(p24) -- Line: 903
    -- upvalues: unanchor (copy)
    if p24:IsA("BasePart") then
        p24.Anchored = false;
    end;

    for _, child in ipairs(p24:GetChildren()) do
        unanchor(child);
    end;
end;

function init()
    -- upvalues: u17 (copy), unanchor (copy)
    local CollectorModels = game:GetService("ReplicatedStorage"):WaitForChild("CollectorModels");

    for i, v in pairs(u17) do
        if v.Powers == nil then
            v.Powers = {
                Red = v.Power,
                White = v.Power,
                Blue = v.Power
            };
        end;

        local v25 = CollectorModels:FindFirstChild(i);

        if not v25 then
            v25 = CollectorModels:FindFirstChild("Scooper"):Clone();
            v25.Name = i;
        end;

        unanchor(v25);
        local BoolValue = Instance.new("BoolValue");
        BoolValue.Name = "NoMorph";
        BoolValue.Value = true;
        BoolValue.Parent = v25;
        v25.DescendantAdded:Connect(unanchor);
        v25.DescendantRemoving:Connect(unanchor);
        v.Model = v25;

        if game:GetService("RunService"):IsServer() then
            require(game.ServerStorage.CollectorItemFinder).AssignCycleEffect(i, v);
        end;
    end;
end;

init();

function u1.Get(p26) -- Line: 988
    -- upvalues: u17 (copy)
    return u17[p26];
end;

function u1.GetStat(p27, p28) -- Line: 992
    -- upvalues: u17 (copy)
    local v29 = u17[p27];

    if v29 then
        return v29[p28];
    end;

    return nil;
end;

function u1.Exists(p30) -- Line: 1000
    -- upvalues: u17 (copy)
    return u17[p30] ~= nil;
end;

function u1.Make(p31) -- Line: 1004
    -- upvalues: u17 (copy)
    local v32 = u17[p31];

    if v32 then
        return v32.Model:Clone();
    end;

    return nil;
end;

function u1.SyncStats(p33) -- Line: 1012
    -- upvalues: u1 (copy)
    local Collectors = p33.Collectors;
    local v34;

    if Collectors then
        v34 = {};

        for _, v in ipairs(Collectors) do
            if u1.Exists(v) then
                table.insert(v34, v);
            end;
        end;
    else
        v34 = { "Scooper" };
    end;

    p33.Collectors = v34;
    local EquippedCollector = p33.EquippedCollector;

    if EquippedCollector == nil or not u1.Exists(EquippedCollector) then
        p33.EquippedCollector = "Scooper";
    end;
end;

return u1;