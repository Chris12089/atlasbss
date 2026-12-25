-- Decompiled with Potassium's decompiler.

local v1 = {};
local Menus = require(game.ReplicatedStorage.Menus);
require(game.ReplicatedStorage.ClientStatCache);
local Events = require(game.ReplicatedStorage.Events);
local Value = script:WaitForChild("Color").Value;
local MenuTitle = require(game.ReplicatedStorage.Gui.MenuTitle);
local u2 = Value:lerp(Color3.fromRGB(255, 255, 255), 0.55);
local u3 = nil;
local ChinaPolicyService = require(game.ReplicatedStorage.ChinaPolicyService);
ChinaPolicyService:WaitForReady();
local u4 = ChinaPolicyService:IsActive();
local u5 = {
    {
        Section = "Conversion"
    },
    "Convert Rate",
    "Convert Rate At Hive",
    "Bonus Convert Amount",
    {
        Section = "Criticals"
    },
    "Critical Chance",
    "Critical Power",
    "Super-Crit Chance",
    "Super-Crit Power",
    {
        Section = "Abilities"
    },
    "Bee Ability Rate",
    "Ability Token Lifespan",
    "Ability Dupe Chance",
    {
        Section = "Pollen By Color"
    },
    "Pollen",
    "White Pollen",
    "Red Pollen",
    "Blue Pollen",
    {
        Section = "Pollen By Source"
    },
    "Tool Pollen",
    "Bee Gather Pollen",
    "Bee Ability Pollen",
    "Bomb Pollen",
    "Buzz Bomb Pollen",
    "Red Bomb Pollen",
    "Blue Bomb Pollen",
    "Bubble Pollen",
    "Flame Pollen",
    "Lob Pollen",
    {
        Section = "Instant Conversion"
    },
    "Instant Conversion",
    "Instant White Conv",
    "Instant Red Conv",
    "Instant Blue Conv",
    "Instant Bomb Conv",
    "Instant Flame Conv",
    "Unique Instant Conv",
    "Effective Instant Conv",
    {
        Section = "Honey"
    },
    "Honey Per Pollen",
    "Honey At Hive",
    "Honey From Tokens",
    {
        Section = "Player"
    },
    "Movespeed",
    "Jump Power",
    "Defense",
    "Loot Luck",
    {
        Section = "Bees"
    },
    "Bee Movespeed",
    "Bond From Treats",
    "Bond From Battle",
    {
        Section = "Attack"
    },
    "Bee Attack",
    "Red Attack",
    "Blue Attack",
    "Colorless Attack",
    "Attack Multiplier",
    "Bee Attack Speed",
    {
        Section = "Goo"
    },
    "Goo",
    "Goo Conversion",
    "Honey Per Goo",
    {
        Section = "Capacity"
    },
    "Base Capacity",
    "Capacity Multiplier",
    "White Field Capacity",
    "Red Field Capacity",
    "Blue Field Capacity",
    {
        Section = "Hive Totals"
    },
    "Convert Total",
    "Gather Total",
    "Attack Total"
};
local u6 = {
    ["Ability Dupe Chance"] = true
};
local u7 = {
    ["Convert Rate"] = "Multiplies the amount of pollen your bees can convert to honey at a time (applies anywhere).",
    ["Convert Rate At Hive"] = "Multiplies the amount of pollen your bees can convert to honey at a time while at the hive.\nStacks with Convert Rate. Also refered to as \"Hive Convert Rate\" in some cases.",
    ["Bonus Convert Amount"] = "Adds to the base amount of pollen your bees can convert to honey at a time.",
    ["Base Capacity"] = "How much pollen you can carry, before applying multipliers.",
    ["Capacity Multiplier"] = "Multiplies the amount of pollen you can store in your container.",
    ["Instant Conversion"] = "When collecting pollen, this percentage is instantly converted to honey.",
    ["Instant White Conv"] = "When collecting white pollen, this percentage is instantly converted to honey.",
    ["Instant Red Conv"] = "When collecting red pollen, this percentage is instantly converted to honey.",
    ["Instant Blue Conv"] = "When collecting blue collecting pollen, this percentage is instantly converted to honey.",
    ["Instant Bomb Conv"] = "Pollen collected through Bombs has this percentage instantly converted.",
    ["Instant Bubble Conv"] = "Pollen collected through Bubbles has this percentage instantly converted.",
    ["Instant Flame Conv"] = "Pollen collected through Flames has this percentage instantly converted.",
    ["Critical Chance"] = "The probability of performing a critical hit when collecting pollen or attacking enemies.\nCritical hits multiply the values by Critical Power.",
    ["Critical Power"] = "How much pollen and damage is increased when performing critical hits.",
    ["Super-Crit Chance"] = "The probability for a critical hit to Super-Crit.\nSuper-Crits deal 33% more damage and collect twice as much pollen\nas a regular critical hit, and are instantly converted.",
    ["Super-Crit Power"] = "The amount pollen is multiplied by when performing Super-Crits (after applying Critical Power).\nSuper-crit attacks are only increased by 33% as much as pollen Super-crits.",
    ["Loot Luck"] = "Improves the odds of obtaining items when defeating enemies.",
    ["Bee Ability Rate"] = "Reduces the cooldown times of your bee\'s abilities, increasing how often they can be used.\nExample: At 200%, bees will produce about twice as many abilities in any given duration.",
    Pollen = "Multiplies pollen from all sources.",
    ["White Pollen"] = "Multiplies pollen from white flowers.",
    ["Red Pollen"] = "Multiplies pollen from red flowers.",
    ["Blue Pollen"] = "Multiplies pollen from blue flowers.",
    ["Bee Ability Pollen"] = "Multiplies pollen gathered from all bee abilities.\nThis includes Bubbles and Flames generated by their passives.",
    ["Bomb Pollen"] = "Multiplies pollen gathered by all \"Bomb\" abilities.",
    ["Buzz Bomb Pollen"] = "Multiplies pollen gathered by \"Buzz Bomb\" abilities.",
    ["Red Bomb Pollen"] = "Multiplies pollen gathered by \"Red Bomb\" abilities.",
    ["Blue Bomb Pollen"] = "Multiplies pollen gathered by \"Blue Bomb\" abilities.",
    ["Bubble Pollen"] = "Multiplies pollen gathered from Bubbles (spawned by certain bees and abilities).",
    ["Flame Pollen"] = "Multiplies pollen gathered from Flames (spawned by certain bees and abilities).",
    ["Bee Gather Pollen"] = "Multiplies pollen directly gathered by bees.",
    ["Tool Pollen"] = "Multiplies pollen gathered by your collecting tool.",
    ["Honey Per Pollen"] = "Increases the amount of honey obtained when converting pollen to honey.",
    ["Honey At Hive"] = "Increases the amount of honey obtained when converting pollen to honey at the hive.\n(Does not apply to instant conversion.)",
    Movespeed = "How many studs your character moves per second.",
    ["Jump Power"] = "How high your character is able to jump.",
    Defense = "Damage to the player is reduced by this percent.",
    ["Bond From Treats"] = "Multiplies the amount of bond obtained when feeding treats to bees.",
    ["Bond From Battle"] = "Multiplies the amount of bond obtained when defeating enemies.",
    ["Honey From Tokens"] = "Multiplies the amount of honey obtained when collecting honey tokens.",
    ["Bee Attack"] = "Increases base attack power of all bees.",
    ["Red Attack"] = "Increases base attack power of red bees.",
    ["Blue Attack"] = "Increases base attack power of blue bees.",
    ["Colorless Attack"] = "Increases base attack power of colorless bees.",
    ["Attack Multiplier"] = "Multiplies attack of all bees.",
    ["Bee Attack Speed"] = "Shortens the time each of your bees\' attacks takes.\nExample: At 200%, an attack takes half as long.",
    Goo = "Multiplies all collected goo.",
    ["Goo Conversion"] = "Instantly converts pollen equal to this percentage of goo collected at the same time.",
    ["Gather Total"] = "The combined Gather Amount of all your bees (before general Pollen multipliers are applied).",
    ["Convert Total"] = "The combined Convert Amount of all your bees (with all active multipliers applied).",
    ["Attack Total"] = "The combined Attack of all your bees (with all active multipliers applied).",
    ["White Field Capacity"] = "The maximum multiplier applied to your bag when standing in fields with White flowers.\nThe bonus is proportionate to the amount of White flowers in the field.",
    ["Red Field Capacity"] = "The maximum multiplier applied to your bag when standing in fields with Red flowers.\nThe bonus is proportionate to the amount of Red flowers in the field.",
    ["Blue Field Capacity"] = "The maximum multiplier applied to your bag when standing in fields with Blue flowers.\nThe bonus is proportionate to the amount of Blue flowers in the field.",
    ["Lob Pollen"] = "Multiplies pollen from Lobs.",
    ["Unique Instant Conv"] = "The total of all your Unique Instant Conversion.\nEach source of it applies by itself, so they are multiplied together instead of added up.",
    ["Effective Instant Conv"] = "The percentage of pollen instantly converted to honey with everything combined.\nIncludes Instant Conversion, all Unique Instant Conversion, and Instant Conversion related to the field you\'re standing in.\nDoes not include source-specific Instant Conversion (eg. Instant Bomb Conversion) or Goo Conversion.",
    ["Honey Per Goo"] = "Multiplies the amount of honey obtained from goo.",
    ["Ability Token Lifespan"] = "Multiplies how long ability tokens last before they disappear.",
    ["Bee Movespeed"] = "Multiplies how fast your bees move.",
    ["Ability Dupe Chance"] = "The probability of an ability token being duplicated when you collect it."
};
local StatRow = script:FindFirstChild("StatRow");
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
ScreenInfo.ResizeGui(StatRow);
local StatTitleBar = script:FindFirstChild("StatTitleBar");
ScreenInfo.ResizeGui(StatTitleBar);
local CubMenuButton = script:FindFirstChild("CubMenuButton");
ScreenInfo.ResizeGui(CubMenuButton);
local TradeRequestButton = script:FindFirstChild("TradeRequestButton");
ScreenInfo.ResizeGui(TradeRequestButton);
local LeaderboardsButton = script:FindFirstChild("LeaderboardsButton");
ScreenInfo.ResizeGui(LeaderboardsButton);
local u8 = {};
local MouseoverBox = require(game.ReplicatedStorage.Gui.MouseoverBox);

