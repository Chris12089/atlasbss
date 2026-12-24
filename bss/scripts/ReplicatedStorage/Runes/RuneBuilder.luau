-- Decompiled with Potassium's decompiler.

local u1 = {};
local Config = require(script.Parent.Config);
local u2 = { { 2, 0 }, { 1, 1 }, { -1, 1 }, { -2, 0 }, { -1, -1 }, { 1, -1 } };
local u3 = { { 1, 1 }, { 0, 2 }, { -1, 1 }, { -1, -1 }, { 0, -2 }, { 1, -1 } };

function u1.Outline(p4, p5) -- Line: 55
    -- upvalues: Config (copy), u2 (copy), u3 (copy)
    local v6 = p5 or Config.SCALE;
    local u7 = Config.COLUMN_STEP / 3 * v6;
    local u8 = Config.HALF_ROW * v6;
    local math_clamp_ret = math.clamp(1 - Config.INSET / Config.HALF_ROW, 0.3, 0.95);

    local function keyOf(p9, p10) -- Line: 80
        return (p9 + 1) * 1000 + p10 + 2;
    end;

    local v11 = (-1 / 0);
    local v12 = (1 / 0);
    local v13 = (-1 / 0);
    local v14 = {};
    local v15 = {};
    local v16 = (1 / 0);

    for i, v in ipairs(p4.Steps) do
        local Vector2_new_ret = Vector2.new(3 * v[1] * u7, v[2] * u8);
        v14[i] = {
            Column = v[1],
            Height = v[2],
            Middle = Vector2_new_ret
        };
        v15[(v[1] + 1) * 1000 + v[2] + 2] = i;
        v16 = math.min(v16, Vector2_new_ret.X - 2 * u7 * math_clamp_ret);
        v11 = math.max(v11, Vector2_new_ret.X + 2 * u7 * math_clamp_ret);
        v12 = math.min(v12, Vector2_new_ret.Y - u8 * math_clamp_ret);
        v13 = math.max(v13, Vector2_new_ret.Y + u8 * math_clamp_ret);
    end;

    local Vector2_new_ret = Vector2.new((v16 + v11) / 2, (v12 + v13) / 2);

    for _, v in ipairs(v14) do
        v.Middle = v.Middle - Vector2_new_ret;
    end;

    local function cornerOf(p17, p18) -- Line: 106
        -- upvalues: u2 (ref), u7 (copy), u8 (copy), math_clamp_ret (copy)
        local v19 = u2[p18];

        return p17.Middle + Vector2.new(v19[1] * u7, v19[2] * u8) * math_clamp_ret;
    end;

    local v20 = {};
    local v21 = {};

    for i, v in ipairs(v14) do
        local v22 = v;
        local v23 = {};

        for i2 = 1, 6 do
            local v24 = u2[i2];
            v23[i2] = v22.Middle + Vector2.new(v24[1] * u7, v24[2] * u8) * math_clamp_ret;
            local _ = i2;
        end;

        v20[i] = {
            Middle = v22.Middle,
            HalfWidth = u7 * math_clamp_ret,
            HalfHeight = u8 * math_clamp_ret,
            Corners = v23
        };
    end;

    local v25 = {};
    local v26 = {};

    for i, v in ipairs(v14) do
        local v27 = v;
        local v28 = i;

        for i2 = 1, 6 do
            local v29 = u3[i2];
            local v30 = v15[(v27.Column + v29[1] + 1) * 1000 + (v27.Height + v29[2]) + 2];
            local v31 = {};
            local v32 = u2[i2];
            v31.From = v27.Middle + Vector2.new(v32[1] * u7, v32[2] * u8) * math_clamp_ret;

            if v30 then
                local v33 = (i2 + 3) % 6 + 1;
                local v34 = u2[v33];
                v31.To = v14[v30].Middle + Vector2.new(v34[1] * u7, v34[2] * u8) * math_clamp_ret;
                v31.End = v30 * 10 + v33;
                v31.Wall = true;

                if v28 < v30 then
                    local v35 = {};
                    local v36 = u2[i2];
                    local v37 = v27.Middle + Vector2.new(v36[1] * u7, v36[2] * u8) * math_clamp_ret;
                    local v38 = u2[v33];
                    local v39 = v14[v30].Middle + Vector2.new(v38[1] * u7, v38[2] * u8) * math_clamp_ret;
                    local v40 = u2[(i2 + 2) % 6 + 1];
                    local v41 = v14[v30].Middle + Vector2.new(v40[1] * u7, v40[2] * u8) * math_clamp_ret;
                    local v42 = u2[i2 % 6 + 1];
                    v35[1], v35[2], v35[3], v35[4] = v37, v39, v41, v27.Middle + Vector2.new(v42[1] * u7, v42[2] * u8) * math_clamp_ret;
                    v35.Upright = v29[1] == 0;
                    table.insert(v21, v35);
                end;
            else
                local v43 = i2 % 6 + 1;
                local v44 = u2[v43];
                v31.To = v27.Middle + Vector2.new(v44[1] * u7, v44[2] * u8) * math_clamp_ret;
                v31.End = v28 * 10 + v43;
            end;

            local Unit = (v31.To - v31.From).Unit;
            v31.Direction = Unit;
            v31.Inward = Vector2.new(-Unit.Y, Unit.X);
            table.insert(v25, v31);
            v26[v28 * 10 + i2] = v31;
            local _ = i2;
        end;
    end;

    for _, v in ipairs(v25) do
        local v45 = v26[v.End];
        v.Next = v45;

        if v45 then
            v45.Previous = v;
        end;
    end;

    local v46 = {};
    local v47 = {};

    for _, v in ipairs(v25) do
        if not v.Looped then
            local v48 = v;
            local v49 = true;
            local v50 = {};

            while v48 and not v48.Looped do
                v48.Looped = true;
                table.insert(v50, v48);

                if not v48.Wall then
                    v49 = false;
                end;

                v48 = v48.Next;
            end;

            if v49 then
                if #v50 >= 3 then
                    local v51 = {};

                    for i, v2 in ipairs(v50) do
                        v51[i] = v2.From;
                    end;

                    table.insert(v46, v51);
                end;
            else
                table.insert(v47, v50);
            end;
        end;
    end;

    return {
        Size = Vector2.new(v11 - v16, v13 - v12),
        Hexagons = v20,
        Tunnels = v21,
        Blots = v46,
        Loops = v47
    };
