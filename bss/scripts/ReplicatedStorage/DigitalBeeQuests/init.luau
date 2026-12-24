-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {
    ["&"] = "rbxassetid://5892392292",
    ["*"] = "rbxassetid://5892394733",
    ["{"] = "rbxassetid://5892395910",
    ["?"] = "rbxassetid://5892396760",
    ["~"] = "rbxassetid://5892397746",
    S = script.LetterS.Texture,
    D = script.LetterD.Texture,
    C = script.LetterC.Texture,
    M = script.LetterM.Texture
};
task.spawn(function() -- Line: 24
    -- upvalues: u2 (copy)
    task.wait();
    local ContentProvider = game:GetService("ContentProvider");
    local v3 = { script.Sounds };

    for _, v in pairs(u2) do
        local Decal = Instance.new("Decal");
        Decal.Texture = v;
        table.insert(v3, Decal);
    end;

    ContentProvider:PreloadAsync(v3);
end);
local GlitchFX = require(game.ReplicatedStorage.GlitchFX);
local MusicPlayer = require(game.ReplicatedStorage.MusicPlayer);
local Events = require(game.ReplicatedStorage.Events);

local function getPlayerChar() -- Line: 50
    return game:GetService("Players").LocalPlayer.Character;
end;

function u1.AnimateBookReward() -- Line: 56
    local v4 = script.HowToProgramBASIC:Clone();
    local v5 = v4.Size * 1.5;
    local v6 = v4.Orientation + Vector3.new(0, 360, 0);
    v4.Size = v5 * 0.01;
    v4.Parent = game.Workspace;
    local TweenService = game:GetService("TweenService");
    TweenService:Create(v4, TweenInfo.new(2.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
        Size = v5
    }):Play();
    TweenService:Create(v4, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Orientation = v6
    }):Play();
end;

