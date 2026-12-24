-- Decompiled with Potassium's decompiler.

local u1 = {};

local function loadType(p2) -- Line: 11
    -- upvalues: u1 (copy)
    local v3 = require(p2);
    v3.Name = p2.Name;
    u1[p2.Name] = v3;
    local u4 = p2:FindFirstChildWhichIsA("Model"):Clone();
    u4.Name = p2.Name;

    if u4:FindFirstChild("Humanoid") then
        u4.Humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
        u4.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
        u4.Humanoid.NameOcclusion = Enum.NameOcclusion.OccludeAll;
    end;

    if not u4.Head:FindFirstChild("GuiAttachment") then
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "GuiAttachment";
        Attachment.Position = Vector3.new(0, 4, 0);
        Attachment.Parent = u4.Head;
    end;

    local BoolValue = Instance.new("BoolValue");
    BoolValue.Name = "Immune";
    BoolValue.Value = false;
    BoolValue.Parent = u4;

    if v3.AggroDist then
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Name = "AggroDist";
        NumberValue.Parent = u4;
        local AggroDist = v3.AggroDist;

        if type(AggroDist) == "function" then
            AggroDist = AggroDist(1);
        end;

        NumberValue.Value = AggroDist;
    end;

    if v3.Behavior then
        local StringValue = Instance.new("StringValue");
        StringValue.Name = "Behavior";
        StringValue.Value = v3.Behavior;
        StringValue.Parent = u4;
    end;

    local StringValue = Instance.new("StringValue");
    StringValue.Name = "MonsterType";
    StringValue.Value = p2.Name;
    StringValue.Parent = u4;
    v3.Model = u4;
    local Stats = v3.Stats;

    if not Stats.JumpPower then
        if Stats.LungePower then
            Stats.JumpPower = Stats.LungePower;
        else
            Stats.JumpPower = 30;
        end;
    end;

    local Configuration = Instance.new("Configuration");
    Configuration.Name = "Config";
    Configuration.Parent = u4;

    local function addConfigStat(p5, p6) -- Line: 106
        -- upvalues: Stats (copy), Configuration (copy)
        local NumberValue = Instance.new("NumberValue");
        local v7 = Stats[p5];

        if v7 == nil then
            Stats[p5] = p6;
        else
            p6 = v7;
        end;

        if type(p6) == "function" then
            p6 = p6(1);
        end;

        NumberValue.Name = p5;
        NumberValue.Value = p6;
        NumberValue.Parent = Configuration;
    end;

    local NumberValue = Instance.new("NumberValue");
    local Health = Stats.Health;

    if Health == nil then
        Stats.Health = 10;
        Health = 10;
    end;

    if type(Health) == "function" then
        Health = Health(1);
    end;

    NumberValue.Name = "Health";
    NumberValue.Value = Health;
    NumberValue.Parent = Configuration;
    local NumberValue2 = Instance.new("NumberValue");
    local Defense = Stats.Defense;

    if Defense == nil then
        Stats.Defense = 0;
        Defense = 0;
    end;

    if type(Defense) == "function" then
        Defense = Defense(1);
    end;

    NumberValue2.Name = "Defense";
    NumberValue2.Value = Defense;
    NumberValue2.Parent = Configuration;
    local NumberValue3 = Instance.new("NumberValue");
    local WalkSpeed = Stats.WalkSpeed;

    if WalkSpeed == nil then
        Stats.WalkSpeed = 16;
        WalkSpeed = 16;
    end;

    if type(WalkSpeed) == "function" then
        WalkSpeed = WalkSpeed(1);
    end;

    NumberValue3.Name = "WalkSpeed";
    NumberValue3.Value = WalkSpeed;
    NumberValue3.Parent = Configuration;
    local NumberValue4 = Instance.new("NumberValue");
    local AttackPower = Stats.AttackPower;

    if AttackPower == nil then
        Stats.AttackPower = 20;
        AttackPower = 20;
    end;

    if type(AttackPower) == "function" then
        AttackPower = AttackPower(1);
    end;

    NumberValue4.Name = "AttackPower";
    NumberValue4.Value = AttackPower;
    NumberValue4.Parent = Configuration;
    local NumberValue5 = Instance.new("NumberValue");
    local LungePower = Stats.LungePower;

    if LungePower == nil then
        Stats.LungePower = 30;
        LungePower = 30;
    end;

    if type(LungePower) == "function" then
        LungePower = LungePower(1);
    end;

    NumberValue5.Name = "LungePower";
    NumberValue5.Value = LungePower;
    NumberValue5.Parent = Configuration;
    local NumberValue6 = Instance.new("NumberValue");
    local JumpPower = Stats.JumpPower;

    if JumpPower == nil then
        Stats.JumpPower = 30;
        JumpPower = 30;
    end;

    if type(JumpPower) == "function" then
        JumpPower = JumpPower(1);
    end;

    NumberValue6.Name = "JumpPower";
    NumberValue6.Value = JumpPower;
    NumberValue6.Parent = Configuration;
    local NumberValue7 = Instance.new("NumberValue");
    local TargetingDistance = Stats.TargetingDistance;

    if TargetingDistance == nil then
        Stats.TargetingDistance = 14;
        TargetingDistance = 14;
    end;

    if type(TargetingDistance) == "function" then
        TargetingDistance = TargetingDistance(1);
    end;

    NumberValue7.Name = "TargetingDistance";
    NumberValue7.Value = TargetingDistance;
    NumberValue7.Parent = Configuration;
    local NumberValue8 = Instance.new("NumberValue");
    local RespawnCooldown = Stats.RespawnCooldown;

    if RespawnCooldown == nil then
        Stats.RespawnCooldown = 60;
        RespawnCooldown = 60;
    end;

    if type(RespawnCooldown) == "function" then
        RespawnCooldown = RespawnCooldown(1);
    end;

    NumberValue8.Name = "RespawnCooldown";
    NumberValue8.Value = RespawnCooldown;
    NumberValue8.Parent = Configuration;
    local NumberValue9 = Instance.new("NumberValue");
    local AttackRadius = Stats.AttackRadius;

    if AttackRadius == nil then
        Stats.AttackRadius = 6;
        AttackRadius = 6;
    end;

    if type(AttackRadius) == "function" then
        AttackRadius = AttackRadius(1);
    end;

    NumberValue9.Name = "AttackRadius";
    NumberValue9.Value = AttackRadius;
    NumberValue9.Parent = Configuration;
    local NumberValue10 = Instance.new("NumberValue");
    local AttackDelay = Stats.AttackDelay;

    if AttackDelay == nil then
        Stats.AttackDelay = 3;
        AttackDelay = 3;
    end;

    if type(AttackDelay) == "function" then
        AttackDelay = AttackDelay(1);
    end;

    NumberValue10.Name = "AttackDelay";
    NumberValue10.Value = AttackDelay;
    NumberValue10.Parent = Configuration;
    local NumberValue11 = Instance.new("NumberValue");
    local AimingPeriod = Stats.AimingPeriod;

    if AimingPeriod == nil then
        Stats.AimingPeriod = 2.9;
        AimingPeriod = 2.9;
    end;

    if type(AimingPeriod) == "function" then
        AimingPeriod = AimingPeriod(1);
    end;

    NumberValue11.Name = "AimingPeriod";
    NumberValue11.Value = AimingPeriod;
    NumberValue11.Parent = Configuration;
    local NumberValue12 = Instance.new("NumberValue");
    local LungeBackDelay = Stats.LungeBackDelay;

    if LungeBackDelay == nil then
        Stats.LungeBackDelay = 0.5;
        LungeBackDelay = 0.5;
    end;

    if type(LungeBackDelay) == "function" then
        LungeBackDelay = LungeBackDelay(1);
    end;

    NumberValue12.Name = "LungeBackDelay";
    NumberValue12.Value = LungeBackDelay;
    NumberValue12.Parent = Configuration;
    local NumberValue13 = Instance.new("NumberValue");
    local LungeAttackDuration = Stats.LungeAttackDuration;

    if LungeAttackDuration == nil then
        Stats.LungeAttackDuration = 1;
        LungeAttackDuration = 1;
    end;

    if type(LungeAttackDuration) == "function" then
        LungeAttackDuration = LungeAttackDuration(1);
    end;

    NumberValue13.Name = "LungeAttackDuration";
    NumberValue13.Value = LungeAttackDuration;
    NumberValue13.Parent = Configuration;
    local Humanoid = u4:FindFirstChild("Humanoid");

    if Humanoid == nil then
        Humanoid = Instance.new("Humanoid");
        Humanoid.Parent = u4;
    end;

    local Health2 = Stats.Health;

    if typeof(Health2) == "function" then
        Health2 = Health2(1);
    end;

    Humanoid.MaxHealth = Health2;
    Humanoid.Health = Health2;
    Humanoid.WalkSpeed = Stats.WalkSpeed;

    local function addComponent(p8, p9, p10) -- Line: 162
        -- upvalues: u4 (ref)
        local Instance_new_ret = Instance.new(p9);
        Instance_new_ret.Name = p8;
        Instance_new_ret.Parent = u4;

        if p10 then
            Instance_new_ret.Value = p10;
        end;
    end;

    local BoolValue2 = Instance.new("BoolValue");
    BoolValue2.Name = "Paused";
    BoolValue2.Parent = u4;
    local NumberValue14 = Instance.new("NumberValue");
    NumberValue14.Name = "Level";
    NumberValue14.Parent = u4;
    local Vector3Value = Instance.new("Vector3Value");
    Vector3Value.Name = "Destination";
    Vector3Value.Parent = u4;
    local ObjectValue = Instance.new("ObjectValue");
    ObjectValue.Name = "Target";
    ObjectValue.Parent = u4;
    local BoolValue3 = Instance.new("BoolValue");
    BoolValue3.Name = "Finished";
    BoolValue3.Parent = u4;
    local ObjectValue2 = Instance.new("ObjectValue");
    ObjectValue2.Name = "Home";
    ObjectValue2.Parent = u4;
    local StringValue2 = Instance.new("StringValue");
    StringValue2.Name = "Command";
    StringValue2.Parent = u4;
    local NumberValue15 = Instance.new("NumberValue");
    NumberValue15.Name = "StartTime";
    NumberValue15.Parent = u4;
    local ObjectValue3 = Instance.new("ObjectValue");
    ObjectValue3.Name = "LookAt";
    ObjectValue3.Parent = u4;
    local Vector3Value2 = Instance.new("Vector3Value");
    Vector3Value2.Name = "AimingDir";
    Vector3Value2.Parent = u4;

    if v3.Timeout then
        local Timeout = v3.Timeout;
        local NumberValue16 = Instance.new("NumberValue");
        NumberValue16.Name = "Timeout";
        NumberValue16.Parent = u4;

        if Timeout then
            NumberValue16.Value = Timeout;
        end;
    end;

    if v3.NoTimeout then
        local BoolValue4 = Instance.new("BoolValue");
        BoolValue4.Name = "NoTimeout";
        BoolValue4.Parent = u4;
        BoolValue4.Value = true;
    end;

    if v3.AttackAllPlayers then
        local BoolValue4 = Instance.new("BoolValue");
        BoolValue4.Name = "AttackAllPlayers";
        BoolValue4.Parent = u4;
        BoolValue4.Value = true;
    end;