end;

local function newPart(p52) -- Line: 239
    local Instance_new_ret = Instance.new(p52 or "Part");
    Instance_new_ret.Anchored = true;
    Instance_new_ret.CanCollide = false;
    Instance_new_ret.CanQuery = false;
    Instance_new_ret.CanTouch = false;
    Instance_new_ret.CastShadow = false;
    Instance_new_ret.Massless = true;
    Instance_new_ret.Material = Enum.Material.SmoothPlastic;
    Instance_new_ret.TopSurface = Enum.SurfaceType.Smooth;
    Instance_new_ret.BottomSurface = Enum.SurfaceType.Smooth;

    return Instance_new_ret;
end;

local function addBox(p53, p54, p55, p56, p57, p58, p59) -- Line: 262
    if p57.X < 0.002 or p57.Y < 0.002 then
        return nil;
    end;

    local v60 = p59 or Vector2.new(1, 0);
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Massless = true;
    Part.Material = Enum.Material.SmoothPlastic;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Name = p54.Name;
    Part.Color = p54.Color;
    Part.Material = p54.Material;
    Part.Size = Vector3.new(p57.X, p57.Y, p54.Depth);
    Part.CFrame = p55 * CFrame.fromMatrix(Vector3.new(p56.X, p56.Y, p58), Vector3.new(v60.X, v60.Y, 0), (Vector3.new(-v60.Y, v60.X, 0)));
    Part.Parent = p53;

    return Part;
end;

