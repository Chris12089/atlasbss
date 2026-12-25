-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(246, 227, 133);
local Color3_fromRGB_ret2 = Color3.fromRGB(184, 168, 96);
local u2 = {
    Color3.fromRGB(243, 73, 45),
    Color3.fromRGB(255, 150, 50),
    Color3.fromRGB(255, 221, 51),
    Color3.fromRGB(110, 255, 96),
    Color3.fromRGB(75, 246, 224),
    Color3.fromRGB(59, 142, 209),
    Color3.fromRGB(189, 164, 255),
    Color3.fromRGB(255, 130, 200),
    Color3.fromRGB(255, 255, 255)
};
local u3 = { { 0.4, 0.6, 0.67 }, { 0.6, 0.85, 0.52 }, { 0.85, 1.15, 0.37 }, { 1.15, 1.5, 0.28 }, { 1.5, 1.95, 0.16 }, { 1.95, 2.5, 0.07 }, { -0.7, -0.4, 0.35 } };
local u4 = { 2, 2, 2, 2, 2 };
local u5 = { { 1, 1 }, { 0, 2 }, { -1, 1 }, { -1, -1 }, { 0, -2 }, { 1, -1 } };
local Color3_new_ret = Color3.new(1, 1, 1);

local function key(p6, p7) -- Line: 243
    return (p6 + 64) * 1024 + (p7 + 512);
end;

local function bodyCells(p8, p9) -- Line: 248
    local v10 = {};

    for i = 0, 4 do
        local v11 = i;

        for i2 = 0, p8 + p9 - 1 do
            local v12 = i2 * 2 + v11 % 2;
            table.insert(v10, {
                c = v11,
                k = v12,
                u = v11 * 3.7435,
                v = v12 * 1.76
            });
            local _ = i2;
        end;
    end;

    return v10;
end;

local function padCells() -- Line: 264
    local u13 = {};
    local u14 = {};

    local function add(p15, p16) -- Line: 271
        -- upvalues: u14 (copy), u13 (copy)
        if (p15 + p16) % 2 ~= 0 then
            return;
        end;

        if u14[(p15 + 64) * 1024 + (p16 + 512)] then
            return;
        end;

        u14[(p15 + 64) * 1024 + (p16 + 512)] = true;
        table.insert(u13, {
            c = p15,
            k = p16,
            u = p15 * 3.7435,
            v = 14.11 + p16 * 1.76
        });
    end;

    for i = 0, 4 do
        local v17 = i;

        for i2 = -8, 0 do
            add(v17, i2);
            local _ = i2;
        end;
    end;

    for i = -5, 9 do
        local v18 = i;

        for i2 = -8, 14 do
            local v19;

            if math.sqrt(((v18 - 2) * 3.7435) ^ 2 + (i2 * 1.76) ^ 2) <= 10.6 then
                add(v18, i2);
                v19 = i2;
            else
                v19 = i2;
            end;
        end;
    end;

    return u13;
end;

local function newPart(p20, p21, p22, p23) -- Line: 297
    local Instance_new_ret = Instance.new(p20);
    Instance_new_ret.Name = p21;
    Instance_new_ret.Anchored = true;
    Instance_new_ret.CanCollide = p23;
    Instance_new_ret.CanQuery = p23;
    Instance_new_ret.CanTouch = false;
    Instance_new_ret.CastShadow = p23;
    Instance_new_ret.Material = Enum.Material.SmoothPlastic;
    Instance_new_ret.Color = p22;
    Instance_new_ret.TopSurface = Enum.SurfaceType.Smooth;
    Instance_new_ret.BottomSurface = Enum.SurfaceType.Smooth;

    return Instance_new_ret;
end;

local function solid(p24, u25, p26, p27, p28, p29, p30, p31, p32, p33) -- Line: 315
    local v34 = 2.4956666666666667 + p27 / 0.8157693397739737;
    local v35 = 1.2478333333333333 + p27 * 0.42162262813563056 / 0.8157693397739737;
    local v36 = 1.76 + p27;
    local u37 = p32 or 0;

    local function outer(p38, p39) -- Line: 332
        -- upvalues: u37 (ref)
        return not (p39 < 0 and p38 == 0 or p39 > 0 and p38 == 4) and 0 or u37;
    end;

    local v40 = (p28 + p29) / 2;
    local math_abs_ret = math.abs(p29 - p28);
    local v41 = u25.U:Cross(u25.V);

    local function at(p42, p43, p44) -- Line: 341
        -- upvalues: u25 (copy)
        return u25.Origin + u25.U * p42 + u25.V * p43 + u25.T * p44;
    end;

    local v45 = {};
    local v46 = {};
    local v47 = p33 or 0;

    for _, v in ipairs(p26) do
        v45[(v.c + 64) * 1024 + (v.k + 512)] = true;
        v46[v.c] = v46[v.c] or {};
        table.insert(v46[v.c], v);
    end;

    for _, v in pairs(v46) do
        table.sort(v, function(p48, p49) -- Line: 353
            return p48.k < p49.k;
        end);
        local v50 = v;
        local v51 = 1;

        while v51 <= #v50 do
            local v52 = v51;

            while v50[v51 + 1] and v50[v51 + 1].k == v50[v51].k + 2 do
                v51 = v51 + 1;
            end;

            local v53 = v50[v52].v - v36;
            local v54 = v50[v51].v + v36;

            if v51 == #v50 then
                v54 = v54 - v47;
            end;

            local Part = Instance.new("Part");
            Part.Name = p31;
            Part.Anchored = true;
            Part.CanCollide = true;
            Part.CanQuery = true;
            Part.CanTouch = false;
            Part.CastShadow = true;
            Part.Material = Enum.Material.SmoothPlastic;
            Part.Color = p30;
            Part.TopSurface = Enum.SurfaceType.Smooth;
            Part.BottomSurface = Enum.SurfaceType.Smooth;
            local v55 = v50[v52].c ~= 0 and 0 or u37;
            local v56 = v50[v52].c ~= 4 and 0 or u37;
            Part.Size = Vector3.new(v35 * 2 + v55 + v56, v54 - v53, math_abs_ret);
            Part.CFrame = CFrame.fromMatrix(u25.Origin + u25.U * (v50[v52].u + (v56 - v55) / 2) + u25.V * ((v53 + v54) / 2) + u25.T * v40, u25.U, u25.V, v41);
            Part.Parent = p24;
            v51 = v51 + 1;
        end;
    end;

    local v57 = p27 < 1.3;

    for _, v in ipairs(p26) do
        local v58;

        if v47 > 0 then
            v58 = not v45[(v.c + 64) * 1024 + (v.k + 2 + 512)];
        else
            v58 = false;
        end;

        local v59 = v;

        for i = -1, 1, 2 do
            local v60 = i;

            for i2 = -1, 1, 2 do
                local v61;

                if v57 or not v45[(v59.c + v60 + 64) * 1024 + (v59.k + i2 + 512)] then
                    local v62 = v34 - v35;
                    local v63 = 0;
                    local v64;

                    if v58 then
                        if v60 < 0 and v59.c == 0 or v60 > 0 and v59.c == 4 then
                            local v65 = 1 - v47 / (2 * v36);
                            v62 = v62 * v65;
                            v64 = v36 * v65;
                            v63 = v47 / 2;
                        elseif i2 > 0 then
                            v64 = v36;
                            v63 = v47;
                        else
                            v64 = v36;
                        end;
                    else
                        v64 = v36;
                    end;

                    local v66 = u25.U * (v60 * v62);
                    local v67 = u25.V * (i2 * v64);
                    local Unit = v66.Unit;
                    local v68 = -v67.Unit;
                    local WedgePart = Instance.new("WedgePart");
                    WedgePart.Name = p31;
                    WedgePart.Anchored = true;
                    WedgePart.CanCollide = true;
                    WedgePart.CanQuery = true;
                    WedgePart.CanTouch = false;
                    WedgePart.CastShadow = true;
                    WedgePart.Material = Enum.Material.SmoothPlastic;
                    WedgePart.Color = p30;
                    WedgePart.TopSurface = Enum.SurfaceType.Smooth;
                    WedgePart.BottomSurface = Enum.SurfaceType.Smooth;
                    WedgePart.Size = Vector3.new(math_abs_ret, v62, v64);
                    local c = v59.c;
                    WedgePart.CFrame = CFrame.fromMatrix(u25.Origin + u25.U * (v59.u + v60 * (v35 + (not (v60 < 0 and c == 0 or v60 > 0 and c == 4) and 0 or u37))) + u25.V * (v59.v - v63) + u25.T * v40 + v66 / 2 + v67 / 2, Unit:Cross(v68), Unit, v68);
                    WedgePart.Parent = p24;
                    v61 = i2;
                else
                    v61 = i2;
                end;
            end;
        end;
    end;
end;

local u69 = nil;

local function cleanTop(p70) -- Line: 415
    if type(p70) ~= "table" then
        return nil;
    end;

    local v71 = {};

    for i = 1, 5 do
        local v72 = p70[i];

        if type(v72) ~= "number" or (v72 ~= math.floor(v72) or (v72 < 1 or v72 > 6)) then
            return nil;
        end;

        v71[i] = v72;
        local _ = i;
    end;

    return v71;
end;

local function topOf(p73) -- Line: 430
    -- upvalues: cleanTop (copy), u4 (copy)
    if p73 then
        p73 = p73:GetAttribute("TopCells");
    end;

    if type(p73) == "string" then
        local v74 = {};

        for i, v in ipairs(string.split(p73, ",")) do
            v74[i] = tonumber(v) or -1;
        end;

        local v75 = cleanTop(v74);

        if v75 then
            return v75;
        end;
    end;

    return cleanTop(u4) or table.create(5, 2);
