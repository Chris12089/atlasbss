-- Decompiled with Potassium's decompiler.

local function isPart(p1) -- Line: 2
    return (p1.className == "Part" or (p1.className == "UnionOperation" or p1.className == "WedgePart")) and true or p1.className == "MeshPart";
end;

local function makeInvisible(p2) -- Line: 6
    -- upvalues: makeInvisible (copy)
    if not (p2.className ~= "Part" and (p2.className ~= "UnionOperation" and p2.className ~= "WedgePart") and p2.className ~= "MeshPart" and p2.className ~= "Decal" or p2:FindFirstChild("TransparencyBeforeMakingInvisible")) then
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Parent = p2;
        NumberValue.Name = "TransparencyBeforeMakingInvisible";
        NumberValue.Value = p2.Transparency;
        p2.Transparency = 1;
    end;

    for _, child in ipairs(p2:GetChildren()) do
        makeInvisible(child);
    end;
end;

local function makeVisible(p3) -- Line: 28
    -- upvalues: makeVisible (copy)
    local v4 = ((p3.className == "Part" or (p3.className == "UnionOperation" or p3.className == "WedgePart")) and true or p3.className == "MeshPart" or p3.className == "Decal") and p3:FindFirstChild("TransparencyBeforeMakingInvisible");

    if v4 then
        p3.Transparency = v4.Value;
        v4:Destroy();
    end;

    for _, child in ipairs(p3:GetChildren()) do
        makeVisible(child);
    end;
end;

return {
    MakeInvisible = function(p5) -- Line: 50, Name: MakeInvisible
        -- upvalues: makeInvisible (copy)
        makeInvisible(p5);
    end,

    MakeVisible = function(p6) -- Line: 54, Name: MakeVisible
    end
};