local function addTriangle(u61, u62, u63, p64, p65, p66, p67) -- Line: 289
    local Vector3_new_ret = Vector3.new(p64.X, p64.Y, p67);
    local Vector3_new_ret2 = Vector3.new(p65.X, p65.Y, p67);
    local Vector3_new_ret3 = Vector3.new(p66.X, p66.Y, p67);
    local v68 = Vector3_new_ret2 - Vector3_new_ret;
    local v69 = Vector3_new_ret3 - Vector3_new_ret;
    local v70 = Vector3_new_ret3 - Vector3_new_ret2;
    local v71 = v68:Dot(v68);
    local v72 = v69:Dot(v69);
    local v73 = v70:Dot(v70);

    if v72 < v71 and v73 < v71 then
        local v74 = Vector3_new_ret3;
        Vector3_new_ret3 = Vector3_new_ret;
        Vector3_new_ret = Vector3_new_ret2;
        Vector3_new_ret2 = v74;
    elseif v73 < v72 then
        if v71 >= v72 then
            local v75 = Vector3_new_ret2;
            Vector3_new_ret2 = Vector3_new_ret;
            Vector3_new_ret = v75;
        end;
    else
        local v76 = Vector3_new_ret2;
        Vector3_new_ret2 = Vector3_new_ret;
        Vector3_new_ret = v76;
    end;

    local v77 = Vector3_new_ret - Vector3_new_ret2;
    local v78 = Vector3_new_ret3 - Vector3_new_ret2;
    local v79 = Vector3_new_ret3 - Vector3_new_ret;
    local v80 = v78:Cross(v77);

    if v80.Magnitude < 1e-6 then
        return;
    end;

    local Unit = v80.Unit;
    local Unit2 = v79:Cross(Unit).Unit;
    local Unit3 = v79.Unit;
    local v81 = v77:Dot(Unit2);
    local math_abs_ret = math.abs(v81);

    if math_abs_ret < 0.002 then
        return;
    end;

    local function wedge(p82, p83, p84) -- Line: 321
        -- upvalues: u62 (copy), math_abs_ret (copy), u63 (copy), Unit (copy), Unit2 (copy), Unit3 (copy), u61 (copy)
        if p82 < 0.002 then
            return;
        end;

        local WedgePart = Instance.new("WedgePart");
        WedgePart.Anchored = true;
        WedgePart.CanCollide = false;
        WedgePart.CanQuery = false;
        WedgePart.CanTouch = false;
        WedgePart.CastShadow = false;
        WedgePart.Massless = true;
        WedgePart.Material = Enum.Material.SmoothPlastic;
        WedgePart.TopSurface = Enum.SurfaceType.Smooth;
        WedgePart.BottomSurface = Enum.SurfaceType.Smooth;
        WedgePart.Name = u62.Name;
        WedgePart.Color = u62.Color;
        WedgePart.Material = u62.Material;
        WedgePart.Size = Vector3.new(u62.Depth, math_abs_ret, p82);
        WedgePart.CFrame = u63 * CFrame.fromMatrix(p83, Unit * p84, Unit2, Unit3 * p84);
        WedgePart.Parent = u61;
    end;

    local v85 = v77:Dot(Unit3);
    wedge(math.abs(v85), (Vector3_new_ret2 + Vector3_new_ret) / 2, 1);
    local v86 = v78:Dot(Unit3);
    wedge(math.abs(v86), (Vector3_new_ret2 + Vector3_new_ret3) / 2, -1);
end;

local function corner(p87, p88, p89, p90) -- Line: 341
    if not (p87 and p88) then
        return p89 + (p87 or p88).Inward * p90;
    end;

    local v91 = 1 + p87.Inward:Dot(p88.Inward);

    if v91 < 0.05 then
        return p89 + p87.Inward * p90;
    end;

    return p89 + (p87.Inward + p88.Inward) * (p90 / v91);
end;

local function reach(p92, p93) -- Line: 360
    if not (p92 and p93) then
        return 0;
    end;

    local v94 = 1 + p92.Direction:Dot(p93.Direction);

    if v94 < 0.05 then
        return 0;
    end;

    local v95 = math.abs(p92.Direction.X * p93.Direction.Y - p92.Direction.Y * p93.Direction.X) / v94;

    return math.min(v95, 1.5) / 2;
end;

local function addShape(p96, p97, p98, p99, p100) -- Line: 377
    -- upvalues: addBox (copy), addTriangle (copy)
    for _, v in ipairs(p99.Hexagons) do
        local Corners = v.Corners;
        addBox(p96, p97, p98, v.Middle, Vector2.new(v.HalfWidth * 2, v.HalfHeight * 2), p100);
        addTriangle(p96, p97, p98, Corners[6], Corners[1], Corners[2], p100);
        addTriangle(p96, p97, p98, Corners[3], Corners[4], Corners[5], p100);
    end;

    for _, v in ipairs(p99.Tunnels) do
        if v.Upright then
            local math_min_ret = math.min(v[1].Y, v[2].Y);
            local math_max_ret = math.max(v[1].Y, v[2].Y);
            local math_min_ret2 = math.min(v[1].X, v[4].X);
            local math_max_ret2 = math.max(v[1].X, v[4].X);
            addBox(p96, p97, p98, Vector2.new((math_min_ret2 + math_max_ret2) / 2, (math_min_ret + math_max_ret) / 2), Vector2.new(math_max_ret2 - math_min_ret2, math_max_ret - math_min_ret), p100);
        else
            addTriangle(p96, p97, p98, v[1], v[2], v[3], p100);
            addTriangle(p96, p97, p98, v[1], v[3], v[4], p100);
        end;
    end;

    for _, v in ipairs(p99.Blots) do
        addTriangle(p96, p97, p98, v[1], v[2], v[3], p100);
    end;
end;