end;

local function columnTop(p76, p77, p78) -- Line: 445
    return ((p76 - 1 + p77[p78 + 1]) * 2 + p78 % 2 + 1) * 1.76;
end;

local function topCellsOf(p79, p80) -- Line: 451
    local v81 = {};

    for i = 0, 4 do
        local v82 = i;

        for i2 = p79 - 1, p79 - 1 + p80[i + 1] do
            local v83 = i2 * 2 + v82 % 2;
            table.insert(v81, {
                c = v82,
                k = v83,
                u = v82 * 3.7435,
                v = v83 * 1.76
            });
            local _ = i2;
        end;
    end;

    return v81;
end;

local function sides() -- Line: 467
    return -6.43500876789966, 21.40900876789966, 1.2478333333333333;
end;

local function upper(u84, u85, p86, p87, p88, p89, u90, u91) -- Line: 476
    -- upvalues: solid (copy), topCellsOf (copy)
    solid(u84, u85, topCellsOf(p86, p87), 0, p88, p89, u90, u91);
    local u92 = 1.2478333333333333;
    local u93 = (p86 - 2) * 2 * 1.76;
    local u94 = (p88 + p89) / 2;
    local math_abs_ret = math.abs(p89 - p88);
    local u95 = u85.U:Cross(u85.V);

    local function block(p96, p97, p98, p99) -- Line: 493
        -- upvalues: u91 (copy), u90 (copy), math_abs_ret (copy), u85 (copy), u94 (copy), u95 (copy), u84 (copy)
        local Part = Instance.new("Part");
        Part.Name = u91;
        Part.Anchored = true;
        Part.CanCollide = true;
        Part.CanQuery = true;
        Part.CanTouch = false;
        Part.CastShadow = true;
        Part.Material = Enum.Material.SmoothPlastic;
        Part.Color = u90;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Size = Vector3.new(p98 - p96, p99 - p97, math_abs_ret);
        Part.CFrame = CFrame.fromMatrix(u85.Origin + u85.U * ((p96 + p98) / 2) + u85.V * ((p97 + p99) / 2) + u85.T * u94, u85.U, u85.V, u95);
        Part.Parent = u84;
    end;

    local function wedge(p100, p101, p102, p103) -- Line: 500
        -- upvalues: u85 (copy), u91 (copy), u90 (copy), math_abs_ret (copy), u94 (copy), u84 (copy)
        local v104 = u85.U * (p102 < 0 and -1 or 1);
        local v105 = u85.V * (p103 < 0 and 1 or -1);
        local WedgePart = Instance.new("WedgePart");
        WedgePart.Name = u91;
        WedgePart.Anchored = true;
        WedgePart.CanCollide = true;
        WedgePart.CanQuery = true;
        WedgePart.CanTouch = false;
        WedgePart.CastShadow = true;
        WedgePart.Material = Enum.Material.SmoothPlastic;
        WedgePart.Color = u90;
        WedgePart.TopSurface = Enum.SurfaceType.Smooth;
        WedgePart.BottomSurface = Enum.SurfaceType.Smooth;
        local math_abs_ret2 = math.abs(p102);
        local math_abs_ret3 = math.abs(p103);
        WedgePart.Size = Vector3.new(math_abs_ret, math_abs_ret2, math_abs_ret3);
        WedgePart.CFrame = CFrame.fromMatrix(u85.Origin + u85.U * (p100 + p102 / 2) + u85.V * (p101 + p103 / 2) + u85.T * u94, v104:Cross(v105), v104, v105);
        WedgePart.Parent = u84;
    end;

    local function side(p106, p107, p108, p109) -- Line: 511
        -- upvalues: block (copy), u93 (copy), wedge (copy), u92 (copy)
        block(math.min(p106, p107), u93, math.max(p106, p107), p109);
        local v110 = u93;
        local v111 = true;

        while v110 < p109 - 0.01 do
            if v111 then
                wedge(p107, v110, p108 * u92, 1.76);
            else
                wedge(p107, v110 + 1.76, p108 * u92, -1.76);
            end;

            v110 = v110 + 1.76;
            v111 = not v111;
        end;
    end;

    side(0, -6.43500876789966, -1, ((p86 - 1 + p87[1]) * 2 + 0 + 1) * 1.76);
    side(14.974, 21.40900876789966, 1, ((p86 - 1 + p87[5]) * 2 + 0 + 1) * 1.76);
end;

local function slabTools(u112, u113, p114, p115, u116, u117) -- Line: 533
    local u118 = (p114 + p115) / 2;
    local math_abs_ret = math.abs(p115 - p114);
    local u119 = u113.U:Cross(u113.V);

    return function(p120, p121, p122, p123) -- Line: 542, Name: block
        -- upvalues: u117 (copy), u116 (copy), math_abs_ret (copy), u113 (copy), u118 (copy), u119 (copy), u112 (copy)
        local Part = Instance.new("Part");
        Part.Name = u117;
        Part.Anchored = true;
        Part.CanCollide = true;
        Part.CanQuery = true;
        Part.CanTouch = false;
        Part.CastShadow = true;
        Part.Material = Enum.Material.SmoothPlastic;
        Part.Color = u116;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Size = Vector3.new(p122 - p120, p123 - p121, math_abs_ret);
        Part.CFrame = CFrame.fromMatrix(u113.Origin + u113.U * ((p120 + p122) / 2) + u113.V * ((p121 + p123) / 2) + u113.T * u118, u113.U, u113.V, u119);
        Part.Parent = u112;
    end, function(p124, p125, p126, p127) -- Line: 549, Name: wedge
        -- upvalues: u113 (copy), u117 (copy), u116 (copy), math_abs_ret (copy), u118 (copy), u112 (copy)
        local v128 = u113.U * (p126 < 0 and -1 or 1);
        local v129 = u113.V * (p127 < 0 and 1 or -1);
        local WedgePart = Instance.new("WedgePart");
        WedgePart.Name = u117;
        WedgePart.Anchored = true;
        WedgePart.CanCollide = true;
        WedgePart.CanQuery = true;
        WedgePart.CanTouch = false;
        WedgePart.CastShadow = true;
        WedgePart.Material = Enum.Material.SmoothPlastic;
        WedgePart.Color = u116;
        WedgePart.TopSurface = Enum.SurfaceType.Smooth;
        WedgePart.BottomSurface = Enum.SurfaceType.Smooth;
        local math_abs_ret2 = math.abs(p126);
        local math_abs_ret3 = math.abs(p127);
        WedgePart.Size = Vector3.new(math_abs_ret, math_abs_ret2, math_abs_ret3);
        WedgePart.CFrame = CFrame.fromMatrix(u113.Origin + u113.U * (p124 + p126 / 2) + u113.V * (p125 + p127 / 2) + u113.T * u118, v128:Cross(v129), v128, v129);
        WedgePart.Parent = u112;
    end;
end;

local function crownShape(p130) -- Line: 564
    local v131 = 21.40900876789966;
    local v132 = 1.2478333333333333;
    local v133 = ((p130 - 1 + 2) * 2 + 1) * 1.76;
    local v134 = 1.76 * v132 / 1.76;
    local math_max_ret = math.max(v131 - 8.737 - v134 * 2, 0);
    local math_clamp_ret = math.clamp(4.99, 0, math_max_ret);
    local v135 = v132 - math.clamp(0.6, 0, v132);

    return {
        Middle = 7.487,
        A = 8.737,
        Left = -6.43500876789966,
        Right = v131,
        Lean = v132,
        Level = v133,
        Top = v133 + 1.76,
        B = 8.737 + v134,
        C = 8.737 + v134 + math_clamp_ret,
        D = 8.737 + v134 * 2 + math_clamp_ret,
        Out = v135,
        Drop = 1.76 * v135 / v132
    };
end;

local function crown(p136, p137, p138, p139, p140, p141, p142) -- Line: 591
    -- upvalues: crownShape (copy), slabTools (copy)
    local u143 = crownShape(p138);
    local v144, v145 = slabTools(p136, p137, p139, p140, p141, p142);
    local Lean = u143.Lean;
    local v146 = (p138 - 1) * 2 * 1.76;
    v144(u143.Left, v146, u143.Right, u143.Level);

    for _, v in ipairs({
        { u143.Left, -1 },
        { u143.Right, 1 }
    }) do
        local v147 = v[1];
        local v148 = v[2];
        local v149 = v146;
        local v150 = true;

        while v146 < u143.Level - 3.52 - 0.01 do
            if v150 then
                v145(v147, v146, v148 * Lean, 1.76);
            else
                v145(v147, v146 + 1.76, v148 * Lean, -1.76);
            end;

            v146 = v146 + 1.76;
            v150 = not v150;
        end;

        if u143.Out > 0.01 then
            local v151 = u143.Level - 3.52 + u143.Drop;
            local v152 = u143.Level - u143.Drop;
            v145(v147, v151, v148 * u143.Out, -u143.Drop);

            if v152 - v151 > 0.01 then
                v144(math.min(v147, v147 + v148 * u143.Out), v151, math.max(v147, v147 + v148 * u143.Out), v152);
            end;

            v145(v147, v152, v148 * u143.Out, u143.Drop);
            v146 = v149;
        else
            v146 = v149;
        end;
    end;

    local v153 = u143.Top - u143.Level;

    if v153 > 0.01 then
        for _, v in ipairs({ 1, -1 }) do
            local function _(p154) -- Line: 636
                -- upvalues: u143 (copy), v (copy)
                return u143.Middle + v * (p154 - u143.Middle);
            end;

            if u143.C - u143.B > 0.01 then
                v144(math.min(u143.Middle + v * (u143.B - u143.Middle), u143.Middle + v * (u143.C - u143.Middle)), u143.Level, math.max(u143.Middle + v * (u143.B - u143.Middle), u143.Middle + v * (u143.C - u143.Middle)), u143.Top);
            end;

            v145(u143.Middle + v * (u143.B - u143.Middle), u143.Level, v * (u143.A - u143.B), v153);
            v145(u143.Middle + v * (u143.C - u143.Middle), u143.Level, v * (u143.D - u143.C), v153);
        end;
    end;
