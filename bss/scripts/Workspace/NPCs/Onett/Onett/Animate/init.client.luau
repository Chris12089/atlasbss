-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local Humanoid = script_Parent:WaitForChild("Humanoid");
local u1 = "Standing";
local success, result = pcall(function() -- Line: 5
    return UserSettings():IsUserFeatureEnabled("UserNoUpdateOnLoop");
end);
local u2 = success and result;
local u3 = "";
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = 1;
local u8 = nil;
local u9 = nil;
local u10 = {};
local u11 = {
    idle = { {
            id = "http://www.roblox.com/asset/?id=507766666",
            weight = 1
        }, {
            id = "http://www.roblox.com/asset/?id=507766951",
            weight = 1
        }, {
            id = "http://www.roblox.com/asset/?id=507766388",
            weight = 9
        } },
    walk = { {
            id = "http://www.roblox.com/asset/?id=507777826",
            weight = 10
        } },
    run = { {
            id = "http://www.roblox.com/asset/?id=507767714",
            weight = 10
        } },
    swim = { {
            id = "http://www.roblox.com/asset/?id=507784897",
            weight = 10
        } },
    swimidle = { {
            id = "http://www.roblox.com/asset/?id=507785072",
            weight = 10
        } },
    jump = { {
            id = "http://www.roblox.com/asset/?id=507765000",
            weight = 10
        } },
    fall = { {
            id = "http://www.roblox.com/asset/?id=507767968",
            weight = 10
        } },
    climb = { {
            id = "http://www.roblox.com/asset/?id=507765644",
            weight = 10
        } },
    sit = { {
            id = "http://www.roblox.com/asset/?id=507768133",
            weight = 10
        } },
    toolnone = { {
            id = "http://www.roblox.com/asset/?id=507768375",
            weight = 10
        } },
    toolslash = { {
            id = "http://www.roblox.com/asset/?id=522635514",
            weight = 10
        } },
    toollunge = { {
            id = "http://www.roblox.com/asset/?id=522638767",
            weight = 10
        } },
    wave = { {
            id = "http://www.roblox.com/asset/?id=507770239",
            weight = 10
        } },
    point = { {
            id = "http://www.roblox.com/asset/?id=507770453",
            weight = 10
        } },
    dance = { {
            id = "http://www.roblox.com/asset/?id=507771019",
            weight = 10
        }, {
            id = "http://www.roblox.com/asset/?id=507771955",
            weight = 10
        }, {
            id = "http://www.roblox.com/asset/?id=507772104",
            weight = 10
        } },
    dance2 = { {
            id = "http://www.roblox.com/asset/?id=507776043",
            weight = 10
        }, {
            id = "http://www.roblox.com/asset/?id=507776720",
            weight = 10
        }, {
            id = "http://www.roblox.com/asset/?id=507776879",
            weight = 10
        } },
    dance3 = { {
            id = "http://www.roblox.com/asset/?id=507777268",
            weight = 10
        }, {
            id = "http://www.roblox.com/asset/?id=507777451",
            weight = 10
        }, {
            id = "http://www.roblox.com/asset/?id=507777623",
            weight = 10
        } },
    laugh = { {
            id = "http://www.roblox.com/asset/?id=507770818",
            weight = 10
        } },
    cheer = { {
            id = "http://www.roblox.com/asset/?id=507770677",
            weight = 10
        } }
};
local u12 = {
    wave = false,
    point = false,
    dance = true,
    dance2 = true,
    dance3 = true,
    laugh = false,
    cheer = false
};
local u13 = false;
local success2, _ = pcall(function() -- Line: 90
    -- upvalues: u13 (ref)
    u13 = UserSettings():IsUserFeatureEnabled("UserPreloadAnimations");
end);

if not success2 then
    u13 = false;
end;

math.randomseed(tick());

