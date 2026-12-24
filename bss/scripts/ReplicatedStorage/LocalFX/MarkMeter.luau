-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {};
local u2 = {};
local u3 = nil;

local function findRingPrototype() -- Line: 60
    local DupedTokensAnimator = game.ReplicatedStorage:FindFirstChild("DupedTokensAnimator");

    if DupedTokensAnimator then
        DupedTokensAnimator = DupedTokensAnimator:FindFirstChild("C");
    end;

    if DupedTokensAnimator then
        DupedTokensAnimator = DupedTokensAnimator:FindFirstChild("Attachment");
    end;

    if DupedTokensAnimator then
        DupedTokensAnimator = DupedTokensAnimator:FindFirstChild("BillboardGuiBack");
    end;

    if DupedTokensAnimator and (DupedTokensAnimator:FindFirstChild("BackCircle") and (DupedTokensAnimator:FindFirstChild("FrontCircle1") and DupedTokensAnimator:FindFirstChild("FrontCircle2"))) then
        return DupedTokensAnimator;
    end;

    return nil;
end;

local function setPercent(p4, p5) -- Line: 77
    local Half1 = p4.Half1;
    local Half2 = p4.Half2;

    if p5 < 0.5 then
        Half2.Rotation = 180;
        Half1.Rotation = 180 + 180 * (p5 * 2);

        return;
    end;

    Half2.Rotation = 0;
    Half1.Rotation = 180 - 180 * ((p5 - 0.5) * 2);
end;

local function removeMeter(p6) -- Line: 114
    -- upvalues: u1 (copy), u2 (copy)
    u1[p6.Model] = nil;
    u2[p6] = nil;

    if p6.GoneConnection then
        p6.GoneConnection:Disconnect();
        p6.GoneConnection = nil;
    end;

    if p6.Gui then
        p6.Gui:Destroy();
        p6.Gui = nil;
    end;
end;

local function makeMeter(u7) -- Line: 133
    -- upvalues: findRingPrototype (copy), u1 (copy), u2 (copy)
    local Sign = u7:FindFirstChild("Sign");

    if not (Sign and Sign:IsA("BasePart")) then
        return nil;
    end;

    local v8 = findRingPrototype();

    if not v8 then
        return nil;
    end;

    local v9 = v8:Clone();
    v9.Name = "MarkMeter";
    local v10 = math.max(Sign.Size.Y, Sign.Size.Z) * 1.25;
    v9.Size = UDim2.new(v10, 0, v10, 0);
    v9.Adornee = Sign;
    v9.Enabled = false;
    v9.Parent = Sign;
    local u11 = {
        StartTime = 0,
        Dur = 1,
        Finished = false,
        Model = u7,
        Gui = v9,
        Half1 = v9.FrontCircle1,
        Half2 = v9.FrontCircle2,
        BackColor = v9.BackCircle.ImageColor3,
        HalfColor = v9.FrontCircle1.ImageColor3
    };
    u11.GoneConnection = u7.AncestryChanged:Connect(function() -- Line: 165
        -- upvalues: u7 (copy), u11 (copy), u1 (ref), u2 (ref)
        if not u7:IsDescendantOf(game.Workspace) then
            local v12 = u11;
            u1[v12.Model] = nil;
            u2[v12] = nil;

            if v12.GoneConnection then
                v12.GoneConnection:Disconnect();
                v12.GoneConnection = nil;
            end;

            if v12.Gui then
                v12.Gui:Destroy();
                v12.Gui = nil;
            end;
        end;
    end);
    u1[u7] = u11;

    return u11;
end;