function u1.BuildPiece(p101, p102) -- Line: 410
    -- upvalues: Config (copy), u1 (copy), addShape (copy)
    local v103 = u1.Outline(p101, p102 or Config.SCALE);
    local Model = Instance.new("Model");
    Model.Name = "RunePiece";
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Massless = true;
    Part.Material = Enum.Material.SmoothPlastic;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Name = "Base";
    Part.Transparency = 1;
    local math_max_ret = math.max(v103.Size.X, 0.05);
    local math_max_ret2 = math.max(v103.Size.Y, 0.05);
    Part.Size = Vector3.new(math_max_ret, math_max_ret2, 0.05);
    Part.CFrame = CFrame.new();
    Part.Parent = Model;
    Model.PrimaryPart = Part;
    addShape(Model, {
        Name = "Piece",
        Color = Config.PIECE_COLOR,
        Material = Config.PIECE_MATERIAL,
        Depth = Config.PIECE_DEPTH
    }, CFrame.new(), v103, 0);

    return Model;
end;

function u1.GetPieceParts(p104) -- Line: 444
    local v105 = {};

    for _, child in ipairs(p104:GetChildren()) do
        if child:IsA("BasePart") and child.Name == "Piece" then
            table.insert(v105, child);
        end;
    end;

    return v105;
end;

function u1.Build(p106, p107) -- Line: 462
    -- upvalues: Config (copy), u1 (copy), addShape (copy), reach (copy), addBox (copy)
    local v108 = p107 or {};
    local v109 = v108.Scale or Config.SCALE;
    local v110 = v108.CFrame or CFrame.new();
    local v111 = u1.Outline(p106, v109);
    local Model = Instance.new("Model");
    Model.Name = v108.Name or "Rune";
    local v112 = Config.PLATE_ENABLED and Config.PLATE_DEPTH or 0;
    local v113 = {
        Name = "Hole",
        Color = Config.HOLE_COLOR,
        Material = Config.HOLE_MATERIAL,
        Depth = Config.HOLE_DEPTH
    };
    local v114 = {
        Name = "Border",
        Color = Config.BORDER_COLOR,
        Material = Config.BORDER_MATERIAL,
        Depth = Config.BORDER_DEPTH
    };
    local v115 = v112 + Config.HOLE_OFF_WALL + Config.HOLE_DEPTH / 2;
    local v116 = v112 + Config.BORDER_DEPTH / 2;
    local v117 = Config.BORDER_WIDTH * v109;
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Massless = true;
    Part.Material = Enum.Material.SmoothPlastic;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Name = "Base";
    Part.Transparency = 1;
    local math_max_ret = math.max(v111.Size.X, 0.05);
    local math_max_ret2 = math.max(v111.Size.Y, 0.05);
    Part.Size = Vector3.new(math_max_ret, math_max_ret2, 0.05);
    Part.CFrame = v110;
    Part.Parent = Model;
    Model.PrimaryPart = Part;
    local Folder = Instance.new("Folder");
    Folder.Name = "Hole";
    Folder.Parent = Model;
    addShape(Folder, v113, v110, v111, v115);
    local Folder2 = Instance.new("Folder");
    Folder2.Name = "Seal";
    Folder2.Parent = Model;
    addShape(Folder2, {
        Name = "Seal",
        Color = Config.SEAL_COLOR,
        Material = Config.SEAL_MATERIAL,
        Depth = Config.SEAL_DEPTH
    }, v110, v111, v115 + Config.HOLE_DEPTH / 2 + Config.SEAL_OFF_HOLE + Config.SEAL_DEPTH / 2);

    if not v108.Sealed then
        for _, child in ipairs(Folder2:GetChildren()) do
            child.Transparency = 1;
        end;
    end;

    local Folder3 = Instance.new("Folder");
    Folder3.Name = "Border";
    Folder3.Parent = Model;

    for _, v in ipairs(v111.Loops) do
        for _, v2 in ipairs(v) do
            local Direction = v2.Direction;
            local Previous = v2.Previous;
            local From = v2.From;
            local v118 = -v117 / 2;
            local v119;

            if Previous and v2 then
                local v120 = 1 + Previous.Inward:Dot(v2.Inward);

                if v120 < 0.05 then
                    v119 = From + Previous.Inward * v118;
                else
                    v119 = From + (Previous.Inward + v2.Inward) * (v118 / v120);
                end;
            else
                v119 = From + (Previous or v2).Inward * v118;
            end;

            local Next = v2.Next;
            local To = v2.To;
            local v121 = -v117 / 2;
            local v122;

            if v2 and Next then
                local v123 = 1 + v2.Inward:Dot(Next.Inward);

                if v123 < 0.05 then
                    v122 = To + v2.Inward * v121;
                else
                    v122 = To + (v2.Inward + Next.Inward) * (v121 / v123);
                end;
            else
                v122 = To + (v2 or Next).Inward * v121;
            end;

            local v124 = v119 - Direction * (reach(v2.Previous, v2) * v117);
            local v125 = v122 + Direction * (reach(v2, v2.Next) * v117);
            addBox(Folder3, v114, v110, (v124 + v125) / 2, Vector2.new((v125 - v124).Magnitude, v117), v116, Direction);
        end;
    end;

    if Config.PLATE_ENABLED then
        local v126 = (Config.PLATE_MARGIN + Config.BORDER_WIDTH) * v109;
        addBox(Model, {
            Name = "Plate",
            Color = Config.PLATE_COLOR,
            Material = Config.PLATE_MATERIAL,
            Depth = Config.PLATE_DEPTH
        }, v110, Vector2.new(0, 0), v111.Size + Vector2.new(v126 * 2, v126 * 2), Config.PLATE_DEPTH / 2);
    end;

    Model:SetAttribute("Shape", p106.Key);
    Model:SetAttribute("Scale", v109);

    if type(v108.Field) == "string" then
        Model:SetAttribute("Field", v108.Field);
    end;

    if type(v108.Cooldown) == "number" then
        Model:SetAttribute("Cooldown", v108.Cooldown);
    end;

    return Model;
