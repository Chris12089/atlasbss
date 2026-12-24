-- Decompiled with Potassium's decompiler.

local function resolveModelPos(p1) -- Line: 2
    if p1.PrimaryPart then
        return p1.PrimaryPart.Position;
    end;

    return nil;
end;

local function resolvePlayerPos(p2) -- Line: 12
    local Character = p2.Character;

    if not Character then
        return nil;
    end;

    if Character.PrimaryPart then
        return Character.PrimaryPart.Position;
    end;

    return nil;
end;

local function resolvePos(p3) -- Line: 24
    -- upvalues: resolvePos (copy)
    local v4 = typeof(p3);

    if v4 == "Vector3" then
        return p3;
    end;

    if v4 == "CFrame" then
        return p3.Position;
    end;

    if p3:IsA("BasePart") then
        return p3.Position;
    end;

    if p3:IsA("Model") then
        if p3.PrimaryPart then
            return p3.PrimaryPart.Position;
        end;

        return nil;
    end;

    if not p3:IsA("Player") then
        if p3:IsA("Humanoid") then
            return resolvePos(p3.Parent);
        end;

        return nil;
    end;

    local Character = p3.Character;

    if not Character then
        return nil;
    end;

    if Character.PrimaryPart then
        return Character.PrimaryPart.Position;
    end;

    return nil;
end;

return resolvePos;