function configureAnimationSet(u14, u15)
    -- upvalues: u10 (copy), u13 (ref), Humanoid (copy)
    if u10[u14] ~= nil then
        for _, v in pairs(u10[u14].connections) do
            v:disconnect();
        end;
    end;

    u10[u14] = {};
    u10[u14].count = 0;
    u10[u14].totalWeight = 0;
    u10[u14].connections = {};
    local u16 = true;
    local u17 = false;
    local _, _ = pcall(function() -- Line: 113
        -- upvalues: u17 (ref)
        u17 = UserSettings():IsUserFeatureEnabled("UserAllowDisableCustomAnims2");
    end);

    if u17 then
        local success3, _ = pcall(function() -- Line: 118
            -- upvalues: u16 (ref)
            u16 = game:GetService("StarterPlayer").AllowCustomAnimations;
        end);
        u16 = not success3 and true or u16;
    end;

    local v18 = script:FindFirstChild(u14);

    if u16 and v18 ~= nil then
        table.insert(u10[u14].connections, v18.ChildAdded:connect(function(p19) -- Line: 127
            -- upvalues: u14 (copy), u15 (copy)
            configureAnimationSet(u14, u15);
        end));
        table.insert(u10[u14].connections, v18.ChildRemoved:connect(function(p20) -- Line: 128
            -- upvalues: u14 (copy), u15 (copy)
            configureAnimationSet(u14, u15);
        end));
        local v21 = 1;

        for _, child in pairs(v18:GetChildren()) do
            if child:IsA("Animation") then
                table.insert(u10[u14].connections, child.Changed:connect(function(p22) -- Line: 132
                    -- upvalues: u14 (copy), u15 (copy)
                    configureAnimationSet(u14, u15);
                end));
                u10[u14][v21] = {};
                u10[u14][v21].anim = child;
                local Weight = child:FindFirstChild("Weight");

                if Weight == nil then
                    u10[u14][v21].weight = 1;
                else
                    u10[u14][v21].weight = Weight.Value;
                end;

                u10[u14].count = u10[u14].count + 1;
                u10[u14].totalWeight = u10[u14].totalWeight + u10[u14][v21].weight;
                v21 = v21 + 1;
            end;
        end;
    end;

    if u10[u14].count <= 0 then
        for i, v in pairs(u15) do
            u10[u14][i] = {};
            u10[u14][i].anim = Instance.new("Animation");
            u10[u14][i].anim.Name = u14;
            u10[u14][i].anim.AnimationId = v.id;
            u10[u14][i].weight = v.weight;
            u10[u14].count = u10[u14].count + 1;
            u10[u14].totalWeight = u10[u14].totalWeight + v.weight;
        end;
    end;

    if u13 then
        for _, v in pairs(u10) do
            local v23 = v;

            for i = 1, v.count do
                Humanoid:LoadAnimation(v23[i].anim);
                local _ = i;
            end;
        end;
    end;
end;

function scriptChildModified(p24)
    -- upvalues: u11 (copy)
    local v25 = u11[p24.Name];

    if v25 ~= nil then
        configureAnimationSet(p24.Name, v25);
    end;
end;

script.ChildAdded:connect(scriptChildModified);
script.ChildRemoved:connect(scriptChildModified);

for i, v in pairs(u11) do
    configureAnimationSet(i, v);
end;

local u26 = "None";
local u27 = 0;
local u28 = 0;

function stopAllAnimations()
    -- upvalues: u3 (ref), u12 (copy), u4 (ref), u6 (ref), u5 (ref), u9 (ref), u8 (ref)
    local v29 = u3;
    local v30 = u12[v29] ~= nil and u12[v29] == false and "idle" or v29;
    u3 = "";
    u4 = nil;

    if u6 ~= nil then
        u6:disconnect();
    end;

    if u5 ~= nil then
        u5:Stop();
        u5:Destroy();
        u5 = nil;
    end;

    if u9 ~= nil then
        u9:disconnect();
    end;

    if u8 ~= nil then
        u8:Stop();
        u8:Destroy();
        u8 = nil;
    end;

    return v30;
end;

function getHeightScale()
    -- upvalues: Humanoid (copy)
    if Humanoid then
        local BodyHeightScale = Humanoid:FindFirstChild("BodyHeightScale");

        if BodyHeightScale and BodyHeightScale:IsA("NumberValue") then
            return BodyHeightScale.Value;
        end;
    end;

    return 1;
end;

function setRunSpeed(p31)
    -- upvalues: u5 (ref), u8 (ref)
    if p31 < 0.33 then
        u5:AdjustWeight(1);
        u8:AdjustWeight(0.0001);
    elseif p31 < 0.66 then
        local v32 = (p31 - 0.33) / 0.33;
        u5:AdjustWeight(1 - v32 + 0.0001);
        u8:AdjustWeight(v32 + 0.0001);
    else
        u5:AdjustWeight(0.0001);
        u8:AdjustWeight(1);
    end;

    local v33 = p31 * 1.25;
    local v34 = getHeightScale();
    u8:AdjustSpeed(v33 / v34);
    u5:AdjustSpeed(v33 / v34);
end;

function setAnimationSpeed(p35)
    -- upvalues: u7 (ref), u3 (ref), u5 (ref)
    if p35 ~= u7 then
        u7 = p35;

        if u3 == "walk" then
            setRunSpeed(p35);

            return;
        end;

        u5:AdjustSpeed(u7);
    end;
end;

