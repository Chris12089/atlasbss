-- Decompiled with Potassium's decompiler.

local u1 = {};
local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
local HCCellTypes = require(game.ReplicatedStorage.HCCellTypes);
local PlaceInfo = require(game.ReplicatedFirst.PlaceInfo);
local u2 = {};
local u3 = {};
local v4 = {
    Common = 0.00008333333333333333,
    Rare = 0.000125,
    Epic = 0.0001,
    Legendary = 0.00008333333333333333,
    Mythic = 0.000041666666666666665
};

local function getNilRarityRates() -- Line: 72
    return {
        Common = 0,
        Rare = 0,
        Epic = 0,
        Legendary = 0,
        Event = 0
    };
end;

local function useBuffItem(p5, p6) -- Line: 104
    local v7, v8 = require(game.ServerStorage.GameEffectsServer).Run({
        Type = "ItemBuff",
        Player = p5,
        Buff = p6
    });

    return v7, v8;
end;

local u9 = {};

local function pushType(u10, p11, p12) -- Line: 121
    -- upvalues: useBuffItem (copy), BeeTypes (copy), u3 (copy), u2 (copy), PlaceInfo (copy), u9 (copy), pushType (copy)
    local v13;

    if p11 == nil then
        v13 = nil;
    else
        v13 = u10;
        u10 = p11;
    end;

    local v14 = nil;

    if u10.Buff then
        local Buff = u10.Buff;

        function u10.UseEffect(p15) -- Line: 146
            -- upvalues: useBuffItem (ref), Buff (copy)
            return useBuffItem(p15, Buff);
        end;
    end;

    if u10.BeeType and not (u10.Transform or p12) then
        local BeeType = u10.BeeType;
        local v16 = BeeTypes:Get(u10.BeeType);

        if not v16 then
            error("invalid bee type specified for egg type " .. v13);
        end;

        u10.Unique = v16.Unique;
        u10.TrueEgg = true;
        u10.RestrictedBeeTypes = { BeeType };
        v13 = BeeType .. "Bee";

        if v16.PromoDescription then
            u10.PromoDescription = v16.PromoDescription;
        end;

        if v16.PurchaseDeadline then
            u10.PurchaseDeadline = v16.PurchaseDeadline;
        end;

        if v16.Sale then
            u10.Sale = v16.Sale;
        end;

        u10.DisplayName = BeeType .. " Bee Egg";
        u10.Description = "Always hatches into a " .. BeeType .. " Bee!";

        if v16.TicketCost then
            u10.TicketCost = v16.TicketCost;
        end;

        local v17;

        if v16.Unique then
            v17 = " You can only have 1 " .. BeeType .. " Bee at a time.";
            u10.Description = u10.Description .. v17;
            u10.Unique = v16.Permanent;
            u10.GiveOnHatch = {
                {
                    Category = "Eggs",
                    Amount = 1,
                    Alert = true,
                    Type = BeeType .. "BeeJelly"
                }
            };
        else
            v17 = "";
        end;

        u10.CellType = require(game.ReplicatedStorage.HCCellTypes):GetByBeeType(BeeType);
        v14 = {};
        local v18;

        if v16.Permanent then
            v18 = "A permanent item that always transforms bees into a " .. BeeType .. " Bee!" .. v17;
        else
            v18 = "Always transforms a bee into a " .. BeeType .. " Bee!" .. v17;
        end;

        table.insert(v14, {
            Transform = true,
            Name = BeeType .. "BeeJelly",
            DisplayName = BeeType .. " Bee Jelly",
            Description = v18,
            BeeType = u10.BeeType,
            CellType = u10.CellType,
            Permanent = v16.Permanent,
            RestrictedBeeTypes = { BeeType },
            Unique = v16.Unique
        });
        table.insert(v14, {
            TrueEgg = true,
            RestrictOnlyIfGifted = true,
            Name = "Gifted" .. BeeType .. "Bee",
            DisplayName = "Gifted " .. BeeType .. " Bee Egg",
            Description = "Always hatches into a Gifted " .. BeeType .. " Bee!",
            BeeType = u10.BeeType,
            CellType = u10.CellType,
            Permanent = v16.Permanent,
            RestrictedBeeTypes = { BeeType },
            Unique = v16.Unique,
            TraitRates = {
                Gifted = 1
            }
        });
    end;

    local v19 = v13 or u10.Name;
    u10.Name = v19;

    if u10.RarityRates == nil then
        u10.RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0,
            Legendary = 0,
            Event = 0
        };
    end;

    u10.Order = #u3 + 1;
    u3[u10.Order] = u10.Name;
    u2[v19] = u10;

    if not u10.PluralDisplayName then
        u10.PluralDisplayName = u10.DisplayName .. "s";
    end;

    if u10.RBCDisable and u10.UseEffect then
        local UseEffect = u10.UseEffect;

        function u10.UseEffect(p20) -- Line: 293
            -- upvalues: UseEffect (copy)
            if require(game.ServerStorage.PlayerTools).CheckIfRoboBearChallengeRoundIsRunning(p20) then
                return false, "Can\'t be used during a Robo Bear Challenge Round";
            end;

            return UseEffect(p20);
        end;
    end;

    if PlaceInfo.PlaceType == "Classic Minigame" and (u10.TrueEgg or (u10.BeeType or (u10.Transform or (u10.TreatValue or u10.WaxEffect)))) then
        u10.Draggable = false;
        u10.Pressable = false;
    end;

    if u10.ClassicTool then
        u10.Unhatchable = true;
        u10.Currency = true;
        u10.DonatableToWindShrine = false;
        u10.RetroChallenge = true;
        u10.Usable = true;
        u10.HideCooldown = true;
        u10.HideQuantity = true;
        u10.UseCooldown = 1;
        u10.FreeUse = true;

        function u10.UseEffect(p21) -- Line: 325
            -- upvalues: u10 (ref)
            require(game.ServerStorage.ClassicToolManager).PlayerEquip(p21, u10.ClassicTool);

            return true, nil, true;
        end;

        function u10.UseAction() -- Line: 331
            -- upvalues: u10 (ref)
            local Cache = require(game.ReplicatedStorage.ClientStatTools).GetCache();

            if not Cache then
                return "error";
            end;

            if Cache.EquippedClassicTool == u10.ClassicTool then
                return "Unequip " .. u10.DisplayName .. "?";
            end;

            return "Equip " .. u10.DisplayName .. "?";
        end;

        function u10.OnGive(p22, p23, p24) -- Line: 347
            -- upvalues: u10 (ref)
            if not p24 then
                return;
            end;

            require(game.ServerStorage.ClassicToolManager).PlayerEquip(p24, u10.ClassicTool);
        end;
    end;

    if u10.RetroChallenge then
        table.insert(u9, u10.Name);
    end;

    if not p12 and v14 then
        for _, v in ipairs(v14) do
            pushType(v.Name, v, true);
        end;
    end;
end;

