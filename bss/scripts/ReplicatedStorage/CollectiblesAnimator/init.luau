-- Decompiled with Potassium's decompiler.

local u1 = {};
local C = script:WaitForChild("C");
local Size = C.Size;
C.Size = Vector3.new(0, 0, 0);
local u2 = Size * Vector3.new(1.5, 1.5, 1.5);
C.Anchored = true;
local Sparkles = C:WaitForChild("Sparkles");
Sparkles.Parent = nil;
game.Workspace:WaitForChild("TreasureCollectibles");
local Folder = Instance.new("Folder");
Folder.Name = "Collectibles";
Folder.Parent = game.Workspace.Camera;
local Collectibles = game.Workspace.Collectibles;
local Sound = Instance.new("Sound");
Sound.Volume = 0.25;
Sound.SoundId = "rbxassetid://500472891";

if workspace.ServerType == "Release" then
    local _ = require(game.ReplicatedFirst.PlaceInfo).IsReleaseGame;
end;

local TweenService = game:GetService("TweenService");
TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false);
local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ(0, 3.141592653589793, 0);
local TweenInfo_new_ret = TweenInfo.new(1.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false);
local TweenInfo_new_ret2 = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false);

local function tweenSpawn(p3) -- Line: 66
end;

local TweenInfo_new_ret3 = TweenInfo.new(0.8, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false);
local TweenInfo_new_ret4 = TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false);
local CFrame_fromEulerAnglesXYZ_ret2 = CFrame.fromEulerAnglesXYZ(0, 0, 1.5707963267948966);
CFrame.fromEulerAnglesXYZ(3.141592653589793, 0, 0);

local function tweenCollect(p4) -- Line: 80
    -- upvalues: CFrame_fromEulerAnglesXYZ_ret2 (copy), Size (copy), TweenService (copy), TweenInfo_new_ret3 (copy), TweenInfo_new_ret4 (copy)
    local Body = p4.Body;

    for _, v in ipairs(p4.Tweens) do
        v:Cancel();
    end;

    Body.Transparency = 0;
    local v5 = TweenService:Create(Body, TweenInfo_new_ret3, {
        CFrame = (Body.CFrame + Vector3.new(0, 3.5, 0)) * CFrame_fromEulerAnglesXYZ_ret2,
        Size = Size * Vector3.new(1.5, 1.5, 1.5)
    });
    local u6 = TweenService:Create(Body, TweenInfo_new_ret4, {
        Transparency = 1,
        Size = Vector3.new(0, 0, 0)
    });
    v5.Completed:connect(function() -- Line: 106
        -- upvalues: u6 (copy), Body (copy)
        u6:Play();
        u6.Completed:connect(function() -- Line: 109
            -- upvalues: Body (ref)
            Body:Destroy();
        end);
    end);
    v5:Play();
end;

local u7 = {};

function u1.Spawn(p8) -- Line: 125
    -- upvalues: C (copy), Sparkles (copy), Collectibles (ref), CFrame_fromEulerAnglesXYZ_ret (copy), TweenService (copy), TweenInfo_new_ret2 (copy), TweenInfo_new_ret (copy), Size (copy), Sound (copy), u7 (ref)
    local v9 = C:Clone();
    v9.Anchored = true;
    v9.Color = p8.Color;
    v9.FrontDecal.Texture = p8.Icon;
    v9.BackDecal.Texture = p8.Icon;
    v9.CFrame = CFrame.new(p8.Pos);

    if p8.Glow then
        v9.Material = Enum.Material.Neon;
    end;

    if p8.Sparkles then
        Sparkles:Clone().Parent = v9;
    end;

    if p8.IconColor then
        v9.FrontDecal.Color3 = p8.IconColor;
        v9.BackDecal.Color3 = p8.IconColor;
    end;

    if p8.Rainbow then
        require(game.ReplicatedStorage.RainbowPartAnimator).AddPart(v9);
    end;

    v9.Parent = Collectibles;
    local v10 = {};
    local v11 = TweenService:Create(v9, TweenInfo_new_ret2, {
        CFrame = v9.CFrame * CFrame_fromEulerAnglesXYZ_ret
    });
    v11:Play();
    v10[1] = v11;
    local v12 = TweenService:Create(v9, TweenInfo_new_ret, {
        Size = Size
    });
    v12:Play();
    v10[2] = v12;

    if not p8.SilentSpawn then
        local v13 = Sound:Clone();
        v13.Parent = v9;
        v13:Play();
    end;

    local v14 = {
        Body = v9,
        Dur = p8.Dur,
        SpawnTime = p8.SpawnTime,
        Tweens = v10
    };

    if p8.Transparent then
        v9.Transparency = 1;
        v14.Transparent = true;
    end;

    if p8.TreasureID then
        local v15 = require(game.ReplicatedStorage.ClientStatCache):Get();
        local Treasures = v15.Treasures;

        if not Treasures then
            Treasures = {};
            v15.Treasures = Treasures;
        end;

        local TreasureID = p8.TreasureID;

        for _, v in ipairs(Treasures) do
            if v == TreasureID then
                v14.Transparency = 0.7;

                if not p8.Transparent then
                    v9.Transparency = v14.Transparency;
                end;

                v9.FrontDecal.Transparency = v14.Transparency;
                v9.BackDecal.Transparency = v14.Transparency;

                if v9:FindFirstChild("Sparkles") then
                    v9.Sparkles:Destroy();
                end;
            end;
        end;
    end;

    u7[p8.ID] = v14;