function keyFrameReachedFunc(p36)
    -- upvalues: u3 (ref), u2 (copy), u8 (ref), u5 (ref), u12 (copy), u7 (ref), Humanoid (copy)
    if p36 == "End" then
        if u3 == "walk" then
            if u2 ~= true then
                u8.TimePosition = 0;
                u5.TimePosition = 0;

                return;
            end;

            if u8.Looped ~= true then
                u8.TimePosition = 0;
            end;

            if u5.Looped ~= true then
                u5.TimePosition = 0;
            end;
        else
            local v37 = u3;
            playAnimation(u12[v37] ~= nil and u12[v37] == false and "idle" or v37, 0.15, Humanoid);
            setAnimationSpeed(u7);
        end;
    end;
end;

function rollAnimation(p38)
    -- upvalues: u10 (copy)
    local math_random_ret = math.random(1, u10[p38].totalWeight);
    local v39 = 1;

    while u10[p38][v39].weight < math_random_ret do
        math_random_ret = math_random_ret - u10[p38][v39].weight;
        v39 = v39 + 1;
    end;

    return v39;
end;

function playAnimation(p40, p41, p42)
    -- upvalues: u10 (copy), u4 (ref), u5 (ref), u8 (ref), u2 (copy), u7 (ref), u3 (ref), u6 (ref), u9 (ref)
    local v43 = rollAnimation(p40);
    local anim = u10[p40][v43].anim;

    if anim ~= u4 then
        if u5 ~= nil then
            u5:Stop(p41);
            u5:Destroy();
        end;

        if u8 ~= nil then
            u8:Stop(p41);
            u8:Destroy();

            if u2 == true then
                u8 = nil;
            end;
        end;

        u7 = 1;
        u5 = p42:LoadAnimation(anim);
        u5.Priority = Enum.AnimationPriority.Core;
        u5:Play(p41);
        u3 = p40;
        u4 = anim;

        if u6 ~= nil then
            u6:disconnect();
        end;

        u6 = u5.KeyframeReached:connect(keyFrameReachedFunc);

        if p40 == "walk" then
            local v44 = rollAnimation("run");
            u8 = p42:LoadAnimation(u10.run[v44].anim);
            u8.Priority = Enum.AnimationPriority.Core;
            u8:Play(p41);

            if u9 ~= nil then
                u9:disconnect();
            end;

            u9 = u8.KeyframeReached:connect(keyFrameReachedFunc);
        end;
    end;
end;

local u45 = "";
local u46 = nil;
local u47 = nil;
local u48 = nil;

function toolKeyFrameReachedFunc(p49)
    -- upvalues: u45 (ref), Humanoid (copy)
    if p49 == "End" then
        playToolAnimation(u45, 0, Humanoid);
    end;
end;

function playToolAnimation(p50, p51, p52, p53)
    -- upvalues: u10 (copy), u47 (ref), u46 (ref), u45 (ref), u48 (ref)
    local v54 = rollAnimation(p50);
    local anim = u10[p50][v54].anim;

    if u47 ~= anim then
        if u46 ~= nil then
            u46:Stop();
            u46:Destroy();
            p51 = 0;
        end;

        u46 = p52:LoadAnimation(anim);

        if p53 then
            u46.Priority = p53;
        end;

        u46:Play(p51);
        u45 = p50;
        u47 = anim;
        u48 = u46.KeyframeReached:connect(toolKeyFrameReachedFunc);
    end;
end;

function stopToolAnimations()
    -- upvalues: u45 (ref), u48 (ref), u47 (ref), u46 (ref)
    local v55 = u45;

    if u48 ~= nil then
        u48:disconnect();
    end;

    u45 = "";
    u47 = nil;

    if u46 ~= nil then
        u46:Stop();
        u46:Destroy();
        u46 = nil;
    end;

    return v55;
end;

function onRunning(p56)
    -- upvalues: Humanoid (copy), u1 (ref), u12 (copy), u3 (ref)
    if p56 <= 0.5 then
        if u12[u3] == nil then
            playAnimation("idle", 0.2, Humanoid);
            u1 = "Standing";
        end;

        return;
    end;

    playAnimation("walk", 0.2, Humanoid);
    setAnimationSpeed(p56 / 16);
    u1 = "Running";
end;

function onDied()
    -- upvalues: u1 (ref)
    u1 = "Dead";
end;

function onJumping()
    -- upvalues: Humanoid (copy), u28 (ref), u1 (ref)
    playAnimation("jump", 0.1, Humanoid);
    u28 = 0.31;
    u1 = "Jumping";
end;