u1.RetroChallengeTypes = u9;
pushType("Brick", {
    DisplayName = "Brick",
    PluralDisplayName = "Bricks",
    Description = "Used for purchases during the Retro Challenge.",
    Unhatchable = true,
    Currency = true,
    DonatableToWindShrine = false,
    CollectSound = "rbxassetid://12222054",
    RetroChallenge = true,

    OnGive = function(p25, p26, p27) -- Line: 441, Name: OnGive
        if p27 then
            return;
        end;

        require(game.ReplicatedStorage.Gui.RetroChallengeGui).UpdateBrickDisplay(p25.Eggs.Brick or 0);
    end,

    OnTake = function(p28, p29, p30) -- Line: 448, Name: OnTake
        if p30 then
            return;
        end;

        require(game.ReplicatedStorage.Gui.RetroChallengeGui).UpdateBrickDisplay(p28.Eggs.Brick or 0);
    end
});
pushType(
    "ClassicSword",
    {
        DisplayName = "Sword",
        PluralDisplayName = "Swords",
        Description = "Swing to deal damage to monsters.",
        ClassicTool = "ClassicSword"
    }
);
pushType(
    "ClassicFirebrand",
    {
        DisplayName = "Firebrand",
        PluralDisplayName = "Firebrands",
        Description = "Swing to deal heavy damage to monsters.",
        ClassicTool = "ClassicFirebrand"
    }
);
pushType(
    "ClassicIllumina",
    {
        DisplayName = "Illumina",
        PluralDisplayName = "Illumina",
        Description = "Swing to deal damage to monsters. Always crits!",
        ClassicTool = "ClassicIllumina"
    }
);
pushType(
    "ClassicTrowel",
    {
        DisplayName = "Trowel",
        PluralDisplayName = "Trowel",
        Description = "Spend a Brick to build a wall that lasts up to 5 minutes.",
        ClassicTool = "ClassicTrowel"
    }
);
pushType(
    "ClassicSlingshot",
    {
        DisplayName = "Slingshot",
        PluralDisplayName = "Slingshots",
        Description = "Shoot to deal damage to monsters from a distance.",
        ClassicTool = "ClassicSlingshot"
    }
);
pushType(
    "ClassicTimebomb",
    {
        DisplayName = "Timebomb",
        PluralDisplayName = "Timebombs",
        Description = "Explodes to deal 100 damage to all enemies in an area.",
        Unhatchable = true,
        DonatableToWindShrine = false,
        RetroChallenge = true,
        BrickCost = 100
    }
);
pushType(
    "ClassicRocketLauncher",
    {
        DisplayName = "Rocket Launcher",
        PluralDisplayName = "Rocket Launchers",
        Description = "Shoot to deal 250 damage to monsters from a distance.",
        ClassicTool = "ClassicRocketLauncher"
    }
);
pushType("Cog", {
    DisplayName = "Cog",
    PluralDisplayName = "Cogs",
    Description = "Used for purchases during Robo Bear\'s Challenge. Removed when the challenge ends.",
    Unhatchable = true,
    Currency = true,
    DonatableToWindShrine = false,

    OnGive = function(p31, p32, p33) -- Line: 527, Name: OnGive
        local ActiveRoboBearChallenge = require(game.ReplicatedStorage.StatTools).GetActiveRoboBearChallenge(p31);

        if not ActiveRoboBearChallenge then
            return;
        end;

        ActiveRoboBearChallenge.TotalCogs = (ActiveRoboBearChallenge.TotalCogs or 0) + (p32 or 1);
    end
});
pushType(
    "Ticket",
    {
        DisplayName = "Ticket",
        Description = "Used to activate and purchase special things!",
        Unhatchable = true,
        Currency = true,
        PurchaseLimit = 100000,
        DonatableToWindShrine = true
    }
);
pushType("SprinklerBuilder", {
    DisplayName = "Sprinkler Builder",
    Description = "Use while standing in flowers to place a Sprinkler.",
    Unhatchable = true,
    Permanent = true,
    HiveHubDisable = true,
    DonatableToWindShrine = false,
    Usable = true,
    HideCooldown = true,
    HideQuantity = true,
    UseCooldown = 1,
    FreeUse = true,
    BannedPlaceTypes = {
        ["Hive Hub"] = true
    },

    UseEffect = function(p34) -- Line: 575, Name: UseEffect
        require(game.ServerStorage.SprinklerManager).Rig(p34);

        return true, nil, true;
    end
});
pushType("BeequipCase", {
    DisplayName = "Beequip Case",
    Description = "Holds accessories for your bees to wear!",
    Unhatchable = true,
    Permanent = true,
    DonatableToWindShrine = false,
    HideRow = true,
    HideCooldown = true,
    HideQuantity = true,
    UseCooldown = 1,
    FreeUse = true,
    Usable = false,
    Pressable = true,

    PressEffect = function() -- Line: 617, Name: PressEffect
        require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager).GetByName("Beequip Case"):Open();
    end,

    OnGive = function(p35) -- Line: 625, Name: OnGive
        local Beequips = p35.Beequips;
        Beequips.CaseSize = Beequips.CaseSize + 5;
    end
});
pushType("BeequipCaseSlot", {
    DisplayName = "Beequip Case Slot",
    Description = "Expands the capacity of your Beequip Case by 1.",
    Unhatchable = true,
    HideRow = true,
    DonatableToWindShrine = false,
    Usable = false,

    OnGive = function(p36, p37) -- Line: 646, Name: OnGive
        local Beequips = require(game.ReplicatedStorage.Beequips);
        p36.Beequips.CaseSize = math.min(p36.Beequips.CaseSize + p37, Beequips.STORAGE_SIZE_MAX);
    end
});
pushType("BeequipStorageSlot", {
    DisplayName = "Beequip Storage Slot",
    Description = "Expands the capacity of your Beequip Storage by 1.",
    Unhatchable = true,
    HideRow = true,
    DonatableToWindShrine = false,
    Usable = false,

    OnGive = function(p38, p39) -- Line: 671, Name: OnGive
        local Beequips = p38.Beequips;
        Beequips.StorageSize = Beequips.StorageSize + p39;
    end
});
pushType(
    "PlasticEgg",
    {
        DisplayName = "Plastic Egg",
        Description = "Turn in 3 to Brown Bear for a prize!",
        Capacity = 3,
        Unhatchable = true,
        Currency = true,
        Hidden = true
    }
);
pushType("Gumdrops", {
    DisplayName = "Gumdrops",
    PluralDisplayName = "Gumdrops",
    Description = "Use while standing in a field to cover flowers in goo. Goo grants bonus honey.",
    Unhatchable = true,
    Usable = true,
    UseCooldown = 2,
    CanAutoPress = true,
    HideCooldown = true,
    DonatableToWindShrine = true,

    UseEffect = function(p40, p41) -- Line: 710, Name: UseEffect
        local Character = p40.Character;

        if not Character then
            return false;
        end;

        local p = Character:GetPrimaryPartCFrame().p;
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        local Stats = PlayerTools.GetStats(p40);

        if not (Stats and (Stats.Transient.GummyBeeTouchTime and tick() - Stats.Transient.GummyBeeTouchTime < 2)) then
            task.spawn(function() -- Line: 774
                -- upvalues: p (copy)
                task.wait();
                require(game.ServerStorage.FlowerGoo).GummyStorm(p, 5, 5, 16);
            end);
            local v42 = require(game.ServerStorage.StatModManager).Get(p40, "FreeGumdrops");
            local v43;

            if v42 == nil then
                v43 = false;
            else
                v43 = v42 > 0;
            end;

            return true, nil, v43;
        end;

        local v44 = (Stats.Totals.GumdropsFedToStatue or 0) + 1;
        Stats.Totals.GumdropsFedToStatue = v44;

        if v44 >= 1 then
            Character:SetPrimaryPartCFrame(game.Workspace.GummyBox.PortPos.CFrame);
        elseif v44 == 0 then
            PlayerTools.Alert(p40, "The Gummy Bee wants Gumdrops", "Teal");
        else
            PlayerTools.Alert(p40, "The Gummy Bee wants " .. 1 - v44 .. " Gumdrops", "Teal");
        end;

        Stats.Transient.GummyBeeTouchTime = nil;

        return true;
    end
});
pushType("Coconut", {
    DisplayName = "Coconut",
    PluralDisplayName = "Coconuts",
    Description = "Drops a huge Coconut into the field. Catch it to convert Pollen to Honey Tokens.",
    DonatableToWindShrine = true,
    Capacity = 500,
    Unhatchable = true,
    HideCooldown = true,
    Usable = true,
    UseCooldown = 10,
    CanAutoPress = true,

    UseEffect = function(p45) -- Line: 825, Name: UseEffect
        local v46, v47 = require(game.ServerStorage.GameEffectsServer).Run({
            Type = "FallingCoconut",
            Player = p45
        });

        return v46, not v46 and "Must be standing in a field to use a Coconut." or v47;
    end
});
pushType(
    "Stinger",
    {
        DisplayName = "Stinger",
        Description = "Grants your bees x1.5 attack for 30 seconds.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 1,
        TicketCost = 10,
        HiveHubDisable = true,
        Buff = "Stinger",
        DonatableToWindShrine = true,
        BannedPlaceTypes = {
            ["Hive Hub"] = true
        }
    }
);
pushType("Snowflake", {
    DisplayName = "Snowflake",
    Description = "Sends a cool, soothing breeze to all players on the server. (Melts after Beesmas!)",
    Unhatchable = true,
    Usable = true,
    CollectSound = "rbxassetid://6088233918",
    UseCooldown = 3,
    CanAutoPress = true,
    HiveHubDisable = true,
    DonatableToWindShrine = false,
    Hidden = not game.ReplicatedFirst.IsBeesmas.Value,
    BannedPlaceTypes = {
        ["Hive Hub"] = true
    },

    UseEffect = function(p48) -- Line: 902, Name: UseEffect
        if game.ReplicatedFirst.IsBeesmas.Value then
            return require(game.ReplicatedStorage.GameEffects).Run({
                Type = "SnowflakeBreeze",
                Stacks = 1,
                Player = p48
            });
        end;

        require(game.ServerStorage.PlayerTools).Alert(p48, "The Snowflake melts immediately.", "Red");

        return true;
    end
});
pushType("Micro-Converter", {
    DisplayName = "Micro-Converter",
    Description = "Instantly converts all Pollen in your bag to Honey.",
    Unhatchable = true,
    Usable = true,
    HideCooldown = true,
    UseCooldown = 4,
    Capacity = 15,
    DonatableToWindShrine = true,

    UseEffect = function(u49) -- Line: 936, Name: UseEffect
        -- upvalues: PlaceInfo (copy)
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        local Stats = PlayerTools.GetStats(u49);

        if not Stats then
            return false;
        end;

        local StatReqs = require(game.ReplicatedStorage.StatReqs);

        if StatReqs.Check(Stats, {
            Type = "Have Pollen"
        }) then
            task.spawn(function() -- Line: 950
                -- upvalues: u49 (copy), PlayerTools (copy), StatReqs (copy), PlaceInfo (ref)
                task.wait();

                if not (u49.Parent and (u49.Character and u49.Character.PrimaryPart)) then
                    return;
                end;

                local Sound = Instance.new("Sound");
                Sound.SoundId = "rbxassetid://2828170553";
                Sound.Parent = u49.Character.PrimaryPart;
                Sound.EmitterSize = 10;
                Sound.MaxDistance = 3000;
                Sound.PlaybackSpeed = 0.9;
                Sound.Volume = 0.1;
                Sound:Play();
                task.wait(0.5);

                if not (u49.Parent and (u49.Character and u49.Character.PrimaryPart)) then
                    return;
                end;

                local Sound2 = Instance.new("Sound");
                Sound2.SoundId = "rbxassetid://359623376";
                Sound2.Parent = u49.Character.PrimaryPart;
                Sound2.EmitterSize = 10;
                Sound2.MaxDistance = 3000;
                Sound2.Volume = 1;
                Sound2.PlaybackSpeed = 1.25;
                Sound2:Play();
                local Stats2 = PlayerTools.GetStats(u49);

                if StatReqs.Check(Stats2, {
                    Type = "Have Pollen"
                }) then
                    require(game.ServerStorage.PollenTools).InstantConvert(u49, nil, "Micro-Converter");
                end;

                if PlaceInfo.IsHiveHub then
                    pcall(function() -- Line: 986
                        -- upvalues: u49 (ref)
                        local GameEffectsServer = require(game.ServerStorage.GameEffectsServer);
                        GameEffectsServer.Run({
                            Type = "StickerTokenEvent",
                            Chance = 0.002,
                            Sticker = "Panicked Science Bear",
                            Zone = "Hub Field",
                            Dur = 30,
                            Source = "Micro-Converter",
                            Msg = "Oh! That Micro-Converter had something on it.",
                            Target = u49
                        });
                        GameEffectsServer.Run({
                            Type = "StickerTokenEvent",
                            Chance = 0.0004,
                            Sticker = "Robot Head",
                            Zone = "Hub Field",
                            Dur = 30,
                            Source = "Micro-Converter",
                            Msg = "Oh! That Micro-Converter had something on it.",
                            Target = u49
                        });
                    end);
                end;

                task.wait(4);
                Sound:Destroy();
                Sound2:Destroy();
            end);

            return true;
        end;

        PlayerTools.Alert(u49, "You need Pollen to use a Micro-Converter", "Red");

        return false;
    end
});
pushType("Honeysuckle", {
    DisplayName = "Honeysuckle",
    Description = "Makes bees instantly convert some Pollen into Honey when your bag becomes full. (Cooldown: 30s)",
    Unhatchable = true,
    Usable = true,
    HideCooldown = true,
    UseCooldown = 1,
    DonatableToWindShrine = true,
    DisplaySetting = "HoneysuckleOn",
    Draggable = false,
    Pressable = true,

    PressEffect = function(p50) -- Line: 1055, Name: PressEffect
        local ClientStatTools = require(game.ReplicatedStorage.ClientStatTools);
        local v51 = not ClientStatTools.GetSetting("HoneysuckleOn", true);
        ClientStatTools.SetSetting("HoneysuckleOn", v51);

        if p50 and p50.UpdateSettingDisplay then
            p50.UpdateSettingDisplay();
        end;

        return true, nil, true;
    end
});
pushType("Whirligig", {
    DisplayName = "Whirligig",
    Description = "Teleports you and your bees back to your hive and briefly increases Convert Rate. (Cooldown: 3m)",
    Unhatchable = true,
    Usable = true,
    HideCooldown = true,
    UseCooldown = 180,
    Capacity = 100,
    DonatableToWindShrine = true,
    HiveHubDisable = true,
    BannedPlaceTypes = {
        ["Hive Hub"] = true
    },

    UseEffect = function(p52) -- Line: 1108, Name: UseEffect
        return require(game.ServerStorage.GameEffectsServer).Run({
            Type = "Whirligig",
            Player = p52
        });
    end
});
pushType("FieldDice", {
    DisplayName = "Field Dice",
    PluralDisplayName = "Field Dice",
    Description = "Boosts a random field, granting +100% pollen for 15 minutes.",
    Unhatchable = true,
    Usable = true,
    UseCooldown = 1,
    HideCooldown = true,
    DonatableToWindShrine = true,
    HiveHubDisable = true,
    BannedPlaceTypes = {
        ["Hive Hub"] = true,
        ["Classic Minigame"] = true
    },

    UseEffect = function(p53) -- Line: 1146, Name: UseEffect
        return require(game.ReplicatedStorage.GameEffects).Run({
            Type = "FieldDice",
            DiceType = "Normal",
            Player = p53
        });
    end
});
pushType("SmoothDice", {
    DisplayName = "Smooth Dice",
    PluralDisplayName = "Smooth Dice",
    Description = "Boosts 2 random fields with +200% pollen for 15 minutes.",
    Unhatchable = true,
    Usable = true,
    UseCooldown = 2,
    HideCooldown = true,
    DonatableToWindShrine = true,
    HiveHubDisable = true,
    BannedPlaceTypes = {
        ["Hive Hub"] = true,
        ["Classic Minigame"] = true
    },

    UseEffect = function(p54) -- Line: 1178, Name: UseEffect
        return require(game.ReplicatedStorage.GameEffects).Run({
            Type = "FieldDice",
            DiceType = "Smooth",
            Player = p54
        });
    end
});
pushType("LoadedDice", {
    DisplayName = "Loaded Dice",
    PluralDisplayName = "Loaded Dice",
    Description = "Boosts 3 random fields with +300% pollen for 15m. A bit biased towards the field you\'re in...",
    Unhatchable = true,
    Usable = true,
    Capacity = 25,
    UseCooldown = 2,
    HideCooldown = true,
    DonatableToWindShrine = true,
    HiveHubDisable = true,
    BannedPlaceTypes = {
        ["Hive Hub"] = true,
        ["Classic Minigame"] = true
    },

    UseEffect = function(p55) -- Line: 1213, Name: UseEffect
        return require(game.ReplicatedStorage.GameEffects).Run({
            Type = "FieldDice",
            DiceType = "Loaded",
            Player = p55
        });
    end
});
pushType("JellyBeans", {
    DisplayName = "Jelly Beans",
    PluralDisplayName = "Jelly Beans",
    Capacity = 100,
    Description = "Scatters various buff-granting beans on nearby flowers. Works best when shared.",
    Unhatchable = true,
    Usable = true,
    UseCooldown = 30,
    DonatableToWindShrine = true,

    UseEffect = function(p56) -- Line: 1245, Name: UseEffect
        require(game.ReplicatedStorage.GameEffects).Run({
            Type = "JellyBeans",
            Player = p56
        });

        return true;
    end
});
pushType(
    "RedExtract",
    {
        DisplayName = "Red Extract",
        Description = "Grants x1.25 Red Pollen for 10 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 1,
        DonatableToWindShrine = true,
        Buff = "Red Extract"
    }
);
pushType(
    "BlueExtract",
    {
        DisplayName = "Blue Extract",
        Description = "Grants x1.25 Blue Pollen for 10 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 1,
        DonatableToWindShrine = true,
        Buff = "Blue Extract"
    }
);
pushType("Glitter", {
    DisplayName = "Glitter",
    Description = "Boosts the field you\'re standing in, granting +100% pollen for 15 minutes.",
    Unhatchable = true,
    Usable = true,
    UseCooldown = 905,
    DonatableToWindShrine = true,

    UseEffect = function(u57) -- Line: 1314, Name: UseEffect
        local v58, v59 = require(game.ServerStorage.FlowerTools).ApplyBuffToPlayerField(u57, 1, true);

        if v58 == false then
            require(game.ServerStorage.PlayerTools).Alert(u57, v59, "Red");

            return false;
        end;

        task.spawn(function() -- Line: 1333
            -- upvalues: u57 (copy)
            task.wait();
            local Sound = Instance.new("Sound");
            Sound.SoundId = "rbxassetid://3943792292";
            Sound.Parent = u57.Character.PrimaryPart;
            Sound.EmitterSize = 200;
            Sound.MaxDistance = 20000;
            Sound.Volume = 1.5;
            Sound:Play();
            task.wait(4);
            Sound:Destroy();
        end);

        return true;
    end
});
pushType(
    "Glue",
    {
        DisplayName = "Glue",
        Description = "Grants x1.25 Pollen From Bee Gathering and Tools for 10 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 1,
        DonatableToWindShrine = true,
        Buff = "Glue"
    }
);
pushType(
    "Oil",
    {
        DisplayName = "Oil",
        Description = "Grants x1.2 Bee and Player Movespeed for 10 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 1,
        DonatableToWindShrine = true,
        Buff = "Oil"
    }
);
pushType(
    "Enzymes",
    {
        DisplayName = "Enzymes",
        PluralDisplayName = "Enzymes",
        Description = "Grants +10% Instant Conversion and x1.25 Convert Rate for 10 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 1,
        DonatableToWindShrine = true,
        Buff = "Enzymes"
    }
);
pushType(
    "TropicalDrink",
    {
        DisplayName = "Tropical Drink",
        PluralDisplayName = "Tropical Drinks",
        Description = "Grants x1.25 White Pollen, +10% Instant Conversion, and +5% Critical Chance for 10 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 1,
        DonatableToWindShrine = true,
        Buff = "Tropical Drink"
    }
);
pushType(
    "PurplePotion",
    {
        DisplayName = "Purple Potion",
        Description = "Grants x1.25 capacity and the improved boosts of Red and Blue Extracts and Glue for 15m.",
        Usable = true,
        Unhatchable = true,
        UseCooldown = 1,
        DonatableToWindShrine = true,
        Buff = "Purple Potion"
    }
);
pushType(
    "SuperSmoothie",
    {
        DisplayName = "Super Smoothie",
        PluralDisplayName = "Super Smoothies",
        Description = "Grants the improved boosts of many consumable items combined for 20 minutes!",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 1,
        Buff = "Super Smoothie"
    }
);
pushType("NectarTester", {
    DisplayName = "Nectar Tester",
    Description = "This test item grants 24 hours of all Nectars.",
    Unhatchable = true,
    Usable = true,
    UseCooldown = 10,

    UseEffect = function(u60) -- Line: 1505, Name: UseEffect
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        PlayerTools.GetPosition(u60);
        local NectarTypes = require(game.ReplicatedStorage.NectarTypes);
        task.spawn(function() -- Line: 1515
            -- upvalues: NectarTypes (copy), PlayerTools (copy), u60 (copy)
            task.wait();

            for i, _ in pairs(NectarTypes.GetTypes()) do
                if not PlayerTools.IsActive(u60) then
                    break;
                end;

                local v61 = PlayerTools.GetPosition(u60) or Vector3.new(0, 0, 0);
                PlayerTools.GiveNectar(u60, i, 172800, v61);
                task.wait(1.5);
            end;
        end);

        return true;
    end
});
pushType(
    "MarshmallowBee",
    {
        DisplayName = "Marshmallow Bee",
        Description = "+50% White Pollen, +50% Capacity, and +250% Convert Rate for 30 minutes.",
        Unhatchable = true,
        Usable = true,
        UseCooldown = 1,
        UseAction = "Eat",
        DonatableToWindShrine = true,
        Capacity = 25,
        Buff = "Marshmallow Bee"
    }
);
pushType("MagicBean", {
    DisplayName = "Magic Bean",
    Description = "Plants a random Sprout in the field you\'re standing in.",
    Unhatchable = true,
    Usable = true,
    UseCooldown = 5,
    DonatableToWindShrine = true,
    TicketCost = 20,
    RBCDisable = true,
    BannedPlaceTypes = {
        ["Classic Minigame"] = true
    },

    UseEffect = function(p62) -- Line: 1587, Name: UseEffect
        return require(game.ServerStorage.Happenings.SproutManager).UseMagicBean(p62);
    end
});
pushType("FestiveBean", {
    DisplayName = "Festive Bean",
    Description = "Plants a Festive Sprout in the field you\'re standing in.",
    Unhatchable = true,
    Usable = true,
    UseCooldown = 7200,
    CarefulUsage = true,
    DonatableToWindShrine = true,
    RBCDisable = true,
    SaveOnUse = true,
    BannedPlaceTypes = {
        ["Classic Minigame"] = true
    },

    UseEffect = function(p63) -- Line: 1611, Name: UseEffect
        return require(game.ServerStorage.Happenings.SproutManager).UseMagicBean(p63, "Festive");
    end
});
pushType("CloudVial", {
    DisplayName = "Cloud Vial",
    Description = "Summons a Cloud in the field you\'re standing in. Lasts for 3 minutes.",
    Unhatchable = true,
    Usable = true,
    UseCooldown = 1,
    Capacity = 10,
    HiveHubDisable = true,
    DonatableToWindShrine = true,
    BannedPlaceTypes = {
        ["Hive Hub"] = true
    },

    UseEffect = function(p64) -- Line: 1635, Name: UseEffect
        return require(game.ServerStorage.CloudManager).UseCloudVial(p64);
    end
});
pushType("BloomShaker", {
    DisplayName = "Bloom Shaker",
    Description = "Grows Blooms in the field you\'re standing in. Catch their Petals for Honey and boosts.",
    Capacity = 100,
    Unhatchable = true,
    Usable = true,
    UseCooldown = 180,
    DonatableToWindShrine = false,

    UseEffect = function(p65) -- Line: 1655, Name: UseEffect
        local Attribute = p65:GetAttribute("CurrentZone");
        local PlayerTools = require(game.ServerStorage.PlayerTools);

        if not Attribute then
            PlayerTools.Alert(p65, "You must be standing in a field to use a Bloom Shaker", "Red");

            return false;
        end;

        if require(game.ServerStorage.Happenings.NaturalBloomManager).UseBloomShaker(Attribute) then
            return true;
        end;

        PlayerTools.Alert(p65, "There are too many Blooms in this field", "Red");

        return false;
    end
});
pushType("RuneShards", {
    DisplayName = "Rune Shards",
    PluralDisplayName = "Rune Shards",
    Description = "Activates an Anomaly on the field. Can only be used on certain fields.",
    Unhatchable = true,
    Usable = true,
    UseCooldown = 240,
    DonatableToWindShrine = false,
    AsksOwnQuestion = true,
    RBCDisable = true,
    BannedPlaceTypes = {
        ["Classic Minigame"] = true
    },

    UseEffect = function(p66) -- Line: 1710, Name: UseEffect
        return require(game.ServerStorage.RuneShards).Use(p66);
    end
});
pushType("Amber", {
    DisplayName = "Amber",
    Description = "A rare shard of fossilized resin. It has a brilliant, honey-colored shine.",
    Unhatchable = true,
    Usable = false,
    Hidden = true,
    DonatableToWindShrine = false,

    UseEffect = function(p67) -- Line: 1729, Name: UseEffect
    end
});
pushType("NightBell", {
    DisplayName = "Night Bell",
    Description = "Summons nighttime. A Moon Sprout and Vicious Bee are guaranteed to appear.",
    Unhatchable = true,
    Usable = true,
    UseCooldown = 1,
    CarefulUsage = true,
    DonatableToWindShrine = true,
    RBCDisable = true,
    HiveHubDisable = true,
    SaveOnUse = true,
    BannedPlaceTypes = {
        ["Hive Hub"] = true,
        ["Classic Minigame"] = true
    },

    UseEffect = function(p68) -- Line: 1761, Name: UseEffect
        return require(game.ServerStorage.GameEffectsServer).Run({
            Type = "NightBell",
            Player = p68
        });
    end
});
pushType("Box-O-Frogs", {
    DisplayName = "Box-O-Frogs",
    PluralDisplayName = "Box-O-Frogs",
    Description = "Summons 3 Frogs that last for 3 minutes.",
    Capacity = 15,
    Unhatchable = true,
    Usable = true,
    UseCooldown = 180,
    RBCDisable = true,
    DonatableToWindShrine = true,

    UseEffect = function(u69) -- Line: 1799, Name: UseEffect
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        task.spawn(function() -- Line: 1804
            -- upvalues: PlayerTools (copy), u69 (copy)
            task.wait();
            local GameEffects = require(game.ReplicatedStorage.GameEffects);

            for i = 1, 3 do
                local Position = PlayerTools.GetPosition(u69);

                if Position then
                    local v70 = Position.X + (6 - math.random() * 12);
                    local v71 = Position.Y + 8;
                    local v72 = Position.Z + (6 - math.random() * 12);
                    local Vector3_new_ret = Vector3.new(v70, v71, v72);
                    GameEffects.Run({
                        Type = "SpawnFrog",
                        Gifted = true,
                        Owner = u69,
                        Lifespan = 180 + math.random() * 4,
                        Pos = Vector3_new_ret
                    });
                end;

                task.wait(0.25);
                local _ = i;
            end;
        end);

        return true;
    end
});
pushType(
    "AntPass",
    {
        DisplayName = "Ant Pass",
        PluralDisplayName = "Ant Passes",
        Description = "Grants you 1 admission to the Ant Challenge.",
        Unhatchable = true,
        Currency = true,
        DonatableToWindShrine = true,
        Capacity = 10
    }
);
pushType(
    "7ProngedCog",
    {
        DisplayName = "7-Pronged Cog",
        PluralDisplayName = "7-Pronged Cogs",
        Description = "A component used in mysterious electronics.",
        Unhatchable = true,
        Currency = true,
        Hidden = true,
        DonatableToWindShrine = false
    }
);
pushType(
    "BrokenDrive",
    {
        DisplayName = "Broken Drive",
        Description = "Looks like a poorly preserved computer part. Maybe someone can fix it...",
        Unhatchable = true,
        Currency = true,
        DonatableToWindShrine = false
    }
);
pushType(
    "RoboPass",
    {
        DisplayName = "Robo Pass",
        PluralDisplayName = "Robo Passes",
        Description = "Used to activate Robo Bear\'s Challenge.",
        Unhatchable = true,
        Currency = true,
        DonatableToWindShrine = false,
        Capacity = 10
    }
);
pushType(
    "Translator",
    {
        DisplayName = "Translator",
        Description = "A device used to decipher languages you don\'t understand.",
        Unhatchable = true,
        Currency = true
    }
);
pushType(
    "SpiritPetal",
    {
        DisplayName = "Spirit Petal",
        Description = "A delicate flower petal used in rituals.",
        Unhatchable = true,
        DonatableToWindShrine = true,
        Currency = true
    }
);
pushType("Present", {
    DisplayName = "Present",
    Description = "A festively wrapped gift. Exchange it with an NPC for prizes!",
    Unhatchable = true,
    Currency = true,
    Hidden = not game.ReplicatedFirst.IsBeesmas.Value
});
pushType(
    "Treat",
    {
        DisplayName = "Treat",
        Description = "Increases your bond with a\nbee by 10.",
        TreatValue = 10,
        DonatableToWindShrine = true,
        HoneyCost = 10000
    }
);
pushType(
    "StarTreat",
    {
        DisplayName = "Star Treat",
        Description = "Turns a bee into a Gifted bee!",
        DonatableToWindShrine = true,
        PromoDescription = "Turns a bee into a Gifted Bee! Gifted Bees have many perks, including increased stats and bonuses for your entire swarm.",
        TreatValue = 1000,
        TicketCost = 1000,
        AlwaysUse1 = true,
        TraitRates = {
            Gifted = 1
        }
    }
);
pushType(
    "AtomicTreat",
    {
        DisplayName = "Atomic Treat",
        Description = "Always causes a random Mutation in a bee! Mutations grant bonus stats.",
        DonatableToWindShrine = true,
        RadioactiveRate = 0,
        PersistentMutationRate = 1,
        MutationRate = 1,
        AlwaysUse1 = true,
        TreatValue = 1000
    }
);
pushType("SunflowerSeed", {
    DisplayName = "Sunflower Seed",
    TreatValue = 25,
    DonatableToWindShrine = true,
    MutationRate = 0.00004,
    Description = "Increases your bond with a\nbee by " .. 25 .. ".",
    FavoriteTraitRates = {
        Gifted = v4
    }
});
pushType("Strawberry", {
    DisplayName = "Strawberry",
    PluralDisplayName = "Strawberries",
    TreatValue = 25,
    DonatableToWindShrine = true,
    MutationRate = 0.00004,
    Description = "Increases your bond with a\nbee by " .. 25 .. ".",
    FavoriteTraitRates = {
        Gifted = v4
    }
});
pushType("Pineapple", {
    DisplayName = "Pineapple",
    TreatValue = 25,
    DonatableToWindShrine = true,
    MutationRate = 0.00004,
    Description = "Increases your bond with a\nbee by " .. 25 .. ".",
    FavoriteTraitRates = {
        Gifted = v4
    }
});
pushType("Blueberry", {
    DisplayName = "Blueberry",
    PluralDisplayName = "Blueberries",
    TreatValue = 25,
    DonatableToWindShrine = true,
    MutationRate = 0.00004,
    Description = "Increases your bond with a\nbee by " .. 25 .. ".",
    FavoriteTraitRates = {
        Gifted = v4
    }
});
pushType(
    "Bitterberry",
    {
        DisplayName = "Bitterberry",
        PluralDisplayName = "Bitterberries",
        Description = "Increases bond with a bee by 100. Small chance to cause Mutations.",
        DonatableToWindShrine = true,
        MutationRate = 0.01,
        PersistentMutationRate = 0.001,
        TreatValue = 100,
        UntilMutation = true
    }
);
pushType(
    "Neonberry",
    {
        DisplayName = "Neonberry",
        PluralDisplayName = "Neonberries",
        Description = "Increases bond with a bee by 500 and makes it Radioactive for a while.",
        DonatableToWindShrine = true,
        RadioactiveRate = 1,
        TreatValue = 500
    }
);
pushType(
    "MoonCharm",
    {
        DisplayName = "Moon Charm",
        Description = "Increases your bond with a\nbee by 250.",
        DonatableToWindShrine = true,
        MutationRate = 0.0004,
        TreatValue = 250
    }
);
pushType(
    "GingerbreadBear",
    {
        DisplayName = "Gingerbread Bear",
        Description = "A cookie shaped like a bear!\nGrants 250 bond and has a 1% chance to turn a bee Gifted.",
        DonatableToWindShrine = false,
        TreatValue = 250,
        TraitRates = {
            Gifted = 0.01
        }
    }
);
pushType(
    "AgedGingerbreadBear",
    {
        DisplayName = "Aged Gingerbread Bear",
        Description = "This cookie has aged by a year or more!\nGrants 500 bond and has a 1.1% chance to turn a bee Gifted.",
        DonatableToWindShrine = false,
        TreatValue = 500,
        TraitRates = {
            Gifted = 0.011
        }
    }
);
pushType("WhiteDrive", {
    DisplayName = "White Drive",
    Description = "Boosts White pollen, capacity, and attack for a round of Robo Bear\'s Challenge.",
    Unhatchable = true,
    Usable = true,
    Capacity = 5,
    UseCooldown = 1,
    DonatableToWindShrine = false,
    HiveHubDisable = true,
    BannedPlaceTypes = {
        ["Hive Hub"] = true,
        ["Classic Minigame"] = true
    },

    UseEffect = function(p73) -- Line: 2160, Name: UseEffect
        local v74, v75 = require(game.ServerStorage.GameEffectsServer).Run({
            Type = "UseDriveItem",
            Color = "White",
            Player = p73
        });

        return v74, v75;
    end
});
pushType("RedDrive", {
    DisplayName = "Red Drive",
    Description = "Boosts Red pollen, capacity, and attack for a round of Robo Bear\'s Challenge.",
    Unhatchable = true,
    Usable = true,
    Capacity = 5,
    UseCooldown = 1,
    DonatableToWindShrine = false,
    HiveHubDisable = true,
    BannedPlaceTypes = {
        ["Hive Hub"] = true,
        ["Classic Minigame"] = true
    },

    UseEffect = function(p76) -- Line: 2189, Name: UseEffect
        local v77, v78 = require(game.ServerStorage.GameEffectsServer).Run({
            Type = "UseDriveItem",
            Color = "Red",
            Player = p76
        });

        return v77, v78;
    end
});
pushType("BlueDrive", {
    DisplayName = "Blue Drive",
    Description = "Boosts Blue pollen, capacity, and attack for a round of Robo Bear\'s Challenge.",
    Unhatchable = true,
    Usable = true,
    Capacity = 5,
    UseCooldown = 1,
    DonatableToWindShrine = false,
    HiveHubDisable = true,
    BannedPlaceTypes = {
        ["Hive Hub"] = true,
        ["Classic Minigame"] = true
    },

    UseEffect = function(p79) -- Line: 2215, Name: UseEffect
        local v80, v81 = require(game.ServerStorage.GameEffectsServer).Run({
            Type = "UseDriveItem",
            Color = "Blue",
            Player = p79
        });

        return v80, v81;
    end
});
pushType("GlitchedDrive", {
    DisplayName = "Glitched Drive",
    Description = "Boosts pollen, capacity, and attack for a round of Robo Bear\'s Challenge.",
    Unhatchable = true,
    Usable = true,
    Capacity = 5,
    UseCooldown = 1,
    DonatableToWindShrine = false,
    HiveHubDisable = true,
    BannedPlaceTypes = {
        ["Hive Hub"] = true,
        ["Classic Minigame"] = true
    },

    UseEffect = function(p82) -- Line: 2242, Name: UseEffect
        local v83, v84 = require(game.ServerStorage.GameEffectsServer).Run({
            Type = "UseDriveItem",
            Color = "Glitched",
            Player = p82
        });

        return v83, v84;
    end
});
pushType("ComfortingVial", {
    DisplayName = "Comforting Vial",
    Description = "Grants 4 hours of Comforting Nectar. (Boosts: Blue Pollen, Convert Rate, Convert Rate at Hive)",
    DonatableToWindShrine = false,
    Capacity = 10,
    Usable = true,
    UseCooldown = 1,

    UseEffect = function(p85) -- Line: 2261, Name: UseEffect
        local PlayerTools = require(game.ServerStorage.PlayerTools);

        if not PlayerTools.IsActive(p85) then
            return false;
        end;

        local v86 = PlayerTools.GetPosition(p85) or Vector3.new(0, 0, 0);
        PlayerTools.GiveNectar(p85, "Comforting", 14400, v86);
        require(game.ServerStorage.GameEffectsServer).Run({
            Type = "ItemBuff",
            Player = p85
        });

        return true;
    end
});
pushType("InvigoratingVial", {
    DisplayName = "Invigorating Vial",
    Description = "Grants 4 hours of Invigorating Nectar. (Boosts: Red Pollen, Convert Rate, Bee Attack)",
    DonatableToWindShrine = false,
    Capacity = 10,
    Usable = true,
    UseCooldown = 1,

    UseEffect = function(p87) -- Line: 2288, Name: UseEffect
        local PlayerTools = require(game.ServerStorage.PlayerTools);

        if not PlayerTools.IsActive(p87) then
            return false;
        end;

        local v88 = PlayerTools.GetPosition(p87) or Vector3.new(0, 0, 0);
        PlayerTools.GiveNectar(p87, "Invigorating", 14400, v88);
        require(game.ServerStorage.GameEffectsServer).Run({
            Type = "ItemBuff",
            Player = p87
        });

        return true;
    end
});
pushType("MotivatingVial", {
    DisplayName = "Motivating Vial",
    Description = "Grants 4 hours of Motivating Nectar. (Boosts: Blue Pollen, Convert Rate, Bee Ability Rate)",
    DonatableToWindShrine = false,
    Capacity = 10,
    Usable = true,
    UseCooldown = 1,

    UseEffect = function(p89) -- Line: 2313, Name: UseEffect
        local PlayerTools = require(game.ServerStorage.PlayerTools);

        if not PlayerTools.IsActive(p89) then
            return false;
        end;

        local v90 = PlayerTools.GetPosition(p89) or Vector3.new(0, 0, 0);
        PlayerTools.GiveNectar(p89, "Motivating", 14400, v90);
        require(game.ServerStorage.GameEffectsServer).Run({
            Type = "ItemBuff",
            Player = p89
        });

        return true;
    end
});
pushType("RefreshingVial", {
    DisplayName = "Refreshing Vial",
    Description = "Grants 4 hours of Refreshing Nectar. (Boosts: Red Pollen, Blue Convert Rate, Unique Instant Conversion)",
    DonatableToWindShrine = false,
    Capacity = 10,
    Usable = true,
    UseCooldown = 1,

    UseEffect = function(p91) -- Line: 2339, Name: UseEffect
        local PlayerTools = require(game.ServerStorage.PlayerTools);

        if not PlayerTools.IsActive(p91) then
            return false;
        end;

        local v92 = PlayerTools.GetPosition(p91) or Vector3.new(0, 0, 0);
        PlayerTools.GiveNectar(p91, "Refreshing", 14400, v92);
        require(game.ServerStorage.GameEffectsServer).Run({
            Type = "ItemBuff",
            Player = p91
        });

        return true;
    end
});
pushType("SatisfyingVial", {
    DisplayName = "Satisfying Vial",
    Description = "Grants 4 hours of Satisfying Nectar. (Boosts: White Pollen, Red Convert Rate, Honey at Hive)",
    DonatableToWindShrine = false,
    Capacity = 10,
    Usable = true,
    UseCooldown = 1,

    UseEffect = function(p93) -- Line: 2364, Name: UseEffect
        local PlayerTools = require(game.ServerStorage.PlayerTools);

        if not PlayerTools.IsActive(p93) then
            return false;
        end;

        local v94 = PlayerTools.GetPosition(p93) or Vector3.new(0, 0, 0);
        PlayerTools.GiveNectar(p93, "Satisfying", 14400, v94);
        require(game.ServerStorage.GameEffectsServer).Run({
            Type = "ItemBuff",
            Player = p93
        });

        return true;
    end
});
pushType("NectarShowerVial", {
    DisplayName = "Nectar Shower Vial",
    Description = "Grants 4 hours of all Nectar types to every player in the server!",
    DonatableToWindShrine = false,
    Capacity = 10,
    Usable = true,
    UseCooldown = 5,

    UseEffect = function(p95) -- Line: 2390, Name: UseEffect
        local PlayerTools = require(game.ServerStorage.PlayerTools);

        if not PlayerTools.IsActive(p95) then
            return false;
        end;

        require(game.ServerStorage.GameEffectsServer).Run({
            Type = "ItemBuff",
            Player = p95
        });
        local Character = p95.Character;
        local VialPop = game.ServerStorage.CloudManager:FindFirstChild("VialPop");

        if Character and (Character.PrimaryPart and VialPop) then
            local u96 = VialPop:Clone();
            u96.Parent = Character.PrimaryPart;
            u96.Ended:Connect(function() -- Line: 2408
                -- upvalues: u96 (copy)
                u96:Destroy();
            end);
            u96:Play();
        end;

        PlayerTools.AlertAll(p95.Name .. " popped open a Nectar Shower Vial!", "Rainbow");
        local Types = require(game.ReplicatedStorage.NectarTypes).GetTypes();
        local Players = PlayerTools.GetPlayers();

        for _, v in pairs(Players) do
            task.spawn(function() -- Line: 2423
                -- upvalues: Types (copy), PlayerTools (copy), v (copy)
                task.wait();

                for i, _ in pairs(Types) do
                    if not PlayerTools.IsActive(v) then
                        break;
                    end;

                    local v97 = PlayerTools.GetPosition(v) or Vector3.new(0, 0, 0);
                    PlayerTools.GiveNectar(v, i, 14400, v97, nil, "Nectar Shower Vial");
                    task.wait(1.25);
                end;
            end);
        end;

        return true;
    end
});
pushType("PinkBalloon", {
    DisplayName = "Pink Balloon",
    Description = "Floats on the field for 3 minutes, storing and doubling pollen you collect beneath it. Then it floats to your hive!",
    Unhatchable = true,
    Usable = true,
    Capacity = 25,
    UseCooldown = 300,
    DonatableToWindShrine = false,
    HiveHubDisable = true,
    BannedPlaceTypes = {
        ["Hive Hub"] = true,
        ["Classic Minigame"] = true
    },

    UseEffect = function(p98) -- Line: 2467, Name: UseEffect
        return require(game.ReplicatedStorage.GameEffects).Run({
            Type = "BalloonItem",
            BalloonType = "Pink",
            Player = p98
        });
    end
});
pushType("RedBalloon", {
    DisplayName = "Red Balloon",
    Description = "Floats over the field for 3 minutes. Stores up to 5x your capacity and works best with Red flowers.",
    Unhatchable = true,
    Usable = true,
    Capacity = 25,
    UseCooldown = 300,
    DonatableToWindShrine = false,
    HiveHubDisable = true,
    BannedPlaceTypes = {
        ["Hive Hub"] = true,
        ["Classic Minigame"] = true
    },

    UseEffect = function(p99) -- Line: 2496, Name: UseEffect
        return require(game.ReplicatedStorage.GameEffects).Run({
            Type = "BalloonItem",
            BalloonType = "Red",
            Player = p99
        });
    end
});
pushType("WhiteBalloon", {
    DisplayName = "White Balloon",
    Description = "Floats over the field for 5m. Stores up to 10x your capacity and works best with White flowers.",
    Unhatchable = true,
    Usable = true,
    Capacity = 25,
    UseCooldown = 600,
    DonatableToWindShrine = false,
    HiveHubDisable = true,
    BannedPlaceTypes = {
        ["Hive Hub"] = true,
        ["Classic Minigame"] = true
    },

    UseEffect = function(p100) -- Line: 2526, Name: UseEffect
        return require(game.ReplicatedStorage.GameEffects).Run({
            Type = "BalloonItem",
            BalloonType = "White",
            Player = p100
        });
    end
});
pushType("BlackBalloon", {
    DisplayName = "Black Balloon",
    Description = "Floats over the field for 5m. Stores up to 25x your capacity and increases pollen inside x4.",
    Unhatchable = true,
    Usable = true,
    Capacity = 25,
    UseCooldown = 900,
    DonatableToWindShrine = false,
    HiveHubDisable = true,
    BannedPlaceTypes = {
        ["Hive Hub"] = true,
        ["Classic Minigame"] = true
    },

    UseEffect = function(p101) -- Line: 2556, Name: UseEffect
        return require(game.ReplicatedStorage.GameEffects).Run({
            Type = "BalloonItem",
            BalloonType = "Black",
            Player = p101
        });
    end
});
pushType("SoftWax", {
    DisplayName = "Soft Wax",
    PluralDisplayName = "Soft Waxes",
    Description = "A squishy hunk of beeswax. Has a 100% chance to slightly improve a bee\'s Beequip.",
    DonatableToWindShrine = true,

    WaxEffect = function(p102, p103) -- Line: 2571, Name: WaxEffect
        local v104 = require(game.ReplicatedStorage.WaxTypes).Get("Soft");

        return require(game.ServerStorage.BeequipManager).UpgradeWaxEffect(p102, p103, v104.ID, v104.Upgrades, v104.SuccessRate, v104.DestroyOnFail);
    end
});
pushType("HardWax", {
    DisplayName = "Hard Wax",
    PluralDisplayName = "Hard Waxes",
    Description = "A firm hunk of beeswax. Has a 60% chance to improve a bee\'s Beequip.",
    DonatableToWindShrine = true,

    WaxEffect = function(p105, p106) -- Line: 2586, Name: WaxEffect
        local v107 = require(game.ReplicatedStorage.WaxTypes).Get("Hard");

        return require(game.ServerStorage.BeequipManager).UpgradeWaxEffect(p105, p106, v107.ID, v107.Upgrades, v107.SuccessRate, v107.DestroyOnFail);
    end
});
pushType("CausticWax", {
    DisplayName = "Caustic Wax",
    PluralDisplayName = "Caustic Waxes",
    Description = "A glowing hunk of beeswax. Has a 25% chance to greatly improve a Beequip - but a 75% chance to DESTROY it!",
    DonatableToWindShrine = true,

    WaxEffect = function(p108, p109) -- Line: 2601, Name: WaxEffect
        local v110 = require(game.ReplicatedStorage.WaxTypes).Get("Caustic");

        return require(game.ServerStorage.BeequipManager).UpgradeWaxEffect(p108, p109, v110.ID, v110.Upgrades, v110.SuccessRate, v110.DestroyOnFail);
    end
});
pushType("DebugWax", {
    DisplayName = "Debug Wax",
    PluralDisplayName = "Debug Waxes",
    Description = "100% chance to greatly improve a Beequip.",
    DonatableToWindShrine = true,

    WaxEffect = function(p111, p112) -- Line: 2617, Name: WaxEffect
        local v113 = require(game.ReplicatedStorage.WaxTypes).Get("Debug");

        return require(game.ServerStorage.BeequipManager).UpgradeWaxEffect(p111, p112, v113.ID, v113.Upgrades, v113.SuccessRate, v113.DestroyOnFail);
    end
});
pushType("SwirledWax", {
    DisplayName = "Swirled Wax",
    PluralDisplayName = "Swirled Waxes",
    Description = "A spiraled hunk of beeswax. Used to redetermine the stats of a bee\'s Beequip.",
    DonatableToWindShrine = true,

    WaxEffect = function(p114, p115) -- Line: 2634, Name: WaxEffect
        return require(game.ServerStorage.BeequipManager).SwirledWaxEffect(p114, p115);
    end
});
pushType("Turpentine", {
    DisplayName = "Turpentine",
    Description = "A strong solvent that can remove all Waxes from a bee\'s Beequip.",
    DonatableToWindShrine = true,
    Capacity = 25,

    WaxEffect = function(p116, p117) -- Line: 2645, Name: WaxEffect
        return require(game.ServerStorage.BeequipManager).RemoveWaxes(p116, p117);
    end
});
pushType("Slot-Swapper", {
    DisplayName = "Slot Swapper",
    Description = "Swaps the positions of two bees in the hive.",
    Unhatchable = true,
    Usable = true,
    QuickbarDisable = true,
    SlotSwapper = true,
    UseCooldown = 1,
    HideCooldown = true,
    DonatableToWindShrine = true,
    HiveHubDisable = true,
    BannedPlaceTypes = {
        ["Hive Hub"] = true,
        ["Classic Minigame"] = true
    },

    ClientUseEffect = function() -- Line: 2695, Name: ClientUseEffect
        -- upvalues: u1 (copy)
        local v118 = u1.Get("Slot-Swapper");

        if not v118 or v118.QuickbarDisable then
            return;
        end;

        task.spawn(function() -- Line: 2698
            local success, result = pcall(function() -- Line: 2699
                require(game.ReplicatedStorage.Gui.SlotSwapperGui).Begin();
            end);

            if not success then
                warn("Slot-Swapper: " .. tostring(result));
            end;
        end);
    end,

    UseEffect = function(p119) -- Line: 2709, Name: UseEffect
        return false;
    end
});
local PlanterTypes = require(game.ReplicatedStorage.PlanterTypes);

