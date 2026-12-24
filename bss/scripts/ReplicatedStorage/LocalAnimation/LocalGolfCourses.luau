-- Decompiled with Potassium's decompiler.

local v1 = {};
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local u2 = {
    BallGoals = true,
    Targets = true
};
local u3 = {
    BallObstacles = true
};
local u4 = false;
local u5 = 0;
local u6 = 0;
local u7 = {};
local u8 = 0;

local function setHidden(p9, p10) -- Line: 64
    for _, descendant in ipairs(p9:GetDescendants()) do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = p10;
        end;
    end;
end;

local function findBase(p11) -- Line: 74
    local BoundingBox, _ = p11:GetBoundingBox();
    local v12 = (1 / 0);

    for _, descendant in ipairs(p11:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local Size = descendant.Size;
            local CFrame = descendant.CFrame;
            local v13 = (math.abs(CFrame.RightVector.Y) * Size.X + math.abs(CFrame.UpVector.Y) * Size.Y + math.abs(CFrame.LookVector.Y) * Size.Z) * 0.5;
            v12 = math.min(v12, descendant.Position.Y - v13);
        end;
    end;

    if v12 == (1 / 0) then
        v12 = BoundingBox.Position.Y;
    end;

    return Vector3.new(BoundingBox.Position.X, v12, BoundingBox.Position.Z);
end;

local function setScale(p14, p15, p16) -- Line: 92
    p14:ScaleTo(p15.Scale * p16);
    p14:PivotTo(p15.Pivot + (p15.Base - p15.Pivot.Position) * (1 - p16));
end;

local function animate(u17, u18, u19, u20, u21) -- Line: 100
    -- upvalues: u8 (ref), RunService (copy)
    u8 = u8 + 1;
    local u22 = u8;
    u18.ID = u22;
    local u23 = tick();
    local u24 = nil;
    u24 = RunService.RenderStepped:Connect(function() -- Line: 110
        -- upvalues: u17 (copy), u18 (copy), u22 (copy), u24 (ref), u23 (copy), u19 (copy), u21 (copy), u20 (copy)
        if not u17.Parent or u18.ID ~= u22 then
            u24:Disconnect();

            return;
        end;

        local v25 = (tick() - u23) / u19;

        if v25 < 1 then
            u20(v25);

            return;
        end;

        u24:Disconnect();
        u21();
    end);
end;

local function comeIn(u26, u27) -- Line: 131
    -- upvalues: setHidden (copy), TweenService (copy), u8 (ref), RunService (copy)
    if u27.Kind ~= "Pop" then
        local function u29(p28) -- Line: 147
            -- upvalues: TweenService (ref), setHidden (ref), u26 (copy)
            setHidden(u26, 1 - TweenService:GetValue(p28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
        end;

        local function u30() -- Line: 150
            -- upvalues: setHidden (ref), u26 (copy)
            setHidden(u26, 0);
        end;

        u8 = u8 + 1;
        local u31 = u8;
        u27.ID = u31;
        local u32 = tick();
        local u33 = nil;
        local u34 = 0.4;
        u33 = RunService.RenderStepped:Connect(function() -- Line: 110
            -- upvalues: u26 (copy), u27 (copy), u31 (copy), u33 (ref), u32 (copy), u34 (copy), u30 (copy), u29 (copy)
            if not u26.Parent or u27.ID ~= u31 then
                u33:Disconnect();

                return;
            end;

            local v35 = (tick() - u32) / u34;

            if v35 < 1 then
                u29(v35);

                return;
            end;

            u33:Disconnect();
            u30();
        end);

        return;
    end;

    u26:ScaleTo(u27.Scale * 0.05);
    u26:PivotTo(u27.Pivot + (u27.Base - u27.Pivot.Position) * 0.95);
    setHidden(u26, 0);

    local function u40(p36) -- Line: 138
        -- upvalues: TweenService (ref), u26 (copy), u27 (copy)
        local v37 = u26;
        local v38 = u27;
        local v39 = 0.05 + 0.95 * TweenService:GetValue(p36, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out);
        v37:ScaleTo(v38.Scale * v39);
        v37:PivotTo(v38.Pivot + (v38.Base - v38.Pivot.Position) * (1 - v39));
    end;

    local function u43() -- Line: 141
        -- upvalues: u26 (copy), u27 (copy)
        local v41 = u26;
        local v42 = u27;
        v41:ScaleTo(v42.Scale * 1);
        v41:PivotTo(v42.Pivot + (v42.Base - v42.Pivot.Position) * 0);
    end;

    u8 = u8 + 1;
    local u44 = u8;
    u27.ID = u44;
    local u45 = tick();
    local u46 = nil;
    local u47 = 1;
    u46 = RunService.RenderStepped:Connect(function() -- Line: 110
        -- upvalues: u26 (copy), u27 (copy), u44 (copy), u46 (ref), u45 (copy), u47 (copy), u43 (copy), u40 (copy)
        if not u26.Parent or u27.ID ~= u44 then
            u46:Disconnect();

            return;
        end;

        local v48 = (tick() - u45) / u47;

        if v48 < 1 then
            u40(v48);

            return;
        end;

        u46:Disconnect();
        u43();
    end);
end;

local function leave(u49, u50) -- Line: 159
    -- upvalues: TweenService (copy), setHidden (copy), u8 (ref), RunService (copy)
    if u50.Kind == "Pop" then
        local function u55(p51) -- Line: 163
            -- upvalues: TweenService (ref), u49 (copy), u50 (copy)
            local v52 = u49;
            local v53 = u50;
            local v54 = 1 - 0.95 * TweenService:GetValue(p51, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
            v52:ScaleTo(v53.Scale * v54);
            v52:PivotTo(v53.Pivot + (v53.Base - v53.Pivot.Position) * (1 - v54));
        end;

        local function u56() -- Line: 166
            -- upvalues: setHidden (ref), u49 (copy)
            setHidden(u49, 1);
        end;

        u8 = u8 + 1;
        local u57 = u8;
        u50.ID = u57;
        local u58 = tick();
        local u59 = nil;
        local u60 = 0.25;
        u59 = RunService.RenderStepped:Connect(function() -- Line: 110
            -- upvalues: u49 (copy), u50 (copy), u57 (copy), u59 (ref), u58 (copy), u60 (copy), u56 (copy), u55 (copy)
            if not u49.Parent or u50.ID ~= u57 then
                u59:Disconnect();

                return;
            end;

            local v61 = (tick() - u58) / u60;

            if v61 < 1 then
                u55(v61);

                return;
            end;

            u59:Disconnect();
            u56();
        end);

        return;
    end;

    local function u63(p62) -- Line: 172
        -- upvalues: TweenService (ref), setHidden (ref), u49 (copy)
        setHidden(u49, (TweenService:GetValue(p62, Enum.EasingStyle.Quad, Enum.EasingDirection.In)));
    end;

    local function u64() -- Line: 175
        -- upvalues: setHidden (ref), u49 (copy)
        setHidden(u49, 1);
    end;

    u8 = u8 + 1;
    local u65 = u8;
    u50.ID = u65;
    local u66 = tick();
    local u67 = nil;
    local u68 = 0.25;
    u67 = RunService.RenderStepped:Connect(function() -- Line: 110
        -- upvalues: u49 (copy), u50 (copy), u65 (copy), u67 (ref), u66 (copy), u68 (copy), u64 (copy), u63 (copy)
        if not u49.Parent or u50.ID ~= u65 then
            u67:Disconnect();

            return;
        end;

        local v69 = (tick() - u66) / u68;

        if v69 < 1 then
            u63(v69);

            return;
        end;

        u67:Disconnect();
        u64();
    end);
end;

local function initPiece(u70, u71) -- Line: 184
    -- upvalues: u7 (copy), u6 (ref), u5 (ref), setHidden (copy), findBase (copy), comeIn (copy)
    if not u70:IsA("Model") then
        return;
    end;

    if u7[u70] then
        return;
    end;

    local u72 = {
        Kind = u71
    };
    u7[u70] = u72;
    local v73 = tick();

    if v73 - u6 > 2 then
        u5 = 0;
    end;

    u6 = v73;
    u5 = u5 + 1;
    local u74 = (u5 - 1) * 0.15;
    setHidden(u70, 1);
    local u76 = u70.DescendantAdded:Connect(function(p75) -- Line: 203
        if p75:IsA("BasePart") or p75:IsA("Decal") then
            p75.LocalTransparencyModifier = 1;
        end;
    end);
    task.spawn(function() -- Line: 209
        -- upvalues: u74 (copy), u76 (copy), u70 (copy), u7 (ref), u71 (copy), u72 (copy), findBase (ref), comeIn (ref)
        task.wait(u74 + 0.1);
        u76:Disconnect();

        if not u70.Parent then
            u7[u70] = nil;

            return;
        end;

        if u71 == "Pop" then
            u72.Pivot = u70:GetPivot();
            u72.Base = findBase(u70);
            u72.Scale = u70:GetScale();
        end;

        comeIn(u70, u72);
    end);
    u70.AncestryChanged:Connect(function() -- Line: 230
        -- upvalues: u70 (copy), u7 (ref)
        if not u70:IsDescendantOf(game) then
            u7[u70] = nil;
        end;
    end);
end;

local function initPieceFolder(p77) -- Line: 239
    -- upvalues: u2 (copy), u3 (copy), initPiece (copy)
    local u78 = u2[p77.Name] and "Pop" or (u3[p77.Name] and "Fade" or nil);

    if not u78 then
        return;
    end;

    p77.ChildAdded:Connect(function(p79) -- Line: 249
        -- upvalues: initPiece (ref), u78 (ref)
        initPiece(p79, u78);
    end);

    for _, child in ipairs(p77:GetChildren()) do
        initPiece(child, u78);
    end;
end;

local function initCourseFolder(u80) -- Line: 260
    -- upvalues: u5 (ref), initPieceFolder (copy), u7 (copy), leave (copy)
    u5 = 0;
    u80.ChildAdded:Connect(initPieceFolder);

    for _, child in ipairs(u80:GetChildren()) do
        initPieceFolder(child);
    end;

    u80:GetAttributeChangedSignal("GolfLeaving"):Connect(function() -- Line: 271
        -- upvalues: u80 (copy), u7 (ref), leave (ref)
        if not u80:GetAttribute("GolfLeaving") then
            return;
        end;

        for i, v in pairs(u7) do
            if i:IsDescendantOf(u80) and (v.Kind ~= "Pop" or v.Pivot) then
                leave(i, v);
            end;
        end;
    end);
end;

function v1.Init() -- Line: 283
    -- upvalues: u4 (ref), initCourseFolder (copy)
    if u4 then
        return;
    end;

    u4 = true;
    workspace.ChildAdded:Connect(function(p81) -- Line: 290
        -- upvalues: initCourseFolder (ref)
        if p81.Name == "TheGamesEvent" then
            initCourseFolder(p81);
        end;
    end);
    local TheGamesEvent = workspace:FindFirstChild("TheGamesEvent");

    if TheGamesEvent then
        initCourseFolder(TheGamesEvent);
    end;
end;

return v1;