-- Decompiled with Potassium's decompiler.

local v1 = {};
game:GetService("PhysicsService");

local function setCollisionGroup(p2, p3) -- Line: 66
    -- upvalues: setCollisionGroup (copy)
    if p2:IsA("BasePart") then
        p2.CollisionGroup = p3;
    end;

    for _, child in ipairs(p2:GetChildren()) do
        setCollisionGroup(child, p3);
    end;
end;

local function disableCollisions(p4, p5) -- Line: 76
    -- upvalues: disableCollisions (copy)
    if p4:IsA("BasePart") then
        p4.CanCollide = false;

        if p5 then
            p4.Anchored = true;
        end;
    end;

    for _, child in ipairs(p4:GetChildren()) do
        disableCollisions(child, p5);
    end;
end;

local function unanchor(p6, p7) -- Line: 94
    -- upvalues: unanchor (copy)
    if p6:IsA("BasePart") then
        p6.CanCollide = false;
        p6.Anchored = false;

        if p7 then
            p6.Anchored = true;
        end;
    end;

    for _, child in ipairs(p6:GetChildren()) do
        unanchor(child, p7);
    end;
end;

function v1.SetGroup(p8, p9, p10) -- Line: 106
    -- upvalues: setCollisionGroup (copy)
    setCollisionGroup(p9, p10);
end;

function v1.Disable(p11, p12, p13) -- Line: 114
    -- upvalues: disableCollisions (copy)
    disableCollisions(p12, p13 == nil and true or p13);
    p12.DescendantAdded:Connect(disableCollisions);
    p12.DescendantRemoving:Connect(disableCollisions);
end;

function v1.Unanchor(p14, p15) -- Line: 125
    -- upvalues: unanchor (copy)
    unanchor(p15);
    p15.DescendantAdded:Connect(unanchor);
    p15.DescendantRemoving:Connect(unanchor);
end;

return v1;