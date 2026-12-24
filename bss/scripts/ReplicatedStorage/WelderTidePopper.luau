-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 3, Name: run
    local v3 = p2 == nil and {
        Anchored = false
    } or p2;

    local function eraseWelds(p4) -- Line: 15
        -- upvalues: eraseWelds (copy)
        for _, child in pairs(p4:GetChildren()) do
            eraseWelds(child);
        end;

        if p4:IsA("Weld") then
            print("destroyed weld");
            p4:Destroy();
        end;
    end;

    eraseWelds(p1);
    local u5 = {};
    local u6 = nil;

    local function addX(p7) -- Line: 36
        -- upvalues: u6 (ref), u5 (copy)
        if string.sub(p7.Name, 1, 3) == "Orb" then
            print("name is orb");

            return;
        end;

        if p7:IsA("BasePart") and p7:FindFirstChild("Unweldable") == nil then
            p7.CanCollide = false;

            if u6 then
                local Weld = Instance.new("Weld");
                Weld.Name = ("%s_Weld"):format(p7.Name);
                Weld.Part0 = u6;
                Weld.Part1 = p7;
                Weld.C0 = u6.CFrame:inverse();
                Weld.C1 = p7.CFrame:inverse();
                Weld.Parent = u6;
            end;

            u6 = p7;
            table.insert(u5, p7);
        end;
    end;

    local function Scan(p8) -- Line: 61
        -- upvalues: addX (copy), Scan (copy)
        addX(p8);

        for _, child in pairs(p8:GetChildren()) do
            Scan(child);
        end;
    end;

    addX(p1);

    for _, child in pairs(p1:GetChildren()) do
        Scan(child);
    end;

    for _, v in pairs(u5) do
        local v9 = v;

        for i, v2 in pairs(v3) do
            if i == "Anchored" then
                v9.Anchored = v2;
            elseif i == "CanCollide" then
                v9.CanCollide = v2;
            elseif i == "Lightweight" and v2 then
                v9.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0);
            elseif i == "CastShadow" then
                v9.CastShadow = v2;
            end;
        end;
    end;
end;