for _, v in pairs(PlanterTypes.INVENTORY_ORDER) do
    local v120 = PlanterTypes.Get(v);
    pushType(v .. "Planter", {
        HiveHubDisable = true,
        Unhatchable = true,
        Usable = true,
        CarefulUsage = true,
        UseAction = "Place",
        UseCooldown = 3,
        DonatableToWindShrine = false,
        DisplayName = v120.DisplayName,
        Title = v120.DisplayName,
        PlanterTypeDef = v120,
        PurchaseLimit = v120.PurchaseLimit or 0,
        PurchaseRequirements = v120.PurchaseRequirements,
        Ingredients = v120.Cost,
        BannedPlaceTypes = {
            ["Hive Hub"] = true,
            ["Classic Minigame"] = true
        },
        Description = v120.Description or "Planter test.",
        PromoDescription = v120.PromoDescription or (v120.Description or "Planter test"),
        Capacity = v120.Reusable and 1 or (v120.InventoryCapacity or 10),

        UseEffect = function(p121) -- Line: 2758, Name: UseEffect
            -- upvalues: v (copy)
            return require(game.ServerStorage.Planters.PlanterManager).PlayerUsePlanterType(p121, v);
        end
    });
end;

pushType(
    "Basic",
    {
        DisplayName = "Basic Egg",
        Description = "An ordinary bee egg. Usually hatches into a Basic Bee.",
        TrueEgg = true,
        DonatableToWindShrine = true,
        RestrictedBeeTypes = { "Basic" },
        RarityRates = {
            Common = 0.87,
            Rare = 0.1,
            Epic = 0.025,
            Legendary = 0.005,
            Mythic = 0,
            Event = 0
        },
        TraitRates = {
            Gifted = 0.004
        }
    }
);
pushType(
    "Silver",
    {
        DisplayName = "Silver Egg",
        Description = "Hatches into a Rare, Epic, Legendary or Mythic Bee!",
        PromoDescription = "Usually hatches into a Rare Bee (64.9% chance). May be Epic (30%), Legendary (5%), or Mythic (0.1%).",
        DonatableToWindShrine = true,
        TrueEgg = true,
        TicketCost = 50,
        RarityRates = {
            Common = 0,
            Rare = 0.649,
            Epic = 0.3,
            Legendary = 0.05,
            Mythic = 0.001,
            Event = 0
        },
        TraitRates = {
            Gifted = 0.004
        }
    }
);
pushType(
    "Gold",
    {
        DisplayName = "Gold Egg",
        Description = "Hatches into an Epic, Legendary, or Mythic bee!",
        PromoDescription = "Usually hatches into an Epic Bee (79% chance). May be Legendary (20%) or Mythic (1%).",
        DonatableToWindShrine = true,
        TrueEgg = true,
        TicketCost = 100,
        RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0.79,
            Legendary = 0.2,
            Mythic = 0.01,
            Event = 0
        },
        TraitRates = {
            Gifted = 0.004
        }
    }
);
pushType(
    "Diamond",
    {
        DisplayName = "Diamond Egg",
        Description = "Hatches into a Legendary or Mythic bee!",
        PromoDescription = "Usually hatches into a Legendary Bee (95% chance). Has a 5% chance to be Mythic.",
        DonatableToWindShrine = true,
        TicketCost = 400,
        TrueEgg = true,
        RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0,
            Legendary = 0.95,
            Mythic = 0.05,
            Event = 0
        },
        TraitRates = {
            Gifted = 0.004
        }
    }
);
pushType(
    "Mythic",
    {
        DisplayName = "Mythic Egg",
        Description = "Always hatches into a Mythic Bee!",
        DonatableToWindShrine = true,
        TicketCost = 2500,
        TrueEgg = true,
        RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0,
            Legendary = 0,
            Mythic = 1,
            Event = 0
        },
        TraitRates = {
            Gifted = 0.004
        }
    }
);
pushType(
    "Star",
    {
        DisplayName = "Star Egg",
        Description = "Hatches into a Gifted bee you don\'t currently have in your hive!",
        DonatableToWindShrine = true,
        TrueEgg = true,
        UnownedGifted = true,
        RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0,
            Legendary = 0,
            Mythic = 0,
            Event = 0
        },
        TraitRates = {
            Gifted = 1
        }
    }
);
pushType(
    "GiftedSilver",
    {
        DisplayName = "Gifted Silver Egg",
        Description = "Always hatches into a Gifted Rare, Epic, Legendary or Mythic bee!",
        DonatableToWindShrine = true,
        TrueEgg = true,
        RarityRates = {
            Common = 0,
            Rare = 0.649,
            Epic = 0.3,
            Legendary = 0.05,
            Mythic = 0.001,
            Event = 0
        },
        TraitRates = {
            Gifted = 1
        }
    }
);
pushType(
    "GiftedGold",
    {
        DisplayName = "Gifted Gold Egg",
        Description = "Always hatches into a Gifted Epic, Legendary, or Mythic bee!",
        DonatableToWindShrine = true,
        TrueEgg = true,
        RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0.79,
            Legendary = 0.2,
            Mythic = 0.01,
            Event = 0
        },
        TraitRates = {
            Gifted = 1
        }
    }
);
pushType(
    "GiftedDiamond",
    {
        DisplayName = "Gifted Diamond Egg",
        Description = "Always hatches into a Gifted Legendary or Mythic bee!",
        DonatableToWindShrine = true,
        TrueEgg = true,
        RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0,
            Legendary = 0.95,
            Mythic = 0.05,
            Event = 0
        },
        TraitRates = {
            Gifted = 1
        }
    }
);
pushType(
    "GiftedMythic",
    {
        DisplayName = "Gifted Mythic Egg",
        Description = "Always hatches into a Gifted Mythic bee!",
        DonatableToWindShrine = true,
        TrueEgg = true,
        RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0,
            Legendary = 0,
            Mythic = 1,
            Event = 0
        },
        TraitRates = {
            Gifted = 1
        }
    }
);
pushType(
    "Choose-A-Mythic",
    {
        DisplayName = "Choose-A-Mythic Egg",
        Description = "Always hatches into a Mythic Bee of your choice!",
        DonatableToWindShrine = true,
        TrueEgg = true,
        RarityChoice = "Mythic",
        RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0,
            Legendary = 0,
            Mythic = 1,
            Event = 0
        },
        TraitRates = {
            Gifted = 0.004
        }
    }
);
pushType("RoyalJelly", {
    DisplayName = "Royal Jelly",
    PluralDisplayName = "Royal Jellies",
    DonatableToWindShrine = true,
    Transform = true,
    CanReroll = true,
    AutoJelly = true,
    MutationRate = 0.01,
    PersistentMutationRate = 0.0002,
    Description = require(game.ReplicatedStorage.EggOddsText).Get("RoyalJellyDescription"),
    RarityRates = {
        Common = 0,
        Rare = 0.6999599999999999,
        Epic = 0.27,
        Legendary = 0.03,
        Mythic = 0.00004,
        Event = 0
    },
    TraitRates = {
        Gifted = 0.004
    }
});
pushType("StarJelly", {
    DisplayName = "Star Jelly",
    PluralDisplayName = "Star Jellies",
    Description = "Transforms a bee into a random Gifted Rare, Epic, or Legendary.",
    DonatableToWindShrine = true,
    Transform = true,
    CanReroll = true,
    AutoJelly = false,
    MutationRate = 0.01,
    PersistentMutationRate = 0.0002,
    RarityRates = {
        Common = 0,
        Rare = 0.6999599999999999,
        Epic = 0.27,
        Legendary = 0.03,
        Mythic = 0.00004,
        Event = 0
    },
    TraitRates = {
        Gifted = 1
    },

    OnUse = function(u122, u123) -- Line: 3176, Name: OnUse
        pcall(function() -- Line: 3177
            -- upvalues: u123 (copy), u122 (copy)
            local v124 = 0.001;
            local Value = game.ReplicatedStorage.StickerChanceMultiplier.Value;

            if Value > 1 then
                v124 = 1 - math.pow(1 - v124, Value);
            end;

            local v125 = require(game.ReplicatedStorage.Utils.RepeatedChance).CountSuccesses(u123, v124);

            if v125 > 0 then
                local v126 = require(game.ReplicatedStorage.Utils.DateToStarSign)();
                local PlayerTools = require(game.ServerStorage.PlayerTools);
                local v127 = v125 <= 1 and "Oh! Something was in that Star Jelly." or "Oh! Something was in " .. require(game.ReplicatedStorage.NumberCommas)(v125) .. " of those Star Jellies.";
                PlayerTools.Alert(u122, v127, "Gold");
                PlayerTools.GiveItem(u122, {
                    Category = "Sticker",
                    Source = "Star Jelly",
                    VisibleSource = "Star Jelly",
                    Type = v126 .. " Star Sign",
                    Amount = v125
                });
            end;
        end);
    end
});
pushType(
    "MythicJelly",
    {
        DisplayName = "Mythic Jelly",
        PluralDisplayName = "Mythic Jellies",
        Description = "Always transforms a bee into a random Mythic!",
        DonatableToWindShrine = true,
        Transform = true,
        CanReroll = true,
        MutationRate = 0.01,
        PersistentMutationRate = 0.0002,
        RarityRates = {
            Common = 0,
            Rare = 0,
            Epic = 0,
            Legendary = 0,
            Mythic = 1,
            Event = 0
        },
        TraitRates = {
            Gifted = 0.004
        }
    }
);
local Sorted = BeeTypes:GetSorted();

