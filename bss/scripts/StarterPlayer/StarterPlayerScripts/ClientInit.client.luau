-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.Events);
require(game.ReplicatedStorage.Activatables);
require(game.ReplicatedStorage.NPCs);
local PlaceInfo = require(game.ReplicatedFirst.PlaceInfo);
print("server version: " .. game.Workspace:WaitForChild("ServerVersion").Value);
game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false);
game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu, false);
print("place version: " .. game.PlaceVersion);
require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
require(game.ReplicatedStorage.Collectors.LocalCollect).Init();
require(game.ReplicatedStorage.CollectiblesAnimator).Init();
require(game.ReplicatedStorage.LocalFX).ClientInit();
require(game.ReplicatedStorage.CharacterGui).ClientInit();
require(game.ReplicatedStorage.LocalPlanters).RegisterListeners();
require(game.ReplicatedStorage.LocalPuffshrooms).Init();
require(game.ReplicatedStorage.LocalBalloons).Init();
require(game.ReplicatedStorage.LocalNectarPots).Init();
require(game.ReplicatedStorage.LocalAmulets).Init();
require(game.ReplicatedStorage.LocalBees).Init();
require(game.ReplicatedStorage.ShopTools.CyclingShopTools).ClientInit();
require(game.ReplicatedStorage.LocalFlyingEntity).ClientInit();
require(game.ReplicatedStorage.Gui.MonsterGui).ClientInit();
require(game.ReplicatedStorage.LocalAnimation.LocalRoboBearNPC).Init();
require(game.ReplicatedStorage.DupedTokensAnimator).Init();
require(game.ReplicatedStorage.FieldCorruptionAnimator).Init();
require(game.ReplicatedStorage.Stickers.HiddenStickers).ClientInit();

if PlaceInfo.PlaceType == "Classic Minigame" then
    require(game.ReplicatedStorage.LocalBrickBlooms).Init();
end;

task.spawn(function() -- Line: 84
    task.wait();
    pcall(function() -- Line: 86
        require(game.ReplicatedStorage.StickerStack.StickerStackMachine).InitModel();
    end);
end);
task.spawn(function() -- Line: 92
    task.wait(2);
    require(game.ReplicatedStorage.LocalFlowerTools).UpdateFieldBoostParticles();
end);
task.spawn(function() -- Line: 100
    task.wait();
    workspace:WaitForChild("GlitchParticlesFolder").ChildAdded:Connect(function(p1) -- Line: 103
        if not require(game.ReplicatedStorage.GlitchFX).IsEnabled() then
            p1:Destroy();
        end;
    end);
end);

if not PlaceInfo.IsHiveHub then
    task.spawn(function() -- Line: 117
        task.wait();
        local CloverFieldWallDoor = workspace.Map.Ground:FindFirstChild("CloverFieldWallDoor");

        if not CloverFieldWallDoor then
            return;
        end;

        local Color3_fromRGB_ret = Color3.fromRGB(38, 255, 31);
        local v2 = 0;

        while task.wait(0.2) do
            local v3 = (math.sin(v2 * 25 + 11.1) + 1) * 127.5;
            local v4 = (math.cos(v2 * 11.5213) + 1) * 127.5;
            local v5 = (math.sin(v2 * 6.1415) + 1) * 127.5;
            CloverFieldWallDoor.Color = Color3.fromRGB(v3, v4, v5):Lerp(Color3_fromRGB_ret, 0.6);
            v2 = v2 + 0.025;
        end;
    end);
end;

if game.ReplicatedFirst.IsBeesmas.Value then
    require(game.ReplicatedStorage.BeesmasDecorations2020).ClientInit();
    require(game.ReplicatedStorage.XmasTreeTools).LocalInit();
end;

require(game.ReplicatedStorage.ImmersiveAdTools).Update();
pcall(function() -- Line: 164
    local MonsterBarriers = workspace:WaitForChild("MonsterBarriers", 5);

    if MonsterBarriers then
        MonsterBarriers.Parent = game.ReplicatedStorage;
    end;
end);