local function startFrames() -- Line: 180
    -- upvalues: u3 (ref), RunService (copy), u2 (copy)
    if u3 then
        return;
    end;

    u3 = RunService.RenderStepped:Connect(function() -- Line: 184
        -- upvalues: u2 (ref), u3 (ref)
        local v13 = time();

        for i, _ in pairs(u2) do
            local math_clamp_ret = math.clamp((v13 - i.StartTime) / i.Dur, 0, 1);
            local Half1 = i.Half1;
            local Half2 = i.Half2;

            if math_clamp_ret < 0.5 then
                Half2.Rotation = 180;
                Half1.Rotation = 180 + 180 * (math_clamp_ret * 2);
            else
                Half2.Rotation = 0;
                Half1.Rotation = 180 - 180 * ((math_clamp_ret - 0.5) * 2);
            end;

            if math_clamp_ret >= 1 then
                u2[i] = nil;
            end;
        end;

        if next(u2) == nil then
            u3:Disconnect();
            u3 = nil;
        end;
    end);
end;

return function(p14) -- Line: 209, Name: run
    -- upvalues: u1 (copy), makeMeter (copy), u2 (copy), u3 (ref), RunService (copy)
    if type(p14) ~= "table" then
        return;
    end;

    local Model = p14.Model;

    if typeof(Model) ~= "Instance" or not Model:IsDescendantOf(game.Workspace) then
        return;
    end;

    local Action = p14.Action;
    local u15 = u1[Model];

    if Action == "Start" then
        local Dur = p14.Dur;

        if type(Dur) ~= "number" or Dur <= 0 then
            return;
        end;

        local Elapsed = p14.Elapsed;
        local v16 = type(Elapsed) ~= "number" and 0 or Elapsed;

        if u15 and u15.Finished then
            return;
        end;

        local v17 = u15 or makeMeter(Model);

        if not v17 then
            return;
        end;

        v17.Dur = Dur;
        v17.StartTime = time() - v16;
        local v18 = v17;
        local math_clamp_ret = math.clamp(v16 / Dur, 0, 1);
        local Half1 = v18.Half1;
        local Half2 = v18.Half2;

        if math_clamp_ret < 0.5 then
            Half2.Rotation = 180;
            Half1.Rotation = 180 + 180 * (math_clamp_ret * 2);
        else
            Half2.Rotation = 0;
            Half1.Rotation = 180 - 180 * ((math_clamp_ret - 0.5) * 2);
        end;

        v17.Gui.Enabled = true;
        u2[v17] = true;

        if not u3 then
            u3 = RunService.RenderStepped:Connect(function() -- Line: 184
                -- upvalues: u2 (ref), u3 (ref)
                local v19 = time();

                for i, _ in pairs(u2) do
                    local math_clamp_ret2 = math.clamp((v19 - i.StartTime) / i.Dur, 0, 1);
                    local Half12 = i.Half1;
                    local Half22 = i.Half2;

                    if math_clamp_ret2 < 0.5 then
                        Half22.Rotation = 180;
                        Half12.Rotation = 180 + 180 * (math_clamp_ret2 * 2);
                    else
                        Half22.Rotation = 0;
                        Half12.Rotation = 180 - 180 * ((math_clamp_ret2 - 0.5) * 2);
                    end;

                    if math_clamp_ret2 >= 1 then
                        u2[i] = nil;
                    end;
                end;

                if next(u2) == nil then
                    u3:Disconnect();
                    u3 = nil;
                end;
            end);
        end;
    elseif Action == "Stop" then
        if not u15 or u15.Finished then
            return;
        end;

        u2[u15] = nil;
        local v20 = u15;
        local Half1 = v20.Half1;
        v20.Half2.Rotation = 180;
        Half1.Rotation = 180;
        u15.Gui.Enabled = false;
    elseif Action == "Done" then
        if not u15 or u15.Finished then
            return;
        end;

        u15.Finished = true;
        u2[u15] = nil;
        u15.Half1.ImageTransparency = 1;
        u15.Half2.ImageTransparency = 1;
        u15.Gui.Enabled = true;
        task.delay(0.75, function() -- Line: 278
            -- upvalues: u15 (ref)
            if u15.Gui then
                u15.Gui:Destroy();
                u15.Gui = nil;
            end;
        end);
    end;
end;