for _, v in ipairs(Sorted) do
    local v128 = {
        BeeType = v
    };

    if v == "Honey" then
        v128.DonatableToWindShrine = true;
    end;

    pushType(v128);
end;

pushType("BBMApology", {
    DisplayName = "BBM\'s Apology",
    Description = "Grants Honeyday and buffs because BBM is SORRY.",
    Unhatchable = true,
    Usable = true,
    CarefulUsage = true,

    UseEffect = function(u129) -- Line: 3277, Name: UseEffect
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        PlayerTools.ApplyBuff(u129, "Honeyday Event", 1);
        PlayerTools.ApplyBuff(u129, "Unlimited Gumdrops", 240);
        PlayerTools.GiveItems(u129, { {
                Category = "Eggs",
                Type = "Stinger",
                Amount = 455,
                VisibleSource = "BBM\'s Apology"
            }, {
                Category = "Eggs",
                Type = "Micro-Converter",
                Amount = 67,
                VisibleSource = "BBM\'s Apology",
                IgnoreCap = true
            }, {
                Category = "Eggs",
                Type = "BloomShaker",
                Amount = 6,
                VisibleSource = "BBM\'s Apology",
                IgnoreCap = true
            }, {
                Category = "Eggs",
                Type = "LoadedDice",
                Amount = 4,
                VisibleSource = "BBM\'s Apology",
                IgnoreCap = true
            }, {
                Category = "Eggs",
                Type = "BlackBalloon",
                Amount = 1,
                VisibleSource = "BBM\'s Apology",
                IgnoreCap = true
            } });
        local v130 = PlayerTools.GetPosition(u129) or Vector3.new(0, 0, 0);
        local SoundTools = require(game.ReplicatedStorage.SoundTools);
        local Sound = Instance.new("Sound");
        Sound.SoundId = "rbxassetid://139128219805000";
        SoundTools.Play(Sound, v130, 5);
        local NectarTypes = require(game.ReplicatedStorage.NectarTypes);
        task.spawn(function() -- Line: 3305
            -- upvalues: NectarTypes (copy), PlayerTools (copy), u129 (copy)
            task.wait();

            for i, _ in pairs(NectarTypes.GetTypes()) do
                if not PlayerTools.IsActive(u129) then
                    break;
                end;

                local v131 = PlayerTools.GetPosition(u129) or Vector3.new(0, 0, 0);
                PlayerTools.GiveNectar(u129, i, 172800, v131);
                task.wait(1.5);
            end;
        end);

        return true;
    end
});
pushType(
    "Eviction",
    {
        DisplayName = "Eviction",
        Description = "Removes a bee from the hive.",
        Transform = true,
        Hidden = true,
        RBCDisable = true,
        CellType = "Empty"
    }
);
pushType(
    "CheaterFlag",
    {
        DisplayName = "Cheater Flag",
        Description = "This account has been marked for cheating. If you feel this was a false flag please message Onett.",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType(
    "AccountWipe",
    {
        DisplayName = "Account Wipe",
        Description = "This account has been wiped for cheating. If you feel this was a false flag please message Onett.",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType(
    "SysHoney",
    {
        DisplayName = "Honey",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType(
    "Xmas2020Tracker",
    {
        DisplayName = "Xmas 2020 Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType(
    "Xmas2020GiftBox",
    {
        DisplayName = "Xmas 2020 Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType(
    "Xmas2020BundleTrack",
    {
        DisplayName = "Xmas 2020 Bundle Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType(
    "Xmas2021Tracker",
    {
        DisplayName = "Xmas 2021 Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType(
    "Xmas2021GiftBox",
    {
        DisplayName = "Xmas 2021 Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType(
    "Xmas2021BundleTrack",
    {
        DisplayName = "Xmas 2021 Bundle Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType(
    "Xmas2022Tracker",
    {
        DisplayName = "Xmas 2021 Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType(
    "Xmas2022GiftBox",
    {
        DisplayName = "Xmas 2022 Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType(
    "Xmas2022BundleTrack",
    {
        DisplayName = "Xmas 2021 Bundle Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType(
    "Xmas2024Tracker",
    {
        DisplayName = "Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType(
    "Xmas2024GiftBox",
    {
        DisplayName = "Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType(
    "Xmas2024BundleTrack",
    {
        DisplayName = "Bundle Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType(
    "Xmas2024BTracker",
    {
        DisplayName = "Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType(
    "Xmas2025Tracker",
    {
        DisplayName = "Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType(
    "Xmas2026Tracker",
    {
        DisplayName = "Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType(
    "Xmas2026GiftBox",
    {
        DisplayName = "Quest Tracker",
        Description = "",
        Hidden = true,
        System = true,
        Unhatchable = true
    }
);
pushType("GamesEventSilver", {
    DisplayName = "\"The Games\" Silver",
    HideRow = true,
    System = true,
    Unhatchable = true,

    OnGive = function(p132, p133, u134) -- Line: 3594, Name: OnGive
        if not u134 then
            return;
        end;

        require(game.ServerStorage.PlayerTools).Alert(u134, "⛳ You\'ve earned a ROBLOX \"The Games\" Silver! 🏆");
        local u135 = { 2405942858278797, 2319866042256962, 1542941371970028 };
        local u136 = p132.Eggs.GamesEventSilver or 0;

        if u136 < 1 or #u135 < u136 then
            return;
        end;

        local BadgeService = game:GetService("BadgeService");
        local _, _ = pcall(function() -- Line: 3613
            -- upvalues: BadgeService (copy), u134 (copy), u135 (copy), u136 (copy)
            BadgeService:AwardBadge(u134.userId, u135[u136]);
        end);
        warn("should award badge", u135[u136]);
    end
});
pushType("GamesEventShine", {
    DisplayName = "ROBLOX \"The Games\" Shine",
    HideRow = true,
    System = true,
    Unhatchable = true,
    TokenColor = Color3.fromRGB(138, 138, 138),

    OnGive = function(p137, p138, u139) -- Line: 3630, Name: OnGive
        if not u139 then
            return;
        end;

        local u140 = { 3192957900724803, 832007155053848, 818810142005219, 734800433228557, 1781056303372269 };
        local u141 = p137.Eggs.GamesEventShine or 0;

        if u141 < 1 or #u140 < u141 then
            return;
        end;

        local BadgeService = game:GetService("BadgeService");
        local _, _ = pcall(function() -- Line: 3651
            -- upvalues: BadgeService (copy), u139 (copy), u140 (copy), u141 (copy)
            BadgeService:AwardBadge(u139.userId, u140[u141]);
        end);
        print("should award badge", u140[u141]);
    end
});
pushType("HolidayEventToken", {
    DisplayName = "Roblox Winter Spotlight Standard Token",
    HideRow = true,
    System = true,
    Unhatchable = true,
    TokenColor = Color3.fromRGB(138, 138, 138),

    OnGive = function(p142, p143, u144) -- Line: 3668, Name: OnGive
        task.spawn(function() -- Line: 3670
            -- upvalues: u144 (copy)
            task.wait();

            if not u144 then
                return;
            end;

            local BadgeService = game:GetService("BadgeService");
            local _, _ = pcall(function() -- Line: 3679
                -- upvalues: BadgeService (copy), u144 (ref)
                BadgeService:AwardBadge(u144.userId, 1059976926838216);
            end);
        end);
    end
});

for i, v in pairs(u2) do
    v.Name = i;
    local v145 = script:FindFirstChild(i .. "Icon");

    if v145 then
        v.Icon = v145.Texture;
    elseif v.Transform then
        v.Icon = "rbxassetid://1471882621";
    else
        v.Icon = "rbxassetid://1471846464";
    end;

    local v146 = script:FindFirstChild(i .. "IconSquare");

    if v146 then
        v.ProportionateIcon = v.Icon;
        v.Icon = v146.Texture;
    else
        v.ProportionateIcon = v.Icon;
    end;
end;

local PlayerActives = require(game.ReplicatedStorage.PlayerActives);
local RunService = game:GetService("RunService");

for i, v in pairs(u2) do
    if v.Usable then
        local v151 = v.UseEffect and RunService:IsServer() and function(p147) -- Line: 3733
            -- upvalues: i (copy)
            local v148, v149, v150 = require(game.ServerStorage.ItemUseUtil).PlayerUse(p147, i);

            return v148, v149, v150;
        end or nil;
        local v152;

        if v.FreeUse then
            v152 = nil;
        else
            v152 = not v.UseCost and {
                Category = "Eggs",
                Amount = 1,
                Alert = false,
                Logged = false,
                Type = i
            } or v.UseCost;
        end;

        local v153 = PlayerActives.new({
            Name = v.DisplayName,
            Cooldown = v.UseCooldown,
            CanAutoPress = v.CanAutoPress,
            Action = v151,
            Cost = v152,
            SaveOnUse = v.SaveOnUse,
            HiveHubDisable = v.HiveHubDisable,
            BannedPlaceTypes = v.BannedPlaceTypes,
            Icon = v.Icon
        });

        if v.ClientUseEffect then
            v153.ClientEffect = v.ClientUseEffect;
        end;

        v.PlayerActive = v153;
    end;
end;

function u1.GetOrderedNames(p154) -- Line: 3793
    -- upvalues: u3 (copy)
    return u3;
end;

function u1.PickRandomCellType(p155, p156, p157, p158) -- Line: 3797
    -- upvalues: u2 (copy), HCCellTypes (copy)
    local v159 = u2[p156];

    if not v159 then
        return nil;
    end;

    if v159.CellType then
        return v159.CellType;
    end;

    if not p158 then
        local RarityRates = v159.RarityRates;
        local math_random_ret = math.random();
        p158 = "Legendary";

        for i, v in pairs(RarityRates) do
            if v > 0 then
                math_random_ret = math_random_ret - v;

                if math_random_ret <= 0 then
                    p158 = i;
                    break;
                end;
            end;
        end;
    end;

    local RarityPool = HCCellTypes:GetRarityPool(p158);

    return RarityPool[math.random(1, #RarityPool)];
end;

local function mockRarityTest() -- Line: 3870
    local u160 = {};

    local function rarityTest() -- Line: 3874
        -- upvalues: u160 (copy)
        local math_random_ret = math.random();
        local v161 = "Legendary";

        for i, v in pairs({
            Common = 0,
            Rare = 0.6999599999999999,
            Epic = 0.27,
            Legendary = 0.03,
            Mythic = 0.00004,
            Event = 0
        }) do
            if v > 0 then
                math_random_ret = math_random_ret - v;

                if math_random_ret <= 0 then
                    v161 = i;
                    break;
                end;
            end;
        end;

        u160[v161] = (u160[v161] or 0) + 1;
    end;

    for i = 1, 10000000 do
        rarityTest();
        local _ = i;
    end;

    for i, v in pairs(u160) do
        print(i .. ": 1 in " .. tostring(1 / (v / 10000000)));
    end;
end;

function u1.GetTypes(p162) -- Line: 3942
    -- upvalues: u2 (copy)
    return u2;
end;

function u1.GetType(p163, p164) -- Line: 3944
    -- upvalues: u2 (copy)
    return u2[p164];
end;

function u1.Get(p165) -- Line: 3946
    -- upvalues: u2 (copy)
    return u2[p165];
end;

function u1.Exists(p166) -- Line: 3948
    -- upvalues: u2 (copy)
    return u2[p166] ~= nil;
end;

return u1;