end;

local u11 = {};

for _, child in ipairs(script:GetChildren()) do
    if child:IsA("ModuleScript") then
        loadType(child);
    end;
end;

function u11.Get(p12) -- Line: 205
    -- upvalues: u1 (copy)
    return u1[p12];
end;

local function statByLvl(p13, p14, p15) -- Line: 209
    if type(p13) == "number" then
        return p15 + p13 * (p14 - 1);
    end;

    return p13(p14);
end;

function u11.Make(p16, p17) -- Line: 217
    -- upvalues: u1 (copy)
    local v18 = u1[p16];

    if v18 == nil then
        return nil;
    end;

    local v19 = v18.Model:Clone();
    v19.PrimaryPart = v19:FindFirstChild("HumanoidRootPart") or (v19:FindFirstChild("Torso") or v19:FindFirstChild("UpperTorso"));

    if v19:FindFirstChild("BugLegs") then
        require(game.ReplicatedStorage.Utils.BugLegAnimate)(v19.BugLegs);
    end;

    if p17 and p17 > 1 then
        local LevelBonuses = v18.Stats.LevelBonuses;

        if LevelBonuses then
            for i, v in pairs(LevelBonuses) do
                local v20 = v18.Stats[i] or 0;
                local v21;

                if type(v) == "number" then
                    v21 = v20 + v * (p17 - 1);
                else
                    v21 = v(p17);
                end;

                if i == "Health" then
                    local Humanoid = v19.Humanoid;
                    Humanoid.MaxHealth = v21;
                    Humanoid.Health = v21;
                elseif i == "WalkSpeed" then
                    v19.Humanoid.WalkSpeed = v21;
                else
                    local v22 = v19.Config:FindFirstChild(i);

                    if not v22 then
                        warn("Monster type " .. p16 .. " has no stat config for " .. tostring(i));
                    end;

                    v22.Value = v21;
                end;
            end;
        end;
    end;

    if v18.AggroDist and type(v18.AggroDist) == "function" then
        v19.AggroDist.Value = v18.AggroDist(p17 or 1);
    end;

    return v19;
end;

function u11.MakeLoot(p23, p24, p25) -- Line: 318
    -- upvalues: u11 (copy)
    local v26 = u11.Get(p23);

    if not v26 then
        return {};
    end;

    local v27;

    if p24 and v26.FirstLoot then
        v27 = v26.FirstLoot;
    else
        v27 = v26.Loot;
    end;

    if type(v27) == "function" then
        v27 = v27(p25);
    end;

    if not v27 then
        return {};
    end;

    local v28 = {};

    for _, v in ipairs(v27) do
        local v29 = {};

        for i, v2 in pairs(v) do
            v29[i] = v2;
        end;

        v29.Alert = true;

        if v29.Category == "Honey" then
            v29.Logged = true;
        end;

        v29.Source = p23;
        table.insert(v28, v29);
    end;

    return v28;
end;

function u11.GetTypes() -- Line: 354
    -- upvalues: u1 (copy)
    return u1;
end;

function u11.CalculateBattlePoints(p30) -- Line: 357
    -- upvalues: u1 (copy)
    local v31 = 0;

    for i, v in pairs(p30.Totals.Kills) do
        local v32 = u1[i];

        if v32 then
            v31 = v31 + v * v32.BattlePoints;
        end;
    end;

    return v31;
end;

return u11;