function onClimbing(p57)
    -- upvalues: Humanoid (copy), u1 (ref)
    playAnimation("climb", 0.1, Humanoid);
    setAnimationSpeed(p57 / 5);
    u1 = "Climbing";
end;

function onGettingUp()
    -- upvalues: u1 (ref)
    u1 = "GettingUp";
end;

function onFreeFall()
    -- upvalues: u28 (ref), Humanoid (copy), u1 (ref)
    if u28 <= 0 then
        playAnimation("fall", 0.2, Humanoid);
    end;

    u1 = "FreeFall";
end;

function onFallingDown()
    -- upvalues: u1 (ref)
    u1 = "FallingDown";
end;

function onSeated()
    -- upvalues: u1 (ref)
    u1 = "Seated";
end;

function onPlatformStanding()
    -- upvalues: u1 (ref)
    u1 = "PlatformStanding";
end;

function onSwimming(p58)
    -- upvalues: Humanoid (copy), u1 (ref)
    if p58 <= 1 then
        playAnimation("swimidle", 0.4, Humanoid);
        u1 = "Standing";

        return;
    end;

    playAnimation("swim", 0.4, Humanoid);
    setAnimationSpeed(p58 / 10);
    u1 = "Swimming";
end;

function animateTool()
    -- upvalues: u26 (ref), Humanoid (copy)
    if u26 == "None" then
        playToolAnimation("toolnone", 0.1, Humanoid, Enum.AnimationPriority.Idle);

        return;
    end;

    if u26 == "Slash" then
        playToolAnimation("toolslash", 0, Humanoid, Enum.AnimationPriority.Action);

        return;
    end;

    if u26 ~= "Lunge" then
        return;
    end;

    playToolAnimation("toollunge", 0, Humanoid, Enum.AnimationPriority.Action);
end;

function getToolAnim(p59)
    for _, child in ipairs(p59:GetChildren()) do
        if child.Name == "toolanim" and child.className == "StringValue" then
            return child;
        end;
    end;

    return nil;
end;

local u60 = 0;

function stepAnimate(p61)
    -- upvalues: u60 (ref), u28 (ref), u1 (ref), Humanoid (copy), script_Parent (copy), u26 (ref), u27 (ref), u47 (ref)
    local v62 = p61 - u60;
    u60 = p61;

    if u28 > 0 then
        u28 = u28 - v62;
    end;

    if u1 == "FreeFall" and u28 <= 0 then
        playAnimation("fall", 0.2, Humanoid);
    else
        if u1 == "Seated" then
            playAnimation("sit", 0.5, Humanoid);

            return;
        end;

        if u1 == "Running" then
            playAnimation("walk", 0.2, Humanoid);
        elseif u1 == "Dead" or (u1 == "GettingUp" or (u1 == "FallingDown" or (u1 == "Seated" or u1 == "PlatformStanding"))) then
            stopAllAnimations();
        end;
    end;

    local v63 = script_Parent:FindFirstChildOfClass("Tool");

    if v63 and v63:FindFirstChild("Handle") then
        local v64 = getToolAnim(v63);

        if v64 then
            u26 = v64.Value;
            v64.Parent = nil;
            u27 = p61 + 0.3;
        end;

        if u27 < p61 then
            u27 = 0;
            u26 = "None";
        end;

        animateTool();

        return;
    end;

    stopToolAnimations();
    u26 = "None";
    u47 = nil;
    u27 = 0;
end;

Humanoid.Died:connect(onDied);
Humanoid.Running:connect(onRunning);
Humanoid.Jumping:connect(onJumping);
Humanoid.Climbing:connect(onClimbing);
Humanoid.GettingUp:connect(onGettingUp);
Humanoid.FreeFalling:connect(onFreeFall);
Humanoid.FallingDown:connect(onFallingDown);
Humanoid.Seated:connect(onSeated);
Humanoid.PlatformStanding:connect(onPlatformStanding);
Humanoid.Swimming:connect(onSwimming);
game:GetService("Players").LocalPlayer.Chatted:connect(function(p65) -- Line: 602
    -- upvalues: u1 (ref), u12 (copy), Humanoid (copy)
    local v66 = "";

    if string.sub(p65, 1, 3) == "/e " then
        v66 = string.sub(p65, 4);
    elseif string.sub(p65, 1, 7) == "/emote " then
        v66 = string.sub(p65, 8);
    end;

    if u1 == "Standing" and u12[v66] ~= nil then
        playAnimation(v66, 0.1, Humanoid);
    end;
end);
playAnimation("idle", 0.1, Humanoid);
u1 = "Standing";

while script_Parent.Parent ~= nil do
    local _, v67 = wait(0.1);
    stepAnimate(v67);
end;