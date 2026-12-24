-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = 0;
local Animation = Instance.new("Animation");
Animation.AnimationId = "http://www.roblox.com/asset/?id=522635514";
local u3 = nil;
local u4 = nil;

function u1.AddCallback(p5) -- Line: 25
    -- upvalues: u4 (ref)
    if not u4 then
        u4 = {};
    end;

    table.insert(u4, p5);
end;

function u1.RemoveCallback(p6) -- Line: 30
    -- upvalues: u4 (ref)
    if not u4 then
        return;
    end;

    local v7 = {};

    for _, v in ipairs(u4) do
        if v ~= p6 then
            table.insert(v7, v);
        end;
    end;

    if #v7 <= 0 then
        u4 = nil;

        return;
    end;

    u4 = v7;
end;

function u1.HasCapacity() -- Line: 50
    local LocalPlayer = game:GetService("Players").LocalPlayer;

    if not LocalPlayer then
        return false;
    end;

    local CoreStats = LocalPlayer:WaitForChild("CoreStats", 1);

    if not CoreStats then
        return false;
    end;

    local Pollen = CoreStats:FindFirstChild("Pollen");

    if not Pollen then
        return false;
    end;

    local Capacity = CoreStats:FindFirstChild("Capacity");

    if Capacity then
        return Capacity.Value > Pollen.Value;
    end;

    return false;
end;

function u1.GetCollectorType() -- Line: 71
    local v8 = require(game.ReplicatedStorage.ClientStatCache):Get();

    return v8 and (v8.EquippedCollector or "None") or "None";
end;

function u1.GetSwingSpeedMultiplier() -- Line: 83
    return require(game.ReplicatedStorage.ClientStatCache):Get().Transient.CollectorSpeed or 1;
end;

function u1.GetCollectorCooldown() -- Line: 90
    -- upvalues: u1 (copy)
    local v9 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v9 then
        return nil;
    end;

    local EquippedCollector = v9.EquippedCollector;
    local Stat = require(game.ReplicatedStorage.Collectors).GetStat(EquippedCollector, "Cooldown");
    local SwingSpeedMultiplier = u1.GetSwingSpeedMultiplier();

    if SwingSpeedMultiplier ~= 1 then
        Stat = Stat / SwingSpeedMultiplier;
    end;

    return Stat;
end;

function u1.GetCooldownNow() -- Line: 111
    -- upvalues: u1 (copy), u2 (ref)
    local v10 = u1.GetCollectorCooldown() or 0;
    local v11 = time() - u2;

    return v10 <= v11 and 0 or v10 - v11;
end;

function u1.Run() -- Line: 126
    -- upvalues: u1 (copy), u2 (ref), Animation (copy), u3 (ref), u4 (ref)
    if u1.GetCollectorType() == "None" then
        return;
    end;

    local v12 = u1.GetCollectorCooldown() or 0;

    if not v12 then
        return;
    end;

    local v13 = time();

    if v13 - u2 < v12 then
        return;
    end;

    u2 = v13;
    local Character = game:GetService("Players").LocalPlayer.Character;
    local v14 = Character and Character:FindFirstChild("Humanoid");

    if v14 then
        local v15 = v14:LoadAnimation(Animation);
        v15:Play();
        u3 = v15;
    end;

    require(game.ReplicatedStorage.Events).ClientCall("ToolCollect");

    if not u4 then
        return true;
    end;

    if not u1.HasCapacity() then
        return;
    end;

    for _, v in ipairs(u4) do
        v();
    end;
end;

local u16 = 0;

function u1.StartCollection() -- Line: 188
    -- upvalues: u16 (ref), u1 (copy)
    if collecting then
        return;
    end;

    collecting = true;
    local u17 = u16 + 1;
    u16 = u17;
    u1.Run();
    task.spawn(function() -- Line: 198
        -- upvalues: u1 (ref), u16 (ref), u17 (copy)
        while task.wait(u1.GetCooldownNow()) do
            if not collecting or u16 ~= u17 then
                return;
            end;

            u1.Run();
        end;
    end);
end;

function u1.StopCollection() -- Line: 207
    if not collecting then
        return;
    end;

    collecting = false;
end;

function u1.PlayIdleAnim() -- Line: 215
    -- upvalues: u3 (ref)
    local LocalPlayer = game:GetService("Players").LocalPlayer;
    local Character = LocalPlayer.Character;

    if not Character then
        return;
    end;

    local Animation2 = Instance.new("Animation");
    Animation2.Name = "IdleToolAnimation";
    Animation2.AnimationId = "http://www.roblox.com/asset/?id=507768375";
    local Animator = Character:WaitForChild("Humanoid"):WaitForChild("Animator", 10);

    if not Animator then
        return;
    end;

    if LocalPlayer.Character ~= Character then
        return;
    end;

    local v18 = Animator:LoadAnimation(Animation2);
    v18:Play();
    u3 = v18;
end;

function u1.StopAnim() -- Line: 245
    -- upvalues: u3 (ref)
    if not u3 then
        return;
    end;

    u3:Stop();
    u3:Destroy();
end;

function u1.Init() -- Line: 253
    -- upvalues: u1 (copy)
    game:GetService("Players").LocalPlayer.CharacterAdded:connect(function(p19) -- Line: 262
        -- upvalues: u1 (ref)
        if u1.GetCollectorType() ~= "None" then
            u1.PlayIdleAnim();
        end;
    end);

    if u1.GetCollectorType() ~= "None" then
        u1.PlayIdleAnim();
    end;

    require(game.ReplicatedStorage.ClickManager).AddAction({
        Tag = "ToolCollect",
        Priority = 1,

        OnStart = function(p20) -- Line: 279, Name: OnStart
            -- upvalues: u1 (ref)
            u1.StartCollection();
            p20:OnEnd(u1.StopCollection);
        end
    });
end;

return u1;