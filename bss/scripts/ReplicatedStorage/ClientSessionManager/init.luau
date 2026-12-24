-- Decompiled with Potassium's decompiler.

local u1 = {};
local PlaceInfo = require(game.ReplicatedFirst.PlaceInfo);

function u1.Init() -- Line: 19
    -- upvalues: u1 (copy)
    print("server version: " .. game.Workspace:WaitForChild("ServerVersion").Value);
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.DisablePlayerMovement();
    local script_ClientGuiManager = require(script.ClientGuiManager);
    script_ClientGuiManager.PreloadAssets();
    script_ClientGuiManager.Init();
    u1.InitSystemsPreFileLoad();
    u1._InitListeners();
    require(game.ReplicatedStorage.Events).ClientCall("ClientSetUpListeners");
    require(game.ReplicatedStorage.ClientStatCache).WaitUntilLoad();
    u1.InitSystemsPostFileLoad();
    script_ClientGuiManager.EndLoadingSequence();
    CameraTools.EnablePlayerMovement();
end;

function u1._InitListeners() -- Line: 73
    local Listeners = game:GetService("ReplicatedStorage"):WaitForChild("ClientScripts"):WaitForChild("Listeners");
    local v2 = {};

    for _, child in ipairs(Listeners:GetChildren()) do
        v2[child.Name] = require(child);
    end;
end;

function u1.InitSystemsPreFileLoad() -- Line: 87
    -- upvalues: PlaceInfo (copy)
    require(game.ReplicatedStorage.CharacterGui).ClientInit();
    require(game.ReplicatedStorage.LocalFX).ClientInit();
    require(game.ReplicatedStorage.LocalPlanters).RegisterListeners();
    require(game.ReplicatedStorage.LocalPuffshrooms).Init();
    require(game.ReplicatedStorage.LocalFlyingEntity).ClientInit();
    require(game.ReplicatedStorage.Gui.MonsterGui).ClientInit();
    require(game.ReplicatedStorage.CollectiblesAnimator).Init();
    require(game.ReplicatedStorage.LocalBalloons).Init();
    require(game.ReplicatedStorage.LocalAmulets).Init();
    require(game.ReplicatedStorage.DupedTokensAnimator).Init();
    require(game.ReplicatedStorage.FieldCorruptionAnimator).Init();
    require(game.ReplicatedStorage.Stickers.HiddenStickers).ClientInit();
    require(game.ReplicatedStorage.Stickers.StickerPrinters).InitListeners();

    if PlaceInfo.PlaceType == "Classic Minigame" then
        require(game.ReplicatedStorage.LocalBrickBlooms).Init();
    end;

    require(game.ReplicatedStorage.LocalPoppablePlants).Init();
    require(game.ReplicatedStorage.ClientGlobalChat).Init();
    require(game.ReplicatedStorage.ClientScripts.LocalPartTools).HideSproutsOnLoad();
    require(game.ReplicatedStorage.Gui.ServerShutdownGui).Init();
end;

function u1.InitSystemsPostFileLoad() -- Line: 180
    -- upvalues: PlaceInfo (copy)
    require(game.ReplicatedStorage.Collectors.LocalCollect).Init();
    require(game.ReplicatedStorage.LocalNectarPots).Init();
    require(game.ReplicatedStorage.LocalBees).Init();
    require(game.ReplicatedStorage.ShopTools.CyclingShopTools).ClientInit();
    require(game.ReplicatedStorage.LocalAnimation.LocalRoboBearNPC).Init();
    require(game.ReplicatedStorage.ClientScripts.LocalPartTools).InitLocalPartsPostLoad();
    require(game.ReplicatedStorage.LocalAnimation.LocalBees).Init();

    if game.ReplicatedFirst.IsBeesmas.Value then
        require(game.ReplicatedStorage.BeesmasDecorations2020).ClientInit();
        require(game.ReplicatedStorage.XmasTreeTools).LocalInit();
    end;

    task.spawn(function() -- Line: 227
        task.wait();
        pcall(function() -- Line: 229
            require(game.ReplicatedStorage.StickerStack.StickerStackMachine).InitModel();
        end);
    end);
    task.spawn(function() -- Line: 235
        task.wait(2);
        require(game.ReplicatedStorage.LocalFlowerTools).UpdateFieldBoostParticles();
    end);
    task.spawn(function() -- Line: 241
        task.wait();
        workspace:WaitForChild("GlitchParticlesFolder").ChildAdded:Connect(function(p3) -- Line: 244
            if not require(game.ReplicatedStorage.GlitchFX).IsEnabled() then
                p3:Destroy();
            end;
        end);
    end);

    if not PlaceInfo.IsHiveHub then
        task.spawn(function() -- Line: 256
            task.wait();
            local CloverFieldWallDoor = workspace.Map.Ground:FindFirstChild("CloverFieldWallDoor");

            if not CloverFieldWallDoor then
                return;
            end;

            local Color3_fromRGB_ret = Color3.fromRGB(38, 255, 31);
            local v4 = 0;

            while task.wait(0.2) do
                local v5 = (math.sin(v4 * 25 + 11.1) + 1) * 127.5;
                local v6 = (math.cos(v4 * 11.5213) + 1) * 127.5;
                local v7 = (math.sin(v4 * 6.1415) + 1) * 127.5;
                CloverFieldWallDoor.Color = Color3.fromRGB(v5, v6, v7):Lerp(Color3_fromRGB_ret, 0.6);
                v4 = v4 + 0.025;
            end;
        end);
    end;

    if workspace:FindFirstChild("BoostBalls") then
        local success, result = pcall(function() -- Line: 286
            require(game.ReplicatedStorage.LocalBoostBallTargets).Init();
            require(game.ReplicatedStorage.LocalAnimation.LocalBoostBalls).Init();
        end);

        if not success then
            warn("Golf failed to start on the client: " .. tostring(result));
        end;
    end;

    if game.ReplicatedFirst.IsBeesmas.Value then
        require(game.ReplicatedStorage.BeesmasDecorations2020).ClientInit();
        require(game.ReplicatedStorage.XmasTreeTools).LocalInit();
    end;

    require(game.ReplicatedStorage.ImmersiveAdTools).Update();
    pcall(function() -- Line: 312
        local MonsterBarriers = workspace:WaitForChild("MonsterBarriers", 5);

        if MonsterBarriers then
            MonsterBarriers.Parent = game.ReplicatedStorage;
        end;
    end);
end;

return u1;