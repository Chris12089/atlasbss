-- Decompiled with Potassium's decompiler.

local StarterGui = game:GetService("StarterGui");
StarterGui.ResetPlayerGuiOnSpawn = false;
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false);
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false);
local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui");
local ScreenGui = PlayerGui:FindFirstChild("ScreenGui");

while ScreenGui == nil do
    task.wait();
    ScreenGui = PlayerGui:FindFirstChild("ScreenGui");
end;

local LoadingGui = require(game.ReplicatedFirst.LoadingGui);
LoadingGui.Show();
local Menus = require(game.ReplicatedStorage.Menus);
local EggMenu = require(game.ReplicatedStorage.Gui.EggMenu);
local BeeMenu = require(game.ReplicatedStorage.Gui.BeeMenu);
local QuestMenu = require(game.ReplicatedStorage.Gui.QuestMenu);
local BadgeMenu = require(game.ReplicatedStorage.Gui.BadgeMenu);
local ShopMenu = require(game.ReplicatedStorage.Gui.ShopMenu);
local SystemMenu = require(game.ReplicatedStorage.Gui.SystemMenu);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
require(game.ReplicatedStorage.Gui.BeePopUp);
local PlayerGui2 = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui");
local ScreenGui2 = PlayerGui2:WaitForChild("ScreenGui");
PlayerGui2:SetTopbarTransparency(1);
local v1 = nil;

while v1 == nil do
    v1 = ClientStatCache:Get();
end;

local v2 = Menus.Make("Menus", Color3.fromRGB(0, 0, 0));
v2.MakeContentInvisible();
local v3 = EggMenu.Create();
v2.AddChild(v3);
v2.AddChild(QuestMenu.Create());
v2.AddChild(BeeMenu.Create());
local v4 = require(game.ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).Create();
v3.AddChild(v4);
local v5 = require(game.ReplicatedStorage.Gui.StickerMenus.StickerIndex).Create();
v4.AddChild(v5);
v2.AddChild(BadgeMenu.Create());
v2.AddChild(SystemMenu.Create());
v2.AddChild(ShopMenu.Create());
local BeequipMenuManager = require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager);
local v6 = BeequipMenuManager.new("Beequip Case", "Case");
v3.AddChild(v6:CreateMenu());
local v7 = BeequipMenuManager.new("Beequip Storage", "Storage");
local v8 = v7:CreateMenu(false);
v2.AddChild(v8);
local v9 = BeequipMenuManager.new("Permanent Beequips", "Permanents");
v9:CreateMenu();
local v10 = BeequipMenuManager.new("Beequip Inbox", "Inbox");
v10:CreateMenu();
v7:AddChild(v9);
v7:AddChild(v10);
v2.Construct();
ClientStatCache.DoPostRefreshCalls();
require(game.ReplicatedStorage.MenuTools).RegisterRoot(v2);
local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);
GamepadUtil.Init();

for _, v in ipairs(v2.Children) do
    if v.HasTab then
        v.Tab.Name = v.Name .. " Tab";
        GamepadUtil.AddYMenuSelectable(v.Tab, v.Name == "Eggs");
    end;
end;

local TileSize, v11 = require(game.ReplicatedStorage.ScreenInfo).GetTileSize();
v2.Frame.Parent = ScreenGui2;
v2.Frame.Position = UDim2.new(0, 0, 0, 32 * v11);

if game.ReplicatedFirst.IsBeesmas.Value then
    local v12 = Menus.Make("RightMenus", Color3.fromRGB(0, 0, 0));
    v12.TabsRightToLeft = true;
    v12.MenuSize = UDim2.new(0, TileSize * 4, 0, TileSize * 5.5);
    v12.MakeContentInvisible();
    local BeesmasShopMenu = require(game.ReplicatedStorage.Gui.BeesmasShopMenu);
    v12.AddChild(BeesmasShopMenu.Create());
    v12.Construct();
    v12.Frame.Parent = ScreenGui2;
    v12.Frame.Position = UDim2.new(1, 0, 0.5, -320 * v11);
end;