local function makeStatSectionCaption(p9) -- Line: 247
    -- upvalues: StatRow (copy)
    local v10 = StatRow:Clone();
    v10.Name = p9 .. " Section";
    v10.BackgroundTransparency = 1;
    local Value2 = v10:FindFirstChild("Value");

    if Value2 then
        Value2:Destroy();
    end;

    local Title = v10:FindFirstChild("Title");
    local Scale = Title.Position.X.Scale;
    Title.Position = UDim2.new(Scale, 0, 0, 0);
    Title.Size = UDim2.new(1 - Scale * 2, 0, 1, 0);
    Title.TextYAlignment = Enum.TextYAlignment.Bottom;
    Title.Text = p9;

    return v10;
end;

local u11 = nil;

local function statRowWanted(p12) -- Line: 268
    -- upvalues: u11 (ref), u6 (copy)
    local v13 = u11 and u11[p12];

    if not u6[p12] then
        return (not u11 or v13 ~= nil) and true or false;
    end;

    local v14;

    if v13 == nil or type(v13.Value) ~= "number" then
        v14 = false;
    else
        v14 = v13.Value > 0;
    end;

    return v14;
end;

local function setStatRowShown(p15, p16) -- Line: 277
    -- upvalues: u3 (ref)
    local Parent = p15.Parent;

    if not Parent then
        return;
    end;

    if p16 == not p15:GetAttribute("StatRowHidden") then
        return;
    end;

    local v17 = p15.Size.Y.Offset + u3.RowPadY;

    if not p16 then
        v17 = -v17;
    end;

    local Offset = p15.Position.Y.Offset;

    for _, child in ipairs(Parent:GetChildren()) do
        if child ~= p15 and (child:IsA("GuiObject") and Offset <= child.Position.Y.Offset) then
            child.Position = child.Position + UDim2.new(0, 0, 0, v17);
        end;
    end;

    Parent.CanvasSize = Parent.CanvasSize + UDim2.new(0, 0, 0, v17);
    p15.Visible = p16;
    p15:SetAttribute("StatRowHidden", not p16 or nil);
end;

local function u18() -- Line: 296
end;

(function() -- Line: 298, Name: createStatRows
    -- upvalues: u8 (ref), u5 (copy), StatRow (copy)
    u8 = {};

    for _, v in ipairs(u5) do
        if type(v) ~= "table" then
            local v19 = StatRow:Clone();
            v19.Name = v .. " Row";
            v19:FindFirstChild("Title").Text = v .. ":";
            v19:FindFirstChild("Value").Text = "";
            u8[v] = v19;
        end;
    end;
end)();