function u1.UserIDToPassword(p7) -- Line: 89
    local v8 = (1 + (p7 % 65536 * 65536 + math.floor(p7 / 65536))) * (1 + p7) % 4294967296;
    local Random_new_ret = Random.new(v8);
    local v9 = { "&", "*", "{", "?", "~" };
    local v10 = "";

    for i = 1, 4 do
        local v11 = Random_new_ret:NextInteger(1, #v9);
        v10 = v10 .. v9[v11];
        table.remove(v9, v11);
        local _ = i;
    end;

    return v10;
end;

function u1.GetLocalPlayerPassword() -- Line: 126
    -- upvalues: u1 (copy)
    local LocalPlayer = game:GetService("Players").LocalPlayer;

    if LocalPlayer then
        return u1.UserIDToPassword(LocalPlayer.UserId);
    end;

    return nil;
end;

local u14 = {
    ["Dandelion Field"] = function() -- Line: 138
        -- upvalues: GlitchFX (copy)
        local Stem = game.Workspace.Decorations.Dandelion1.Stem;
        local Stem2 = game.Workspace.Decorations["Big Dandelion"].Stem;
        local v12 = game.Workspace.FlowerZones["Dandelion Field"];
        GlitchFX.GlitchPartColor(Stem);
        GlitchFX.GlitchPartColor(Stem2);
        GlitchFX.AuraAroundPart(Stem, 1, 2);
        GlitchFX.AuraAroundPart(Stem2, 1, 2);
        GlitchFX.AuraAroundPart(v12, 1, 5);
    end,

    ["Blue Flower Field"] = function() -- Line: 154
        -- upvalues: GlitchFX (copy)
        GlitchFX.AuraAroundPart(game.Workspace.FlowerZones["Blue Flower Field"], 1, 5, nil, 12);

        for i = 1, 5 do
            local v13;

            if math.random() < 0.4 then
                v13 = i;

                for _, child in ipairs(game.Workspace.Decorations.Misc["Blue Flower " .. i]:GetChildren()) do
                    if not child:FindFirstChild("ColorTag") then
                        local Color3Value = Instance.new("Color3Value");
                        Color3Value.Name = "ColorTag";
                        Color3Value.Value = child.Color;
                        Color3Value.Parent = child;
                    end;

                    GlitchFX.GlitchPartColor(child, child.ColorTag.Value);
                end;
            else
                v13 = i;
            end;
        end;
    end
};
local u15 = nil;

function u1.GetScene() -- Line: 191
    -- upvalues: u15 (ref)
    return u15;
end;

function u1.LoadScene() -- Line: 195
    -- upvalues: u15 (ref), GlitchFX (copy), Events (copy), u2 (copy), u1 (copy)
    if u15 then
        return u15;
    end;

    local v16 = {};
    u15 = v16;
    v16.PCPlatform = workspace.Toys.DBScreenShow.Platform;
    v16.DBCave = workspace.Map.Buildings.DBCave;
    v16.PCScreen = v16.DBCave.DBCWindow;
    v16.PCFrame = v16.DBCave.Frame;
    v16.PCRevealed = true;
    v16.DBSpawnPos = workspace.Map.Buildings.DBCave.DBSpawn;

    function v16.RevealPC(p17) -- Line: 220
        p17.PCScreen.Glass.Transparency = 0.5;

        for _, child in ipairs(p17.PCScreen:GetChildren()) do
            if child.Name == "Dot" then
                child.Transparency = 1;
            end;
        end;

        p17.PCPlatform.Transparency = 0;
        p17.PCPlatform.Circle.Transparency = 0;
        p17.PCPlatform.Circle.SurfaceGui.TextLabel.Visible = true;
    end;

    function v16.HidePC(p18) -- Line: 241
        if not p18.PCRevealed then
            return;
        end;

        p18.PCRevealed = false;
        p18.PCScreen.Glass.Transparency = 0;

        for _, child in ipairs(p18.PCScreen:GetChildren()) do
            if child.Name == "Dot" then
                child.Transparency = 0;
            end;
        end;

        p18.PCPlatform.Transparency = 1;
        p18.PCPlatform.Circle.Transparency = 1;
        p18.PCPlatform.Circle.SurfaceGui.TextLabel.Visible = false;
    end;

    v16.Walls = {
        v16.DBCave.DBCaveLeft,
        v16.DBCave.DBCaveTop2,
        v16.DBCave.DBCaveRight,
        v16.DBCave.DBCaveFloor,
        v16.DBCave.DBCaveBack
    };
    v16.WallSmilies = { v16.DBCave.DBCaveLeftSmiley, v16.DBCave.DBCaveTopSmiley, v16.DBCave.DBCaveRightSmiley };

    for _, v in ipairs(v16.Walls) do
        local Color3Value = Instance.new("Color3Value");
        Color3Value.Name = "OGColor";
        Color3Value.Value = v.Color;
        Color3Value.Parent = v;
    end;

    local Texture = script.SadFace.Texture;
    local Texture2 = script.HappyFace.Texture;

    function v16.SetVisibleSmileyCount(p19, p20) -- Line: 296
        -- upvalues: Texture2 (copy), Texture (copy)
        local v21 = 1;

        while v21 <= p20 do
            local Decal = p19.WallSmilies[v21].Decal;
            Decal.Texture = Texture2;
            Decal.Color3 = Color3.fromRGB(255, 0, 255);
            v21 = v21 + 1;
        end;

        local v22 = p20 + 1;

        while v22 <= #p19.WallSmilies do
            local Decal = p19.WallSmilies[v22].Decal;
            Decal.Texture = Texture;
            Decal.Color3 = Color3.fromRGB(255, 255, 255);
            v22 = v22 + 1;
        end;
    end;

    function v16.AnimSmileyInit(p23, p24) -- Line: 352
        -- upvalues: Texture (copy)
        local Color3_fromRGB_ret = Color3.fromRGB(12, 23, 95);
        p23.Walls[4].Color = Color3_fromRGB_ret;
        p23.Walls[5].Color = Color3_fromRGB_ret;
        local v25;

        if p24 then
            v25 = 1;
        else
            task.wait(0.15);
            v25 = 1;
        end;

        while v25 <= #p23.WallSmilies do
            local Decal = p23.WallSmilies[v25].Decal;
            Decal.Texture = Texture;
            p23.Walls[v25].Color = Color3_fromRGB_ret;
            Decal.Color3 = Color3.fromRGB(255, 255, 255);

            if not p24 then
                if v25 == 2 then
                    p23:PlaySound("Error");
                end;

                task.wait(0.15);
            end;

            v25 = v25 + 1;
        end;
    end;

    function v16.ShowGlitchAuraAroundPlayer(p26, p27) -- Line: 404
        -- upvalues: GlitchFX (ref)
        local v28 = p27 or game:GetService("Players").LocalPlayer;

        if not v28.Character then
            return false;
        end;

        local PrimaryPart = v28.Character.PrimaryPart;

        if not PrimaryPart then
            return false;
        end;

        GlitchFX.AuraAroundPart(PrimaryPart, 3, nil, nil, 13);

        return true;
    end;

    function v16.PCViewStart(p29) -- Line: 425
        local LocalCameraTools = require(game.ReplicatedStorage.LocalCameraTools);

        if LocalCameraTools.GetActiveCamState() ~= "DigitalBeeCutscene" then
            if not game:GetService("Players").LocalPlayer then
                return nil;
            end;

            LocalCameraTools.SetActiveCamState("DigitalBeeCutscene");
        end;
    end;

    function v16.PCViewStop(p30) -- Line: 442
        local LocalCameraTools = require(game.ReplicatedStorage.LocalCameraTools);

        if LocalCameraTools.GetActiveCamState() == "DigitalBeeCutscene" then
            if not game:GetService("Players").LocalPlayer then
                return nil;
            end;

            LocalCameraTools.SetActiveCamState("Default");
        end;
    end;

    function v16.PlaySound(p31, p32) -- Line: 455
        script.Sounds["Sound" .. p32]:Play();
    end;

    function v16.DBSpawnInCave(u33, p34) -- Line: 465
        -- upvalues: Events (ref), GlitchFX (ref)
        Events.ClientCall("DigitalBeeEvent", "CreateBee");
        u33.Bee = Events.ClientCall("FetchDigitalBeeModel");
        task.spawn(function() -- Line: 478
            -- upvalues: u33 (copy), GlitchFX (ref)
            while task.wait(2 + math.random() * 2) and (u33.Bee and u33.Bee.Parent) do
                GlitchFX.GlitchImageGui(u33.Bee.FaceGui.Frame.ImageLabel);
            end;
        end);
    end;

    function v16.DBAnimateSpin(p35, p36) -- Line: 492
        -- upvalues: Events (ref)
        Events.ClientCall("DigitalBeeEvent", "AnimateSpin", {
            Dur = p36 or 1
        });
    end;

    function v16.DBGlitchColors(p37) -- Line: 500
        -- upvalues: GlitchFX (ref)
        if not p37.Bee then
            return;
        end;

        GlitchFX.GlitchDigitalColors(p37.Bee);
    end;

    function v16.DBShowChar(p38, p39) -- Line: 509
        -- upvalues: u2 (ref)
        if not p38.Bee then
            return;
        end;

        p38.Bee.FaceGui.Frame.ImageLabel.Image = not p39 and "http://www.roblox.com/asset/?id=5837382928" or u2[p39];
    end;

    function v16.DBShowPassword(p40, p41) -- Line: 527
        -- upvalues: u1 (ref), GlitchFX (ref)
        local v42 = p41 or u1.GetLocalPlayerPassword();
        GlitchFX.AuraAroundPart(p40.DBSpawnPos, 2, 2, nil, 13);
        task.wait(1);
        p40:PlaySound("Melody1");

        for i = 1, string.len(v42) do
            p40:DBShowChar((string.sub(v42, i, i)));
            task.wait(1.2);
            local _ = i;
        end;

        p40:DBShowChar(nil);
        GlitchFX.AuraAroundPart(p40.DBSpawnPos, 2, 2, nil, 13);
    end;

    function v16.DBShowFieldInitials(p43, p44) -- Line: 557
        -- upvalues: GlitchFX (ref)
        local _, v45 = require(script.DBQFinalPuzzle).GetLocalUserPassword();
        GlitchFX.AuraAroundPart(p43.DBSpawnPos, 2, 2, nil, 13);
        task.wait(1);
        p43:PlaySound("Melody2");

        for i = 1, #v45 do
            p43:DBShowChar((string.sub(v45[i], 1, 1)));
            task.wait(1.2);
            local _ = i;
        end;

        p43:DBShowChar(nil);
        GlitchFX.AuraAroundPart(p43.DBSpawnPos, 2, 2, nil, 13);
    end;

    function v16.DBBeginDBQ3FieldPuzzle(u46) -- Line: 579
        -- upvalues: Events (ref), u1 (ref)
        Events.ClientCall("DigitalBeeEvent", "BeginDBQ3FieldPuzzle", {});
        task.spawn(function() -- Line: 584
            -- upvalues: u46 (copy), u1 (ref)
            task.wait();
            local LocalUserPassword = require(script.DBQ3FieldPuzzle).GetLocalUserPassword();
            local v47 = {};
            local string_sub_ret = string.sub(LocalUserPassword, 1, 1);
            table.insert(v47, string_sub_ret);
            local string_sub_ret2 = string.sub(LocalUserPassword, 2, 2);
            table.insert(v47, string_sub_ret2);
            local string_sub_ret3 = string.sub(LocalUserPassword, 3, 3);
            table.insert(v47, string_sub_ret3);
            local v48 = 1;

            repeat
                v48 = (v48 + 1 - 1) % #v47 + 1;
                u46:DBShowChar(v47[v48]);
                task.wait(0.75 + math.random() * 0.75);
            until u1.GetStep() ~= 4;

            u46:DBShowChar();
        end);
    end;
end;

local u80 = {
    [0] = {
        ReloadClient = function() -- Line: 639, Name: ReloadClient
            -- upvalues: u15 (ref)
            u15:HidePC();
        end
    },
    [1] = {
        InitClient = function() -- Line: 653, Name: InitClient
            -- upvalues: u15 (ref), GlitchFX (copy)
            GlitchFX.AuraAroundPart(workspace.Shops.BasicShop.Items["Strange Goggles"], 2, nil, nil, 20);
            u15:RevealPC();
        end,

        InitServer = function(p49) -- Line: 672, Name: InitServer
        end,

        ReloadClient = function() -- Line: 676, Name: ReloadClient
            -- upvalues: u15 (ref)
            u15:RevealPC();
        end,

        ReloadServer = function(p50) -- Line: 683, Name: ReloadServer
        end,

        CompleteClient = function() -- Line: 688, Name: CompleteClient
        end,

        CompleteServer = function(p51) -- Line: 692, Name: CompleteServer
        end,

        RevealARClient = function() -- Line: 696, Name: RevealARClient
            -- upvalues: u15 (ref)
            u15:RevealPC();
        end,

        RevealARServer = function(p52) -- Line: 701, Name: RevealARServer
        end,

        HideARClient = function() -- Line: 706, Name: HideARClient
        end
    },
    [2] = {
        InitClient = function() -- Line: 716, Name: InitClient
            -- upvalues: MusicPlayer (copy), u15 (ref), GlitchFX (copy), u1 (copy)
            MusicPlayer.SetSilence(true);
            local v53 = u15;
            local DBSpawnPos = v53.DBSpawnPos;
            v53:RevealPC();
            GlitchFX.AuraAroundPart(DBSpawnPos, 2, 2, nil, 13);
            v53:PCViewStart();
            task.wait(0.25);
            GlitchFX.AuraAroundPart(DBSpawnPos, 2, 2, nil, 13);
            task.wait(0.4);
            v53:PlaySound("Startup");
            v53:DBSpawnInCave();
            require(script.DBQPasswordPuzzle).InitializeGlyphs();
            v53:DBGlitchColors();
            v53:DBAnimateSpin(1.75);
            task.wait(1);
            GlitchFX.AuraAroundPart(DBSpawnPos, 2, 2, nil, 13);
            task.wait(1);
            GlitchFX.AuraAroundPart(DBSpawnPos, 2, 2, nil, 13);
            task.wait(1.2);
            v53:AnimSmileyInit();
            GlitchFX.AuraAroundPart(DBSpawnPos, 2, 2, nil, 13);
            task.wait(1);
            v53:DBShowPassword();
            GlitchFX.AuraAroundPart(DBSpawnPos, 2, 2, nil, 13);
            task.wait(2);
            v53:PCViewStop();
            MusicPlayer.SetSilence(false);
            task.spawn(function() -- Line: 767
                -- upvalues: u1 (ref)
                while task.wait(2 + math.random() * 6) do
                    if u1.GetStep() ~= 2 then
                        return;
                    end;

                    u1.GlitchFieldFX("Dandelion Field");
                end;
            end);
        end,

        InitServer = function(p54) -- Line: 777, Name: InitServer
        end,

        ReloadClient = function() -- Line: 781, Name: ReloadClient
            -- upvalues: u15 (ref), u1 (copy)
            local v55 = u15;
            v55:RevealPC();
            v55:DBSpawnInCave(true);
            v55:AnimSmileyInit(true);
            require(script.DBQPasswordPuzzle).InitializeGlyphs();
            task.spawn(function() -- Line: 793
                -- upvalues: u1 (ref)
                while task.wait(2 + math.random() * 6) do
                    if u1.GetStep() ~= 2 then
                        return;
                    end;

                    u1.GlitchFieldFX("Dandelion Field");
                end;
            end);
        end,

        ReloadServer = function(p56) -- Line: 803, Name: ReloadServer
        end,

        CompleteClient = function() -- Line: 808, Name: CompleteClient
        end,

        CompleteServer = function(p57) -- Line: 812, Name: CompleteServer
        end,

        RevealARClient = function() -- Line: 816, Name: RevealARClient
            -- upvalues: u15 (ref)
            u15:RevealPC();
        end,

        RevealARServer = function(p58) -- Line: 821, Name: RevealARServer
        end,

        HideARClient = function() -- Line: 826, Name: HideARClient
        end
    },
    [3] = {
        InitClient = function() -- Line: 838, Name: InitClient
            -- upvalues: GlitchFX (copy)
            GlitchFX.AuraAroundPart(script.DBRoyalJellyPos, 3, nil, nil, 13);
        end,

        InitServer = function(p59) -- Line: 849, Name: InitServer
            local LootRing = require(game.ServerStorage.LootRing);
            local v60 = {};

            for i = 1, 8 do
                table.insert(v60, {
                    Category = "Honey",
                    Amount = 64,
                    BufferMsg = true,
                    VisibleSource = "?NULL"
                });
                local _ = i;
            end;

            LootRing.Spawn(v60, script.DBRoyalJellyPos.Position, { p59 }, false, 60);
            task.wait(0.25);
            local v61 = {
                Dur = 60,
                Unlinkable = true,
                Pos = script.DBRoyalJellyPos.Position,
                Item = {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1,
                    VisibleSource = "?NULL"
                },
                Targets = { p59 }
            };
            require(game.ReplicatedStorage.Collectibles).Make(v61);
        end,

        ReloadClient = function() -- Line: 882, Name: ReloadClient
            -- upvalues: u15 (ref)
            local v62 = u15;
            v62:RevealPC();
            v62:DBSpawnInCave(true);
            v62:AnimSmileyInit(true);
        end
    },
    [4] = {
        InitClient = function() -- Line: 900, Name: InitClient
            -- upvalues: MusicPlayer (copy), u15 (ref), GlitchFX (copy)
            require(script.DBQ3FieldPuzzle).InitializeGlyphs();
            MusicPlayer.SetSilence(true);
            local v63 = u15;
            v63:PCViewStart();
            task.wait(0.6);
            GlitchFX.AuraAroundPart(v63.Walls[1], 1.5, 2, nil, 13);
            task.wait(0.4);
            v63:PlaySound("Glitch");
            task.wait(0.2);
            GlitchFX.AuraAroundPart(v63.Walls[1], 1.5, 2, nil, 13);
            GlitchFX.AuraAroundPart(v63.WallSmilies[1], 1.5, 2, nil, 13);
            task.wait(0.5);
            GlitchFX.AuraAroundPart(v63.WallSmilies[1], 1.5, 2, nil, 13);
            v63:SetVisibleSmileyCount(1);
            task.wait(1.3);
            GlitchFX.AuraAroundPart(v63.DBSpawnPos, 2, 2, nil, 13);
            v63:DBGlitchColors();
            v63:PlaySound("Melody1");
            v63:DBAnimateSpin(1.75);
            task.wait(0.5);
            v63:DBBeginDBQ3FieldPuzzle();
            task.wait(1.25);
            GlitchFX.AuraAroundPart(v63.DBSpawnPos, 2, 2, nil, 13);
            task.wait(2);
            MusicPlayer.SetSilence(false);
            v63:PCViewStop();
        end,

        ReloadClient = function() -- Line: 942, Name: ReloadClient
            -- upvalues: u15 (ref)
            local u64 = u15;
            u64:RevealPC();
            u64:DBSpawnInCave(true);
            u64:AnimSmileyInit(true);
            u64:SetVisibleSmileyCount(1);
            require(script.DBQ3FieldPuzzle).InitializeGlyphs();
            task.spawn(function() -- Line: 955
                -- upvalues: u64 (copy)
                task.wait(3);
                u64:DBBeginDBQ3FieldPuzzle();
            end);
        end
    },
    [5] = {
        InitClient = function() -- Line: 969, Name: InitClient
            -- upvalues: GlitchFX (copy), u15 (ref)
            GlitchFX.AuraAroundPart(script.TFCenter1, 3, nil, nil, 13);
            GlitchFX.AuraAroundPart(script.TFCenter2, 3, nil, nil, 13);
            GlitchFX.AuraAroundPart(script.TFCenter3, 3, nil, nil, 13);
            local v65 = u15;
            v65:DBShowChar();
            GlitchFX.AuraAroundPart(v65.Bee, 2, 2, nil, 13);
        end,

        InitServer = function(p66) -- Line: 986, Name: InitServer
            local CenterPoint = (require(game.ServerStorage.PlayerTools).PlayerToFlowerZone(p66) or require(game.ServerStorage.FlowerTools):GetZone("Clover Field")).CenterPoint;
            local LootRing = require(game.ServerStorage.LootRing);
            local v67 = {};

            for i = 1, 8 do
                table.insert(v67, {
                    Category = "Eggs",
                    Type = "Gumdrops",
                    Amount = 1,
                    BufferMsg = true,
                    VisibleSource = "0x4C4F4C"
                });
                local _ = i;
            end;

            LootRing.Spawn(v67, CenterPoint, { p66 }, false, 60);
            task.wait(0.25);
            require(game.ReplicatedStorage.Collectibles).Make({
                Dur = 60,
                Unlinkable = true,
                Pos = CenterPoint,
                Item = {
                    Category = "Eggs",
                    Type = "RoyalJelly",
                    Amount = 1,
                    VisibleSource = "0x4C4F4C"
                },
                Targets = { p66 }
            });
            local v68 = require(game.ServerStorage.DigitalBeeManager).FetchBee(p66);

            if not v68 then
                return;
            end;

            v68.Phase = "Step6";
            v68:AnimateSpin({
                Dur = 1
            });
            v68:TeleportToSpawn();
        end,

        ReloadClient = function() -- Line: 1045, Name: ReloadClient
            -- upvalues: u15 (ref)
            local v69 = u15;
            v69:RevealPC();
            v69:DBSpawnInCave(true);
            v69:AnimSmileyInit(true);
            v69:SetVisibleSmileyCount(1);
        end
    },
    [6] = {
        InitClient = function() -- Line: 1064, Name: InitClient
            -- upvalues: MusicPlayer (copy), u15 (ref), GlitchFX (copy), u1 (copy)
            require(script.DBQFinalPuzzle).InitializeGlyphs();
            MusicPlayer.SetSilence(true);
            local v70 = u15;
            v70:PCViewStart();
            task.wait(0.6);
            GlitchFX.AuraAroundPart(v70.Walls[2], 1.5, 2, nil, 13);
            task.wait(0.6);
            GlitchFX.AuraAroundPart(v70.Walls[2], 1.5, 2, nil, 13);
            GlitchFX.AuraAroundPart(v70.WallSmilies[2], 1.5, 2, nil, 13);
            task.wait(0.3);
            v70:PlaySound("Glitch");
            task.wait(0.2);
            GlitchFX.AuraAroundPart(v70.WallSmilies[2], 1.5, 2, nil, 13);
            v70:SetVisibleSmileyCount(2);
            task.wait(1.3);
            v70:DBShowFieldInitials();
            task.wait(2);
            MusicPlayer.SetSilence(false);
            v70:PCViewStop();
            task.spawn(function() -- Line: 1106
                -- upvalues: u1 (ref)
                while task.wait(2 + math.random() * 6) do
                    if u1.GetStep() ~= 6 then
                        return;
                    end;

                    u1.GlitchFieldFX("Blue Flower Field");
                end;
            end);
        end,

        ReloadClient = function() -- Line: 1116, Name: ReloadClient
            -- upvalues: u15 (ref), u1 (copy)
            local v71 = u15;
            v71:RevealPC();
            v71:DBSpawnInCave(true);
            v71:AnimSmileyInit(true);
            v71:SetVisibleSmileyCount(2);
            require(script.DBQFinalPuzzle).InitializeGlyphs();
            task.spawn(function() -- Line: 1127
                -- upvalues: u1 (ref)
                while task.wait(2 + math.random() * 6) do
                    if u1.GetStep() ~= 6 then
                        return;
                    end;

                    u1.GlitchFieldFX("Blue Flower Field");
                end;
            end);
        end
    },
    [7] = {
        InitClient = function() -- Line: 1144, Name: InitClient
            -- upvalues: GlitchFX (copy)
            GlitchFX.AuraAroundPart(script.DBRewardPos3, 3, nil, nil, 13);
        end,

        InitServer = function(p72) -- Line: 1156, Name: InitServer
            local LootRing = require(game.ServerStorage.LootRing);
            local v73 = {};

            for i = 1, 8 do
                table.insert(v73, {
                    Category = "Eggs",
                    Type = "Ticket",
                    Amount = 1,
                    BufferMsg = true,
                    VisibleSource = ">> ☺"
                });
                local _ = i;
            end;

            LootRing.Spawn(v73, script.DBRewardPos3.Position, { p72 }, false, 60);
            local v74 = {
                Dur = 60,
                Unlinkable = true,
                Pos = script.DBRewardPos3.Position,
                Item = {
                    Category = "Eggs",
                    Type = "AtomicTreat",
                    Amount = 1,
                    VisibleSource = ">> ☺"
                },
                Targets = { p72 }
            };
            require(game.ReplicatedStorage.Collectibles).Make(v74);
        end,

        ReloadClient = function() -- Line: 1187, Name: ReloadClient
            -- upvalues: u15 (ref)
            local v75 = u15;
            v75:RevealPC();
            v75:DBSpawnInCave(true);
            v75:AnimSmileyInit(true);
            v75:SetVisibleSmileyCount(2);
        end
    },
    [8] = {
        InitClient = function() -- Line: 1208, Name: InitClient
            -- upvalues: MusicPlayer (copy), u15 (ref), GlitchFX (copy), u1 (copy)
            require(script.DBQFinalPuzzle).InitializeGlyphs();
            MusicPlayer.SetSilence(true);
            local v76 = u15;
            v76:PCViewStart();
            task.wait(0.6);
            GlitchFX.AuraAroundPart(v76.Walls[3], 1.5, 2, nil, 13);
            task.wait(0.4);
            v76:PlaySound("Glitch");
            task.wait(0.2);
            GlitchFX.AuraAroundPart(v76.Walls[3], 1.5, 2, nil, 13);
            GlitchFX.AuraAroundPart(v76.WallSmilies[3], 1.5, 2, nil, 13);
            task.wait(0.5);
            GlitchFX.AuraAroundPart(v76.WallSmilies[3], 1.5, 2, nil, 13);
            v76:SetVisibleSmileyCount(3);
            task.wait(0.5);
            v76:PlaySound("Startup");
            v76.Walls[1].Color = Color3.fromRGB(140, 140, 140);
            v76.Walls[2].Color = Color3.fromRGB(0, 0, 0);
            v76.Walls[3].Color = Color3.fromRGB(140, 140, 140);
            v76.Walls[4].Color = Color3.fromRGB(0, 0, 0);
            v76.Walls[5].Color = Color3.fromRGB(0, 0, 0);
            task.wait(0.15);
            GlitchFX.AuraAroundPart(v76.DBSpawnPos, 2, 2, nil, 13);
            v76:DBGlitchColors();
            v76:DBAnimateSpin(1.75);
            task.wait(1);
            GlitchFX.AuraAroundPart(v76.DBSpawnPos, 2, 2, nil, 13);
            task.wait(2);
            v76:DBGlitchColors();
            v76:PlaySound("Melody1");
            v76:DBAnimateSpin(1);
            task.wait(0.75);
            GlitchFX.AuraAroundPart(script.DBSJPos, 3, nil, nil, 13);
            task.wait(0.15);
            u1.AnimateBookReward();
            task.wait(0.5);
            v76:PlaySound("GB");
            task.wait(2);
            MusicPlayer.SetSilence(false);
            v76:PCViewStop();
            v76.PCScreen.Glass.CanCollide = false;
            v76.PCScreen.Glass.Transparency = 1;
        end,

        InitServer = function(u77) -- Line: 1301, Name: InitServer
            task.wait(4);
            local v78 = {
                Dur = 60,
                Unlinkable = true,
                Pos = script.DBSJPos.Position,
                Item = {
                    Category = "Eggs",
                    Type = "StarJelly",
                    Amount = 1,
                    VisibleSource = "Digital Bee"
                },
                Targets = { u77 }
            };
            require(game.ReplicatedStorage.Collectibles).Make(v78);
            task.wait(2.4);
            local DigitalBeeManager = require(game.ServerStorage.DigitalBeeManager);

            if not DigitalBeeManager.FetchBee(u77) then
                return;
            end;

            DigitalBeeManager.RemovePlayer(u77);
            task.wait(1.85);
            local PlayerTools = require(game.ServerStorage.PlayerTools);
            pcall(function() -- Line: 1330
                -- upvalues: u77 (copy)
                game:GetService("BadgeService"):AwardBadge(u77.userId, 2124634293);
            end);
            PlayerTools.Alert(u77, "☺ You completed Digital Bee\'s Ready Player 2 Puzzle! ☺", "TaDah");
            PlayerTools.Alert(u77, "☺ You\'ve obtained \"How To Program BASIC\" ☺");
            PlayerTools.SetFlag(u77, "CompletedRP2");
        end,

        ReloadClient = function() -- Line: 1344, Name: ReloadClient
            -- upvalues: u15 (ref)
            local v79 = u15;
            v79:RevealPC();
            v79:SetVisibleSmileyCount(3);
            v79.PCScreen.Glass.CanCollide = false;
            v79.PCScreen.Glass.Transparency = 1;
            v79.Walls[1].Color = Color3.fromRGB(140, 140, 140);
            v79.Walls[2].Color = Color3.fromRGB(0, 0, 0);
            v79.Walls[3].Color = Color3.fromRGB(140, 140, 140);
            v79.Walls[4].Color = Color3.fromRGB(0, 0, 0);
            v79.Walls[5].Color = Color3.fromRGB(0, 0, 0);
        end
    }
};

function u1.GlitchFieldFX(p81) -- Line: 1377
    -- upvalues: u14 (copy)
    local v82 = u14[p81];

    if not v82 then
        return;
    end;

    v82();
end;

function u1.ShowPasswordCutscene() -- Line: 1386
    -- upvalues: u1 (copy), u15 (ref), MusicPlayer (copy), GlitchFX (copy)
    u1.LoadScene();
    u15:PCViewStart();
    MusicPlayer.SetSilence(true);
    task.wait(0.25);
    GlitchFX.AuraAroundPart(u15.DBSpawnPos, 2, 2, nil, 13);
    u15:DBShowPassword();
    MusicPlayer.SetSilence(false);
    task.wait(0.5);
    u15:PCViewStop();
end;

function u1.ShowFieldInitialCutscene() -- Line: 1401
    -- upvalues: u1 (copy), u15 (ref), MusicPlayer (copy), GlitchFX (copy)
    u1.LoadScene();
    u15:PCViewStart();
    MusicPlayer.SetSilence(true);
    task.wait(0.25);
    GlitchFX.AuraAroundPart(u15.DBSpawnPos, 2, 2, nil, 13);
    u15:DBShowFieldInitials();
    MusicPlayer.SetSilence(false);
    task.wait(0.5);
    u15:PCViewStop();
end;

function u1.GetStepDefinition(p83) -- Line: 1416
    -- upvalues: u80 (copy)
    return u80[p83];
end;

function u1.RevealAR() -- Line: 1429
end;

function u1.HideAR() -- Line: 1436
end;

function u1.GetStep() -- Line: 1442
    local v84 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v84 then
        return 0;
    end;

    local DBQuest = v84.DBQuest;

    if not DBQuest then
        DBQuest = {
            Step = 0
        };
        v84.DBQuest = DBQuest;
    end;

    return DBQuest.Step or 0;
end;

function u1.InitStep(p85, p86) -- Line: 1460
    -- upvalues: Events (copy), u80 (copy)
    local v87 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local DBQuest = v87.DBQuest;

    if not DBQuest then
        DBQuest = {
            Step = 0
        };
        v87.DBQuest = DBQuest;
    end;

    if p85 <= DBQuest.Step then
        return;
    end;

    DBQuest.Step = p85;

    if not p86 then
        Events.ClientCall("DigitalBeeEvent", "InitStep", {
            Step = p85
        });
    end;

    local v88 = u80[p85];

    if v88 then
        if v88.InitClient then
            v88.InitClient();
        end;

        return;
    end;

    error("no dbq step def " .. p85);
end;

function u1.IncrementStep() -- Line: 1499
    -- upvalues: u1 (copy)
    local Step = u1.GetStep();
    u1.InitStep(Step + 1);
end;

function u1.LoadPlayer() -- Line: 1507
    -- upvalues: u80 (copy), u1 (copy)
    if require(game.ReplicatedFirst.PlaceInfo).TypeInfo ~= "Main" then
        return;
    end;

    local v89 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local DBQuest = v89.DBQuest;

    if not DBQuest then
        DBQuest = {
            Step = 0
        };
        v89.DBQuest = DBQuest;
    end;

    local Step = DBQuest.Step;
    local v90 = u80[Step];

    if not v90 then
        error("no dbq step def " .. Step);

        return;
    end;

    u1.LoadScene();

    if v90.ReloadClient then
        v90.ReloadClient();
    end;
end;

return u1;