end;

function u1.Destroy(p16) -- Line: 260
    -- upvalues: u7 (ref)
    local v17 = u7[p16];

    if not v17 then
        return;
    end;

    for _, v in ipairs(v17.Tweens) do
        v:Cancel();
        v:Destroy();
    end;

    v17.Body:Destroy();
    u7[p16] = nil;
end;

function u1.AnimateCollect(p18) -- Line: 279
    -- upvalues: u7 (ref), CFrame_fromEulerAnglesXYZ_ret2 (copy), u2 (copy), TweenService (copy), TweenInfo_new_ret3 (copy), TweenInfo_new_ret4 (copy)
    local ID = p18.ID;
    local v19 = u7[ID];

    if not v19 then
        return;
    end;

    for _, v in ipairs(v19.Tweens) do
        v:Cancel();
    end;

    local Body = v19.Body;

    if p18.Sound then
        local Sound2 = Instance.new("Sound");
        Sound2.SoundId = p18.Sound.ID;
        Sound2.Volume = p18.Sound.Volume;
        Sound2.PlaybackSpeed = p18.Sound.Speed;

        if p18.Sound.Long then
            require(game.ReplicatedStorage.SoundTools).Play(Sound2, v19.Body.Position, 2, true);
        else
            Sound2.Parent = Body;
            Sound2:Play();
        end;
    end;

    local v20 = TweenService:Create(Body, TweenInfo_new_ret3, {
        CFrame = (Body.CFrame + Vector3.new(0, 3.5, 0)) * CFrame_fromEulerAnglesXYZ_ret2,
        Size = u2
    });

    if not v19.Transparent then
        Body.Transparency = 0;
    end;

    Body.FrontDecal.Transparency = 0;
    Body.BackDecal.Transparency = 0;
    local u21 = TweenService:Create(Body, TweenInfo_new_ret4, {
        Transparency = 1,
        Size = Vector3.new(0, 0, 0)
    });
    v20.Completed:connect(function() -- Line: 367
        -- upvalues: u21 (copy), Body (copy)
        u21:Play();
        u21.Completed:connect(function() -- Line: 369
            -- upvalues: Body (ref)
            Body:Destroy();
        end);
    end);
    v20:Play();
    u7[ID] = nil;
end;

function u1.Init() -- Line: 381
    -- upvalues: u1 (copy)
    require(game.ReplicatedStorage.Events).ClientListen("CollectibleEvent", function(p22, p23) -- Line: 386
        -- upvalues: u1 (ref)
        if p22 == "Spawn" then
            u1.Spawn(p23);

            return;
        end;

        if p22 == "Collect" then
            u1.AnimateCollect(p23);

            return;
        end;

        if p22 == "Destroy" then
            u1.Destroy(p23);
        end;
    end);
    task.spawn(function() -- Line: 398
        -- upvalues: u1 (ref)
        while true do
            task.wait(0.03333333333333333);
            u1.Update();
        end;
    end);
end;

function u1.Update() -- Line: 410
    -- upvalues: u7 (ref)
    local Value = game.Workspace.ServerTick.Value;
    local v24 = {};

    for i, v in pairs(u7) do
        if v.Dur and (v.Body and v.Body.Parent) then
            local v25 = Value - v.SpawnTime;

            if v.Dur <= v25 then
                v.Body.Transparency = 1;
                v.Body:Destroy();
                v.Body = nil;
            else
                if v.Dur - 2 < v25 then
                    local v26 = (v25 - (v.Dur - 2)) / 2;
                    local v27 = v.Transparency or 0;
                    v.Body.Transparency = 0.75 * v26 * (1 - v27);
                    local v28 = 0.4 * v26 * (1 - v27);

                    if v.Body:FindFirstChild("FrontDecal") then
                        v.Body.FrontDecal.Transparency = v28;
                    end;

                    if v.Body:FindFirstChild("BackDecal") then
                        v.Body.BackDecal.Transparency = v28;
                    end;
                end;

                v24[i] = v;
            end;
        else
            v24[i] = v;
        end;
    end;

    u7 = v24;
end;

return u1;