end;

local function outline(p155) -- Line: 650
    -- upvalues: u5 (copy)
    local v156 = {};
    local v157 = { { 2.4956666666666667, 0 }, { 1.2478333333333333, 1.76 }, { -1.2478333333333333, 1.76 }, { -2.4956666666666667, 0 }, { -1.2478333333333333, -1.76 }, { 1.2478333333333333, -1.76 } };

    for _, v in ipairs(p155) do
        v156[(v.c + 64) * 1024 + (v.k + 512)] = true;
    end;

    local function name(p158) -- Line: 662
        return math.floor(p158.X * 20 + 0.5) .. "," .. math.floor(p158.Y * 20 + 0.5);
    end;

    local v159 = {};

    for _, v in ipairs(p155) do
        local v160 = v;

        for i = 1, 6 do
            local v161 = u5[i];
            local v162;

            if v156[(v160.c + v161[1] + 64) * 1024 + (v160.k + v161[2] + 512)] then
                v162 = i;
            else
                local v163 = v157[i];
                local v164 = v157[i % 6 + 1];
                local Vector2_new_ret = Vector2.new(v160.u + v163[1], v160.v + v163[2]);
                local Vector2_new_ret2 = Vector2.new(v160.u + v164[1], v160.v + v164[2]);
                v159[math.floor(Vector2_new_ret.X * 20 + 0.5) .. "," .. math.floor(Vector2_new_ret.Y * 20 + 0.5)] = {
                    From = Vector2_new_ret,
                    To = Vector2_new_ret2
                };
                v162 = i;
            end;
        end;
    end;

    local v165 = {};
    local v166 = {};

    for i in pairs(v159) do
        if not v165[i] then
            local v167 = i;
            local v168 = {};

            while v159[v167] and not v165[v167] do
                v165[v167] = true;
                table.insert(v168, v159[v167].From);
                local To = v159[v167].To;
                v167 = math.floor(To.X * 20 + 0.5) .. "," .. math.floor(To.Y * 20 + 0.5);
            end;

            if #v168 > #v166 then
                v166 = v168;
            end;
        end;
    end;

    return v166;
end;

local function pushedOut(p169, p170) -- Line: 702
    local v171 = #p169;
    local table_create_ret = table.create(v171);

    for i = 1, v171 do
        local v172 = p169[i];
        local Unit = (v172 - p169[(i - 2) % v171 + 1]).Unit;
        local Unit2 = (p169[i % v171 + 1] - v172).Unit;
        local Vector2_new_ret = Vector2.new(Unit.Y, -Unit.X);
        local Vector2_new_ret2 = Vector2.new(Unit2.Y, -Unit2.X);
        table_create_ret[i] = v172 + (Vector2_new_ret + Vector2_new_ret2) * (p170 / (1 + Vector2_new_ret:Dot(Vector2_new_ret2)));
        local _ = i;
    end;

    return table_create_ret;
end;

local function keptAbove(p173, p174) -- Line: 721
    local v175 = #p173;
    local v176 = nil;

    for i = 1, v175 do
        if p173[i].Y < p174 then
            v176 = i;
            break;
        end;

        local _ = i;
    end;

    if not v176 then
        return p173;
    end;

    local v177 = nil;
    local v178 = {};

    for i = 0, v175 - 1 do
        local v179 = p173[(v176 + i - 1) % v175 + 1];
        local v180 = p173[(v176 + i) % v175 + 1];
        local v181 = p174 <= v179.Y;
        local v182 = p174 <= v180.Y;
        local v183;

        if v182 and not v181 then
            v177 = { v179:Lerp(v180, (p174 - v179.Y) / (v180.Y - v179.Y)), v180 };
            v183 = i;
        elseif v181 and (v182 and v177) then
            table.insert(v177, v180);
            v183 = i;
        elseif v181 and (not v182 and v177) then
            table.insert(v177, v179:Lerp(v180, (p174 - v179.Y) / (v180.Y - v179.Y)));

            if #v177 <= #v178 then
                v177 = v178;
            end;

            v178 = v177;
            v183 = i;
            v177 = nil;
        else
            v183 = i;
        end;
    end;

    return v178;
end;

