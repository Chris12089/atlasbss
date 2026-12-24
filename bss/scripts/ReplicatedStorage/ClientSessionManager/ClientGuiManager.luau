-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;
local u3 = nil;

function u1.InitFirst() -- Line: 11
    -- upvalues: u1 (copy)
    u1._DisableCoreGuis();
    require(game.ReplicatedFirst.LoadingGui).Show();
end;

function u1.Init() -- Line: 24
    -- upvalues: u1 (copy)
    local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui");
    local ScreenGui = PlayerGui:FindFirstChild("ScreenGui");

    while ScreenGui == nil do
        task.wait();
        ScreenGui = PlayerGui:FindFirstChild("ScreenGui");
    end;

    u1._CreateMenus();
    require(game.ReplicatedStorage.ChatTools).InitChat();
    task.spawn(function() -- Line: 62
        -- upvalues: PlayerGui (copy)
        task.wait(2);
        local TouchGui = PlayerGui:FindFirstChild("TouchGui");

        if TouchGui then
            TouchGui.DisplayOrder = 7;
            local TouchControlFrame = TouchGui:FindFirstChild("TouchControlFrame");

            if TouchControlFrame then
                local Children = TouchControlFrame:GetChildren();

                for _, v in ipairs(Children) do
                    if v:IsA("ImageButton") then
                        v.ImageTransparency = 0.5;
                    end;
                end;
            end;
        end;
    end);
end;

function u1.EndLoadingSequence() -- Line: 90
    -- upvalues: u2 (ref)
    require(game.ReplicatedFirst.LoadingGui).Hide();
    task.spawn(function() -- Line: 99
        task.wait();
        require(game.ReplicatedStorage.MusicPlayer).UpdateLoop();
    end);
    task.spawn(function() -- Line: 109
        local ParticleTools = require(game.ReplicatedStorage.ParticleTools);
        local BadgeMenu = require(game.ReplicatedStorage.Gui.BadgeMenu);
        local QuestMenu = require(game.ReplicatedStorage.Gui.QuestMenu);
        local v4 = 0;

        while task.wait(0.03333333333333333) do
            ParticleTools.Update();

            if v4 % 6 == 0 then
                BadgeMenu.CheckUpdates();
            end;

            if v4 % 15 == 0 then
                QuestMenu.AlertCompletions();
            end;

            v4 = v4 + 1;
        end;
    end);
    u2 = true;
end;

function u1.PreloadAssets() -- Line: 144
    task.spawn(function() -- Line: 146
        task.wait();
        game:GetService("ContentProvider"):PreloadAsync({
            game.ReplicatedStorage.Gui,
            game.ReplicatedStorage.EggTypes,
            game.ReplicatedStorage.BeeTypes,
            game.ReplicatedStorage.RobuxDeals,
            game.ReplicatedStorage.Collectibles,
            game.ReplicatedStorage.Gui.MemoryMatch,
            game.ReplicatedStorage.Badges,
            game.StarterGui.ScreenGui.Shop,
            game.StarterGui.ScreenGui.XmasTree
        });
    end);
end;

function u1.InitUpdateLoops() -- Line: 168
    task.spawn(function() -- Line: 174
        local ParticleTools = require(game.ReplicatedStorage.ParticleTools);
        local BadgeMenu = require(game.ReplicatedStorage.Gui.BadgeMenu);
        local QuestMenu = require(game.ReplicatedStorage.Gui.QuestMenu);
        local v5 = 0;

        while task.wait(0.03333333333333333) do
            ParticleTools.Update();

            if v5 % 6 == 0 then
                BadgeMenu.CheckUpdates();
            end;

            if v5 % 15 == 0 then
                QuestMenu.AlertCompletions();
            end;

            v5 = v5 + 1;
        end;
    end);
    task.spawn(function() -- Line: 200
        task.wait(2);
        local TouchGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("TouchGui");

        if TouchGui then
            TouchGui.DisplayOrder = 7;
            local TouchControlFrame = TouchGui:FindFirstChild("TouchControlFrame");

            if TouchControlFrame then
                local Children = TouchControlFrame:GetChildren();

                for _, v in ipairs(Children) do
                    if v:IsA("ImageButton") then
                        v.ImageTransparency = 0.5;
                    end;
                end;
            end;
        end;
    end);
