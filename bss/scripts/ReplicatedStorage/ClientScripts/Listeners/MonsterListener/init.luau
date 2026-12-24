-- Decompiled with Potassium's decompiler.

local Events = require(game.ReplicatedStorage.Events);
require(game.ReplicatedStorage.AlertBoxes);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local MonsterTimers = require(game.ReplicatedStorage.ClientScripts.MonsterTimers);
local MonsterGui = require(game.ReplicatedStorage.Gui.MonsterGui);
local QuestMenu = require(game.ReplicatedStorage.Gui.QuestMenu);

local function checkSpawnerCooldown(p1) -- Line: 16
    -- upvalues: ClientStatCache (copy)
    ClientStatCache:Get();
end;

Events.ClientListen("ServerMonsterEvent", function(p2) -- Line: 25
    -- upvalues: ClientStatCache (copy), MonsterTimers (copy), QuestMenu (copy), MonsterGui (copy)
    if p2.Action == "Kill" then
        local MonsterType = p2.MonsterType;
        local v3 = p2.Amount or 1;
        local v4 = ClientStatCache:Get({ "Totals", "Kills", MonsterType });
        ClientStatCache:Set({ "Totals", "Kills", MonsterType }, (v4 == nil and 0 or v4) + v3);
        local Spawner = p2.Spawner;

        if Spawner then
            ClientStatCache:Set({ "MonsterTimes", Spawner }, p2.KillTime);
            MonsterTimers.UpdateSpawner(Spawner);
        end;

        QuestMenu.Update();
        require(game.ReplicatedStorage.Gui.BadgeMenu).Update();

        if require(game.ReplicatedStorage.MonsterTypes).Get(MonsterType).UpdateGatesOnKill then
            local GateManager = require(game.ReplicatedStorage.GateManager);
            GateManager.UpdateGateColors();

            if Spawner then
                task.spawn(function() -- Line: 69
                    -- upvalues: Spawner (copy), GateManager (copy)
                    local SpawnerCooldown = require(game.ReplicatedStorage.ClientMonsterTools).GetSpawnerCooldown(Spawner);

                    if not SpawnerCooldown then
                        return;
                    end;

                    task.wait(SpawnerCooldown + 2);
                    GateManager.UpdateGateColors();
                end);
            end;
        end;
    else
        if p2.Action == "Damage" then
            local Target = p2.Target;
            local FlyingEntityID = p2.FlyingEntityID;

            if FlyingEntityID then
                local Entity = require(game.ReplicatedStorage.LocalFlyingEntity).GetEntity(FlyingEntityID);

                if Entity then
                    Target = Entity.Part;

                    if not Target then
                        print("Flying Entity doesn\'t have a part");
                    end;
                end;
            end;

            local ParticleTools = require(game.ReplicatedStorage.ParticleTools);

            if not Target then
                return;
            end;

            ParticleTools:MakeDamageText(Target, p2.Amount or p2.Text, p2.Critical, true, p2.SuperCrit);

            return;
        end;

        if p2.Action == "RefreshCooldowns" then
            ClientStatCache:Set("MonsterTimes", p2.MonsterTimes);

            if p2.CooldownReduction then
                MonsterTimers.SetCooldownReduction(p2.CooldownReduction);
            else
                MonsterTimers.Init();
            end;

            require(game.ReplicatedStorage.GateManager).UpdateGateColors();

            return;
        end;

        if p2.Action == "GateMonsterRespawn" then
            return;
        end;

        if p2.Action == "DestroyModel" then
            local Model = p2.Model;

            if not Model.Parent then
                return;
            end;

            local _ = p2.FlyingEntityID;
            Model:Destroy();

            return;
        end;

        if p2.Action == "CreateGui" then
            MonsterGui.Create(p2.MonsterInfo);

            return;
        end;

        if p2.Action == "UpdateGui" then
            MonsterGui.CacheChanges(p2.MonsterInfo);
        end;
    end;
end);
local u5 = {};
Events.ClientListen("MonsterHackEvent", function(p6) -- Line: 191
    -- upvalues: u5 (copy)
    local MonsterID = p6.MonsterID;
    local FlyingEntityID = p6.FlyingEntityID;
    local Model = p6.Model;
    local Dur = p6.Dur;
    local v7 = nil;

    if FlyingEntityID then
        local Entity = require(game.ReplicatedStorage.LocalFlyingEntity).GetEntity(FlyingEntityID);

        if Entity then
            v7 = Entity.Part;
        end;
    else
        v7 = Model:FindFirstChild("Head") or Model:FindFirstChild("PrimaryPart");
    end;

    if not v7 then
        return;
    end;

    local v8 = u5[MonsterID];
    local GlitchFX = require(game.ReplicatedStorage.GlitchFX);

    if p6.SrcPos then
        require(game.ReplicatedStorage.ParticleTools):MakeGlichTrail(p6.SrcPos, v7.Position, 0.25);
    end;

    if v8 then
        v8.EndTime = v8.EndTime + Dur;
        local HackedImg = v8.Gui:FindFirstChild("HackedImg");

        if HackedImg then
            GlitchFX.GlitchImageGui(HackedImg);
        end;

        return;
    end;

    local u9 = {
        EndTime = time() + Dur,
        Gui = script.StatusGui:Clone()
    };
    u5[MonsterID] = u9;
    u9.Gui.HackedImage.Visible = true;
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "StatusGuiAttach";
    u9.Gui.Parent = Attachment;
    Attachment.Parent = v7;
    task.wait();
    local HackedImg = u9.Gui:FindFirstChild("HackedImg");

    if HackedImg then
        GlitchFX.GlitchImageGui(HackedImg);
    end;

    local function updateStatus(p10) -- Line: 250
        -- upvalues: u9 (ref), Attachment (copy), u5 (ref), MonsterID (copy), updateStatus (copy)
        task.wait(p10);
        local v11 = time();

        if u9.EndTime > v11 then
            updateStatus(u9.EndTime - v11);

            return;
        end;

        Attachment:Destroy();
        u5[MonsterID] = nil;
    end;

    task.wait(Dur);
    local v12 = time();

    if u9.EndTime <= v12 then
        Attachment:Destroy();
        u5[MonsterID] = nil;
    else
        updateStatus(u9.EndTime - v12);
    end;
end);

return {};