local function capped(u184, p185, p186, p187) -- Line: 759
    local u188 = #u184;

    local function _(p189) -- Line: 767
        -- upvalues: u184 (copy), u188 (copy)
        return u184[(p189 - 1) % u188 + 1];
    end;

    local v190 = nil;

    for i = 1, u188 do
        if p185 < u184[(i - 1) % u188 + 1].Y and u184[(i - 1 - 1) % u188 + 1].Y <= p185 then
            v190 = i;
            break;
        end;

        local _ = i;
    end;

    if not v190 then
        return u184;
    end;

    local v191 = nil;

    for i = v190 + 1, v190 + u188 do
        if u184[(i - 1) % u188 + 1].Y <= p186 and p186 < u184[(i - 1 - 1) % u188 + 1].Y then
            v191 = i;
            break;
        end;

        local _ = i;
    end;

    if not v191 then
        return u184;
    end;

    local u192 = {};

    local function _(p193) -- Line: 791
        -- upvalues: u192 (copy)
        local v194 = u192[#u192];

        if not v194 or (p193 - v194).Magnitude > 0.01 then
            table.insert(u192, p193);
        end;
    end;

    local v195 = u184[(v190 - 1 - 1) % u188 + 1];
    local v196 = u184[(v190 - 1) % u188 + 1];
    local v197 = v195:Lerp(v196, (p185 - v195.Y) / (v196.Y - v195.Y));
    local v198 = u192[#u192];

    if not v198 or (v197 - v198).Magnitude > 0.01 then
        table.insert(u192, v197);
    end;

    for _, v in ipairs(p187) do
        local v199 = u192[#u192];

        if not v199 or (v - v199).Magnitude > 0.01 then
            table.insert(u192, v);
        end;
    end;

    local v200 = u184[(v191 - 1 - 1) % u188 + 1];
    local v201 = u184[(v191 - 1) % u188 + 1];
    local v202 = v200:Lerp(v201, (p186 - v200.Y) / (v201.Y - v200.Y));
    local v203 = u192[#u192];

    if not v203 or (v202 - v203).Magnitude > 0.01 then
        table.insert(u192, v202);
    end;

    while (v191 - v190) % u188 ~= 0 do
        local v204 = u184[(v191 - 1) % u188 + 1];
        local v205 = u192[#u192];

        if not v205 or (v204 - v205).Magnitude > 0.01 then
            table.insert(u192, v204);
        end;

        v191 = v191 + 1;
    end;

    if #u192 > 1 and (u192[1] - u192[#u192]).Magnitude <= 0.01 then
        table.remove(u192);
    end;

    return u192;
end;

local function trimTop(p206, p207) -- Line: 822
    -- upvalues: outline (copy), topCellsOf (copy), pushedOut (copy)
    local v208 = ((p206 - 1 + p207[5]) * 2 + 0 + 1) * 1.76;
    local v209 = ((p206 - 1 + p207[1]) * 2 + 0 + 1) * 1.76;
    local v210 = outline((topCellsOf(p206, p207)));
    local Vector2_new_ret = Vector2.new(16.221833333333333, v208);
    local Vector2_new_ret2 = Vector2.new(-1.2478333333333333, v209);
    local v211 = nil;
    local v212 = nil;
    local v213 = 21.40900876789966;
    local v214 = 1.2478333333333333;
    local v215 = -6.43500876789966;

    for i, v in ipairs(v210) do
        if (v - Vector2_new_ret).Magnitude < 0.05 then
            v211 = i;
        end;

        if (v - Vector2_new_ret2).Magnitude < 0.05 then
            v212 = i;
        end;
    end;

    if not (v211 and v212) then
        return nil;
    end;

    local v216 = { Vector2.new(v213 + v214, v208 - 1.76), Vector2.new(v213, v208) };

    for i = 1, #v210 do
        v211 = v211 % #v210 + 1;

        if v211 == v212 then
            break;
        end;

        table.insert(v216, v210[v211]);
        local _ = i;
    end;

    table.insert(v216, Vector2.new(v215, v209));
    table.insert(v216, Vector2.new(v215 - v214, v209 - 1.76));
    local v217 = pushedOut(v216, -0.8);
    local v218 = {};

    for i = 3, #v217 - 2 do
        table.insert(v218, v217[i]);
        local _ = i;
    end;

    return v208 - 0.8, v209 - 0.8, v218;
end;

local function crownTrim(p219) -- Line: 865
    -- upvalues: crownShape (copy), pushedOut (copy)
    local u220 = crownShape(p219);
    local u221 = u220.Level - 3.52;
    local u222 = {};

    local function _(p223, p224) -- Line: 876
        -- upvalues: u222 (copy)
        local Vector2_new_ret = Vector2.new(p223, p224);
        local v225 = u222[#u222];

        if not v225 or (Vector2_new_ret - v225).Magnitude > 0.01 then
            table.insert(u222, Vector2_new_ret);
        end;
    end;

    local function corner(p226, p227, p228) -- Line: 884
        -- upvalues: u220 (copy), u221 (copy), u222 (copy)
        if u220.Out <= 0.01 then
            return;
        end;

        local v229 = u221 + u220.Drop;
        local v230 = u220.Level - u220.Drop;

        if p228 then
            local Vector2_new_ret = Vector2.new(p226 + p227 * u220.Out, v229);
            local v231 = u222[#u222];

            if not v231 or (Vector2_new_ret - v231).Magnitude > 0.01 then
                table.insert(u222, Vector2_new_ret);
            end;

            local Vector2_new_ret2 = Vector2.new(p226 + p227 * u220.Out, v230);
            local v232 = u222[#u222];

            if not v232 or (Vector2_new_ret2 - v232).Magnitude > 0.01 then
                table.insert(u222, Vector2_new_ret2);
            end;
        else
            local Vector2_new_ret = Vector2.new(p226 + p227 * u220.Out, v230);
            local v233 = u222[#u222];

            if not v233 or (Vector2_new_ret - v233).Magnitude > 0.01 then
                table.insert(u222, Vector2_new_ret);
            end;

            local Vector2_new_ret2 = Vector2.new(p226 + p227 * u220.Out, v229);
            local v234 = u222[#u222];

            if not v234 or (Vector2_new_ret2 - v234).Magnitude > 0.01 then
                table.insert(u222, Vector2_new_ret2);
            end;
        end;
    end;

    local Vector2_new_ret = Vector2.new(u220.Right + u220.Lean, u221 - 1.76);
    local v235 = u222[#u222];

    if not v235 or (Vector2_new_ret - v235).Magnitude > 0.01 then
        table.insert(u222, Vector2_new_ret);
    end;

    local Vector2_new_ret2 = Vector2.new(u220.Right, u221);
    local v236 = u222[#u222];

    if not v236 or (Vector2_new_ret2 - v236).Magnitude > 0.01 then
        table.insert(u222, Vector2_new_ret2);
    end;

    local Right = u220.Right;

    if u220.Out > 0.01 then
        local v237 = u220.Level - u220.Drop;
        local Vector2_new_ret3 = Vector2.new(Right + 1 * u220.Out, u221 + u220.Drop);
        local v238 = u222[#u222];

        if not v238 or (Vector2_new_ret3 - v238).Magnitude > 0.01 then
            table.insert(u222, Vector2_new_ret3);
        end;

        local Vector2_new_ret4 = Vector2.new(Right + 1 * u220.Out, v237);
        local v239 = u222[#u222];

        if not v239 or (Vector2_new_ret4 - v239).Magnitude > 0.01 then
            table.insert(u222, Vector2_new_ret4);
        end;
    end;

    local Vector2_new_ret3 = Vector2.new(u220.Right, u220.Level);
    local v240 = u222[#u222];

    if not v240 or (Vector2_new_ret3 - v240).Magnitude > 0.01 then
        table.insert(u222, Vector2_new_ret3);
    end;

    if u220.Top - u220.Level > 0.01 then
        local Middle = u220.Middle;
        local Vector2_new_ret4 = Vector2.new(u220.D, u220.Level);
        local v241 = u222[#u222];

        if not v241 or (Vector2_new_ret4 - v241).Magnitude > 0.01 then
            table.insert(u222, Vector2_new_ret4);
        end;

        local Vector2_new_ret5 = Vector2.new(u220.C, u220.Top);
        local v242 = u222[#u222];

        if not v242 or (Vector2_new_ret5 - v242).Magnitude > 0.01 then
            table.insert(u222, Vector2_new_ret5);
        end;

        local Vector2_new_ret6 = Vector2.new(u220.B, u220.Top);
        local v243 = u222[#u222];

        if not v243 or (Vector2_new_ret6 - v243).Magnitude > 0.01 then
            table.insert(u222, Vector2_new_ret6);
        end;

        local Vector2_new_ret7 = Vector2.new(u220.A, u220.Level);
        local v244 = u222[#u222];

        if not v244 or (Vector2_new_ret7 - v244).Magnitude > 0.01 then
            table.insert(u222, Vector2_new_ret7);
        end;

        local Vector2_new_ret8 = Vector2.new(Middle * 2 - u220.A, u220.Level);
        local v245 = u222[#u222];

        if not v245 or (Vector2_new_ret8 - v245).Magnitude > 0.01 then
            table.insert(u222, Vector2_new_ret8);
        end;

        local Vector2_new_ret9 = Vector2.new(Middle * 2 - u220.B, u220.Top);
        local v246 = u222[#u222];

        if not v246 or (Vector2_new_ret9 - v246).Magnitude > 0.01 then
            table.insert(u222, Vector2_new_ret9);
        end;

        local Vector2_new_ret10 = Vector2.new(Middle * 2 - u220.C, u220.Top);
        local v247 = u222[#u222];

        if not v247 or (Vector2_new_ret10 - v247).Magnitude > 0.01 then
            table.insert(u222, Vector2_new_ret10);
        end;

        local Vector2_new_ret11 = Vector2.new(Middle * 2 - u220.D, u220.Level);
        local v248 = u222[#u222];

        if not v248 or (Vector2_new_ret11 - v248).Magnitude > 0.01 then
            table.insert(u222, Vector2_new_ret11);
        end;
    end;

    local Vector2_new_ret4 = Vector2.new(u220.Left, u220.Level);
    local v249 = u222[#u222];

    if not v249 or (Vector2_new_ret4 - v249).Magnitude > 0.01 then
        table.insert(u222, Vector2_new_ret4);
    end;

    local Left = u220.Left;

    if u220.Out > 0.01 then
        local v250 = u221 + u220.Drop;
        local Vector2_new_ret5 = Vector2.new(Left + -1 * u220.Out, u220.Level - u220.Drop);
        local v251 = u222[#u222];

        if not v251 or (Vector2_new_ret5 - v251).Magnitude > 0.01 then
            table.insert(u222, Vector2_new_ret5);
        end;

        local Vector2_new_ret6 = Vector2.new(Left + -1 * u220.Out, v250);
        local v252 = u222[#u222];

        if not v252 or (Vector2_new_ret6 - v252).Magnitude > 0.01 then
            table.insert(u222, Vector2_new_ret6);
        end;
    end;

    local Vector2_new_ret5 = Vector2.new(u220.Left, u221);
    local v253 = u222[#u222];

    if not v253 or (Vector2_new_ret5 - v253).Magnitude > 0.01 then
        table.insert(u222, Vector2_new_ret5);
    end;

    local Vector2_new_ret6 = Vector2.new(u220.Left - u220.Lean, u221 - 1.76);
    local v254 = u222[#u222];

    if not v254 or (Vector2_new_ret6 - v254).Magnitude > 0.01 then
        table.insert(u222, Vector2_new_ret6);
    end;

    local v255 = pushedOut(u222, -0.8);
    local v256 = {};

    for i = 2, #v255 - 1 do
        table.insert(v256, v255[i]);
        local _ = i;
    end;

    local v257 = u221 - 0.88;

    return v257, v257, v256;
end;

local function trimPath(p258, p259) -- Line: 930
    -- upvalues: keptAbove (copy), pushedOut (copy), outline (copy), bodyCells (copy), padCells (copy)
    local function widened(p260) -- Line: 938
        local table_create_ret = table.create(#p260);

        for i, v in ipairs(p260) do
            if v.X < 0 then
                table_create_ret[i] = Vector2.new(v.X - 2, v.Y);
            elseif v.X > 14.974 then
                table_create_ret[i] = Vector2.new(v.X + 2, v.Y);
            else
                table_create_ret[i] = v;
            end;
        end;

        return table_create_ret;
    end;

    local v278 = keptAbove(pushedOut(widened(((function(p261, p262) -- Line: 957, Name: lowered
        local v263 = #p261;
        local table_create_ret = table.create(v263);

        for i = 1, v263 do
            local v264 = p261[i];
            local v265 = p261[i % v263 + 1];
            local v266;

            if (v265 - v264).Unit.X < -0.01 then
                v266 = math.min(v264.Y, v265.Y) >= p262 - 0.01;
            else
                v266 = false;
            end;

            table_create_ret[i] = v266;
            local _ = i;
        end;

        local Vector2_new_ret = Vector2.new(0, -0.5);
        local table_create_ret2 = table.create(v263);

        for i = 1, v263 do
            local v267 = (i - 2) % v263 + 1;
            local v268 = i % v263 + 1;
            local v269 = p261[i];
            local v270;

            if table_create_ret[v267] and table_create_ret[i] then
                table_create_ret2[i] = v269 + Vector2_new_ret;
                v270 = i;
            elseif table_create_ret[v267] or table_create_ret[i] then
                local v271 = p261[v267];
                local v272 = p261[v268];
                local v273, v274;

                if table_create_ret[v267] then
                    v271 = v271 + Vector2_new_ret;
                    v273 = v269 + Vector2_new_ret;
                    v274 = v269;
                else
                    v274 = v269 + Vector2_new_ret;
                    v272 = v272 + Vector2_new_ret;
                    v273 = v269;
                end;

                local v275 = v273 - v271;
                local v276 = v272 - v274;
                local v277 = v275.X * v276.Y - v275.Y * v276.X;

                if math.abs(v277) < 1e-6 then
                    table_create_ret2[i] = v269;
                    v270 = i;
                else
                    table_create_ret2[i] = v271 + v275 * (((v274.X - v271.X) * v276.Y - (v274.Y - v271.Y) * v276.X) / v277);
                    v270 = i;
                end;
            else
                table_create_ret2[i] = v269;
                v270 = i;
            end;
        end;

        return table_create_ret2;
    end)(outline((bodyCells(p258, 2))), (p258 + 2 - 1) * 2 * 1.76))), 1.8), -1.77);
    local v279 = keptAbove(pushedOut(widened((outline((padCells())))), 1.8), -1.5);

    if #v278 < 2 or #v279 < 2 then
        return nil;
    end;

    local v280 = {};
    local v281 = {};

    for _, v in ipairs(v278) do
        local Vector3_new_ret = Vector3.new(v.X, v.Y, -1.5);
        table.insert(v280, Vector3_new_ret);
        table.insert(v281, Vector3.new(0, 0, 1));
    end;

    v281[#v281] = Vector3.new(0, 1, 0);

    for i = #v279, 1, -1 do
        local Vector3_new_ret = Vector3.new(v279[i].X, -1.77, v279[i].Y);
        table.insert(v280, Vector3_new_ret);
        table.insert(v281, Vector3.new(0, 1, 0));
        local _ = i;
    end;

    local v282 = #v280;
    local v283 = 0;
    local v284 = {};

    for i = 1, v282 do
        local v285 = v280[i];
        local v286 = v280[i % v282 + 1];
        local Magnitude = (v286 - v285).Magnitude;
        local v287;

        if Magnitude > 0.01 then
            local Unit = (v286 - v285).Unit;
            local v288 = {
                From = v285,
                To = v286,
                Length = Magnitude,
                Direction = Unit,
                Face = v281[i],
                Side = v281[i]:Cross(Unit).Unit,
                Start = v283
            };
            local v289;

            if v281[i] == Vector3.new(0, 1, 0) and math.abs(v285.Z - -1.5) < 0.02 then
                v289 = math.abs(v286.Z - -1.5) < 0.02;
            else
                v289 = false;
            end;

            v288.Crease = v289;
            table.insert(v284, v288);
            v283 = v283 + Magnitude;
            v287 = i;
        else
            v287 = i;
        end;
    end;

    return v284, v283;
end;

local function tuned(u290, p291) -- Line: 1073
    local success, result = pcall(function() -- Line: 1074
        -- upvalues: u290 (copy)
        return require(game:GetService("ReplicatedStorage").HiveComboTuning).Get(u290);
    end);

    if success and (type(result) == "number" and (result == result and result > 0)) then
        return result;
    end;

    return p291;
end;

function u1.TopCells() -- Line: 1085
    -- upvalues: u69 (ref), cleanTop (copy), u4 (copy)
    return table.clone(u69 or (cleanTop(u4) or table.create(5, 2)));
end;

function u1.TopFromCells() -- Line: 1091
    return false;
end;

function u1.TopLimits() -- Line: 1097
    return 1, 6;
end;

function u1.SetTopCells(p292) -- Line: 1102
    -- upvalues: u69 (ref), cleanTop (copy), u1 (copy)
    u69 = cleanTop(p292);

    return u1.TopCells();
end;

local function fillBody(p293, p294, p295, p296) -- Line: 1110
    -- upvalues: solid (copy), bodyCells (copy), Color3_fromRGB_ret (copy)
    solid(p293, {
        Origin = p294.Position,
        U = p294.XVector,
        V = p294.YVector,
        T = p294.ZVector
    }, bodyCells(p295, 2), 2.6, -5.35, -1.5, Color3_fromRGB_ret, "Body", 2, 0.5);
end;

function u1.Reshape(p297) -- Line: 1128
    -- upvalues: u1 (copy), fillBody (copy)
    local OriginPart = p297:FindFirstChild("OriginPart");
    local Body = p297:FindFirstChild("Body");
    local Attribute = p297:GetAttribute("Rows");

    if not (OriginPart and (Body and type(Attribute) == "number")) then
        return false;
    end;

    local v298 = u1.TopCells();
    local Children = Body:GetChildren();
    fillBody(Body, OriginPart.CFrame, Attribute, v298);

    for _, v in ipairs(Children) do
        v:Destroy();
    end;

    p297:SetAttribute("TopCells", table.concat(v298, ","));

    return true;
end;

function u1.Build(p299, p300, p301) -- Line: 1150
    -- upvalues: cleanTop (copy), u1 (copy), Color3_fromRGB_ret (copy), fillBody (copy), solid (copy), padCells (copy), Color3_fromRGB_ret2 (copy)
    local math_floor_ret = math.floor(p300 or 5);
    local math_clamp_ret = math.clamp(math_floor_ret, 2, 10);
    local v302 = cleanTop(p301) or u1.TopCells();
    local Model = Instance.new("Model");
    Model.Name = "HiveModelHex Trim";
    Model:SetAttribute("HexTrim", true);
    Model:SetAttribute("Rows", math_clamp_ret);
    Model:SetAttribute("TopCells", table.concat(v302, ","));
    local Part = Instance.new("Part");
    Part.Name = "OriginPart";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.SmoothPlastic;
    Part.Color = Color3_fromRGB_ret;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = p299;
    Part.Parent = Model;
    Model.PrimaryPart = Part;
    local XVector = p299.XVector;
    local YVector = p299.YVector;
    local ZVector = p299.ZVector;
    local Model2 = Instance.new("Model");
    Model2.Name = "Body";
    fillBody(Model2, p299, math_clamp_ret, v302);
    Model2.Parent = Model;
    local Model3 = Instance.new("Model");
    Model3.Name = "Pad";
    solid(Model3, {
        Origin = p299.Position,
        U = XVector,
        V = ZVector,
        T = YVector
    }, padCells(), 2.6, -5.07, -1.77, Color3_fromRGB_ret, "Pad", 2);
    Model3.Parent = Model;
    local Color3Value = Instance.new("Color3Value");
    Color3Value.Name = "CellColor";
    Color3Value.Value = Color3_fromRGB_ret2;
    Color3Value.Parent = Model;

    return Model;
end;

function u1.BuildForHive(p303) -- Line: 1195
    -- upvalues: u1 (copy)
    local Cells = p303:FindFirstChild("Cells");
    local v304;

    if Cells then
        v304 = Cells:FindFirstChild("C1,1");
    else
        v304 = Cells;
    end;

    local v305;

    if Cells then
        v305 = Cells:FindFirstChild("C2,1");
    else
        v305 = Cells;
    end;

    if not (v304 and (v305 and (v304:IsA("PVInstance") and v305:IsA("PVInstance")))) then
        return nil;
    end;

    local Position = v304:GetPivot().Position;
    local v306 = v305:GetPivot().Position - Position;
    local Vector3_new_ret = Vector3.new(v306.X, 0, v306.Z);

    if Vector3_new_ret.Magnitude < 0.5 then
        return nil;
    end;

    local v307 = 0;

    for _, child in ipairs(Cells:GetChildren()) do
        local CellLocked = child:FindFirstChild("CellLocked");

        if CellLocked and CellLocked.Value == false then
            v307 = v307 + 1;
        end;
    end;

    local Build = u1.Build;
    local CFrame_fromMatrix_ret = CFrame.fromMatrix(Position, Vector3_new_ret.Unit, Vector3.new(0, 1, 0));
    local math_ceil_ret = math.ceil(v307 / 5);
    local v308 = Build(CFrame_fromMatrix_ret, (math.clamp(math_ceil_ret, 5, 10)));
    local ObjectValue = Instance.new("ObjectValue");
    ObjectValue.Name = "Hive";
    ObjectValue.Value = p303;
    ObjectValue.Parent = v308;

    return v308;
end;

local function reach(p309, p310) -- Line: 1238
    if p309.Face:Dot(p310.Face) < 0.99 then
        return 0;
    end;

    local v311 = 1 + p309.Direction:Dot(p310.Direction);

    if v311 < 0.05 then
        return 0;
    end;

    local v312 = p309.Direction:Cross(p310.Direction).Magnitude / v311;

    return math.min(v312, 1.5) / 2;
end;

local function joined(p313, p314) -- Line: 1248
    if p313.Crease or p314.Crease then
        return false;
    end;

    if p313.Face:Dot(p314.Face) < 0.99 then
        return false;
    end;

    return (p313.To - p314.From).Magnitude < 0.01;
end;

function u1.DrawTrim(u315, p316, p317) -- Line: 1256
    -- upvalues: trimPath (copy), cleanTop (copy), u1 (copy), Color3_fromRGB_ret (copy), reach (copy), u3 (copy)
    local math_floor_ret = math.floor(p316 or 5);
    local v318, v319 = trimPath(math.clamp(math_floor_ret, 2, 10), cleanTop(p317) or u1.TopCells());

    if not v318 then
        return nil;
    end;

    local u320 = "BorderWidth";
    local success, result = pcall(function() -- Line: 1074
        -- upvalues: u320 (copy)
        return require(game:GetService("ReplicatedStorage").HiveComboTuning).Get(u320);
    end);
    local v321 = not (success and (type(result) == "number" and (result == result and result > 0))) and 0.26 or result;
    local v322 = v321 + 0.26;
    local v323 = v322 + 0.28;
    local v324 = Enum.Material.Neon or Enum.Material.SmoothPlastic;
    local Folder = Instance.new("Folder");
    Folder.Name = "Trim";

    local function strip(p325, p326, p327, p328, p329, p330) -- Line: 1275
        -- upvalues: Color3_fromRGB_ret (ref), u315 (copy), Folder (copy)
        local Part = Instance.new("Part");
        Part.Name = p325;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.SmoothPlastic;
        Part.Color = Color3_fromRGB_ret;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Size = Vector3.new((p327 - p326).Magnitude, p328, 0.03);
        Part.CFrame = u315 * CFrame.fromMatrix((p326 + p327) / 2 + p330.Face * (p329 - 0.015), p330.Direction, p330.Side, p330.Face);
        Part.Parent = Folder;

        return Part;
    end;

    local v331 = {};

    for i, v in ipairs(v318) do
        local v332 = v318[(i - 2) % #v318 + 1];
        local v333 = v318[i % #v318 + 1];
        local v334 = reach(v332, v);
        local v335 = reach(v, v333);
        local Direction = v.Direction;
        local Side = v.Side;
        local v336 = {
            Share = (v.Start + v.Length / 2) / v319,
            At = (v.From + v.To) / 2,
            Bright = {},
            Dark = {},
            Glow = {}
        };
        table.insert(v331, v336);
        local v337 = v.From - Direction * (v334 * v323);
        local v338 = v.To + Direction * (v335 * v323);
        local Part = Instance.new("Part");
        Part.Name = "Channel";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.SmoothPlastic;
        Part.Color = Color3_fromRGB_ret;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Size = Vector3.new((v338 - v337).Magnitude, v323, 0.03);
        Part.CFrame = u315 * CFrame.fromMatrix((v337 + v338) / 2 + v.Face * 0.017, v.Direction, v.Side, v.Face);
        Part.Parent = Folder;
        table.insert(v336.Glow, {
            Weight = 0.48,
            Shade = 0.55,
            Part = Part
        });
        local math_floor_ret2 = math.floor(v.Length / 1.2 + 0.5);
        local math_max_ret = math.max(1, math_floor_ret2);
        local v339 = i;
        local v340 = v;

        for i2 = 1, math_max_ret do
            local v341 = v340.From:Lerp(v340.To, (i2 - 1) / math_max_ret);
            local v342 = v340.From:Lerp(v340.To, i2 / math_max_ret);
            local v343 = {
                Share = (v340.Start + v340.Length * (i2 - 0.5) / math_max_ret) / v319,
                At = v341:Lerp(v342, 0.5),
                Bright = {},
                Dark = {},
                Glow = {}
            };
            table.insert(v331, v343);
            local v344 = i2 == 1 and v334 and v334 or 0;
            local v345 = i2 == math_max_ret and v335 and v335 or 0;
            local v346 = v341 - Direction * (v344 * v322);
            local v347 = v342 + Direction * (v345 * v322);
            local Part2 = Instance.new("Part");
            Part2.Name = "Shade";
            Part2.Anchored = true;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.CastShadow = false;
            Part2.Material = Enum.Material.SmoothPlastic;
            Part2.Color = Color3_fromRGB_ret;
            Part2.TopSurface = Enum.SurfaceType.Smooth;
            Part2.BottomSurface = Enum.SurfaceType.Smooth;
            Part2.Size = Vector3.new((v347 - v346).Magnitude, v322, 0.03);
            Part2.CFrame = u315 * CFrame.fromMatrix((v346 + v347) / 2 + v340.Face * 0.033, v340.Direction, v340.Side, v340.Face);
            Part2.Parent = Folder;
            Part2.Material = v324;
            table.insert(v343.Dark, Part2);
            local v348 = v341 - Direction * (v344 * v321);
            local v349 = v342 + Direction * (v345 * v321);
            local Part3 = Instance.new("Part");
            Part3.Name = "Line";
            Part3.Anchored = true;
            Part3.CanCollide = false;
            Part3.CanQuery = false;
            Part3.CanTouch = false;
            Part3.CastShadow = false;
            Part3.Material = Enum.Material.SmoothPlastic;
            Part3.Color = Color3_fromRGB_ret;
            Part3.TopSurface = Enum.SurfaceType.Smooth;
            Part3.BottomSurface = Enum.SurfaceType.Smooth;
            Part3.Size = Vector3.new((v349 - v348).Magnitude, v321, 0.03);
            Part3.CFrame = u315 * CFrame.fromMatrix((v348 + v349) / 2 + v340.Face * 0.049, v340.Direction, v340.Side, v340.Face);
            Part3.Parent = Folder;
            Part3.Material = v324;
            table.insert(v343.Bright, Part3);
            local _ = i2;
        end;

        if not v340.Crease then
            local function _(p350, p351) -- Line: 1319
                local v352 = 1 + p350.Side:Dot(p351.Side);

                if v352 < 0.3 then
                    return nil, 0;
                end;

                local Magnitude = p350.Direction:Cross(p351.Direction).Magnitude;

                return (p350.Side + p351.Side) / v352, math.min(Magnitude / v352, 1.2);
            end;

            local v353 = nil;
            local v354 = 0;
            local v355 = nil;
            local v356 = 0;
            local v357;

            if v332.Crease or v340.Crease or v332.Face:Dot(v340.Face) < 0.99 then
                v357 = false;
            else
                v357 = (v332.To - v340.From).Magnitude < 0.01;
            end;

            if v357 then
                local v358 = 1 + v332.Side:Dot(v340.Side);

                if v358 < 0.3 then
                    v353 = nil;
                    v354 = 0;
                else
                    local Magnitude = v332.Direction:Cross(v340.Direction).Magnitude;
                    v353 = (v332.Side + v340.Side) / v358;
                    v354 = math.min(Magnitude / v358, 1.2);
                end;
            end;

            local v359;

            if v340.Crease or v333.Crease or v340.Face:Dot(v333.Face) < 0.99 then
                v359 = false;
            else
                v359 = (v340.To - v333.From).Magnitude < 0.01;
            end;

            if v359 then
                local v360 = 1 + v340.Side:Dot(v333.Side);

                if v360 < 0.3 then
                    v355 = nil;
                    v356 = 0;
                else
                    local Magnitude = v340.Direction:Cross(v333.Direction).Magnitude;
                    v355 = (v340.Side + v333.Side) / v360;
                    v356 = math.min(Magnitude / v360, 1.2);
                end;
            end;

            local v361 = v339 % 2 == 0 and 0.012 or 0.017;
            local v362 = v353 or Side;
            local v363 = v355 or Side;

            for _, v2 in ipairs(u3) do
                local v364 = (v2[1] + v2[2]) / 2;
                local v365 = v2[2] - v2[1];
                local v366 = v340.From + v362 * v364;
                local v367 = (v340.To + v363 * v364 - v366):Dot(Direction);

                if v367 > 0.05 then
                    local v368 = strip("Glow", v366 - Direction * (v354 * v365 / 2), v366 + Direction * (v367 + v356 * v365 / 2), v365, v361, v340);
                    table.insert(v336.Glow, {
                        Shade = 1,
                        Part = v368,
                        Weight = 0.6 * v2[3]
                    });
                end;
            end;
        end;
    end;

    local v369 = {
        Folder = Folder,
        Spots = v331
    };
    local math_floor_ret2 = math.floor(v319 / 9 + 0.5);
    v369.Pulses = math.max(1, math_floor_ret2);
    v369.Frame = u315;

    return v369;
end;

local function trimColor(p370, p371, p372, p373, p374) -- Line: 1354
    -- upvalues: u2 (copy), Color3_new_ret (copy)
    local v375 = #u2;
    local v376 = (p370 * 2 - p371 * 0.07) % 1 * v375;
    local v377 = math.floor(v376) % v375;
    local v378 = v376 - math.floor(v376);
    local v379 = u2[v377 + 1]:Lerp(u2[(v377 + 1) % v375 + 1], v378 <= 0 and 0 or (v378 - 0) / 1);

    if p374 and p374 > 0 then
        v379 = v379:Lerp(p373, p374);
    end;

    local v380 = v379:Lerp(Color3_new_ret, 0.1);
    local v381 = 1 - (math.sin(6.283185307179586 * (p370 * p372 - p371 * 0.5)) * 0.5 + 0.5) * 0.2;

    return Color3.new(v380.R * v381, v380.G * v381, v380.B * v381);
end;

local function bodyColor(p382) -- Line: 1380
    -- upvalues: Color3_fromRGB_ret (copy)
    local v383 = 1 - (math.sin(6.283185307179586 * (-p382 * 0.5 * 0.5)) * 0.5 + 0.5) * 0.1;

    return Color3.new(Color3_fromRGB_ret.R * v383, Color3_fromRGB_ret.G * v383, Color3_fromRGB_ret.B * v383);
end;

local function slotColor(p384, p385) -- Line: 1387
    -- upvalues: u2 (copy), Color3_new_ret (copy), Color3_fromRGB_ret2 (copy)
    local v386 = #u2;
    local v387 = (p384 - p385 * 0.07) % 1 * v386;
    local v388 = math.floor(v387) % v386;
    local v389 = v387 - math.floor(v387);
    local v390 = Color3_fromRGB_ret2:Lerp(u2[v388 + 1]:Lerp(u2[(v388 + 1) % v386 + 1], v389 <= 0 and 0 or (v389 - 0) / 1):Lerp(Color3_new_ret, 0.1), 0.5);
    local v391 = 1 - (math.sin(6.283185307179586 * (p384 - p385 * 0.5)) * 0.5 + 0.5) * 0.15;

    return Color3.new(v390.R * v391, v390.G * v391, v390.B * v391);
end;

local function sameColor(p392, p393) -- Line: 1409
    local v394;

    if math.abs(p392.R - p393.R) < 0.006 and math.abs(p392.G - p393.G) < 0.006 then
        v394 = math.abs(p392.B - p393.B) < 0.006;
    else
        v394 = false;
    end;

    return v394;
end;

local u395 = nil;

local function plainEmptyColor() -- Line: 1417
    -- upvalues: u395 (ref)
    if not u395 then
        u395 = Color3.fromRGB(135, 114, 28);
        pcall(function() -- Line: 1420
            -- upvalues: u395 (ref)
            local Color = require(game:GetService("ReplicatedStorage"):WaitForChild("HCCellTypes", 5)):GetColor("Empty");

            if typeof(Color) == "Color3" then
                u395 = Color;
            end;
        end);
    end;

    return u395;
end;

local function paintSlots(u396, p397) -- Line: 1431
    -- upvalues: u395 (ref), slotColor (copy)
    if u396.SlotsStale then
        u396.SlotsStale = false;
        table.clear(u396.Slots);
        local Cells = u396.Hive:FindFirstChild("Cells");

        if Cells then
            if not u396.SlotsWatched then
                u396.SlotsWatched = true;
                table.insert(u396.Connections, Cells.DescendantAdded:Connect(function(p398) -- Line: 1450
                    -- upvalues: u396 (copy)
                    if p398.Name == "Backplate" or p398.Name == "CellType" then
                        u396.SlotsStale = true;
                    end;
                end));
                table.insert(u396.Connections, Cells.ChildAdded:Connect(function() -- Line: 1453
                    -- upvalues: u396 (copy)
                    u396.SlotsStale = true;
                end));
            end;

            local Frame = u396.Trim.Frame;

            for _, child in ipairs(Cells:GetChildren()) do
                local Backplate = child:FindFirstChild("Backplate");

                if Backplate and Backplate:IsA("BasePart") then
                    local CellType = child:FindFirstChild("CellType");
                    local v399 = Frame:PointToObjectSpace(Backplate.Position);
                    local Slots = u396.Slots;
                    local v400 = {
                        Plate = Backplate
                    };

                    if not (CellType and (CellType:IsA("StringValue") and CellType)) then
                        CellType = nil;
                    end;

                    v400.Kind = CellType;
                    v400.Share = (v399.X / 3.7435 + v399.Y / 3.52) / 12;
                    table.insert(Slots, v400);
                end;
            end;
        else
            u396.SlotsStale = true;
        end;
    end;

    local SlotBase = u396.SlotBase;

    if not u395 then
        u395 = Color3.fromRGB(135, 114, 28);
        pcall(function() -- Line: 1420
            -- upvalues: u395 (ref)
            local Color = require(game:GetService("ReplicatedStorage"):WaitForChild("HCCellTypes", 5)):GetColor("Empty");

            if typeof(Color) == "Color3" then
                u395 = Color;
            end;
        end);
    end;

    local v401 = u395;

    for _, v in ipairs(u396.Slots) do
        local Plate = v.Plate;

        if Plate.Parent and (not v.Kind or v.Kind.Value == "Empty") then
            local Color = Plate.Color;
            local v402 = u396.Painted[Plate];
            local v403;

            if v402 == nil or (math.abs(Color.R - v402.R) >= 0.006 or math.abs(Color.G - v402.G) >= 0.006) then
                v403 = false;
            else
                v403 = math.abs(Color.B - v402.B) < 0.006;
            end;

            if v403 then
                if not v403 then
                    u396.Under[Plate] = Color;
                end;

                Plate.Color = slotColor(v.Share, p397);
                u396.Painted[Plate] = Plate.Color;
            else
                local v404;

                if math.abs(Color.R - SlotBase.R) < 0.006 and math.abs(Color.G - SlotBase.G) < 0.006 then
                    v404 = math.abs(Color.B - SlotBase.B) < 0.006;
                else
                    v404 = false;
                end;

                if v404 then
                    if not v403 then
                        u396.Under[Plate] = Color;
                    end;

                    Plate.Color = slotColor(v.Share, p397);
                    u396.Painted[Plate] = Plate.Color;
                else
                    local v405;

                    if math.abs(Color.R - v401.R) < 0.006 and math.abs(Color.G - v401.G) < 0.006 then
                        v405 = math.abs(Color.B - v401.B) < 0.006;
                    else
                        v405 = false;
                    end;

                    if v405 then
                        if not v403 then
                            u396.Under[Plate] = Color;
                        end;

                        Plate.Color = slotColor(v.Share, p397);
                        u396.Painted[Plate] = Plate.Color;
                    end;
                end;
            end;
        end;
    end;
end;

local function unpaintSlots(p406) -- Line: 1497
    for i, v in pairs(p406.Painted) do
        if i.Parent then
            local Color = i.Color;
            local v407;

            if math.abs(Color.R - v.R) < 0.006 and math.abs(Color.G - v.G) < 0.006 then
                v407 = math.abs(Color.B - v.B) < 0.006;
            else
                v407 = false;
            end;

            if v407 then
                i.Color = p406.Under[i] or p406.SlotBase;
            end;
        end;
    end;

    table.clear(p406.Painted);
    table.clear(p406.Under);
end;

function u1.PaintTrim(p408, p409, p410) -- Line: 1509
    -- upvalues: Color3_fromRGB_ret (copy), trimColor (copy)
    local v411 = 1 - (math.sin(6.283185307179586 * (-p409 * 0.5 * 0.5)) * 0.5 + 0.5) * 0.1;
    local Color3_new_ret2 = Color3.new(Color3_fromRGB_ret.R * v411, Color3_fromRGB_ret.G * v411, Color3_fromRGB_ret.B * v411);
    local Pulses = p408.Pulses;

    for _, v in ipairs(p408.Spots) do
        local v412 = trimColor(v.Share, p409, Pulses, v.Tint, v.Pull);
        local v413;

        if #v.Bright > 0 then
            local Color3_new_ret3 = Color3.new(v412.R * 0.6, v412.G * 0.6, v412.B * 0.6);
            v413 = v;

            for _, v2 in ipairs(v.Bright) do
                v2.Color = Color3_new_ret3;
            end;
        else
            v413 = v;
        end;

        if #v413.Dark > 0 then
            local Color3_new_ret3 = Color3.new(v412.R * 0.24, v412.G * 0.24, v412.B * 0.24);

            for _, v2 in ipairs(v413.Dark) do
                v2.Color = Color3_new_ret3;
            end;
        end;

        if p410 ~= false then
            for _, v2 in ipairs(v413.Glow) do
                local Shade = v2.Shade;
                v2.Part.Color = Color3.new(Color3_new_ret2.R * Shade, Color3_new_ret2.G * Shade, Color3_new_ret2.B * Shade):Lerp(v412, v2.Weight);
            end;
        end;
    end;
end;

local u414 = false;
local u415 = {};
local u416 = {};
local u417 = nil;

local function influence(p418) -- Line: 1550
    -- upvalues: u417 (ref)
    local u419 = {};
    local u420 = p418.Hive and p418.Hive:GetAttribute("HiveCombos");

    if u420 then
        pcall(function() -- Line: 1563
            -- upvalues: u417 (ref), u420 (copy), u419 (copy)
            u417 = u417 or require(game:GetService("ReplicatedStorage").HiveCombos);
            local v421, v422 = u417.DecodeShown(u420);

            if not v421 or type(v422) ~= "table" then
                return;
            end;

            for _, v in ipairs(v422) do
                local v423 = v.Name and u417.Get(v.Name);
                local v424 = v423 and v423.Color or v.Color;

                if typeof(v424) == "Color3" and type(v.Slots) == "table" then
                    for _, v2 in ipairs(v.Slots) do
                        local v425 = v2[1] - 1;
                        local v426 = {
                            At = Vector3.new(v425 * 3.7435, ((v2[2] - 1) * 2 + v425 % 2) * 1.76, -1.5),
                            Color = v424
                        };
                        table.insert(u419, v426);
                    end;
                end;
            end;
        end);
    end;

    for _, v in ipairs(p418.Trim.Spots) do
        local At = v.At;

        if At.Z > -1.49 then
            At = Vector3.new(At.X, At.Y, -1.5 + (At.Z - -1.5) * 0.35);
        end;

        local v427 = v;
        local v428 = 0;
        local v429 = 0;
        local v430 = 0;
        local v431 = 0;

        for _, v2 in ipairs(u419) do
            local Magnitude = (v2.At - At).Magnitude;

            if Magnitude < 9 then
                local v432 = (1 - Magnitude / 9) ^ 2;
                v428 = v428 + v2.Color.R * v432;
                v429 = v429 + v2.Color.G * v432;
                v430 = v430 + v2.Color.B * v432;
                v431 = v431 + v432;
            end;
        end;

        if v431 > 0 then
            v427.Tint = Color3.new(v428 / v431, v429 / v431, v430 / v431);
            v427.Pull = v431 * 1 / (v431 + 0.25);
        else
            v427.Tint = nil;
            v427.Pull = nil;
        end;
    end;
end;

local function nameLabels(p433) -- Line: 1604
    local v434 = {};
    local Display = p433:FindFirstChild("Display");

    if Display then
        Display = Display:FindFirstChild("Gui");
    end;

    if Display then
        Display = Display:FindFirstChild("Frame");
    end;

    if Display then
        Display = Display:FindFirstChild("OwnerName");
    end;

    if Display and Display:IsA("TextLabel") then
        table.insert(v434, Display);
    end;

    local Platform = p433:FindFirstChild("Platform");
    local v435 = Platform and (Platform:IsA("ObjectValue") and Platform.Value) and Platform.Value:FindFirstChild("Circle");

    if v435 then
        v435 = v435:FindFirstChild("SurfaceGui");
    end;

    if v435 then
        v435 = v435:FindFirstChild("TextLabel");
    end;

    if v435 and v435:IsA("TextLabel") then
        table.insert(v434, v435);
    end;

    return v434;
end;

local function tintNames() -- Line: 1631
    -- upvalues: u415 (copy), nameLabels (copy), u416 (copy), Color3_new_ret (copy)
    local v436 = {};

    for _, v in pairs(u415) do
        if v.Hive and v.Hive.Parent then
            for _, v2 in ipairs((nameLabels(v.Hive))) do
                v436[v2] = true;

                if not u416[v2] or u416[v2].Parent ~= v2 then
                    local UIGradient = Instance.new("UIGradient");
                    UIGradient.Name = "HexTrimNameTint";
                    UIGradient:SetAttribute("Was", v2.TextColor3);
                    UIGradient.Parent = v2;
                    v2.TextColor3 = Color3_new_ret;
                    u416[v2] = UIGradient;
                end;
            end;
        end;
    end;

    for i, v in pairs(u416) do
        if not v436[i] then
            u416[i] = nil;
            local Attribute = v:GetAttribute("Was");

            if i.Parent and typeof(Attribute) == "Color3" then
                i.TextColor3 = Attribute;
            end;

            v:Destroy();
        end;
    end;
end;

local function nameColors(p437) -- Line: 1671
    -- upvalues: u2 (copy), Color3_new_ret (copy)
    local v438 = #u2;
    local math_clamp_ret = math.clamp(3, 1, v438);
    local math_ceil_ret = math.ceil(math_clamp_ret * 2);
    local math_clamp_ret2 = math.clamp(math_ceil_ret, 1, 19);
    local v439 = {};

    for i = 0, math_clamp_ret2 do
        local v440 = i / math_clamp_ret2;
        local v441 = (v440 * math_clamp_ret / v438 - p437 * 0.07) % 1 * v438;
        local v442 = math.floor(v441) % v438;
        local v443 = v441 - math.floor(v441);
        local v444 = u2[v442 + 1]:Lerp(u2[(v442 + 1) % v438 + 1], v443 <= 0 and 0 or (v443 - 0) / 1):Lerp(Color3_new_ret, 0.1);
        local v445 = 1 - (math.sin(6.283185307179586 * (v440 - p437 * 0.5)) * 0.5 + 0.5) * 0.2;
        table.insert(v439, ColorSequenceKeypoint.new(v440, Color3.new(v444.R * v445, v444.G * v445, v444.B * v445)));
        local _ = i;
    end;

    return ColorSequence.new(v439);
end;

local u446 = nil;

local function draw(u447) -- Line: 1701
    -- upvalues: u415 (copy), u1 (copy), topOf (copy), Color3_fromRGB_ret2 (copy), influence (copy), u446 (ref), draw (copy), tintNames (copy)
    if u415[u447] then
        return;
    end;

    local OriginPart = u447:WaitForChild("OriginPart", 10);

    if not (OriginPart and (OriginPart:IsA("BasePart") and u447:IsDescendantOf(workspace))) then
        return;
    end;

    if u415[u447] then
        return;
    end;

    local v448 = u1.DrawTrim(OriginPart.CFrame, u447:GetAttribute("Rows"), (topOf(u447)));

    if not v448 then
        return;
    end;

    local v449 = u447:FindFirstChild("Hive") or u447:WaitForChild("Hive", 5);

    if not u447:IsDescendantOf(workspace) then
        return;
    end;

    local u450 = {
        Stale = true,
        Trim = v448,
        Hive = v449 and (v449:IsA("ObjectValue") and v449.Value) or nil,
        Bases = {},
        At = OriginPart.Position,
        Connections = {}
    };
    local CellColor = u447:FindFirstChild("CellColor");
    u450.SlotBase = CellColor and (CellColor:IsA("Color3Value") and CellColor.Value) or Color3_fromRGB_ret2;
    u450.Slots = {};
    u450.SlotsStale = true;
    u450.Painted = setmetatable({}, {
        __mode = "k"
    });
    u450.Under = setmetatable({}, {
        __mode = "k"
    });
    influence(u450);
    u1.PaintTrim(v448, os.clock());
    v448.Folder.Parent = u447;
    u415[u447] = u450;
    table.insert(u450.Connections, u447.DescendantAdded:Connect(function() -- Line: 1734
        -- upvalues: u450 (copy)
        u450.Stale = true;
    end));
    local Connections = u450.Connections;
    local AttributeChangedSignal = u447:GetAttributeChangedSignal("TopCells");
    table.insert(Connections, AttributeChangedSignal:Connect(function() -- Line: 1739
        -- upvalues: u446 (ref), u447 (copy), draw (ref)
        u446(u447);
        task.spawn(function() -- Line: 1741
            -- upvalues: draw (ref), u447 (ref)
            local success, result = pcall(draw, u447);

            if not success then
                warn("HexTrimHiveSkin could not draw a hive\'s trim again: " .. tostring(result));
            end;
        end);
    end));

    if u450.Hive then
        local Connections2 = u450.Connections;
        local AttributeChangedSignal2 = u450.Hive:GetAttributeChangedSignal("HiveCombos");
        table.insert(Connections2, AttributeChangedSignal2:Connect(function() -- Line: 1750
            -- upvalues: influence (ref), u450 (copy)
            influence(u450);
        end));
    end;

    tintNames();
end;

u446 = function(p451) -- Line: 1760, Name: clear
    -- upvalues: u415 (copy), unpaintSlots (copy), tintNames (copy)
    local v452 = u415[p451];

    if not v452 then
        return;
    end;

    u415[p451] = nil;

    for _, v in ipairs(v452.Connections) do
        v:Disconnect();
    end;

    if v452.Trim.Folder.Parent then
        v452.Trim.Folder:Destroy();
    end;

    unpaintSlots(v452);
    tintNames();
end;

function u1.TopSpot(p453, p454, p455) -- Line: 1781
    return nil;
end;

function u1.CellMarker(p456) -- Line: 1827
    -- upvalues: solid (copy)
    local Model = Instance.new("Model");
    Model.Name = "HexTrimCellMarker";
    solid(Model, {
        Origin = Vector3.new(0, 0, 0),
        U = Vector3.new(1, 0, 0),
        V = Vector3.new(0, 1, 0),
        T = Vector3.new(0, 0, 1)
    }, { {
            c = 0,
            k = 0,
            u = 0,
            v = 0
        } }, 0, 0, 0.2, p456, "Marker");

    for _, child in ipairs(Model:GetChildren()) do
        child.CanCollide = false;
        child.CanQuery = false;
        child.CastShadow = false;
        child.Material = Enum.Material.Neon;
        child.Transparency = 0.45;
    end;

    Model.WorldPivot = CFrame.new();

    return Model;
end;

function u1.Init() -- Line: 1848
    -- upvalues: u414 (ref), draw (copy), u446 (ref), Color3_fromRGB_ret (copy), u415 (copy), u1 (copy), paintSlots (copy), u416 (copy), nameColors (copy), tintNames (copy), RunService (copy)
    if u414 then
        return;
    end;

    u414 = true;
    local HiveModels = workspace:WaitForChild("HiveDeco"):WaitForChild("HiveModels");

    local function added(u457) -- Line: 1857
        -- upvalues: draw (ref)
        if u457:IsA("Model") and u457:GetAttribute("HexTrim") then
            task.spawn(function() -- Line: 1859
                -- upvalues: draw (ref), u457 (copy)
                local success, result = pcall(draw, u457);

                if not success then
                    warn("HexTrimHiveSkin could not draw a hive\'s trim: " .. tostring(result));
                end;
            end);
        end;
    end;

    for _, child in ipairs(HiveModels:GetChildren()) do
        if child:IsA("Model") and child:GetAttribute("HexTrim") then
            task.spawn(function() -- Line: 1859
                -- upvalues: draw (ref), child (copy)
                local success, result = pcall(draw, child);

                if not success then
                    warn("HexTrimHiveSkin could not draw a hive\'s trim: " .. tostring(result));
                end;
            end);
        end;
    end;

    HiveModels.ChildAdded:Connect(added);
    HiveModels.ChildRemoved:Connect(u446);
    local u458 = 0;
    local u459 = 0;

    local function step() -- Line: 1876
        -- upvalues: u459 (ref), Color3_fromRGB_ret (ref), u415 (ref), u1 (ref), paintSlots (ref), u416 (ref), nameColors (ref), tintNames (ref)
        u459 = u459 + 1;
        local v460 = u459 % 2 == 0;
        local os_clock_ret = os.clock();
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            workspace_CurrentCamera = workspace_CurrentCamera.CFrame.Position;
        end;

        local v461;

        if v460 then
            local v462 = 1 - (math.sin(6.283185307179586 * (-os_clock_ret * 0.5 * 0.5)) * 0.5 + 0.5) * 0.1;
            v461 = Color3.new(Color3_fromRGB_ret.R * v462, Color3_fromRGB_ret.G * v462, Color3_fromRGB_ret.B * v462) or nil;
        else
            v461 = nil;
        end;

        for i, v in pairs(u415) do
            if not workspace_CurrentCamera or (workspace_CurrentCamera - v.At).Magnitude < 350 then
                u1.PaintTrim(v.Trim, os_clock_ret, v460);

                if v460 then
                    local v463;

                    if v.Stale then
                        v.Stale = false;
                        table.clear(v.Bases);
                        v463 = v;
                        local v464 = i;

                        for _, v2 in ipairs({ "Body", "Pad" }) do
                            local v465 = v464:FindFirstChild(v2);

                            for _, v3 in ipairs(v465 and v465:GetDescendants() or {}) do
                                if v3:IsA("BasePart") then
                                    table.insert(v463.Bases, v3);
                                end;
                            end;
                        end;
                    else
                        v463 = v;
                    end;

                    for _, v2 in ipairs(v463.Bases) do
                        v2.Color = v461;
                    end;

                    if v463.Hive then
                        paintSlots(v463, os_clock_ret);
                    end;
                end;
            end;
        end;

        if v460 and next(u416) then
            local v466 = nameColors(os_clock_ret);

            for _, v in pairs(u416) do
                v.Color = v466;
            end;
        end;

        if u459 % 45 == 0 and next(u415) then
            tintNames();
        end;
    end;

    local u467 = false;
    RunService.Heartbeat:Connect(function(p468) -- Line: 1931
        -- upvalues: u458 (ref), step (copy), u467 (ref)
        u458 = u458 + p468;

        if u458 < 0.06666666666666667 then
            return;
        end;

        u458 = 0;
        local success, result = pcall(step);

        if not (success or u467) then
            u467 = true;
            warn("HexTrimHiveSkin could not move a hive\'s colors: " .. tostring(result));
        end;
    end);
end;

return u1;