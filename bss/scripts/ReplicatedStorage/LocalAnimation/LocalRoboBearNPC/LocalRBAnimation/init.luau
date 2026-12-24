-- Decompiled with Potassium's decompiler.

return {
    Init = function(u1) -- Line: 3, Name: Init
        local Humanoid = u1:WaitForChild("Humanoid");
        local u2 = {};
        local u3 = {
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
        math.randomseed(tick());

        local function configureAnimationSet(u4, u5) -- Line: 92
            -- upvalues: u2 (copy), configureAnimationSet (copy)
            if u2[u4] ~= nil then
                for _, v in pairs(u2[u4].connections) do
                    v:disconnect();
                end;
            end;

            u2[u4] = {};
            u2[u4].count = 0;
            u2[u4].totalWeight = 0;
            u2[u4].connections = {};
            local v6 = true;
            local u7 = true;
            local _, _ = pcall(function() -- Line: 106
                -- upvalues: u7 (ref)
                u7 = UserSettings():IsUserFeatureEnabled("UserAllowDisableCustomAnims");
            end);

            if u7 then
                local PlayerSettings = game:GetService("StarterPlayer"):FindFirstChild("PlayerSettings");

                if PlayerSettings ~= nil then
                    v6 = not require(PlayerSettings).UseDefaultAnimations;
                end;
            end;

            local v8 = script:FindFirstChild(u4);

            if v6 and v8 ~= nil then
                table.insert(u2[u4].connections, v8.ChildAdded:connect(function(p9) -- Line: 120
                    -- upvalues: configureAnimationSet (ref), u4 (copy), u5 (copy)
                    configureAnimationSet(u4, u5);
                end));
                table.insert(u2[u4].connections, v8.ChildRemoved:connect(function(p10) -- Line: 121
                    -- upvalues: configureAnimationSet (ref), u4 (copy), u5 (copy)
                    configureAnimationSet(u4, u5);
                end));
                local v11 = 1;

                for _, child in pairs(v8:GetChildren()) do
                    if child:IsA("Animation") then
                        table.insert(u2[u4].connections, child.Changed:connect(function(p12) -- Line: 125
                            -- upvalues: configureAnimationSet (ref), u4 (copy), u5 (copy)
                            configureAnimationSet(u4, u5);
                        end));
                        u2[u4][v11] = {};
                        u2[u4][v11].anim = child;
                        local Weight = child:FindFirstChild("Weight");

                        if Weight == nil then
                            u2[u4][v11].weight = 1;
                        else
                            u2[u4][v11].weight = Weight.Value;
                        end;

                        u2[u4].count = u2[u4].count + 1;
                        u2[u4].totalWeight = u2[u4].totalWeight + u2[u4][v11].weight;
                        v11 = v11 + 1;
                    end;
                end;
            end;

            if u2[u4].count <= 0 then
                for i, v in pairs(u5) do
                    u2[u4][i] = {};
                    u2[u4][i].anim = Instance.new("Animation");
                    u2[u4][i].anim.Name = u4;
                    u2[u4][i].anim.AnimationId = v.id;
                    u2[u4][i].weight = v.weight;
                    u2[u4].count = u2[u4].count + 1;
                    u2[u4].totalWeight = u2[u4].totalWeight + v.weight;
                end;
            end;
        end;

        function scriptChildModified(p13)
            -- upvalues: u3 (copy), configureAnimationSet (copy)
            local v14 = u3[p13.Name];

            if v14 ~= nil then
                configureAnimationSet(p13.Name, v14);
            end;
        end;

        script.ChildAdded:connect(scriptChildModified);
        script.ChildRemoved:connect(scriptChildModified);
        local u15 = "Standing";
        local u16 = "";
        local u17 = {
            wave = false,
            point = false,
            dance = true,
            dance2 = true,
            dance3 = true,
            laugh = false,
            cheer = false
        };
        local u18 = nil;
        local u19 = nil;
        local u20 = nil;
        local u21 = nil;
        local u22 = nil;
        local u23 = 1;

        for i, v in pairs(u3) do
            configureAnimationSet(i, v);
        end;

        local u24 = "None";
        local u25 = 0;
        local u26 = 0;

        function stopAllAnimations()
            -- upvalues: u16 (ref), u17 (copy), u18 (ref), u19 (ref), u20 (ref), u21 (ref), u22 (ref)
            local v27 = u16;
            local v28 = u17[v27] ~= nil and u17[v27] == false and "idle" or v27;
            u16 = "";
            u18 = nil;

            if u19 ~= nil then
                u19:disconnect();
            end;

            if u20 ~= nil then
                u20:Stop();
                u20:Destroy();
                u20 = nil;
            end;

            if u21 ~= nil then
                u21:disconnect();
            end;

            if u22 ~= nil then
                u22:Stop();
                u22:Destroy();
                u22 = nil;
            end;

            return v28;
        end;

        function setRunSpeed(p29)
            -- upvalues: u20 (ref), u22 (ref)
            if p29 < 0.33 then
                u20:AdjustWeight(1);
                u22:AdjustWeight(0.0001);
            elseif p29 < 0.66 then
                local v30 = (p29 - 0.33) / 0.33;
                u20:AdjustWeight(1 - v30 + 0.0001);
                u22:AdjustWeight(v30 + 0.0001);
            else
                u20:AdjustWeight(0.0001);
                u22:AdjustWeight(1);
            end;

            local v31 = p29 * 1.25;
            u22:AdjustSpeed(v31);
            u20:AdjustSpeed(v31);
        end;

        function setAnimationSpeed(p32)
            -- upvalues: u23 (ref), u16 (ref), u20 (ref)
            if p32 ~= u23 then
                u23 = p32;

                if u16 == "walk" then
                    setRunSpeed(p32);

                    return;
                end;

                u20:AdjustSpeed(u23);
            end;
        end;

        function keyFrameReachedFunc(p33)
            -- upvalues: u16 (ref), u22 (ref), u20 (ref), u17 (copy), u23 (ref), Humanoid (copy)
            if p33 == "End" then
                if u16 == "walk" then
                    u22.TimePosition = 0;
                    u20.TimePosition = 0;

                    return;
                end;

                local v34 = u16;
                playAnimation(u17[v34] ~= nil and u17[v34] == false and "idle" or v34, 0.15, Humanoid);
                setAnimationSpeed(u23);
            end;
        end;

        function rollAnimation(p35)
            -- upvalues: u2 (copy)
            local math_random_ret = math.random(1, u2[p35].totalWeight);
            local v36 = 1;

            while u2[p35][v36].weight < math_random_ret do
                math_random_ret = math_random_ret - u2[p35][v36].weight;
                v36 = v36 + 1;
            end;

            return v36;
        end;

        function playAnimation(p37, p38, p39)
            -- upvalues: u2 (copy), u18 (ref), u20 (ref), u22 (ref), u23 (ref), u16 (ref), u19 (ref), u21 (ref)
            local v40 = rollAnimation(p37);
            local anim = u2[p37][v40].anim;

            if anim ~= u18 then
                if u20 ~= nil then
                    u20:Stop(p38);
                    u20:Destroy();
                end;

                if u22 ~= nil then
                    u22:Stop(p38);
                    u22:Destroy();
                end;

                u23 = 1;
                u20 = p39:LoadAnimation(anim);
                u20.Priority = Enum.AnimationPriority.Core;
                u20:Play(p38);
                u16 = p37;
                u18 = anim;

                if u19 ~= nil then
                    u19:disconnect();
                end;

                u19 = u20.KeyframeReached:connect(keyFrameReachedFunc);

                if p37 == "walk" then
                    local v41 = rollAnimation("run");
                    u22 = p39:LoadAnimation(u2.run[v41].anim);
                    u22.Priority = Enum.AnimationPriority.Core;
                    u22:Play(p38);

                    if u21 ~= nil then
                        u21:disconnect();
                    end;

                    u21 = u22.KeyframeReached:connect(keyFrameReachedFunc);
                end;
            end;
        end;

        local u42 = "";
        local u43 = nil;
        local u44 = nil;
        local u45 = nil;

        function toolKeyFrameReachedFunc(p46)
            -- upvalues: u42 (ref), Humanoid (copy)
            if p46 == "End" then
                playToolAnimation(u42, 0, Humanoid);
            end;
        end;

        function playToolAnimation(p47, p48, p49, p50)
            -- upvalues: u2 (copy), u44 (ref), u43 (ref), u42 (ref), u45 (ref)
            local v51 = rollAnimation(p47);
            local anim = u2[p47][v51].anim;

            if u44 ~= anim then
                if u43 ~= nil then
                    u43:Stop();
                    u43:Destroy();
                    p48 = 0;
                end;

                u43 = p49:LoadAnimation(anim);

                if p50 then
                    u43.Priority = p50;
                end;

                u43:Play(p48);
                u42 = p47;
                u44 = anim;
                u45 = u43.KeyframeReached:connect(toolKeyFrameReachedFunc);
            end;
        end;

        function stopToolAnimations()
            -- upvalues: u42 (ref), u45 (ref), u44 (ref), u43 (ref)
            local v52 = u42;

            if u45 ~= nil then
                u45:disconnect();
            end;

            u42 = "";
            u44 = nil;

            if u43 ~= nil then
                u43:Stop();
                u43:Destroy();
                u43 = nil;
            end;

            return v52;
        end;

        function onRunning(p53)
            -- upvalues: Humanoid (copy), u15 (ref), u17 (copy), u16 (ref)
            if p53 <= 0.5 then
                if u17[u16] == nil then
                    playAnimation("idle", 0.2, Humanoid);
                    u15 = "Standing";
                end;

                return;
            end;

            playAnimation("walk", 0.2, Humanoid);
            setAnimationSpeed(p53 / 16);
            u15 = "Running";
        end;

        function onDied()
            -- upvalues: u15 (ref)
            u15 = "Dead";
        end;

        function onJumping()
            -- upvalues: Humanoid (copy), u26 (ref), u15 (ref)
            playAnimation("jump", 0.1, Humanoid);
            u26 = 0.31;
            u15 = "Jumping";
        end;

        function onClimbing(p54)
            -- upvalues: Humanoid (copy), u15 (ref)
            playAnimation("climb", 0.1, Humanoid);
            setAnimationSpeed(p54 / 5);
            u15 = "Climbing";
        end;

        function onGettingUp()
            -- upvalues: u15 (ref)
            u15 = "GettingUp";
        end;

        function onFreeFall()
            -- upvalues: u26 (ref), Humanoid (copy), u15 (ref)
            if u26 <= 0 then
                playAnimation("fall", 0.2, Humanoid);
            end;

            u15 = "FreeFall";
        end;

        function onFallingDown()
            -- upvalues: u15 (ref)
            u15 = "FallingDown";
        end;

        function onSeated()
            -- upvalues: u15 (ref)
            u15 = "Seated";
        end;

        function onPlatformStanding()
            -- upvalues: u15 (ref)
            u15 = "PlatformStanding";
        end;

        function onSwimming(p55)
            -- upvalues: Humanoid (copy), u15 (ref)
            if p55 <= 1 then
                playAnimation("swimidle", 0.4, Humanoid);
                u15 = "Standing";

                return;
            end;

            playAnimation("swim", 0.4, Humanoid);
            setAnimationSpeed(p55 / 10);
            u15 = "Swimming";
        end;

        function animateTool()
            -- upvalues: u24 (ref), Humanoid (copy)
            if u24 == "None" then
                playToolAnimation("toolnone", 0.1, Humanoid, Enum.AnimationPriority.Idle);

                return;
            end;

            if u24 == "Slash" then
                playToolAnimation("toolslash", 0, Humanoid, Enum.AnimationPriority.Action);

                return;
            end;

            if u24 ~= "Lunge" then
                return;
            end;

            playToolAnimation("toollunge", 0, Humanoid, Enum.AnimationPriority.Action);
        end;

        function getToolAnim(p56)
            for _, child in ipairs(p56:GetChildren()) do
                if child.Name == "toolanim" and child.className == "StringValue" then
                    return child;
                end;
            end;

            return nil;
        end;

        local u57 = 0;

        function stepAnimate(p58)
            -- upvalues: u57 (ref), u26 (ref), u15 (ref), Humanoid (copy), u1 (copy), u24 (ref), u25 (ref), u44 (ref)
            local v59 = p58 - u57;
            u57 = p58;

            if u26 > 0 then
                u26 = u26 - v59;
            end;

            if u15 == "FreeFall" and u26 <= 0 then
                playAnimation("fall", 0.2, Humanoid);
            else
                if u15 == "Seated" then
                    playAnimation("sit", 0.5, Humanoid);

                    return;
                end;

                if u15 == "Running" then
                    playAnimation("walk", 0.2, Humanoid);
                elseif u15 == "Dead" or (u15 == "GettingUp" or (u15 == "FallingDown" or (u15 == "Seated" or u15 == "PlatformStanding"))) then
                    stopAllAnimations();
                end;
            end;

            local v60 = u1:FindFirstChildOfClass("Tool");

            if v60 and (v60.RequiresHandle or v60:FindFirstChild("Handle")) then
                local v61 = getToolAnim(v60);

                if v61 then
                    u24 = v61.Value;
                    v61.Parent = nil;
                    u25 = p58 + 0.3;
                end;

                if u25 < p58 then
                    u25 = 0;
                    u24 = "None";
                end;

                animateTool();

                return;
            end;

            stopToolAnimations();
            u24 = "None";
            u44 = nil;
            u25 = 0;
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
        playAnimation("idle", 0.1, Humanoid);
        u15 = "Standing";

        while u1.Parent ~= nil do
            local _, v62 = wait(0.1);
            stepAnimate(v62);
        end;
    end
};