local function addStatRows(u20) -- Line: 328
    -- upvalues: u18 (ref), setStatRowShown (copy), u11 (ref), u6 (copy), u5 (copy), u3 (ref), makeStatSectionCaption (copy), u8 (ref), MouseoverBox (copy), u7 (copy), Events (copy)
    local u21 = {};

    u18 = function() -- Line: 333
        -- upvalues: u21 (copy), setStatRowShown (ref), u11 (ref), u6 (ref)
        for i, v in pairs(u21) do
            if v.Parent then
                local v22 = u11 and u11[i];
                local v23;

                if u6[i] then
                    if v22 == nil or type(v22.Value) ~= "number" then
                        v23 = false;
                    else
                        v23 = v22.Value > 0;
                    end;
                else
                    v23 = (not u11 or v22 ~= nil) and true or false;
                end;

                setStatRowShown(v, v23);
            end;
        end;
    end;

    for _, v in ipairs(u5) do
        if type(v) == "table" then
            if v.Section then
                u3.AddRow(function() -- Line: 348
                    -- upvalues: makeStatSectionCaption (ref), v (copy)
                    return makeStatSectionCaption(v.Section);
                end);
            end;
        else
            u3.AddRow(function() -- Line: 355
                -- upvalues: u8 (ref), v (copy), u21 (copy), MouseoverBox (ref), u20 (copy), u7 (ref)
                local v24 = u8[v]:Clone();
                u21[v] = v24;
                MouseoverBox.Register(v24, function() -- Line: 359
                    -- upvalues: u20 (ref), u7 (ref), v (ref)
                    if u20.IsOpen then
                        return nil;
                    end;

                    return u7[v];
                end, workspace.TranslationContexts.SystemMenu);

                return v24;
            end);
        end;
    end;

    u3.DoOnOpen(function() -- Line: 375
        -- upvalues: u18 (ref), u3 (ref), Events (ref), u11 (ref), u21 (copy)
        u18();
        task.spawn(function() -- Line: 377
            -- upvalues: u3 (ref), Events (ref), u11 (ref), u21 (ref), u18 (ref)
            task.wait();

            while u3 and u3.IsOpen do
                local v25 = Events.ClientCall("RetrievePlayerStatsSummary");

                if v25 then
                    u11 = v25;
                end;

                for i, v in pairs(v25) do
                    local v26 = u21[i];

                    if v26 ~= nil and v26:FindFirstChild("Value") then
                        v26:FindFirstChild("Value").Text = v.Desc;
                        v26.Value.TextScaled = string.len(v.Desc) > 6;
                    end;
                end;

                u18();
                task.wait(1);
            end;
        end);
    end);
end;