end;

function u1._CreateMenus() -- Line: 224
    -- upvalues: u3 (ref)
    local Menus = require(game.ReplicatedStorage.Menus);
    local EggMenu = require(game.ReplicatedStorage.Gui.EggMenu);
    local BeeMenu = require(game.ReplicatedStorage.Gui.BeeMenu);
    local QuestMenu = require(game.ReplicatedStorage.Gui.QuestMenu);
    local BadgeMenu = require(game.ReplicatedStorage.Gui.BadgeMenu);
    local ShopMenu = require(game.ReplicatedStorage.Gui.ShopMenu);
    local SystemMenu = require(game.ReplicatedStorage.Gui.SystemMenu);
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    require(game.ReplicatedStorage.Gui.BeePopUp);
    local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui");
    local ScreenGui = PlayerGui:WaitForChild("ScreenGui");
    PlayerGui:SetTopbarTransparency(1);
    local v6 = nil;

    while v6 == nil do
        v6 = ClientStatCache:Get();
    end;

    local v7 = Menus.Make("Menus", Color3.fromRGB(0, 0, 0));
    u3 = v7;
    v7.MakeContentInvisible();
    local v8 = EggMenu.Create();
    v7.AddChild(v8);
    v7.AddChild(QuestMenu.Create());
    v7.AddChild(BeeMenu.Create());
    local v9 = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).Create();
    v8.AddChild(v9);
    local v10 = require(game.ReplicatedStorage.Gui.StickerMenus.StickerIndex).Create();
    v9.AddChild(v10);
    v7.AddChild(BadgeMenu.Create());
    v7.AddChild(SystemMenu.Create());
    v7.AddChild(ShopMenu.Create());
    local BeequipMenuManager = require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager);
    local v11 = BeequipMenuManager.new("Beequip Case", "Case");
    v8.AddChild(v11:CreateMenu());
    local v12 = BeequipMenuManager.new("Beequip Storage", "Storage");
    local v13 = v12:CreateMenu(false);
    v7.AddChild(v13);
    local v14 = BeequipMenuManager.new("Permanent Beequips", "Permanents");
    v14:CreateMenu();
    local v15 = BeequipMenuManager.new("Beequip Inbox", "Inbox");
    v15:CreateMenu();
    v12:AddChild(v14);
    v12:AddChild(v15);
    v7.Construct();
    ClientStatCache.DoPostRefreshCalls();
    require(game.ReplicatedStorage.MenuTools).RegisterRoot(v7);
    local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);
    GamepadUtil.Init();

    for _, v in ipairs(v7.Children) do
        if v.HasTab then
            v.Tab.Name = v.Name .. " Tab";
            GamepadUtil.AddYMenuSelectable(v.Tab, v.Name == "Eggs");
        end;
    end;

    local TileSize, v16 = require(game.ReplicatedStorage.ScreenInfo).GetTileSize();
    v7.Frame.Parent = ScreenGui;
    v7.Frame.Position = UDim2.new(0, 0, 0, 32 * v16);

    if game.ReplicatedFirst.IsBeesmas.Value then
        local v17 = Menus.Make("RightMenus", Color3.fromRGB(0, 0, 0));
        v17.TabsRightToLeft = true;
        v17.MenuSize = UDim2.new(0, TileSize * 4, 0, TileSize * 5.5);
        v17.MakeContentInvisible();
        local BeesmasShopMenu = require(game.ReplicatedStorage.Gui.BeesmasShopMenu);
        v17.AddChild(BeesmasShopMenu.Create());
        v17.Construct();
        v17.Frame.Parent = ScreenGui;
        v17.Frame.Position = UDim2.new(1, 0, 0.5, -320 * v16);
    end;

    v7.UpdateAlerts();
    require(game.ReplicatedStorage.Gui.MouseoverBox).Init();
    require(game.ReplicatedStorage.Gui.PlayerActivesGui).Init(ScreenGui);
    require(game.ReplicatedStorage.Gui.TileDisplay).Init(ScreenGui);
    local Tutorial = require(game.ReplicatedStorage.Gui.Tutorial);
    Tutorial.Init(ScreenGui);
    GamepadUtil.AddYMenuSelectable(Tutorial.OpenButton, true);
    require(game.ReplicatedStorage.Gui.QuestionBox).Init(ScreenGui);
    require(game.ReplicatedStorage.Gui.MessagePromptBox).Init(ScreenGui);
    require(game.ReplicatedStorage.Gui.QuantityBox).Init(ScreenGui);
    require(game.ReplicatedStorage.Gui.AutoJellyProgress).Init(ScreenGui);
    require(game.ReplicatedStorage.Gui.ServerMessageBox).Init(ScreenGui);
    require(game.ReplicatedStorage.Gui.ErrorMessageBox).Init(ScreenGui);
    require(game.ReplicatedStorage.Gui.BeeInspector).Init(ScreenGui);
    require(game.ReplicatedStorage.Gui.PopupStack).Init(ScreenGui);
    require(game.ReplicatedStorage.Gui.RewardsPopUp).Init(ScreenGui);
    require(game.ReplicatedStorage.Gui.BlenderGui).Init(ScreenGui);
    require(game.ReplicatedStorage.Gui.BoostMarketGui).Init(ScreenGui);
    require(game.ReplicatedStorage.Gui.MinigameGui).Init(ScreenGui);
    require(game.ReplicatedStorage.Gui.WindShrineGui).Init(ScreenGui);
    require(game.ReplicatedStorage.Gui.StickBugChallengeGui).Init(ScreenGui);
    require(game.ReplicatedStorage.Gui.RoboBearGui).Init(ScreenGui);
    require(game.ReplicatedStorage.Gui.RoboPartyGui).Init(ScreenGui);
    require(game.ReplicatedStorage.Gui.ScreenParticles).Init();
    require(game.ReplicatedStorage.Gui.TradeGui).Init(ScreenGui);

    if game.ReplicatedFirst.IsBeesmas.Value then
        require(game.ReplicatedStorage.Gui.BeesmasShopMenu).CreateTab();
    end;

    GamepadUtil.InitYMenuSelect();
    local v18 = {};

    for _, v in ipairs({ "EggHuntLayer", "Menus", "BackpackGui", "MeterHUD", "UnderPopUpFrame", "ActivateButton", "PromoPopUp", "TutorialButton", "Alerts", "PlayerActivesGui", "RoboPartyInfo", "ChallengeInfo", "Shop", "XmasTree", "NPC", "PopupStack", "ServerMessage", "MessageBox", "BeeStats", "RewardsPopUp", "BlurShade", "MiscPopUpFrame", "Blender", "RoboBearPrompt", "Tutorial", "BeePopUp", "AutoJellyBox", "MinigameLayer", "TradeLayer", "MouseoverBox", "MessagePromptBox", "QuantityBox", "QuestionBox", "ErrorMessage", "CursorLayer" }) do
        local v19 = ScreenGui:WaitForChild(v);
        v19.Parent = nil;
        table.insert(v18, v19);
    end;

    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    local v20 = 1;

    for _, v in ipairs(v18) do
        v.ZIndex = v20;
        v20 = v20 + 1;
        v.Parent = ScreenGui;
    end;

    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        require(game.ReplicatedStorage.Gui.RetroChallengeGui).Init();
    end;
end;

function u1._DisableCoreGuis() -- Line: 573
    local StarterGui = game:GetService("StarterGui");
    StarterGui.ResetPlayerGuiOnSpawn = false;
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false);
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false);
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false);
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu, false);
end;

function u1.InitListeners() -- Line: 585
end;

return u1;