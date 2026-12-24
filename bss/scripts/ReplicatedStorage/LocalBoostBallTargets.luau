-- Decompiled with Potassium's decompiler.

local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(65, 188, 51);
local u2 = nil;

local function colorTargetHit(p3) -- Line: 20
    -- upvalues: Color3_fromRGB_ret (copy)
    local Target = p3:FindFirstChild("Target");

    if Target then
        Target.Color = Color3_fromRGB_ret;
    end;

    local TargetVisual = p3:FindFirstChild("TargetVisual");

    if TargetVisual then
        TargetVisual.Color = Color3_fromRGB_ret;
    end;
end;

local function initTarget(p4) -- Line: 35
    -- upvalues: u2 (ref), Color3_fromRGB_ret (copy)
    if p4.Name ~= "Target" then
        return;
    end;

    local TargetID = p4:WaitForChild("TargetID", 5);

    if not TargetID then
        return;
    end;

    if not p4:WaitForChild("Target", 5) then
        return;
    end;

    local Value = TargetID.Value;
    u2[Value] = p4;
    local v5 = p4.Parent and p4.Parent.Parent;

    if v5 and v5:GetAttribute("GolfChallenge") then
        return;
    end;

    local v6 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local Total = require(game.ReplicatedStorage.StatTools).GetTotal(v6, { "BoostBalls", "TargetHits", (tostring(Value)) });

    if Total and Total > 0 then
        local Target = p4:FindFirstChild("Target");

        if Target then
            Target.Color = Color3_fromRGB_ret;
        end;

        local TargetVisual = p4:FindFirstChild("TargetVisual");

        if TargetVisual then
            TargetVisual.Color = Color3_fromRGB_ret;
        end;
    end;
end;

local function initCourseFolder(u7) -- Line: 69
    -- upvalues: initTarget (copy)
    task.spawn(function() -- Line: 71
        -- upvalues: u7 (copy), initTarget (ref)
        local Targets = u7:WaitForChild("Targets", 10);

        if not Targets then
            return;
        end;

        Targets.ChildAdded:Connect(function(p8) -- Line: 76
            -- upvalues: initTarget (ref)
            task.spawn(initTarget, p8);
        end);

        for _, child in ipairs(Targets:GetChildren()) do
            task.spawn(initTarget, child);
        end;
    end);
end;

function v1.Init() -- Line: 89
    -- upvalues: u2 (ref), initTarget (copy), Color3_fromRGB_ret (copy)
    if u2 then
        return;
    end;

    u2 = {};
    workspace.ChildAdded:Connect(function(u9) -- Line: 97
        -- upvalues: initTarget (ref)
        if u9.Name == "TheGamesEvent" then
            task.spawn(function() -- Line: 71
                -- upvalues: u9 (copy), initTarget (ref)
                local Targets = u9:WaitForChild("Targets", 10);

                if not Targets then
                    return;
                end;

                Targets.ChildAdded:Connect(function(p10) -- Line: 76
                    -- upvalues: initTarget (ref)
                    task.spawn(initTarget, p10);
                end);

                for _, child in ipairs(Targets:GetChildren()) do
                    task.spawn(initTarget, child);
                end;
            end);
        end;
    end);
    local TheGamesEvent = workspace:FindFirstChild("TheGamesEvent");

    if TheGamesEvent then
        task.spawn(function() -- Line: 71
            -- upvalues: TheGamesEvent (copy), initTarget (ref)
            local Targets = TheGamesEvent:WaitForChild("Targets", 10);

            if not Targets then
                return;
            end;

            Targets.ChildAdded:Connect(function(p11) -- Line: 76
                -- upvalues: initTarget (ref)
                task.spawn(initTarget, p11);
            end);

            for _, child in ipairs(Targets:GetChildren()) do
                task.spawn(initTarget, child);
            end;
        end);
    end;

    require(game.ReplicatedStorage.Events).ClientListen("GolfTargetHit", function(p12) -- Line: 115
        -- upvalues: u2 (ref), Color3_fromRGB_ret (ref)
        if not u2 then
            return;
        end;

        local v13 = u2[p12];

        if not v13 then
            return;
        end;

        if not v13.Parent then
            return;
        end;

        local Target = v13:FindFirstChild("Target");

        if Target then
            Target.Color = Color3_fromRGB_ret;
        end;

        local TargetVisual = v13:FindFirstChild("TargetVisual");

        if TargetVisual then
            TargetVisual.Color = Color3_fromRGB_ret;
        end;
    end);
end;

return v1;