function v1.Create() -- Line: 427
    -- upvalues: u3 (ref), Menus (copy), Value (copy), MenuTitle (copy), u2 (copy), u4 (ref), StatTitleBar (copy), TradeRequestButton (copy), LeaderboardsButton (copy), CubMenuButton (copy), MouseoverBox (copy), addStatRows (copy)
    u3 = Menus.Make("System", Value);
    u3.HasTab = true;
    u3.DisplayName = "System Menu";
    u3.Decal = "http://www.roblox.com/asset/?id=183390139";
    u3.BackgroundTransparency = 0.2;
    local u27 = require(game.ReplicatedStorage.Gui.CubMenu).Create();
    u3.AddChild(u27);
    local ScreenInfo2 = require(game.ReplicatedStorage.ScreenInfo);
    MenuTitle.AddTo(u3, "System Menu", u2);
    u3.AddRow(function() -- Line: 456
        -- upvalues: ScreenInfo2 (copy)
        local v28 = script.PromoCodeBox:Clone();
        ScreenInfo2.ResizeGui(v28);
        require(game.ReplicatedStorage.PromoCodes).InitBox(v28);

        return v28;
    end);

    if not u4 then
        u3.AddRow(function() -- Line: 478
            -- upvalues: StatTitleBar (ref)
            local v29 = StatTitleBar:Clone();
            v29.Title.TextScaled = true;
            v29.Title.Text = "   Follow @OnettDev on Twitter for codes   ";
            v29.Title.TextStrokeTransparency = 1;
            v29.Size = UDim2.new(0, v29.Size.X.Offset, 0, v29.Size.Y.Offset * 0.6);

            return v29;
        end);
    end;

    u3.AddRow(function() -- Line: 496
        -- upvalues: TradeRequestButton (ref)
        local v30 = TradeRequestButton:Clone();
        local u31 = false;
        v30.ButtonOpen.MouseButton1Click:Connect(function(p32) -- Line: 501
            -- upvalues: u31 (ref)
            if u31 then
                return;
            end;

            u31 = true;
            require(game.ReplicatedStorage.Trading);
            local PlaceInfo = require(game.ReplicatedFirst.PlaceInfo);

            if not game.Workspace:FindFirstChild("GlobalSettings"):FindFirstChild("TradeEnabled").Value then
                require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("Trade is currently disabled on all servers.");
                task.wait(0.2);
                u31 = false;

                return;
            end;

            if game.Workspace:FindFirstChild("GlobalSettings"):FindFirstChild("TradeRestrictedToHiveHub").Value and not PlaceInfo.IsHiveHub then
                require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("Trading is currently only enabled in the Hive Hub.");
                task.wait(0.2);
                u31 = false;

                return;
            end;

            local TradeRequestGui = require(game.ReplicatedStorage.Gui.TradeRequestGui);
            local LocalPlayer = game:GetService("Players").LocalPlayer;

            if TradeRequestGui.PlayerCanTrade(LocalPlayer) then
                TradeRequestGui.ToggleOutgoingRequestList();
                task.wait(0.2);
                u31 = false;

                return;
            end;

            require(game.ReplicatedStorage.Gui.MessagePromptBox).Show(
                "You must have the following Badges to trade: Playtime Cadet, Ability Cadet Badge, and Battle Hotshot.",
                true
            );
            task.wait(0.2);
            u31 = false;
        end);

        return v30;
    end);
    u3.AddRow(function() -- Line: 555
        -- upvalues: LeaderboardsButton (ref)
        local v33 = LeaderboardsButton:Clone();
        local u34 = false;
        v33.ButtonOpen.MouseButton1Click:Connect(function(p35) -- Line: 560
            -- upvalues: u34 (ref)
            if u34 then
                return;
            end;

            u34 = true;
            require(game.ReplicatedStorage.Gui.LeaderboardsGui).Toggle();
            task.wait(0.2);
            u34 = false;
        end);

        return v33;
    end);
    u3.AddRow(function() -- Line: 580
        -- upvalues: CubMenuButton (ref), u27 (copy), u3 (ref)
        local v36 = CubMenuButton:Clone();
        local u37 = false;
        v36.ButtonOpen.MouseButton1Click:Connect(function(p38) -- Line: 585
            -- upvalues: u37 (ref), u27 (ref), u3 (ref)
            if u37 then
                return;
            end;

            u37 = true;

            if u27 and u27.IsOpen then
                return;
            end;

            local Child = u3.GetChild("CubConsole");

            if Child then
                Child.Toggle();
            end;

            task.wait(0.2);
            u37 = false;
        end);

        return v36;
    end);
    u3.AddRow(function() -- Line: 613
        -- upvalues: StatTitleBar (ref)
        local v39 = StatTitleBar:Clone();
        v39.Title.Text = "Options:";

        return v39;
    end);
    local u40 = script.MusicMuteBox:Clone();
    u40.Title.TextStrokeTransparency = 1;
    u40.Title.TextColor3 = Color3.new(0.192157, 0.192157, 0.192157);
    u3.AddRow(function() -- Line: 627
        -- upvalues: u40 (copy), ScreenInfo2 (copy), u27 (copy)
        local u41 = u40:Clone();
        ScreenInfo2.ResizeGui(u41);
        local MusicPlayer = require(game.ReplicatedStorage.MusicPlayer);

        if MusicPlayer.GetMuted() then
            u41.ButtonOn.BackgroundTransparency = 0.7;
        else
            u41.ButtonOff.BackgroundTransparency = 0.7;
        end;

        u41.ButtonOn.MouseButton1Click:Connect(function() -- Line: 647
            -- upvalues: u27 (ref), MusicPlayer (copy), u41 (copy)
            if u27 and u27.IsOpen then
                return;
            end;

            MusicPlayer.SetMute(false);
            u41.ButtonOn.BackgroundTransparency = 0;
            u41.ButtonOff.BackgroundTransparency = 0.7;
            local v42 = require(game.ReplicatedStorage.ClientStatCache):Get();

            if v42.Settings then
                v42.Settings.MusicMuted = false;
            end;

            require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", "MusicMuted", false);
        end);
        u41.ButtonOff.MouseButton1Click:Connect(function() -- Line: 666
            -- upvalues: u27 (ref), MusicPlayer (copy), u41 (copy)
            if u27 and u27.IsOpen then
                return;
            end;

            MusicPlayer.SetMute(true);
            u41.ButtonOff.BackgroundTransparency = 0;
            u41.ButtonOn.BackgroundTransparency = 0.7;
            local v43 = require(game.ReplicatedStorage.ClientStatCache):Get();

            if v43.Settings then
                v43.Settings.MusicMuted = true;
            end;

            require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", "MusicMuted", true);
        end);

        return u41;
    end);
    u3.AddRow(function() -- Line: 695
        -- upvalues: u40 (copy), ScreenInfo2 (copy), u27 (copy)
        local u44 = u40:Clone();
        u44.Name = "ShowPollenBox";
        u44.Title.Text = "Pollen Text";
        ScreenInfo2.ResizeGui(u44);
        local v45 = require(game.ReplicatedStorage.ClientStatCache):Get();

        if v45 and (v45.Settings and v45.Settings.PollenPopUps == false) then
            u44.ButtonOn.BackgroundTransparency = 0.7;
        else
            u44.ButtonOff.BackgroundTransparency = 0.7;
        end;

        u44.ButtonOn.MouseButton1Click:Connect(function() -- Line: 726
            -- upvalues: u27 (ref), u44 (copy)
            if u27 and u27.IsOpen then
                return;
            end;

            local v46 = require(game.ReplicatedStorage.ClientStatCache):Get();

            if v46.Settings then
                v46.Settings.PollenPopUps = true;
            end;

            require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", "PollenPopUps", true);
            u44.ButtonOn.BackgroundTransparency = 0;
            u44.ButtonOff.BackgroundTransparency = 0.7;
        end);
        u44.ButtonOff.MouseButton1Click:Connect(function() -- Line: 743
            -- upvalues: u27 (ref), u44 (copy)
            if u27 and u27.IsOpen then
                return;
            end;

            local v47 = require(game.ReplicatedStorage.ClientStatCache):Get();

            if v47.Settings then
                v47.Settings.PollenPopUps = false;
            end;

            require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", "PollenPopUps", false);
            u44.ButtonOff.BackgroundTransparency = 0;
            u44.ButtonOn.BackgroundTransparency = 0.7;
        end);

        return u44;
    end);
    u3.AddRow(function() -- Line: 768
        -- upvalues: u40 (copy), ScreenInfo2 (copy), u27 (copy)
        local u48 = u40:Clone();
        u48.Name = "LargePollenText";
        u48.Title.Text = "Abbreviate Pollen";
        ScreenInfo2.ResizeGui(u48);
        local v49 = require(game.ReplicatedStorage.ClientStatCache):Get();

        if v49.Settings.PollenTextLarge == nil and true or v49.Settings.PollenTextLarge == false then
            u48.ButtonOff.BackgroundTransparency = 0.7;
        else
            u48.ButtonOn.BackgroundTransparency = 0.7;
        end;

        u48.ButtonOn.MouseButton1Click:Connect(function() -- Line: 792
            -- upvalues: u27 (ref), u48 (copy)
            if u27 and u27.IsOpen then
                return;
            end;

            local v50 = require(game.ReplicatedStorage.ClientStatCache):Get();

            if v50.Settings then
                v50.Settings.PollenTextLarge = false;
            end;

            require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", "PollenTextLarge", false);
            u48.ButtonOn.BackgroundTransparency = 0;
            u48.ButtonOff.BackgroundTransparency = 0.7;
        end);
        u48.ButtonOff.MouseButton1Click:Connect(function() -- Line: 809
            -- upvalues: u27 (ref), u48 (copy)
            if u27 and u27.IsOpen then
                return;
            end;

            local v51 = require(game.ReplicatedStorage.ClientStatCache):Get();

            if v51.Settings then
                v51.Settings.PollenTextLarge = true;
            end;

            require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", "PollenTextLarge", true);
            u48.ButtonOff.BackgroundTransparency = 0;
            u48.ButtonOn.BackgroundTransparency = 0.7;
        end);

        return u48;
    end);
    u3.AddRow(function() -- Line: 833
        -- upvalues: u40 (copy), ScreenInfo2 (copy), u27 (copy)
        local u52 = u40:Clone();
        u52.Name = "AllowTradeRequests";
        u52.Title.Text = "Allow Trade Requests";
        ScreenInfo2.ResizeGui(u52);

        if require(game.ReplicatedStorage.ClientStatCache):Get().Settings.TRequests then
            u52.ButtonOff.BackgroundTransparency = 0.7;
        else
            u52.ButtonOn.BackgroundTransparency = 0.7;
        end;

        u52.ButtonOn.MouseButton1Click:Connect(function() -- Line: 856
            -- upvalues: u27 (ref), u52 (copy)
            if u27 and u27.IsOpen then
                return;
            end;

            local v53 = require(game.ReplicatedStorage.ClientStatCache):Get();

            if v53.Settings then
                v53.Settings.TRequests = true;
            end;

            require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", "TRequests", true);
            u52.ButtonOn.BackgroundTransparency = 0;
            u52.ButtonOff.BackgroundTransparency = 0.7;
        end);
        u52.ButtonOff.MouseButton1Click:Connect(function() -- Line: 873
            -- upvalues: u27 (ref), u52 (copy)
            if u27 and u27.IsOpen then
                return;
            end;

            local v54 = require(game.ReplicatedStorage.ClientStatCache):Get();

            if v54.Settings then
                v54.Settings.TRequests = false;
            end;

            require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", "TRequests", false);
            u52.ButtonOff.BackgroundTransparency = 0;
            u52.ButtonOn.BackgroundTransparency = 0.7;
        end);

        return u52;
    end);
    u3.AddRow(function() -- Line: 895
        -- upvalues: u40 (copy), ScreenInfo2 (copy), u27 (copy)
        local u55 = u40:Clone();
        u55.Name = "HideOtherBees";
        u55.Title.Text = "Hide Other Bees";
        ScreenInfo2.ResizeGui(u55);

        if require(game.ReplicatedStorage.ClientStatCache):Get().Settings.HideOtherBees then
            u55.ButtonOff.BackgroundTransparency = 0.7;
        else
            u55.ButtonOn.BackgroundTransparency = 0.7;
        end;

        u55.ButtonOn.MouseButton1Click:Connect(function() -- Line: 920
            -- upvalues: u27 (ref), u55 (copy)
            if u27 and u27.IsOpen then
                return;
            end;

            local v56 = require(game.ReplicatedStorage.ClientStatCache):Get();

            if v56.Settings then
                v56.Settings.HideOtherBees = true;
            end;

            require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", "HideOtherBees", true);
            u55.ButtonOn.BackgroundTransparency = 0;
            u55.ButtonOff.BackgroundTransparency = 0.7;
            require(game.ReplicatedStorage.LocalBees).HideOtherPlayersBees();
        end);
        u55.ButtonOff.MouseButton1Click:Connect(function() -- Line: 943
            -- upvalues: u27 (ref), u55 (copy)
            if u27 and u27.IsOpen then
                return;
            end;

            local v57 = require(game.ReplicatedStorage.ClientStatCache):Get();

            if v57.Settings then
                v57.Settings.HideOtherBees = false;
            end;

            require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", "HideOtherBees", false);
            u55.ButtonOff.BackgroundTransparency = 0;
            u55.ButtonOn.BackgroundTransparency = 0.7;
            require(game.ReplicatedStorage.LocalBees).RevealOtherPlayersBees();
        end);

        return u55;
    end);
    u3.AddRow(function() -- Line: 968
        -- upvalues: u40 (copy), ScreenInfo2 (copy), u27 (copy)
        local u58 = u40:Clone();
        u58.Name = "HideGlitchFX";
        u58.Title.Text = "Reduce Strobing VFX";
        ScreenInfo2.ResizeGui(u58);

        if require(game.ReplicatedStorage.ClientStatCache):Get().Settings.HideGlitchFX then
            u58.ButtonOff.BackgroundTransparency = 0.7;
        else
            u58.ButtonOn.BackgroundTransparency = 0.7;
        end;

        u58.ButtonOn.MouseButton1Click:Connect(function() -- Line: 993
            -- upvalues: u27 (ref), u58 (copy)
            if u27 and u27.IsOpen then
                return;
            end;

            local v59 = require(game.ReplicatedStorage.ClientStatCache):Get();

            if v59.Settings then
                v59.Settings.HideGlitchFX = true;
            end;

            require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", "HideGlitchFX", true);
            u58.ButtonOn.BackgroundTransparency = 0;
            u58.ButtonOff.BackgroundTransparency = 0.7;
        end);
        u58.ButtonOff.MouseButton1Click:Connect(function() -- Line: 1013
            -- upvalues: u27 (ref), u58 (copy)
            if u27 and u27.IsOpen then
                return;
            end;

            local v60 = require(game.ReplicatedStorage.ClientStatCache):Get();

            if v60.Settings then
                v60.Settings.HideGlitchFX = false;
            end;

            require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", "HideGlitchFX", false);
            u58.ButtonOff.BackgroundTransparency = 0;
            u58.ButtonOn.BackgroundTransparency = 0.7;
        end);

        return u58;
    end);
    local SETTINGS_BOX_ENABLED = require(game.ReplicatedStorage.AutoJellyTools).SETTINGS_BOX_ENABLED;

    if SETTINGS_BOX_ENABLED then
        u3.AddRow(function() -- Line: 1206
            -- upvalues: u40 (copy), ScreenInfo2 (copy), u27 (copy), MouseoverBox (ref)
            local AutoJellyTools = require(game.ReplicatedStorage.AutoJellyTools);
            local AutoJellySettingsBox = require(game.ReplicatedStorage.Gui.AutoJellySettingsBox);
            local v61 = u40:Clone();
            v61.Name = "AutoJelly";
            v61.Title.Text = "Auto-Jelly";
            local ButtonOn = v61.ButtonOn;
            local ButtonOff = v61.ButtonOff;
            local BackgroundColor3 = ButtonOn.BackgroundColor3;
            local BackgroundColor32 = ButtonOff.BackgroundColor3;
            local v62 = (ButtonOff.Position.X.Scale - ButtonOn.Position.X.Scale) * v61.Size.X.Offset + ButtonOff.Size.X.Offset;
            ButtonOn.Name = "ButtonOpen";
            ButtonOn.Size = UDim2.new(0, v62, 0, ButtonOn.Size.Y.Offset);
            ButtonOff:Destroy();
            ScreenInfo2.ResizeGui(v61);

            local function update() -- Line: 1230
                -- upvalues: AutoJellyTools (copy), ButtonOn (copy), BackgroundColor3 (copy), BackgroundColor32 (copy)
                local v63 = require(game.ReplicatedStorage.ClientStatCache):Get();

                if AutoJellyTools.IsOn(AutoJellyTools.GetSettings(v63)) then
                    ButtonOn.Text = "ON";
                    ButtonOn.BackgroundColor3 = BackgroundColor3;

                    return;
                end;

                ButtonOn.Text = "OFF";
                ButtonOn.BackgroundColor3 = BackgroundColor32;
            end;

            local v64 = require(game.ReplicatedStorage.ClientStatCache):Get();

            if AutoJellyTools.IsOn(AutoJellyTools.GetSettings(v64)) then
                ButtonOn.Text = "ON";
                ButtonOn.BackgroundColor3 = BackgroundColor3;
            else
                ButtonOn.Text = "OFF";
                ButtonOn.BackgroundColor3 = BackgroundColor32;
            end;

            if AutoJellySettingsBox.IsOpen() then
                AutoJellySettingsBox.Open(update);
            end;

            ButtonOn.MouseButton1Click:Connect(function() -- Line: 1248
                -- upvalues: u27 (ref), AutoJellySettingsBox (copy), update (copy)
                if u27 and u27.IsOpen then
                    return;
                end;

                AutoJellySettingsBox.Open(update);
            end);
            MouseoverBox.Register(v61, AutoJellyTools.GetMouseoverText());

            return v61;
        end);
    end;

    u3.AddRow(function() -- Line: 1268
        -- upvalues: StatTitleBar (ref)
        return StatTitleBar:Clone();
    end);
    addStatRows(u27);

    if not SETTINGS_BOX_ENABLED then
        u3.AddRow(function() -- Line: 1287
            -- upvalues: StatTitleBar (ref), MouseoverBox (ref)
            local v65 = StatTitleBar:Clone();
            v65.Title.Text = "Auto-Jelly Settings:";
            MouseoverBox.Register(v65, require(game.ReplicatedStorage.AutoJellyTools).GetMouseoverText());

            return v65;
        end);
        local u66 = {};

        local function updateAutoJellyRows() -- Line: 1303
            -- upvalues: u66 (copy)
            for _, v in pairs(u66) do
                v();
            end;
        end;

        local function clearAutoJellyBeeType() -- Line: 1309
            -- upvalues: u66 (copy)
            local AutoJellyTools = require(game.ReplicatedStorage.AutoJellyTools);
            local v67 = require(game.ReplicatedStorage.ClientStatCache):Get();

            if v67 and (v67.Settings and v67.Settings[AutoJellyTools.BEE_TYPE_SETTING]) then
                require(game.ReplicatedStorage.ClientStatTools).SetSetting(AutoJellyTools.BEE_TYPE_SETTING, false);
                require(game.ReplicatedStorage.Gui.AutoJellyBeePicker).Refresh();

                for _, v in pairs(u66) do
                    v();
                end;
            end;
        end;

        local function pushAutoJellyButton(u68, u69) -- Line: 1322
            -- upvalues: u3 (ref), ScreenInfo2 (copy), u66 (copy), u27 (copy), clearAutoJellyBeeType (copy)
            u3.AddRow(function() -- Line: 1325
                -- upvalues: u68 (copy), u69 (copy), ScreenInfo2 (ref), u66 (ref), u27 (ref), clearAutoJellyBeeType (ref)
                local u70 = script.MusicMuteBox:Clone();
                u70.Name = "RerollUntil" .. u68;
                u70.Title.Text = (u69 or "Until ") .. u68;
                ScreenInfo2.ResizeGui(u70);
                local v71 = require(game.ReplicatedStorage.ClientStatCache):Get();
                local u72 = "RollTo" .. u68;

                if v71 and (v71.Settings and v71.Settings[u72] == true) and true or false then
                    u70.ButtonOff.BackgroundTransparency = 0.7;
                else
                    u70.ButtonOn.BackgroundTransparency = 0.7;
                end;

                u66[u68] = function() -- Line: 1359
                    -- upvalues: u72 (copy), u70 (copy)
                    local v73 = require(game.ReplicatedStorage.ClientStatCache):Get();

                    if v73 and (v73.Settings and v73.Settings[u72] == true) then
                        u70.ButtonOn.BackgroundTransparency = 0;
                        u70.ButtonOff.BackgroundTransparency = 0.7;

                        return;
                    end;

                    u70.ButtonOn.BackgroundTransparency = 0.7;
                    u70.ButtonOff.BackgroundTransparency = 0;
                end;

                u70.ButtonOn.MouseButton1Click:Connect(function() -- Line: 1371
                    -- upvalues: u27 (ref), u72 (copy), u70 (copy), u68 (ref), clearAutoJellyBeeType (ref)
                    if u27 and u27.IsOpen then
                        return;
                    end;

                    local v74 = require(game.ReplicatedStorage.ClientStatCache):Get();

                    if v74.Settings then
                        v74.Settings[u72] = true;
                    end;

                    require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", u72, true);
                    u70.ButtonOn.BackgroundTransparency = 0;
                    u70.ButtonOff.BackgroundTransparency = 0.7;

                    if u68 == "Legendary" or u68 == "Mythic" then
                        clearAutoJellyBeeType();
                    end;
                end);
                u70.ButtonOff.MouseButton1Click:Connect(function() -- Line: 1395
                    -- upvalues: u27 (ref), u72 (copy), u70 (copy)
                    if u27 and u27.IsOpen then
                        return;
                    end;

                    local v75 = require(game.ReplicatedStorage.ClientStatCache):Get();

                    if v75.Settings then
                        v75.Settings[u72] = false;
                    end;

                    require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", u72, false);
                    u70.ButtonOff.BackgroundTransparency = 0;
                    u70.ButtonOn.BackgroundTransparency = 0.7;
                end);

                return u70;
            end);
        end;

        local function pushAutoJellyBeeTypeRow() -- Line: 1422
            -- upvalues: u3 (ref), ScreenInfo2 (copy), u66 (copy), u27 (copy), updateAutoJellyRows (copy), MouseoverBox (ref)
            u3.AddRow(function() -- Line: 1427
                -- upvalues: ScreenInfo2 (ref), u66 (ref), u27 (ref), updateAutoJellyRows (ref), MouseoverBox (ref)
                local AutoJellyTools = require(game.ReplicatedStorage.AutoJellyTools);
                local v76 = script.MusicMuteBox:Clone();
                v76.Name = "RerollUntilBeeType";
                v76.Title.Text = "Until Bee Type";
                local ButtonOn = v76.ButtonOn;
                local ButtonOff = v76.ButtonOff;
                local BackgroundColor3 = ButtonOn.BackgroundColor3;
                local BackgroundColor32 = ButtonOff.BackgroundColor3;
                local v77 = (ButtonOff.Position.X.Scale - ButtonOn.Position.X.Scale) * v76.Size.X.Offset + ButtonOff.Size.X.Offset;
                ButtonOn.Name = "ButtonPick";
                ButtonOn.Size = UDim2.new(0, v77, 0, ButtonOn.Size.Y.Offset);
                ButtonOn.TextScaled = true;
                local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
                UITextSizeConstraint.MaxTextSize = ButtonOn.TextSize;
                UITextSizeConstraint.Parent = ButtonOn;
                ButtonOff:Destroy();
                ScreenInfo2.ResizeGui(v76);

                function u66.BeeType() -- Line: 1455
                    -- upvalues: AutoJellyTools (copy), ButtonOn (copy), BackgroundColor3 (copy), BackgroundColor32 (copy)
                    local v78 = require(game.ReplicatedStorage.ClientStatCache):Get();
                    local Settings = AutoJellyTools.GetSettings(v78);

                    if Settings.BeeType then
                        ButtonOn.Text = Settings.BeeType .. " Bee";
                        ButtonOn.BackgroundColor3 = BackgroundColor3;

                        return;
                    end;

                    ButtonOn.Text = "OFF";
                    ButtonOn.BackgroundColor3 = BackgroundColor32;
                end;

                local v79 = require(game.ReplicatedStorage.ClientStatCache):Get();
                local Settings = AutoJellyTools.GetSettings(v79);

                if Settings.BeeType then
                    ButtonOn.Text = Settings.BeeType .. " Bee";
                    ButtonOn.BackgroundColor3 = BackgroundColor3;
                else
                    ButtonOn.Text = "OFF";
                    ButtonOn.BackgroundColor3 = BackgroundColor32;
                end;

                ButtonOn.MouseButton1Click:Connect(function() -- Line: 1470
                    -- upvalues: u27 (ref), updateAutoJellyRows (ref)
                    if u27 and u27.IsOpen then
                        return;
                    end;

                    require(game.ReplicatedStorage.Gui.AutoJellyBeePicker).Open(updateAutoJellyRows);
                end);
                MouseoverBox.Register(v76, "Use jellies until a specific bee type is found. Click the button to choose the bee.");

                return v76;
            end);
        end;

        local u80 = "Legendary";
        local u81 = nil;
        u3.AddRow(function() -- Line: 1325
            -- upvalues: u80 (copy), u81 (copy), ScreenInfo2 (copy), u66 (copy), u27 (copy), clearAutoJellyBeeType (copy)
            local u82 = script.MusicMuteBox:Clone();
            u82.Name = "RerollUntil" .. u80;
            u82.Title.Text = (u81 or "Until ") .. u80;
            ScreenInfo2.ResizeGui(u82);
            local v83 = require(game.ReplicatedStorage.ClientStatCache):Get();
            local u84 = "RollTo" .. u80;

            if v83 and (v83.Settings and v83.Settings[u84] == true) and true or false then
                u82.ButtonOff.BackgroundTransparency = 0.7;
            else
                u82.ButtonOn.BackgroundTransparency = 0.7;
            end;

            u66[u80] = function() -- Line: 1359
                -- upvalues: u84 (copy), u82 (copy)
                local v85 = require(game.ReplicatedStorage.ClientStatCache):Get();

                if v85 and (v85.Settings and v85.Settings[u84] == true) then
                    u82.ButtonOn.BackgroundTransparency = 0;
                    u82.ButtonOff.BackgroundTransparency = 0.7;

                    return;
                end;

                u82.ButtonOn.BackgroundTransparency = 0.7;
                u82.ButtonOff.BackgroundTransparency = 0;
            end;

            u82.ButtonOn.MouseButton1Click:Connect(function() -- Line: 1371
                -- upvalues: u27 (ref), u84 (copy), u82 (copy), u80 (ref), clearAutoJellyBeeType (ref)
                if u27 and u27.IsOpen then
                    return;
                end;

                local v86 = require(game.ReplicatedStorage.ClientStatCache):Get();

                if v86.Settings then
                    v86.Settings[u84] = true;
                end;

                require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", u84, true);
                u82.ButtonOn.BackgroundTransparency = 0;
                u82.ButtonOff.BackgroundTransparency = 0.7;

                if u80 == "Legendary" or u80 == "Mythic" then
                    clearAutoJellyBeeType();
                end;
            end);
            u82.ButtonOff.MouseButton1Click:Connect(function() -- Line: 1395
                -- upvalues: u27 (ref), u84 (copy), u82 (copy)
                if u27 and u27.IsOpen then
                    return;
                end;

                local v87 = require(game.ReplicatedStorage.ClientStatCache):Get();

                if v87.Settings then
                    v87.Settings[u84] = false;
                end;

                require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", u84, false);
                u82.ButtonOff.BackgroundTransparency = 0;
                u82.ButtonOn.BackgroundTransparency = 0.7;
            end);

            return u82;
        end);
        local u88 = "Mythic";
        local u89 = nil;
        u3.AddRow(function() -- Line: 1325
            -- upvalues: u88 (copy), u89 (copy), ScreenInfo2 (copy), u66 (copy), u27 (copy), clearAutoJellyBeeType (copy)
            local u90 = script.MusicMuteBox:Clone();
            u90.Name = "RerollUntil" .. u88;
            u90.Title.Text = (u89 or "Until ") .. u88;
            ScreenInfo2.ResizeGui(u90);
            local v91 = require(game.ReplicatedStorage.ClientStatCache):Get();
            local u92 = "RollTo" .. u88;

            if v91 and (v91.Settings and v91.Settings[u92] == true) and true or false then
                u90.ButtonOff.BackgroundTransparency = 0.7;
            else
                u90.ButtonOn.BackgroundTransparency = 0.7;
            end;

            u66[u88] = function() -- Line: 1359
                -- upvalues: u92 (copy), u90 (copy)
                local v93 = require(game.ReplicatedStorage.ClientStatCache):Get();

                if v93 and (v93.Settings and v93.Settings[u92] == true) then
                    u90.ButtonOn.BackgroundTransparency = 0;
                    u90.ButtonOff.BackgroundTransparency = 0.7;

                    return;
                end;

                u90.ButtonOn.BackgroundTransparency = 0.7;
                u90.ButtonOff.BackgroundTransparency = 0;
            end;

            u90.ButtonOn.MouseButton1Click:Connect(function() -- Line: 1371
                -- upvalues: u27 (ref), u92 (copy), u90 (copy), u88 (ref), clearAutoJellyBeeType (ref)
                if u27 and u27.IsOpen then
                    return;
                end;

                local v94 = require(game.ReplicatedStorage.ClientStatCache):Get();

                if v94.Settings then
                    v94.Settings[u92] = true;
                end;

                require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", u92, true);
                u90.ButtonOn.BackgroundTransparency = 0;
                u90.ButtonOff.BackgroundTransparency = 0.7;

                if u88 == "Legendary" or u88 == "Mythic" then
                    clearAutoJellyBeeType();
                end;
            end);
            u90.ButtonOff.MouseButton1Click:Connect(function() -- Line: 1395
                -- upvalues: u27 (ref), u92 (copy), u90 (copy)
                if u27 and u27.IsOpen then
                    return;
                end;

                local v95 = require(game.ReplicatedStorage.ClientStatCache):Get();

                if v95.Settings then
                    v95.Settings[u92] = false;
                end;

                require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", u92, false);
                u90.ButtonOff.BackgroundTransparency = 0;
                u90.ButtonOn.BackgroundTransparency = 0.7;
            end);

            return u90;
        end);
        u3.AddRow(function() -- Line: 1427
            -- upvalues: ScreenInfo2 (copy), u66 (copy), u27 (copy), updateAutoJellyRows (copy), MouseoverBox (ref)
            local AutoJellyTools = require(game.ReplicatedStorage.AutoJellyTools);
            local v96 = script.MusicMuteBox:Clone();
            v96.Name = "RerollUntilBeeType";
            v96.Title.Text = "Until Bee Type";
            local ButtonOn = v96.ButtonOn;
            local ButtonOff = v96.ButtonOff;
            local BackgroundColor3 = ButtonOn.BackgroundColor3;
            local BackgroundColor32 = ButtonOff.BackgroundColor3;
            local v97 = (ButtonOff.Position.X.Scale - ButtonOn.Position.X.Scale) * v96.Size.X.Offset + ButtonOff.Size.X.Offset;
            ButtonOn.Name = "ButtonPick";
            ButtonOn.Size = UDim2.new(0, v97, 0, ButtonOn.Size.Y.Offset);
            ButtonOn.TextScaled = true;
            local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
            UITextSizeConstraint.MaxTextSize = ButtonOn.TextSize;
            UITextSizeConstraint.Parent = ButtonOn;
            ButtonOff:Destroy();
            ScreenInfo2.ResizeGui(v96);

            function u66.BeeType() -- Line: 1455
                -- upvalues: AutoJellyTools (copy), ButtonOn (copy), BackgroundColor3 (copy), BackgroundColor32 (copy)
                local v98 = require(game.ReplicatedStorage.ClientStatCache):Get();
                local Settings = AutoJellyTools.GetSettings(v98);

                if Settings.BeeType then
                    ButtonOn.Text = Settings.BeeType .. " Bee";
                    ButtonOn.BackgroundColor3 = BackgroundColor3;

                    return;
                end;

                ButtonOn.Text = "OFF";
                ButtonOn.BackgroundColor3 = BackgroundColor32;
            end;

            local v99 = require(game.ReplicatedStorage.ClientStatCache):Get();
            local Settings = AutoJellyTools.GetSettings(v99);

            if Settings.BeeType then
                ButtonOn.Text = Settings.BeeType .. " Bee";
                ButtonOn.BackgroundColor3 = BackgroundColor3;
            else
                ButtonOn.Text = "OFF";
                ButtonOn.BackgroundColor3 = BackgroundColor32;
            end;

            ButtonOn.MouseButton1Click:Connect(function() -- Line: 1470
                -- upvalues: u27 (ref), updateAutoJellyRows (ref)
                if u27 and u27.IsOpen then
                    return;
                end;

                require(game.ReplicatedStorage.Gui.AutoJellyBeePicker).Open(updateAutoJellyRows);
            end);
            MouseoverBox.Register(v96, "Use jellies until a specific bee type is found. Click the button to choose the bee.");

            return v96;
        end);
        local u100 = "Gifted";
        local u101 = "Require ";
        u3.AddRow(function() -- Line: 1325
            -- upvalues: u100 (copy), u101 (copy), ScreenInfo2 (copy), u66 (copy), u27 (copy), clearAutoJellyBeeType (copy)
            local u102 = script.MusicMuteBox:Clone();
            u102.Name = "RerollUntil" .. u100;
            u102.Title.Text = (u101 or "Until ") .. u100;
            ScreenInfo2.ResizeGui(u102);
            local v103 = require(game.ReplicatedStorage.ClientStatCache):Get();
            local u104 = "RollTo" .. u100;

            if v103 and (v103.Settings and v103.Settings[u104] == true) and true or false then
                u102.ButtonOff.BackgroundTransparency = 0.7;
            else
                u102.ButtonOn.BackgroundTransparency = 0.7;
            end;

            u66[u100] = function() -- Line: 1359
                -- upvalues: u104 (copy), u102 (copy)
                local v105 = require(game.ReplicatedStorage.ClientStatCache):Get();

                if v105 and (v105.Settings and v105.Settings[u104] == true) then
                    u102.ButtonOn.BackgroundTransparency = 0;
                    u102.ButtonOff.BackgroundTransparency = 0.7;

                    return;
                end;

                u102.ButtonOn.BackgroundTransparency = 0.7;
                u102.ButtonOff.BackgroundTransparency = 0;
            end;

            u102.ButtonOn.MouseButton1Click:Connect(function() -- Line: 1371
                -- upvalues: u27 (ref), u104 (copy), u102 (copy), u100 (ref), clearAutoJellyBeeType (ref)
                if u27 and u27.IsOpen then
                    return;
                end;

                local v106 = require(game.ReplicatedStorage.ClientStatCache):Get();

                if v106.Settings then
                    v106.Settings[u104] = true;
                end;

                require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", u104, true);
                u102.ButtonOn.BackgroundTransparency = 0;
                u102.ButtonOff.BackgroundTransparency = 0.7;

                if u100 == "Legendary" or u100 == "Mythic" then
                    clearAutoJellyBeeType();
                end;
            end);
            u102.ButtonOff.MouseButton1Click:Connect(function() -- Line: 1395
                -- upvalues: u27 (ref), u104 (copy), u102 (copy)
                if u27 and u27.IsOpen then
                    return;
                end;

                local v107 = require(game.ReplicatedStorage.ClientStatCache):Get();

                if v107.Settings then
                    v107.Settings[u104] = false;
                end;

                require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", u104, false);
                u102.ButtonOff.BackgroundTransparency = 0;
                u102.ButtonOn.BackgroundTransparency = 0.7;
            end);

            return u102;
        end);
        local u108 = "Mutation";
        local u109 = "Require ";
        u3.AddRow(function() -- Line: 1325
            -- upvalues: u108 (copy), u109 (copy), ScreenInfo2 (copy), u66 (copy), u27 (copy), clearAutoJellyBeeType (copy)
            local u110 = script.MusicMuteBox:Clone();
            u110.Name = "RerollUntil" .. u108;
            u110.Title.Text = (u109 or "Until ") .. u108;
            ScreenInfo2.ResizeGui(u110);
            local v111 = require(game.ReplicatedStorage.ClientStatCache):Get();
            local u112 = "RollTo" .. u108;

            if v111 and (v111.Settings and v111.Settings[u112] == true) and true or false then
                u110.ButtonOff.BackgroundTransparency = 0.7;
            else
                u110.ButtonOn.BackgroundTransparency = 0.7;
            end;

            u66[u108] = function() -- Line: 1359
                -- upvalues: u112 (copy), u110 (copy)
                local v113 = require(game.ReplicatedStorage.ClientStatCache):Get();

                if v113 and (v113.Settings and v113.Settings[u112] == true) then
                    u110.ButtonOn.BackgroundTransparency = 0;
                    u110.ButtonOff.BackgroundTransparency = 0.7;

                    return;
                end;

                u110.ButtonOn.BackgroundTransparency = 0.7;
                u110.ButtonOff.BackgroundTransparency = 0;
            end;

            u110.ButtonOn.MouseButton1Click:Connect(function() -- Line: 1371
                -- upvalues: u27 (ref), u112 (copy), u110 (copy), u108 (ref), clearAutoJellyBeeType (ref)
                if u27 and u27.IsOpen then
                    return;
                end;

                local v114 = require(game.ReplicatedStorage.ClientStatCache):Get();

                if v114.Settings then
                    v114.Settings[u112] = true;
                end;

                require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", u112, true);
                u110.ButtonOn.BackgroundTransparency = 0;
                u110.ButtonOff.BackgroundTransparency = 0.7;

                if u108 == "Legendary" or u108 == "Mythic" then
                    clearAutoJellyBeeType();
                end;
            end);
            u110.ButtonOff.MouseButton1Click:Connect(function() -- Line: 1395
                -- upvalues: u27 (ref), u112 (copy), u110 (copy)
                if u27 and u27.IsOpen then
                    return;
                end;

                local v115 = require(game.ReplicatedStorage.ClientStatCache):Get();

                if v115.Settings then
                    v115.Settings[u112] = false;
                end;

                require(game.ReplicatedStorage.Events).ClientCall("PlayerSettingsEvent", u112, false);
                u110.ButtonOff.BackgroundTransparency = 0;
                u110.ButtonOn.BackgroundTransparency = 0.7;
            end);

            return u110;
        end);
    end;

    return u3;
end;

function v1.Update() -- Line: 1499
    -- upvalues: u3 (ref), u18 (ref)
    if u3 and u3.IsOpen then
        u3.ConstructContent();
        u18();
    end;
end;

return v1;