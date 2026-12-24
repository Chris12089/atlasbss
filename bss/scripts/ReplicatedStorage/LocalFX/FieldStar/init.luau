-- Decompiled with Potassium's decompiler.

require(game.ReplicatedStorage.ParticleTools);
local u1 = nil;
local u2 = {};

local function updateStar(p3, p4) -- Line: 9
    p3.Age = p3.Age + p4;
    local Age = p3.Age;
    local v5 = 2 / (3 - math.cos(2 * Age));
    local v6 = v5 * math.cos(Age);
    local v7 = v5 * math.sin(2 * Age);
    local Min = p3.Bounds.Min;
    local Max = p3.Bounds.Max;
    local v8 = Max.X - Min.X;
    local v9 = Max.Z - Min.Z;
    local Vector3_new_ret = Vector3.new(Min.X + v8 * 0.5 + v8 * v6 * 0.5 * 0.5, p3.Model.Position.Y, Min.Z + v9 * 0.5 + v9 * v7 * 0.5 * 0.5);
    local v10 = CFrame.new(Vector3_new_ret, (Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y + 1, Vector3_new_ret.Z))):ToWorldSpace(CFrame.Angles(Age * 2, 0, 0));
    p3.Model.CFrame = v10;
end;

local function initStars() -- Line: 43
    -- upvalues: u1 (ref), updateStar (copy), u2 (copy)
    if u1 then
        return;
    end;

    u1 = {};
    CFrame.Angles(1.5707963267948966, 0, 0);

    local function onRenderStepped(p11) -- Line: 52
        -- upvalues: u1 (ref), updateStar (ref), u2 (ref)
        for _, v in pairs(u1) do
            for _, v2 in pairs(v) do
                updateStar(v2, p11);
            end;
        end;

        for i, _ in pairs(u2) do
            updateStar(i, p11);
        end;
    end;

    game:GetService("RunService").RenderStepped:Connect(onRenderStepped);
end;

return function(p12) -- Line: 79, Name: run
    -- upvalues: initStars (copy), u1 (ref), u2 (copy)
    initStars();
    local Zone = p12.Zone;
    local Type = p12.Type;
    local _ = p12.Action;
    local v13 = u1[Zone];

    if not v13 then
        v13 = {};
        u1[Zone] = v13;
    end;

    local u14 = v13[Type];

    if p12.Action == "Destroy" then
        if not u14 then
            return;
        end;

        v13[Type] = nil;
        u2[u14] = true;

        for _, child in ipairs(u14.Model:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                child.Enabled = false;
            end;
        end;

        local TweenService = game:GetService("TweenService");
        local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local v15 = TweenService:Create(u14.Model, TweenInfo_new_ret, {
            Size = Vector3.new(0, 0, 0)
        });
        v15.Completed:Connect(function() -- Line: 119
            -- upvalues: u2 (ref), u14 (ref)
            u2[u14] = nil;
            task.wait(2);
            u14.Model:Destroy();
        end);
        v15:Play();
    end;

    if p12.Action == "Make" then
        if u14 then
            return;
        end;

        local BoundingBox = p12.BoundingBox;
        local v16 = {
            Age = 0,
            Model = script:FindFirstChild(Type):Clone(),
            Bounds = BoundingBox
        };
        v16.Model.Position = (BoundingBox.Min + BoundingBox.Max) / 2 + Vector3.new(0, 12, 0);
        v16.Model.Parent = workspace.Particles;
        v13[Type] = v16;
    end;
end;