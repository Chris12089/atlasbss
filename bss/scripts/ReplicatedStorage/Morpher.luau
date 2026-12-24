-- Decompiled with Potassium's decompiler.

local u1 = {};

local function isPart(p2) -- Line: 12
    return (p2.className == "Part" or (p2.className == "UnionOperation" or p2.className == "WedgePart")) and true or p2.className == "MeshPart";
end;

local function makeInvisible(p3) -- Line: 16
    -- upvalues: makeInvisible (copy)
    if p3:FindFirstChild("NoMorph") then
        return;
    end;

    if not (p3.className ~= "Part" and (p3.className ~= "UnionOperation" and p3.className ~= "WedgePart") and p3.className ~= "MeshPart" and p3.className ~= "Decal" or p3:FindFirstChild("PreMorphTransparency")) then
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Parent = p3;
        NumberValue.Name = "PreMorphTransparency";
        NumberValue.Value = p3.Transparency;
        p3.Transparency = 1;
    end;

    for _, child in ipairs(p3:GetChildren()) do
        makeInvisible(child);
    end;
end;

local function morphPart(p4, p5, p6) -- Line: 38
    local v7 = (p5.className == "Part" or (p5.className == "UnionOperation" or p5.className == "WedgePart")) and true or p5.className == "MeshPart";

    if not v7 then
        if not p5:IsA("Model") then
            return false;
        end;

        if p5:FindFirstChild("Middle") == nil then
            return false;
        end;
    end;

    local Name = p5.Name;
    local v8 = p4:FindFirstChild(Name);

    if v8 ~= nil and not v8:FindFirstChild("NoMorph") then
        local v9 = p5:clone();
        v9.Name = "Morph" .. p6 .. Name;
        v9.Parent = p4;
        local Children = v9:GetChildren();
        local BoolValue = Instance.new("BoolValue");
        BoolValue.Name = "IsMorph";
        BoolValue.Value = true;
        BoolValue.Parent = v9;
        local v10;

        if v7 then
            v10 = v9;
        else
            v10 = v9.Middle;
        end;

        local BoolValue2 = Instance.new("BoolValue");
        BoolValue2.Name = "Morph " .. p6;
        BoolValue2.Parent = v9;
        BoolValue2.Value = true;

        for i = 1, #Children do
            local v11 = Children[i];
            local v12;

            if (v11.className == "Part" or (v11.className == "UnionOperation" or v11.className == "WedgePart")) and true or v11.className == "MeshPart" then
                local Weld = Instance.new("Weld");
                Weld.Part0 = v10;
                Weld.Part1 = Children[i];
                local CFrame_new_ret = CFrame.new(v10.Position);
                local v13 = v10.CFrame:inverse() * CFrame_new_ret;
                local v14 = Children[i].CFrame:inverse() * CFrame_new_ret;
                Weld.C0 = v13;
                Weld.C1 = v14;
                Weld.Parent = v10;
                v12 = i;
            else
                v12 = i;
            end;
        end;

        local Weld = Instance.new("Weld");
        Weld.Part0 = v8;
        Weld.Part1 = v10;
        Weld.C0 = CFrame.new(0, 0, 0);
        Weld.Parent = Weld.Part0;
        local Children2 = v9:GetChildren();

        for i = 1, #Children2 do
            local v15 = Children2[i];
            local v16;

            if (v15.className == "Part" or (v15.className == "UnionOperation" or v15.className == "WedgePart")) and true or v15.className == "MeshPart" then
                Children2[i].Anchored = false;
                Children2[i].CanCollide = false;
                v16 = i;
            else
                v16 = i;
            end;
        end;

        return true;
    end;
end;

local function demorph(p17) -- Line: 110
    -- upvalues: demorph (copy)
    local PreMorphTransparency = p17:FindFirstChild("PreMorphTransparency");

    if PreMorphTransparency then
        p17.Transparency = PreMorphTransparency.Value;
        PreMorphTransparency:Destroy();
    end;

    if p17:FindFirstChild("IsMorph") then
        p17:Destroy();
    end;

    for _, child in ipairs(p17:GetChildren()) do
        demorph(child);
    end;
end;

function u1.MakeMorphable(p18) -- Line: 129
    if p18:FindFirstChild("Morph") then
        return;
    end;

    local ObjectValue = Instance.new("ObjectValue");
    ObjectValue.Parent = p18;
    ObjectValue.Name = "Morph";
    ObjectValue.Value = nil;
end;

function u1.Morph(p19, p20) -- Line: 182
    -- upvalues: u1 (copy), demorph (copy), makeInvisible (copy), morphPart (copy)
    if not p19 then
        return false;
    end;

    u1.MakeMorphable(p19);

    if type(p20) == "string" then
        if p20 == "None" then
            p20 = nil;
        else
            local Morphs = game.ReplicatedStorage:FindFirstChild("Morphs");

            if not Morphs then
                return false;
            end;

            p20 = Morphs:FindFirstChild(p20);
        end;
    end;

    if p20 == nil then
        u1.Demorph(p19);

        return;
    end;

    local Value = p19.Morph.Value;

    if Value == p20 then
        return;
    end;

    p19.Morph.Value = p20;

    if Value ~= nil then
        demorph(p19);
    end;

    makeInvisible(p19);
    local Name = p20.Name;

    for _, child in ipairs(p20:GetChildren()) do
        morphPart(p19, child, Name);
    end;
end;

function u1.Demorph(p21) -- Line: 227
    -- upvalues: u1 (copy), demorph (copy)
    u1.MakeMorphable(p21);
    demorph(p21);
    p21.Morph.Value = nil;
end;

return u1;