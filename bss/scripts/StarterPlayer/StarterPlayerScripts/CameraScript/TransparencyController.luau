-- Decompiled with Potassium's decompiler.

local function clamp(p1, p2, p3) -- Line: 5
    if p2 < p3 and p2 then
        p3 = p2;
    elseif p3 < p1 then
        p3 = p1 or p3;
    end;

    return p3;
end;

local math_floor = math.floor;

local function Round(p4, p5) -- Line: 11
    -- upvalues: math_floor (copy)
    local v6 = 10 ^ p5;

    return math_floor(p4 * v6 + 0.5) / v6;
end;

return function() -- Line: 16, Name: CreateTransparencyController
    -- upvalues: math_floor (copy)
    local v7 = {};
    local u8 = tick();
    local u9 = false;
    local u10 = false;
    local u11 = nil;
    local u12 = nil;
    local u13 = nil;
    local u14 = {};
    local u15 = {};
    local u16 = {};

    local function HasToolAncestor(p17) -- Line: 30
        -- upvalues: HasToolAncestor (copy)
        if p17.Parent == nil then
            return false;
        end;

        return p17.Parent:IsA("Tool") or HasToolAncestor(p17.Parent);
    end;

    local function IsValidPartToModify(p18) -- Line: 35
        -- upvalues: HasToolAncestor (copy)
        if not (p18:IsA("BasePart") or p18:IsA("Decal")) then
            return false;
        end;

        local v19;

        if p18.Parent == nil then
            v19 = false;
        else
            v19 = p18.Parent:IsA("Tool") or HasToolAncestor(p18.Parent);
        end;

        return not v19;
    end;

    local function CachePartsRecursive(p20) -- Line: 42
        -- upvalues: HasToolAncestor (copy), u16 (ref), u9 (ref), CachePartsRecursive (copy)
        if p20 then
            local v21;

            if p20:IsA("BasePart") or p20:IsA("Decal") then
                local v22;

                if p20.Parent == nil then
                    v22 = false;
                else
                    v22 = p20.Parent:IsA("Tool") or HasToolAncestor(p20.Parent);
                end;

                v21 = not v22;
            else
                v21 = false;
            end;

            if v21 then
                u16[p20] = true;
                u9 = true;
            end;

            for _, child in pairs(p20:GetChildren()) do
                CachePartsRecursive(child);
            end;
        end;
    end;

    local function TeardownTransparency() -- Line: 54
        -- upvalues: u16 (ref), u9 (ref), u11 (ref), u12 (ref), u13 (ref), u14 (copy), u15 (copy)
        for i, _ in pairs(u16) do
            i.LocalTransparencyModifier = 0;
        end;

        u16 = {};
        u9 = true;
        u11 = nil;

        if u12 then
            u12:disconnect();
            u12 = nil;
        end;

        if u13 then
            u13:disconnect();
            u13 = nil;
        end;

        for i, v in pairs(u14) do
            v:disconnect();
            u14[i] = nil;
        end;

        for i, v in pairs(u15) do
            v:disconnect();
            u15[i] = nil;
        end;
    end;

    local function SetupTransparency(u23) -- Line: 80
        -- upvalues: TeardownTransparency (copy), u12 (ref), HasToolAncestor (copy), u16 (ref), u9 (ref), u14 (copy), u15 (copy), u13 (ref), CachePartsRecursive (copy)
        TeardownTransparency();

        if u12 then
            u12:disconnect();
        end;

        u12 = u23.DescendantAdded:connect(function(p24) -- Line: 84
            -- upvalues: HasToolAncestor (ref), u16 (ref), u9 (ref), u14 (ref), u15 (ref), u23 (copy)
            local v25;

            if p24:IsA("BasePart") or p24:IsA("Decal") then
                local v26;

                if p24.Parent == nil then
                    v26 = false;
                else
                    v26 = p24.Parent:IsA("Tool") or HasToolAncestor(p24.Parent);
                end;

                v25 = not v26;
            else
                v25 = false;
            end;

            if not v25 then
                if p24:IsA("Tool") then
                    if u14[p24] then
                        u14[p24]:disconnect();
                    end;

                    u14[p24] = p24.DescendantAdded:connect(function(p27) -- Line: 92
                        -- upvalues: u16 (ref)
                        u16[p27] = nil;

                        if p27:IsA("BasePart") or p27:IsA("Decal") then
                            p27.LocalTransparencyModifier = 0;
                        end;
                    end);

                    if u15[p24] then
                        u15[p24]:disconnect();
                    end;

                    u15[p24] = p24.DescendantRemoving:connect(function(p28) -- Line: 100
                        -- upvalues: u23 (ref), HasToolAncestor (ref), u16 (ref), u9 (ref)
                        task.wait();

                        if u23 and (p28 and p28:IsDescendantOf(u23)) then
                            local v29;

                            if p28:IsA("BasePart") or p28:IsA("Decal") then
                                local v30;

                                if p28.Parent == nil then
                                    v30 = false;
                                else
                                    v30 = p28.Parent:IsA("Tool") or HasToolAncestor(p28.Parent);
                                end;

                                v29 = not v30;
                            else
                                v29 = false;
                            end;

                            if v29 then
                                u16[p28] = true;
                                u9 = true;
                            end;
                        end;
                    end);
                end;

                return;
            end;

            u16[p24] = true;
            u9 = true;
        end);

        if u13 then
            u13:disconnect();
        end;

        u13 = u23.DescendantRemoving:connect(function(p31) -- Line: 112
            -- upvalues: u16 (ref)
            if u16[p31] then
                u16[p31] = nil;
                p31.LocalTransparencyModifier = 0;
            end;
        end);
        CachePartsRecursive(u23);
    end;

    function v7.SetEnabled(p32, p33) -- Line: 123
        -- upvalues: u10 (ref)
        if u10 ~= p33 then
            u10 = p33;
            p32:Update();
        end;
    end;

    function v7.SetSubject(p34, p35) -- Line: 130
        -- upvalues: SetupTransparency (copy), TeardownTransparency (copy)
        local v36;

        if p35 and p35:IsA("Humanoid") then
            v36 = p35.Parent;
        else
            v36 = nil;
        end;

        if p35 and (p35:IsA("VehicleSeat") and p35.Occupant) then
            v36 = p35.Occupant.Parent;
        end;

        if v36 then
            SetupTransparency(v36);

            return;
        end;

        TeardownTransparency();
    end;

    function v7.Update(p37) -- Line: 145
        -- upvalues: u10 (ref), u11 (ref), u8 (ref), u9 (ref), math_floor (ref), u16 (ref)
        local v38 = false;
        local v39 = tick();
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            local v40;

            if u10 then
                local v41 = (7 - (workspace_CurrentCamera.Focus.p - workspace_CurrentCamera.CoordinateFrame.p).magnitude) / 5;
                local v42 = v41 < 0.5 and 0 or v41;

                if u11 then
                    local v43 = v42 - u11;

                    if not (v38 or (v42 >= 1 or u11 >= 0.95)) then
                        local v44 = 2.8 * (v39 - u8);
                        local v45 = -v44;

                        if v44 < v43 and v44 then
                            v43 = v44;
                        elseif v43 < v45 then
                            v43 = v45 or v43;
                        end;
                    end;

                    v42 = u11 + v43;
                else
                    u9 = true;
                end;

                local v46 = math_floor(v42 * 100 + 0.5) / 100;
                v40 = v46 > 1 and 1 or (v46 < 0 and 0 or v46);
            else
                v40 = 0;
            end;

            if u9 or u11 ~= v40 then
                for i, _ in pairs(u16) do
                    i.LocalTransparencyModifier = v40;
                end;

                u9 = false;
                u11 = v40;
            end;
        end;

        u8 = v39;
    end;

    return v7;
end;