v2.UpdateAlerts();
require(game.ReplicatedStorage.Gui.MouseoverBox).Init();
require(game.ReplicatedStorage.Gui.PlayerActivesGui).Init(ScreenGui2);
require(game.ReplicatedStorage.Gui.TileDisplay).Init(ScreenGui2);
local Tutorial = require(game.ReplicatedStorage.Gui.Tutorial);
Tutorial.Init(ScreenGui2);
GamepadUtil.AddYMenuSelectable(Tutorial.OpenButton, true);
require(game.ReplicatedStorage.Gui.QuestionBox).Init(ScreenGui2);
require(game.ReplicatedStorage.Gui.MessagePromptBox).Init(ScreenGui2);
require(game.ReplicatedStorage.Gui.QuantityBox).Init(ScreenGui2);
require(game.ReplicatedStorage.Gui.ServerMessageBox).Init(ScreenGui2);
require(game.ReplicatedStorage.Gui.ErrorMessageBox).Init(ScreenGui2);
require(game.ReplicatedStorage.Gui.BeeInspector).Init(ScreenGui2);
require(game.ReplicatedStorage.Gui.PopupStack).Init(ScreenGui2);
require(game.ReplicatedStorage.Gui.RewardsPopUp).Init(ScreenGui2);
require(game.ReplicatedStorage.Gui.BlenderGui).Init(ScreenGui2);
require(game.ReplicatedStorage.Gui.BoostMarketGui).Init(ScreenGui2);
require(game.ReplicatedStorage.Gui.MinigameGui).Init(ScreenGui2);
require(game.ReplicatedStorage.Gui.WindShrineGui).Init(ScreenGui2);
require(game.ReplicatedStorage.Gui.StickBugChallengeGui).Init(ScreenGui2);
require(game.ReplicatedStorage.Gui.RoboBearGui).Init(ScreenGui2);
require(game.ReplicatedStorage.Gui.RoboPartyGui).Init(ScreenGui2);
require(game.ReplicatedStorage.Gui.ScreenParticles).Init();
require(game.ReplicatedStorage.Gui.TradeGui).Init(ScreenGui2);

if game.ReplicatedFirst.IsBeesmas.Value then
    require(game.ReplicatedStorage.Gui.BeesmasShopMenu).CreateTab();
end;

GamepadUtil.InitYMenuSelect();
local v13 = {};

for _, v in ipairs({ "EggHuntLayer", "Menus", "BackpackGui", "MeterHUD", "UnderPopUpFrame", "ActivateButton", "PromoPopUp", "TutorialButton", "Alerts", "PlayerActivesGui", "RoboPartyInfo", "ChallengeInfo", "Shop", "XmasTree", "NPC", "PopupStack", "ServerMessage", "MessageBox", "BeeStats", "RewardsPopUp", "BlurShade", "MiscPopUpFrame", "Blender", "RoboBearPrompt", "Tutorial", "BeePopUp", "MinigameLayer", "TradeLayer", "MouseoverBox", "MessagePromptBox", "QuantityBox", "QuestionBox", "ErrorMessage", "LoadingMessage", "CursorLayer" }) do
    local v14 = ScreenGui2:WaitForChild(v);
    v14.Parent = nil;
    table.insert(v13, v14);
end;

ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
local v15 = 1;

for _, v in ipairs(v13) do
    v.ZIndex = v15;
    v15 = v15 + 1;
    v.Parent = ScreenGui2;
end;

local PlaceInfo = require(game.ReplicatedFirst.PlaceInfo);

if PlaceInfo.PlaceType == "Classic Minigame" then
    require(game.ReplicatedStorage.Gui.RetroChallengeGui).Init();
end;

require(game.ReplicatedStorage.Stickers.StickerPrinters).InitListeners();
task.wait(2);
LoadingGui.Hide();
task.spawn(function() -- Line: 545
    -- upvalues: PlaceInfo (copy)
    task.wait();
    require(game.ReplicatedStorage.ChatTools).InitChat();

    if not PlaceInfo.IsHiveHub then
        require(game.ReplicatedStorage.DigitalBeeQuests).LoadPlayer();
    end;
end);
task.spawn(function() -- Line: 566
    task.wait();
    local ParticleTools = require(game.ReplicatedStorage.ParticleTools);
    local BadgeMenu2 = require(game.ReplicatedStorage.Gui.BadgeMenu);
    local QuestMenu2 = require(game.ReplicatedStorage.Gui.QuestMenu);
    local v16 = 0;

    while task.wait(0.03333333333333333) do
        ParticleTools.Update();

        if v16 % 6 == 0 then
            BadgeMenu2.CheckUpdates();
        end;

        if v16 % 15 == 0 then
            QuestMenu2.AlertCompletions();
        end;

        v16 = v16 + 1;
    end;
end);
task.spawn(function() -- Line: 596
    task.wait();
    require(game.ReplicatedStorage.MusicPlayer).UpdateLoop();
end);
task.spawn(function() -- Line: 606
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
task.wait(2);
local TouchGui = PlayerGui2:FindFirstChild("TouchGui");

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