end;

local function partsOf(p127, p128) -- Line: 571
    local v129 = {};
    local v130 = p127:FindFirstChild(p128);

    if v130 then
        for _, child in ipairs(v130:GetChildren()) do
            if child:IsA("BasePart") then
                table.insert(v129, child);
            end;
        end;
    end;

    return v129;
end;

function u1.GetHoleParts(p131) -- Line: 589
    -- upvalues: partsOf (copy)
    return partsOf(p131, "Hole");
end;

function u1.GetSealParts(p132) -- Line: 595
    -- upvalues: partsOf (copy)
    return partsOf(p132, "Seal");
end;

function u1.GetBorderParts(p133) -- Line: 601
    -- upvalues: partsOf (copy)
    return partsOf(p133, "Border");
end;

function u1.GetBorderLines(p134, p135, p136) -- Line: 607
    -- upvalues: Config (copy), u1 (copy), reach (copy)
    local v137 = p135 or Config.SCALE;
    local v138 = p136 or Config.BORDER_WIDTH * v137;
    local v139 = u1.Outline(p134, v137);
    local v140 = -Config.BORDER_WIDTH * v137 / 2;
    local v141 = {};

    for _, v in ipairs(v139.Loops) do
        local v142 = {};
        local v143 = 0;

        for i, v2 in ipairs(v) do
            local Previous = v2.Previous;
            local From = v2.From;
            local v144;

            if Previous and v2 then
                local v145 = 1 + Previous.Inward:Dot(v2.Inward);

                if v145 < 0.05 then
                    v144 = From + Previous.Inward * v140;
                else
                    v144 = From + (Previous.Inward + v2.Inward) * (v140 / v145);
                end;
            else
                v144 = From + (Previous or v2).Inward * v140;
            end;

            local Next = v2.Next;
            local To = v2.To;
            local v146;

            if v2 and Next then
                local v147 = 1 + v2.Inward:Dot(Next.Inward);

                if v147 < 0.05 then
                    v146 = To + v2.Inward * v140;
                else
                    v146 = To + (v2.Inward + Next.Inward) * (v140 / v147);
                end;
            else
                v146 = To + (v2 or Next).Inward * v140;
            end;

            v142[i] = {
                From = v144 - v2.Direction * (reach(v2.Previous, v2) * v138),
                To = v146 + v2.Direction * (reach(v2, v2.Next) * v138),
                Direction = v2.Direction,
                Inward = v2.Inward,
                Along = v143
            };
            v143 = v143 + (v146 - v144).Magnitude;
        end;

        for _, v2 in ipairs(v142) do
            v2.Along = v143 <= 0 and 0 or v2.Along / v143;
        end;

        table.insert(v141, v142);
    end;

    return v141, (Config.PLATE_ENABLED and Config.PLATE_DEPTH or 0) + Config.BORDER_DEPTH;
end;

function u1.GetSeenParts(p148) -- Line: 667
    local v149 = {};

    for _, descendant in ipairs(p148:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Name ~= "Base" and descendant.Name ~= "Seal") then
            table.insert(v149, descendant);
        end;
    end;

    return v149;
end;

return u1;