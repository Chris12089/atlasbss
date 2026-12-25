-- Decompiled with Potassium's decompiler.

local AssetService = game:GetService("AssetService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local u1 = {
    STROKE_WIDTH = 2.2,
    CENTER_SIZE = 1.25,
    SPREAD = 0.7,
    TILT = 12,
    MAX_COPIES = 4
};
local Color3_fromRGB_ret = Color3.fromRGB(54, 54, 54);
local u2 = {
    Honey = true
};
local u3 = { 0, 84, 130, 172, 200, 220, 236, 250 };
local u4 = { { -98, 0.84 }, { 96, 0.8 }, { 184, 0.62 }, { -62, 0.8 }, { 60, 0.78 } };
u1.SETTINGS = { {
        Name = "StrokeWidth",
        Constant = "STROKE_WIDTH",
        Min = 0,
        Max = 8
    }, {
        Name = "CenterSize",
        Constant = "CENTER_SIZE",
        Min = 0.6,
        Max = 2.5
    }, {
        Name = "Spread",
        Constant = "SPREAD",
        Min = 0.3,
        Max = 1.6
    }, {
        Name = "Tilt",
        Constant = "TILT",
        Min = 0,
        Max = 45
    }, {
        Name = "MaxCopies",
        Constant = "MAX_COPIES",
        Min = 1,
        Max = 6
    } };

local function usable(p5, p6) -- Line: 174
    local v7;

    if type(p5) == "number" and (p5 == p5 and p6.Min <= p5) then
        v7 = p5 <= p6.Max;
    else
        v7 = false;
    end;

    return v7;
end;

function u1.GetSettings(p8) -- Line: 178
    -- upvalues: ReplicatedStorage (copy), u1 (copy)
    local ItemClumpSettings = ReplicatedStorage:FindFirstChild("ItemClumpSettings");
    local v9 = {};

    for _, v in ipairs(u1.SETTINGS) do
        local v10;

        if p8 then
            v10 = p8[v.Name];
        else
            v10 = p8;
        end;

        local v11;

        if type(v10) == "number" and (v10 == v10 and v.Min <= v10) then
            v11 = v10 <= v.Max;
        else
            v11 = false;
        end;

        if not v11 then
            local v12;

            if ItemClumpSettings then
                v12 = ItemClumpSettings:FindFirstChild(v.Name);
            else
                v12 = ItemClumpSettings;
            end;

            v10 = v12 and v12:IsA("NumberValue") and v12.Value;
        end;

        local v13;

        if type(v10) == "number" and (v10 == v10 and v.Min <= v10) then
            v13 = v10 <= v.Max;
        else
            v13 = false;
        end;

        if not v13 then
            v10 = u1[v.Constant];
        end;

        v9[v.Name] = v10;
    end;

    return v9;
end;

local u14 = {};
local u15 = {};
local u16 = false;
local u17 = nil;

local function kept() -- Line: 209
    -- upvalues: u17 (ref)
    if u17 == nil then
        u17 = false;
        local Measures = script:FindFirstChild("Measures");

        if Measures then
            local success, result = pcall(require, Measures);

            if success and type(result) == "table" then
                u17 = result;
            end;
        end;
    end;

    return u17 or nil;
end;

local u18 = false;

local function probe() -- Line: 222
    -- upvalues: u18 (ref), AssetService (copy), u16 (ref)
    if u18 then
        return;
    end;

    u18 = true;
    local success, result = pcall(function() -- Line: 228
        -- upvalues: AssetService (ref)
        local v19 = AssetService:CreateEditableImage({
            Size = Vector2.new(2, 2)
        });
        v19:ReadPixelsBuffer(Vector2.zero, Vector2.new(1, 1));
        v19:Destroy();
    end);

    if not success and string.find(tostring(result), "not accessible", 1, true) then
        u16 = true;
    end;
end;

local function read(u20) -- Line: 236
    -- upvalues: probe (copy), u16 (ref), AssetService (copy)
    probe();

    if u16 then
        return nil;
    end;

    local success, result = pcall(function() -- Line: 240
        -- upvalues: AssetService (ref), u20 (copy)
        local v21 = AssetService:CreateEditableImageAsync(Content.fromUri(u20));
        v21:ReadPixelsBuffer(Vector2.zero, Vector2.new(1, 1));

        return v21;
    end);

    if success and result then
        return result;
    end;

    if not success and string.find(tostring(result), "not accessible", 1, true) then
        u16 = true;
    end;

    return nil;
end;

local function measureOf(p22) -- Line: 250
    local Size = p22.Size;
    local X = Size.X;
    local Y = Size.Y;
    local u23 = p22:ReadPixelsBuffer(Vector2.zero, Size);
    local v24 = math.max(X, Y) / 160;
    local math_ceil_ret = math.ceil(v24);
    local math_max_ret = math.max(1, math_ceil_ret);

    local function solid(p25, p26) -- Line: 261
        -- upvalues: X (copy), Y (copy), u23 (copy)
        if p25 < 0 or (p26 < 0 or (X <= p25 or Y <= p26)) then
            return false;
        end;

        return buffer.readu8(u23, (p26 * X + p25) * 4 + 3) >= 128;
    end;

    local v27 = {};
    local v28 = {};
    local v29 = {};

    for i = 1, 36 do
        local math_rad_ret = math.rad((i - 1) * 360 / 36);
        local math_cos_ret = math.cos(math_rad_ret);
        local math_sin_ret = math.sin(math_rad_ret);
        v27[i] = math_cos_ret;
        v28[i] = math_sin_ret;
        v29[i] = 0;
        local _ = i;
    end;

    local v30 = Y;
    local v31 = X;
    local v32 = 0;
    local v33 = -1;
    local v34 = 0;
    local v35 = 0;
    local v36 = 0;
    local v37 = -1;

    for i = 0, Y - 1, math_max_ret do
        local v38 = i;

        for i2 = 0, X - 1, math_max_ret do
            local v39;

            if i2 < 0 or (v38 < 0 or (X <= i2 or Y <= v38)) then
                v39 = false;
            else
                v39 = buffer.readu8(u23, (v38 * X + i2) * 4 + 3) >= 128;
            end;

            local v40;

            if v39 then
                if i2 < v31 then
                    v31 = i2;
                end;

                if v33 < i2 then
                    v33 = i2;
                end;

                if v38 < v30 then
                    v30 = v38;
                end;

                if v37 < v38 then
                    v37 = v38;
                end;

                local v41 = i2 - math_max_ret;
                local v42;

                if v41 < 0 or (v38 < 0 or (X <= v41 or Y <= v38)) then
                    v42 = false;
                else
                    v42 = buffer.readu8(u23, (v38 * X + v41) * 4 + 3) >= 128;
                end;

                local v43, v44, v45, v46, v47;

                if v42 then
                    local v48 = i2 + math_max_ret;
                    local v49;

                    if v48 < 0 or (v38 < 0 or (X <= v48 or Y <= v38)) then
                        v49 = false;
                    else
                        v49 = buffer.readu8(u23, (v38 * X + v48) * 4 + 3) >= 128;
                    end;

                    if v49 then
                        local v50 = v38 - math_max_ret;
                        local v51;

                        if i2 < 0 or (v50 < 0 or (X <= i2 or Y <= v50)) then
                            v51 = false;
                        else
                            v51 = buffer.readu8(u23, (v50 * X + i2) * 4 + 3) >= 128;
                        end;

                        if v51 then
                            local v52 = v38 + math_max_ret;
                            local v53;

                            if i2 < 0 or (v52 < 0 or (X <= i2 or Y <= v52)) then
                                v53 = false;
                            else
                                v53 = buffer.readu8(u23, (v52 * X + i2) * 4 + 3) >= 128;
                            end;

                            if v53 then
                                v40 = i2;
                            else
                                v43 = (v38 * X + i2) * 4;
                                v32 = v32 + buffer.readu8(u23, v43);
                                v34 = v34 + buffer.readu8(u23, v43 + 1);
                                v35 = v35 + buffer.readu8(u23, v43 + 2);
                                v36 = v36 + 1;
                                v44 = i2 + 0.5 - X / 2;
                                v45 = v38 + 0.5 - Y / 2;
                                v40 = i2;

                                for i3 = 1, 36 do
                                    v46 = v44 * v27[i3] + v45 * v28[i3];

                                    if v29[i3] < v46 then
                                        v29[i3] = v46;
                                        v47 = i3;
                                    else
                                        v47 = i3;
                                    end;
                                end;
                            end;
                        else
                            v43 = (v38 * X + i2) * 4;
                            v32 = v32 + buffer.readu8(u23, v43);
                            v34 = v34 + buffer.readu8(u23, v43 + 1);
                            v35 = v35 + buffer.readu8(u23, v43 + 2);
                            v36 = v36 + 1;
                            v44 = i2 + 0.5 - X / 2;
                            v45 = v38 + 0.5 - Y / 2;
                            v40 = i2;

                            for i3 = 1, 36 do
                                v46 = v44 * v27[i3] + v45 * v28[i3];

                                if v29[i3] < v46 then
                                    v29[i3] = v46;
                                    v47 = i3;
                                else
                                    v47 = i3;
                                end;
                            end;
                        end;
                    else
                        v43 = (v38 * X + i2) * 4;
                        v32 = v32 + buffer.readu8(u23, v43);
                        v34 = v34 + buffer.readu8(u23, v43 + 1);
                        v35 = v35 + buffer.readu8(u23, v43 + 2);
                        v36 = v36 + 1;
                        v44 = i2 + 0.5 - X / 2;
                        v45 = v38 + 0.5 - Y / 2;
                        v40 = i2;

                        for i3 = 1, 36 do
                            v46 = v44 * v27[i3] + v45 * v28[i3];

                            if v29[i3] < v46 then
                                v29[i3] = v46;
                                v47 = i3;
                            else
                                v47 = i3;
                            end;
                        end;
                    end;
                else
                    v43 = (v38 * X + i2) * 4;
                    v32 = v32 + buffer.readu8(u23, v43);
                    v34 = v34 + buffer.readu8(u23, v43 + 1);
                    v35 = v35 + buffer.readu8(u23, v43 + 2);
                    v36 = v36 + 1;
                    v44 = i2 + 0.5 - X / 2;
                    v45 = v38 + 0.5 - Y / 2;
                    v40 = i2;

                    for i3 = 1, 36 do
                        v46 = v44 * v27[i3] + v45 * v28[i3];

                        if v29[i3] < v46 then
                            v29[i3] = v46;
                            v47 = i3;
                        else
                            v47 = i3;
                        end;
                    end;
                end;
            else
                v40 = i2;
            end;
        end;
    end;

    if v33 < v31 then
        v33 = X - math_max_ret;
        v37 = Y - math_max_ret;
        v31 = 0;
        v30 = 0;
    end;

    for i = 1, 36 do
        v29[i] = math.ceil(v29[i] + math_max_ret / 2);
        local _ = i;
    end;

    local v54 = v31 + v33;
    local v55 = 0;
    local v56 = 0;

    for i = v30, v37, math_max_ret do
        local v57 = i;

        for i2 = v31, math.floor(v54 / 2), math_max_ret do
            local v58;

            if i2 < 0 or (v57 < 0 or (X <= i2 or Y <= v57)) then
                v58 = false;
            else
                v58 = buffer.readu8(u23, (v57 * X + i2) * 4 + 3) >= 128;
            end;

            local v59 = v54 - i2;
            local v60;

            if v59 < 0 or (v57 < 0 or (X <= v59 or Y <= v57)) then
                v60 = false;
            else
                v60 = buffer.readu8(u23, (v57 * X + v59) * 4 + 3) >= 128;
            end;

            local v61;

            if v58 or v60 then
                v56 = v56 + 1;

                if v58 and v60 then
                    v55 = v55 + 1;
                    v61 = i2;
                else
                    v61 = i2;
                end;
            else
                v61 = i2;
            end;
        end;
    end;

    return {
        Width = X,
        Height = Y,
        Left = v31 / X,
        Top = v30 / Y,
        Right = math.min(1, (v33 + math_max_ret) / X),
        Bottom = math.min(1, (v37 + math_max_ret) / Y),
        Symmetry = v56 > 0 and v55 / v56 or 0.8,
        Reach = v29,
        Rim = v36 > 0 and { math.floor(v32 / v36 + 0.5), math.floor(v34 / v36 + 0.5), (math.floor(v35 / v36 + 0.5)) } or nil
    };
end;

local function measure(p62, p63) -- Line: 329
    -- upvalues: u14 (copy), u15 (copy), u17 (ref), read (copy), measureOf (copy)
    local v64 = u14[p62];

    if not v64 then
        while u15[p62] do
            task.wait();
        end;

        v64 = u14[p62];
    end;

    local v65;

    if v64 then
        v65 = v64;
    else
        u15[p62] = true;

        if u17 == nil then
            u17 = false;
            local Measures = script:FindFirstChild("Measures");

            if Measures then
                local success, result = pcall(require, Measures);

                if success and type(result) == "table" then
                    u17 = result;
                end;
            end;
        end;

        local v66 = u17 or nil;

        if v66 then
            v66 = v66[p62];
        end;

        if type(v66) == "table" and type(v66[8]) == "table" then
            v65 = {
                Width = v66[1],
                Height = v66[2],
                Left = v66[3] / v66[1],
                Top = v66[4] / v66[2],
                Right = v66[5] / v66[1],
                Bottom = v66[6] / v66[2],
                Symmetry = v66[7] / 100,
                Reach = v66[8],
                Rim = v66[9]
            };
        else
            local u67 = read(p62);

            if u67 then
                local v68;
                v68, v65 = pcall(measureOf, u67);

                if v68 then
                    v65.Edit = u67;
                else
                    pcall(function() -- Line: 359
                        -- upvalues: u67 (copy)
                        u67:Destroy();
                    end);
                    v65 = v64;
                end;
            else
                v65 = v64;
            end;
        end;

        if not v65 then
            v65 = {
                Width = 100,
                Height = 100,
                Left = 0,
                Top = 0,
                Right = 1,
                Bottom = 1,
                Symmetry = 0.8,
                Guessed = true,
                Reach = {}
            };

            for i = 1, 36 do
                local math_rad_ret = math.rad((i - 1) * 360 / 36);
                local Reach = v65.Reach;
                local math_cos_ret = math.cos(math_rad_ret);
                local math_abs_ret = math.abs(math_cos_ret);
                local math_sin_ret = math.sin(math_rad_ret);
                Reach[i] = (math_abs_ret + math.abs(math_sin_ret)) * 50;
                local _ = i;
            end;
        end;

        u14[p62] = v65;
        u15[p62] = nil;
    end;

    if p63 and not v65.Edit then
        while v65.EditLoading do
            task.wait();
        end;

        if not (v65.Edit or v65.EditRefused) then
            v65.EditLoading = true;
            v65.Edit = read(p62);

            if not v65.Edit then
                v65.EditRefused = true;
            end;

            v65.EditLoading = nil;
        end;
    end;

    return v65;
end;

local function reachOf(p69, p70) -- Line: 388
    local math_floor_ret = math.floor(p70 % 360 / 10);

    return math.max(p69.Reach[math_floor_ret % 36 + 1], p69.Reach[(math_floor_ret + 1) % 36 + 1]);
end;

function u1.MeasuresText(p71) -- Line: 395
    -- upvalues: AssetService (copy), measureOf (copy)
    local u72 = #p71;
    local u73 = {};

    for i, v in ipairs(p71) do
        task.spawn(function() -- Line: 400
            -- upvalues: AssetService (ref), v (copy), measureOf (ref), u73 (copy), i (copy), u72 (ref)
            local success, result = pcall(function() -- Line: 401
                -- upvalues: AssetService (ref), v (ref)
                return AssetService:CreateEditableImageAsync(Content.fromUri(v));
            end);

            if success and result then
                local success2, result2 = pcall(measureOf, result);
                pcall(function() -- Line: 406
                    -- upvalues: result (copy)
                    result:Destroy();
                end);

                if success2 then
                    local v74 = {};

                    for i2 = 1, 36 do
                        v74[i2] = tostring(result2.Reach[i2]);
                        local _ = i2;
                    end;

                    local v75 = result2.Rim or { 54, 54, 54 };
                    u73[i] = string.format("\t[%q] = {%d,%d,%d,%d,%d,%d,%d,{%s},{%d,%d,%d}},", v, result2.Width, result2.Height, math.floor(result2.Left * result2.Width + 0.5), math.floor(result2.Top * result2.Height + 0.5), math.floor(result2.Right * result2.Width + 0.5), math.floor(result2.Bottom * result2.Height + 0.5), math.floor(result2.Symmetry * 100 + 0.5), table.concat(v74, ","), v75[1], v75[2], v75[3]);
                end;
            end;

            u72 = u72 - 1;
        end);

        if i % 12 == 0 then
            while #p71 - i < u72 do
                task.wait();
            end;
        end;
    end;

    while u72 > 0 do
        task.wait();
    end;

    local v76 = 0;
    local v77 = {};

    for i = 1, #p71 do
        local v78;

        if u73[i] then
            v76 = v76 + 1;
            table.insert(v77, u73[i]);
            v78 = i;
        else
            v78 = i;
        end;
    end;

    return table.concat(v77, "\n"), v76;
end;

function u1.Coverage(p79) -- Line: 434
    -- upvalues: read (copy)
    local u80 = read(p79);

    if not u80 then
        return nil;
    end;

    local success, result = pcall(function() -- Line: 439
        -- upvalues: u80 (copy)
        local Size = u80.Size;
        local v81 = u80:ReadPixelsBuffer(Vector2.zero, Size);
        local v82 = 0;

        for i = 0, Size.X * Size.Y - 1 do
            local v83;

            if buffer.readu8(v81, i * 4 + 3) >= 128 then
                v82 = v82 + 1;
                v83 = i;
            else
                v83 = i;
            end;
        end;

        return v82 / (Size.X * Size.Y);
    end);
    pcall(function() -- Line: 448
        -- upvalues: u80 (copy)
        u80:Destroy();
    end);

    return success and result and result or nil;
end;

function u1.CanBake() -- Line: 452
    -- upvalues: probe (copy), u16 (ref)
    probe();

    return not u16;
end;

function u1.Forget() -- Line: 458
    -- upvalues: u14 (copy)
    for i, v in pairs(u14) do
        if v.Edit then
            pcall(function() -- Line: 461
                -- upvalues: v (copy)
                v.Edit:Destroy();
            end);
        end;

        u14[i] = nil;
    end;
end;

local function ring(p84, p85) -- Line: 471
    local math_rad_ret = math.rad(p84);

    return math.sin(math_rad_ret) * p85 * 1.15, -math.cos(math_rad_ret) * p85;
end;

local function uneven(p86, p87) -- Line: 477
    local v88 = p87 * 7919;

    for i = 1, #p86 do
        v88 = (v88 * 31 + string.byte(p86, i)) % 100003;
        local _ = i;
    end;

    return v88 % 2001 / 1000 - 1;
end;

local function upright(p89) -- Line: 486
    local v90 = (p89 + 180) % 360 - 180;

    if v90 > 90 then
        v90 = v90 - 180;
    end;

    if v90 < -90 then
        v90 = v90 + 180;
    end;

    return v90;
end;

local function iconOf(u91) -- Line: 494
    -- upvalues: ReplicatedStorage (copy)
    if type(u91.Image) == "string" then
        return u91.Image;
    end;

    local success, result = pcall(function() -- Line: 496
        -- upvalues: ReplicatedStorage (ref), u91 (copy)
        return require(ReplicatedStorage.ItemPackages).Icon(u91);
    end);

    if success and (type(result) == "string" and result ~= "") then
        return result;
    end;

    return nil;
end;

local function drawAll(p92, p93, p94) -- Line: 508
    for _, v in ipairs(p93) do
        local Measure = v.Measure;

        if Measure.Edit then
            p92:DrawImageTransformed(Vector2.new(v.X * p94, v.Y * p94), Vector2.new(v.W * p94 / Measure.Width, v.H * p94 / Measure.Height), v.Rotation, Measure.Edit, {
                CombineType = Enum.ImageCombineType.AlphaBlend,
                SamplingMode = Enum.ResamplerMode.Default
            });
        end;
    end;
end;

local function fit(p95, p96, p97, p98, p99, p100) -- Line: 522
    local v101 = (1 - p100 * 2) / math.max(p98 - p96, p99 - p97, 0.0001);
    local v102 = (p96 + p98) / 2;
    local v103 = (p97 + p99) / 2;

    for _, v in ipairs(p95) do
        v.X = 0.5 + (v.X - v102) * v101;
        v.Y = 0.5 + (v.Y - v103) * v101;
        v.W = v.W * v101;
        v.H = v.H * v101;
    end;
end;

function u1.Layout(p104, p105) -- Line: 540
    -- upvalues: u1 (copy), u2 (copy), ReplicatedStorage (copy), measure (copy), u3 (copy), u4 (copy), fit (copy)
    local Settings = u1.GetSettings(p105);
    local v106 = {};
    local v107 = {};
    local v108 = {
        Center = nil,
        Kinds = 0,
        Drawn = 0,
        Guessed = 0,
        Settings = Settings
    };

    for _, v in ipairs(p104 or {}) do
        if type(v) == "table" and not u2[v.Category or ""] then
            local v109;

            if type(v.Image) == "string" then
                v109 = v.Image;
            else
                local v110;
                v110, v109 = pcall(function() -- Line: 496
                    -- upvalues: ReplicatedStorage (ref), v (copy)
                    return require(ReplicatedStorage.ItemPackages).Icon(v);
                end);

                if not (v110 and (type(v109) == "string" and v109 ~= "")) then
                    v109 = nil;
                end;
            end;

            if v109 then
                local v111 = tostring(v.Category or "") .. "/" .. tostring(v.Type or v109);
                local v112 = tonumber(v.Amount) or 1;
                local math_max_ret = math.max(1, v112);

                if v106[v111] then
                    local v113 = v106[v111];
                    v113.Amount = v113.Amount + math_max_ret;
                else
                    local v114 = {
                        Copies = 1,
                        Key = v111,
                        Name = tostring(v.Type or ""),
                        Image = v109,
                        Amount = math_max_ret,
                        Category = v.Category
                    };
                    v106[v111] = v114;
                    table.insert(v107, v114);
                end;
            end;
        end;
    end;

    v108.Kinds = #v107;

    if #v107 == 0 then
        return {}, v108;
    end;

    local u115 = #v107;

    for _, v in ipairs(v107) do
        task.spawn(function() -- Line: 573
            -- upvalues: v (copy), measure (ref), u115 (ref)
            v.Measure = measure(v.Image);
            u115 = u115 - 1;
        end);
    end;

    while u115 > 0 do
        task.wait();
    end;

    for _, v in ipairs(v107) do
        local Measure = v.Measure;
        local v116 = (Measure.Right - Measure.Left) * Measure.Width;
        local v117 = (Measure.Bottom - Measure.Top) * Measure.Height;
        v.Tall = v116 * 1.25 <= v117;
        v.Wide = v117 * 1.6 <= v116;
        v.Sticker = v.Category == "Sticker";
        v.Beequip = v.Category == "Beequip";

        if Measure.Guessed then
            v108.Guessed = v108.Guessed + 1;
        end;
    end;

    local v118 = (1 / 0);

    for _, v in ipairs(v107) do
        v118 = math.min(v118, v.Amount);
    end;

    local v119 = 0;
    local v120 = nil;
    local v121 = nil;

    for _, v in ipairs(v107) do
        if v.Amount <= v118 and v119 < 3 then
            local v122 = v.Measure.Symmetry - v119 * 0.08;
            v119 = v119 + 1;

            if not v120 or v121 < v122 then
                v121 = v122;
                v120 = v;
            end;
        end;
    end;

    v108.Center = v120.Name;
    local v123 = {};

    for _, v in ipairs(v107) do
        if v ~= v120 then
            table.insert(v123, v);
        end;
    end;

    local math_floor_ret = math.floor(#v123 / 2);
    local math_max_ret = math.max(1, math_floor_ret);
    local math_min_ret = math.min(2, math_max_ret);
    local v124 = {};
    local v125 = {};

    for i = 1, 3 do
        local v126 = i;

        for _, v in ipairs(v123) do
            if #v124 < math_min_ret and not v125[v] then
                local v127 = v126 == 1 and v.Sticker or v126 == 2 and v.Beequip;

                if not v127 then
                    if v126 == 3 then
                        v127 = not v.Tall and not v.Wide;
                    else
                        v127 = false;
                    end;
                end;

                if v127 then
                    v125[v] = true;
                    table.insert(v124, v);
                end;
            end;
        end;
    end;

    local v128 = {};

    for i = 1, 2 do
        local v129 = i;

        for _, v in ipairs(v123) do
            if not v125[v] and (v129 == 1 and (v.Tall or v.Wide) or v129 == 2 and not (v.Tall or v.Wide)) then
                table.insert(v128, v);
            end;
        end;
    end;

    local v130 = #v124 + 1;

    for _, v in ipairs(v128) do
        if v.Amount >= 25 then
            local math_log10_ret = math.log10(v.Amount);
            v.Copies = math.floor(math_log10_ret) + 1;
        end;

        local Copies = v.Copies;
        local math_floor_ret2 = math.floor(Settings.MaxCopies + 0.5);
        v.Copies = math.clamp(Copies, 1, math_floor_ret2);

        if v.Tall then
            v.Copies = math.min(v.Copies, 2);
        end;

        v130 = v130 + v.Copies;
    end;

    while v130 > 14 do
        local v131 = nil;

        for _, v in ipairs(v128) do
            if v.Copies > 1 and (not v131 or v.Copies >= v131.Copies) then
                v131 = v;
            end;
        end;

        if not v131 then
            break;
        end;

        v131.Copies = v131.Copies - 1;
        v130 = v130 - 1;
    end;

    local Spread = Settings.Spread;
    local Tilt = Settings.Tilt;
    local u132 = {};

    local function put(p133, p134, p135, p136, p137, p138) -- Line: 664
        -- upvalues: u132 (copy)
        table.insert(u132, {
            Kind = p133,
            X = p134,
            Y = p135,
            Long = p136,
            Turn = p137,
            Order = p138
        });
    end;

    local v139 = v120.Amount <= 3 and (math.floor(v120.Amount) or 1) or 1;
    local v140 = Settings.CenterSize * 0.86 ^ (v139 - 1);

    for i = 1, v139 do
        local v141 = i - (v139 + 1) / 2;
        local v142 = {
            Kind = v120,
            X = v141 * v140 * 0.62,
            Y = math.abs(v141) * v140 * -0.06,
            Long = v140,
            Turn = v141 * 8,
            Order = 200 - math.abs(v141)
        };
        table.insert(u132, v142);
        local _ = i;
    end;

    for i, v in ipairs(v124) do
        local v143 = i == 1 and 1 or -1;
        local v144 = Spread * 1.2;
        local math_rad_ret = math.rad(142 * v143);
        local v145 = math.sin(math_rad_ret) * v144 * 1.15;
        local v146 = -math.cos(math_rad_ret) * v144;
        local v147;

        if v.Wide then
            v147 = -14 * v143;
        elseif v143 == 1 then
            v147 = Tilt * 0.6;
        else
            v147 = -Tilt;
        end;

        local Key = v.Key;
        local v148 = v;
        local v149 = 7919;

        for i2 = 1, #Key do
            v149 = (v149 * 31 + string.byte(Key, i2)) % 100003;
            local _ = i2;
        end;

        table.insert(u132, {
            Kind = v148,
            X = v145,
            Y = v146,
            Long = v148.Sticker and 1.18 or 1.05,
            Turn = v147 + (v149 % 2001 / 1000 - 1) * 4,
            Order = 400 + i + (v148.Sticker and 5 or 0)
        });
    end;

    local v150 = {};
    local v151 = #v128;

    if v151 == 1 then
        v150[1] = -28;
    elseif v151 > 1 then
        local v152 = u3[math.min(v151, #u3)];

        for i = 1, v151 do
            v150[i] = -v152 / 2 + v152 * (i - 1) / (v151 - 1) + (v151 % 2 == 1 and -8 or 0);
            local _ = i;
        end;
    end;

    table.sort(v150, function(p153, p154) -- Line: 700
        return math.abs(p153) < math.abs(p154);
    end);
    local v155 = 0;

    for i, v in ipairs(v128) do
        local v156 = v150[i];
        local v157 = (v.Tall and 1.1 or 1) * 0.86 ^ (v.Copies - 1);

        local function turnAt(p158) -- Line: 706
            -- upvalues: v (copy), Tilt (copy)
            if not v.Wide then
                local math_rad_ret = math.rad(p158);

                return Tilt * math.sin(math_rad_ret);
            end;

            local v159 = (p158 - 90 + 180) % 360 - 180;

            if v159 > 90 then
                v159 = v159 - 180;
            end;

            if v159 < -90 then
                v159 = v159 + 180;
            end;

            return v159;
        end;

        if v.Wide then
            local v160 = v;

            for i2 = 1, v.Copies do
                local v161 = v156 + (i2 - (v160.Copies + 1) / 2) * 15;
                local math_rad_ret = math.rad(v161);
                local v162 = math.sin(math_rad_ret) * Spread * 1.15;
                local v163 = -math.cos(math_rad_ret) * Spread;
                local v164;

                if v160.Wide then
                    v164 = (v161 - 90 + 180) % 360 - 180;

                    if v164 > 90 then
                        v164 = v164 - 180;
                    end;

                    if v164 < -90 then
                        v164 = v164 + 180;
                    end;
                else
                    local math_rad_ret2 = math.rad(v161);
                    v164 = Tilt * math.sin(math_rad_ret2);
                end;

                table.insert(u132, {
                    Kind = v160,
                    X = v162,
                    Y = v163,
                    Long = v157,
                    Turn = v164,
                    Order = 100 + v163 + i2 * 0.001
                });
                local _ = i2;
            end;
        else
            local math_rad_ret = math.rad(v156);
            local v165 = math.sin(math_rad_ret) * Spread * 1.15;
            local v166 = -math.cos(math_rad_ret) * Spread;
            local Key = v.Key;
            local v167 = v;
            local v168 = 15838;

            for i2 = 1, #Key do
                v168 = (v168 * 31 + string.byte(Key, i2)) % 100003;
                local _ = i2;
            end;

            local Key2 = v167.Key;
            local v169 = 23757;

            for i2 = 1, #Key2 do
                v169 = (v169 * 31 + string.byte(Key2, i2)) % 100003;
                local _ = i2;
            end;

            local v170 = v166 + (v169 % 2001 / 1000 - 1) * 0.04;
            local v171;

            if v167.Wide then
                v171 = (v156 - 90 + 180) % 360 - 180;

                if v171 > 90 then
                    v171 = v171 - 180;
                end;

                if v171 < -90 then
                    v171 = v171 + 180;
                end;
            else
                local math_rad_ret2 = math.rad(v156);
                v171 = Tilt * math.sin(math_rad_ret2);
            end;

            local Key3 = v167.Key;
            local v172 = 7919;

            for i2 = 1, #Key3 do
                v172 = (v172 * 31 + string.byte(Key3, i2)) % 100003;
                local _ = i2;
            end;

            table.insert(u132, {
                Kind = v167,
                X = v165 + (v168 % 2001 / 1000 - 1) * 0.04,
                Y = v170,
                Long = v157,
                Turn = v171 + (v172 % 2001 / 1000 - 1) * 4,
                Order = 100 + v170
            });
            local v173 = v156 >= 0 and -1 or 1;

            for i2 = 2, v167.Copies do
                local v174;

                if i2 >= 3 and v155 < #u4 then
                    v155 = v155 + 1;
                    local v175 = u4[v155];
                    local v176 = Spread * v175[2];
                    local math_rad_ret2 = math.rad(v175[1]);
                    local v177 = math.sin(math_rad_ret2) * v176 * 1.15;
                    local v178 = -math.cos(math_rad_ret2) * v176;
                    local math_rad_ret3 = math.rad(v175[1]);
                    local v179 = Tilt * 0.8 * math.sin(math_rad_ret3);
                    local Key4 = v167.Key;
                    local v180 = i2 * 7919;
                    v174 = i2;

                    for i3 = 1, #Key4 do
                        v180 = (v180 * 31 + string.byte(Key4, i3)) % 100003;
                        local _ = i3;
                    end;

                    table.insert(u132, {
                        Kind = v167,
                        X = v177,
                        Y = v178,
                        Long = v157,
                        Turn = v179 + (v180 % 2001 / 1000 - 1) * 4,
                        Order = 300 + v178
                    });
                else
                    local v181 = v156 + v173 * 17 * (i2 == 2 and 1 or -1);
                    local v182 = Spread * 1.08;
                    local math_rad_ret2 = math.rad(v181);
                    local v183 = math.sin(math_rad_ret2) * v182 * 1.15;
                    local v184 = -math.cos(math_rad_ret2) * v182;
                    local v185;

                    if v167.Wide then
                        v185 = (v181 - 90 + 180) % 360 - 180;

                        if v185 > 90 then
                            v185 = v185 - 180;
                        end;

                        if v185 < -90 then
                            v185 = v185 + 180;
                        end;
                    else
                        local math_rad_ret3 = math.rad(v181);
                        v185 = Tilt * math.sin(math_rad_ret3);
                    end;

                    local Key4 = v167.Key;
                    local v186 = i2 * 7919;
                    v174 = i2;

                    for i3 = 1, #Key4 do
                        v186 = (v186 * 31 + string.byte(Key4, i3)) % 100003;
                        local _ = i3;
                    end;

                    table.insert(u132, {
                        Kind = v167,
                        X = v183,
                        Y = v184,
                        Long = v157,
                        Turn = v185 + (v186 % 2001 / 1000 - 1) * 4 * 2,
                        Order = 100 + v170 - v174 * 0.05
                    });
                end;
            end;
        end;
    end;

    table.sort(u132, function(p187, p188) -- Line: 739
        return p187.Order < p188.Order;
    end);
    local v189 = {};
    local v190 = (-1 / 0);
    local v191 = (-1 / 0);
    local v192 = (1 / 0);
    local v193 = (1 / 0);

    for _, v in ipairs(u132) do
        local Measure = v.Kind.Measure;
        local v194 = v.Long / math.max((Measure.Right - Measure.Left) * Measure.Width, (Measure.Bottom - Measure.Top) * Measure.Height, 1);
        local v195 = ((Measure.Left + Measure.Right) / 2 - 0.5) * Measure.Width * v194;
        local v196 = ((Measure.Top + Measure.Bottom) / 2 - 0.5) * Measure.Height * v194;
        local math_rad_ret = math.rad(v.Turn);
        local math_cos_ret = math.cos(math_rad_ret);
        local math_rad_ret2 = math.rad(v.Turn);
        local math_sin_ret = math.sin(math_rad_ret2);
        local v197 = v.X - (v195 * math_cos_ret - v196 * math_sin_ret);
        local v198 = v.Y - (v195 * math_sin_ret + v196 * math_cos_ret);
        table.insert(v189, {
            Image = v.Kind.Image,
            Name = v.Kind.Name,
            Measure = Measure,
            Category = v.Kind.Category,
            Type = v.Kind.Name,
            X = v197,
            Y = v198,
            W = Measure.Width * v194,
            H = Measure.Height * v194,
            Rotation = v.Turn
        });
        local math_floor_ret2 = math.floor((0 - v.Turn) % 360 / 10);
        local v199 = v197 + math.max(Measure.Reach[math_floor_ret2 % 36 + 1], Measure.Reach[(math_floor_ret2 + 1) % 36 + 1]) * v194;
        v190 = math.max(v190, v199);
        local math_floor_ret3 = math.floor((90 - v.Turn) % 360 / 10);
        local v200 = v198 + math.max(Measure.Reach[math_floor_ret3 % 36 + 1], Measure.Reach[(math_floor_ret3 + 1) % 36 + 1]) * v194;
        v191 = math.max(v191, v200);
        local math_floor_ret4 = math.floor((180 - v.Turn) % 360 / 10);
        local v201 = v197 - math.max(Measure.Reach[math_floor_ret4 % 36 + 1], Measure.Reach[(math_floor_ret4 + 1) % 36 + 1]) * v194;
        v192 = math.min(v192, v201);
        local math_floor_ret5 = math.floor((270 - v.Turn) % 360 / 10);
        local v202 = v198 - math.max(Measure.Reach[math_floor_ret5 % 36 + 1], Measure.Reach[(math_floor_ret5 + 1) % 36 + 1]) * v194;
        v193 = math.min(v193, v202);
    end;

    v108.Drawn = #v189;
    fit(v189, v192, v193, v190, v191, (Settings.StrokeWidth + 0.2) / 100);

    return v189, v108;
end;

local function bakeStroke(p203, p204, p205) -- Line: 779
    local Size = p203.Size;
    local X = Size.X;
    local Y = Size.Y;
    local v206 = p203:ReadPixelsBuffer(Vector2.zero, Size);
    local buffer_create_ret = buffer.create(X * Y);
    local math_ceil_ret = math.ceil(p204 + 1);
    local v207 = {};

    for i = -math_ceil_ret, math_ceil_ret do
        local v208 = i;

        for i2 = -math_ceil_ret, math_ceil_ret do
            local v209 = p204 + 0.5 - math.sqrt(i2 * i2 + v208 * v208);
            local math_clamp_ret = math.clamp(v209, 0, 1);
            local v210;

            if math_clamp_ret > 0 then
                table.insert(v207, i2);
                table.insert(v207, v208);
                local math_floor_ret = math.floor(math_clamp_ret * 255 + 0.5);
                table.insert(v207, math_floor_ret);
                v210 = i2;
            else
                v210 = i2;
            end;
        end;
    end;

    if p204 > 0 then
        for i = 0, Y - 1 do
            local v211 = i * X;
            local v212 = i;

            for i2 = 0, X - 1 do
                local v213 = (v211 + i2) * 4 + 3;
                local v214;

                if buffer.readu8(v206, v213) >= 128 and (i2 == 0 or (v212 == 0 or (i2 == X - 1 or (v212 == Y - 1 or (buffer.readu8(v206, v213 - 4) < 128 or (buffer.readu8(v206, v213 + 4) < 128 or buffer.readu8(v206, v213 - X * 4) < 128))))) or buffer.readu8(v206, v213 + X * 4) < 128) then
                    v214 = i2;

                    for i3 = 1, #v207, 3 do
                        local v215 = v214 + v207[i3];
                        local v216 = v212 + v207[i3 + 1];
                        local v217;

                        if v215 >= 0 and (v216 >= 0 and (v215 < X and v216 < Y)) then
                            local v218 = v216 * X + v215;

                            if v207[i3 + 2] > buffer.readu8(buffer_create_ret, v218) then
                                buffer.writeu8(buffer_create_ret, v218, v207[i3 + 2]);
                                v217 = i3;
                            else
                                v217 = i3;
                            end;
                        else
                            v217 = i3;
                        end;
                    end;
                else
                    v214 = i2;
                end;
            end;
        end;
    end;

    local math_floor_ret = math.floor(p205.R * 255 + 0.5);
    local math_floor_ret2 = math.floor(p205.G * 255 + 0.5);
    local math_floor_ret3 = math.floor(p205.B * 255 + 0.5);
    local v219 = 0;

    for i = 0, X * Y - 1 do
        local v220 = i * 4;
        local buffer_readu8_ret = buffer.readu8(v206, v220 + 3);
        local buffer_readu8_ret2 = buffer.readu8(buffer_create_ret, i);

        if buffer_readu8_ret2 > 0 and buffer_readu8_ret < 255 then
            local v221 = buffer_readu8_ret / 255;
            local v222 = buffer_readu8_ret2 / 255 * (1 - v221);
            local v223 = v221 + v222;
            local v224 = (buffer.readu8(v206, v220) * v221 + math_floor_ret * v222) / v223 + 0.5;
            local math_floor_ret4 = math.floor(v224);
            buffer.writeu8(v206, v220, math_floor_ret4);
            local v225 = (buffer.readu8(v206, v220 + 1) * v221 + math_floor_ret2 * v222) / v223 + 0.5;
            local math_floor_ret5 = math.floor(v225);
            buffer.writeu8(v206, v220 + 1, math_floor_ret5);
            local v226 = (buffer.readu8(v206, v220 + 2) * v221 + math_floor_ret3 * v222) / v223 + 0.5;
            local math_floor_ret6 = math.floor(v226);
            buffer.writeu8(v206, v220 + 2, math_floor_ret6);
            buffer_readu8_ret = math.floor(v223 * 255 + 0.5);
            buffer.writeu8(v206, v220 + 3, buffer_readu8_ret);
        end;

        local v227;

        if buffer_readu8_ret >= 128 then
            v219 = v219 + 1;
            v227 = i;
        else
            v227 = i;
        end;
    end;

    p203:WritePixelsBuffer(Vector2.zero, Size, v206);

    return v219 / (X * Y);
end;

local function strokeTint(p228) -- Line: 860
    -- upvalues: Color3_fromRGB_ret (copy)
    local Rim = p228.Rim;

    if not Rim then
        return Color3.new(1, 1, 1);
    end;

    local Color3_new = Color3.new;
    local v229 = Color3_fromRGB_ret.R * 255 / math.max(Rim[1], 1);
    local math_min_ret = math.min(1, v229);
    local v230 = Color3_fromRGB_ret.G * 255 / math.max(Rim[2], 1);
    local math_min_ret2 = math.min(1, v230);
    local v231 = Color3_fromRGB_ret.B * 255 / math.max(Rim[3], 1);

    return Color3_new(math_min_ret, math_min_ret2, (math.min(1, v231)));
end;

local function picture(p232, p233, p234, p235) -- Line: 872
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p232.Name;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.new(0, p232.X * p233 + p234, 0, p232.Y * p233 + p235);
    ImageLabel.Size = UDim2.new(0, p232.W * p233, 0, p232.H * p233);
    ImageLabel.Rotation = p232.Rotation;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Image = p232.Image;

    return ImageLabel;
end;

local function blank(p236) -- Line: 886
    local Frame = Instance.new("Frame");
    Frame.Name = "ItemClump";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.new(0, p236, 0, p236);

    return Frame;
end;

local function draw(p237, p238, p239, p240, p241, u242, u243) -- Line: 895
    -- upvalues: u1 (copy), measure (copy), AssetService (copy), drawAll (copy), bakeStroke (copy), Color3_fromRGB_ret (copy), strokeTint (copy), picture (copy)
    local v244 = p241 / 100 * p239;
    u242.StrokePixels = v244;
    u242.Pictures = 0;

    if u243 then
        u242.Objects = {};
    end;

    if #p238 == 0 then
        u242.Stroke = "None";

        return;
    end;

    if p240 == "Baked" and not u1.CanBake() then
        u242.BakeRefused = true;
        p240 = "Copies";
    end;

    if p240 == "Baked" then
        local v245 = {};
        local u246 = 0;

        for _, v in ipairs(p238) do
            if not v245[v.Image] then
                v245[v.Image] = true;
                u246 = u246 + 1;
                task.spawn(function() -- Line: 924
                    -- upvalues: measure (ref), v (copy), u246 (ref)
                    measure(v.Image, true);
                    u246 = u246 - 1;
                end);
            end;
        end;

        while u246 > 0 do
            task.wait();
        end;

        local v247 = true;

        for _, v in ipairs(p238) do
            if not v.Measure.Edit then
                v247 = false;
            end;
        end;

        local math_floor_ret = math.floor(p239 * 2 + 0.5);
        local math_min_ret = math.min(1024, math_floor_ret);
        local v248, u249;

        if v247 then
            v248, u249 = pcall(function() -- Line: 938
                -- upvalues: AssetService (ref), math_min_ret (copy)
                return AssetService:CreateEditableImage({
                    Size = Vector2.new(math_min_ret, math_min_ret)
                });
            end);
        else
            v248 = false;
            u249 = nil;
        end;

        if v248 and u249 then
            drawAll(u249, p238, math_min_ret);
            u242.Fill = bakeStroke(u249, p241 / 100 * math_min_ret, Color3_fromRGB_ret);
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "Baked";
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.BorderSizePixel = 0;
            ImageLabel.Size = UDim2.new(1, 0, 1, 0);
            ImageLabel.ImageContent = Content.fromObject(u249);
            ImageLabel.Parent = p237;
            p237.Destroying:Connect(function() -- Line: 952
                -- upvalues: u249 (ref)
                pcall(function() -- Line: 953
                    -- upvalues: u249 (ref)
                    u249:Destroy();
                end);
            end);
            u242.Stroke = "Baked";
            u242.Pictures = 1;

            return;
        end;

        u242.BakeRefused = true;
    end;

    local function keep(p250, p251, p252, p253, p254) -- Line: 962
        -- upvalues: u243 (copy), u242 (copy)
        if not u243 then
            return;
        end;

        local v255 = p250.Index or p251;
        local v256 = u242.Objects[v255];

        if not v256 then
            v256 = {};
            u242.Objects[v255] = v256;
        end;

        table.insert(v256, {
            Label = p252,
            X = p253,
            Y = p254
        });
    end;

    if p240 ~= "None" and v244 > 0 then
        local v257 = {};

        for i, v in ipairs(p238) do
            local v258 = math.max(v.W, v.H) * 0.035 * p239;
            local v259 = v244 / math.max(v258, 0.5);
            local math_ceil_ret = math.ceil(v259);
            local math_clamp_ret = math.clamp(math_ceil_ret, 1, 4);
            local v260 = i;
            local v261 = v;

            for i2 = 1, math_clamp_ret do
                table.insert(v257, {
                    Placement = v261,
                    Order = v260,
                    Number = i2,
                    Out = v244 * i2 / math_clamp_ret
                });
                local _ = i2;
            end;
        end;

        table.sort(v257, function(p262, p263) -- Line: 985
            if p262.Out == p263.Out then
                return p262.Order < p263.Order;
            end;

            return p262.Out > p263.Out;
        end);

        for _, v in ipairs(v257) do
            local Placement = v.Placement;
            local v264 = strokeTint(Placement.Measure);
            local math_ceil_ret = math.ceil(6.283185307179586 * v.Out / 2.5);
            local math_clamp_ret = math.clamp(math_ceil_ret, 8, 12);
            local v265 = v;

            for i = 1, math_clamp_ret do
                local v266 = 6.283185307179586 * (i + v265.Number * 0.5) / math_clamp_ret;
                local v267 = math.cos(v266) * v265.Out;
                local v268 = math.sin(v266) * v265.Out;
                local v269 = picture(Placement, p239, v267, v268);
                v269.Name = "Stroke";
                v269.ImageColor3 = v264;
                v269.Parent = p237;
                keep(Placement, v265.Order, v269, v267, v268);
                u242.Pictures = u242.Pictures + 1;
                local _ = i;
            end;
        end;
    end;

    for i, v in ipairs(p238) do
        local v270 = picture(v, p239, 0, 0);
        v270.Parent = p237;
        keep(v, i, v270, 0, 0);
        u242.Pictures = u242.Pictures + 1;
    end;

    u242.Stroke = (p240 == "None" or v244 <= 0) and "None" or "Copies";
end;

function u1.Make(p271, p272) -- Line: 1015
    -- upvalues: u1 (copy), draw (copy)
    local v273 = p272 or {};
    local v274 = tonumber(v273.Size) or 150;
    local math_max_ret = math.max(8, v274);
    local v275, v276 = u1.Layout(p271, v273.Settings);
    local Frame = Instance.new("Frame");
    Frame.Name = "ItemClump";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.new(0, math_max_ret, 0, math_max_ret);
    draw(Frame, v275, math_max_ret, v273.Stroke or "Baked", v276.Settings.StrokeWidth, v276);

    return Frame, v276;
end;

local HttpService = game:GetService("HttpService");

local function real(p277, p278, p279) -- Line: 1069
    local v280;

    if type(p277) == "number" and (p277 == p277 and p278 <= p277) then
        v280 = p277 <= p279;
    else
        v280 = false;
    end;

    return v280;
end;

local function word(p281, p282) -- Line: 1073
    local v283;

    if type(p281) == "string" and (#p281 >= 1 and #p281 <= p282) then
        v283 = not string.find(p281, "%c");
    else
        v283 = false;
    end;

    return v283;
end;

local function whole(p284) -- Line: 1077
    return math.floor(p284 + 0.5);
end;

local u285 = {};

local function imageOf(p286) -- Line: 1083
    -- upvalues: u285 (copy), ReplicatedStorage (copy)
    if type(p286.Image) == "string" then
        return p286.Image;
    end;

    if type(p286.Category) ~= "string" then
        return nil;
    end;

    local v287 = p286.Category .. "/" .. tostring(p286.Type);
    local v288 = u285[v287];

    if v288 == nil then
        local u289 = {
            Amount = 1,
            Category = p286.Category,
            Type = p286.Type
        };
        local v290;

        if type(u289.Image) == "string" then
            v290 = u289.Image;
        else
            local v291;
            v291, v290 = pcall(function() -- Line: 496
                -- upvalues: ReplicatedStorage (ref), u289 (copy)
                return require(ReplicatedStorage.ItemPackages).Icon(u289);
            end);

            if not (v291 and (type(v290) == "string" and v290 ~= "")) then
                v290 = nil;
            end;
        end;

        v288 = v290 or false;
        u285[v287] = v288;
    end;

    return v288 or nil;
end;

function u1.TagProblem(p292) -- Line: 1095
    if type(p292) ~= "string" or p292 == "" then
        return "A bundle needs a tag";
    end;

    if #p292 > 40 then
        return "A tag is " .. 40 .. " characters at most";
    end;

    return not string.match(p292, "^[%w_%-]+$") and "A tag is letters, numbers, - and _ only, with no spaces" or nil;
end;

function u1.Placement(p293) -- Line: 1103
    -- upvalues: imageOf (copy), measure (copy)
    if type(p293) ~= "table" then
        return nil;
    end;

    local v294 = imageOf(p293);

    if not v294 then
        return nil;
    end;

    local v295 = measure(v294);
    local math_max_ret = math.max(v295.Width, v295.Height, 1);
    local v296 = tonumber(p293.Size) or 0.3;

    return {
        Image = v294,
        Name = tostring(p293.Type or "Picture"),
        Measure = v295,
        Category = p293.Category,
        Type = p293.Type,
        X = tonumber(p293.X) or 0.5,
        Y = tonumber(p293.Y) or 0.5,
        W = v296 * v295.Width / math_max_ret,
        H = v296 * v295.Height / math_max_ret,
        Rotation = tonumber(p293.Turn) or 0
    };
end;

local function pictureOf(p297) -- Line: 1121
    -- upvalues: imageOf (copy)
    local v298 = {
        X = p297.X,
        Y = p297.Y,
        Size = math.max(p297.W, p297.H),
        Turn = p297.Rotation
    };

    if type(p297.Category) ~= "string" or (type(p297.Type) ~= "string" or (p297.Type == "" or imageOf({
        Category = p297.Category,
        Type = p297.Type
    }) ~= p297.Image)) then
        v298.Image = p297.Image;

        return v298;
    end;

    local Type = p297.Type;
    v298.Category = p297.Category;
    v298.Type = Type;

    return v298;
end;

function u1.Arrange(p299, p300) -- Line: 1133
    -- upvalues: u1 (copy), pictureOf (copy)
    local v301, v302 = u1.Layout(p299, p300);
    local v303 = {
        Pictures = {}
    };

    for _, v in ipairs(v301) do
        local Pictures = v303.Pictures;
        local v304 = pictureOf(v);
        table.insert(Pictures, v304);
    end;

    return v303, v302;
end;

function u1.Fit(p305, p306) -- Line: 1144
    -- upvalues: u1 (copy)
    local Settings = u1.GetSettings(p306);
    local Stroke = p305.Stroke;
    local v307 = u1.SETTINGS[1];
    local v308;

    if type(Stroke) == "number" and (Stroke == Stroke and v307.Min <= Stroke) then
        v308 = Stroke <= v307.Max;
    else
        v308 = false;
    end;

    local v309 = v308 and p305.Stroke or Settings.StrokeWidth;
    local v310 = (-1 / 0);
    local v311 = (-1 / 0);
    local v312 = (1 / 0);
    local v313 = (1 / 0);

    for _, v in ipairs(p305.Pictures) do
        local v314 = u1.Placement(v);

        if v314 then
            local Measure = v314.Measure;
            local v315 = v314.W / math.max(Measure.Width, 1);
            local X = v314.X;
            local math_floor_ret = math.floor((0 - v314.Rotation) % 360 / 10);
            local v316 = X + math.max(Measure.Reach[math_floor_ret % 36 + 1], Measure.Reach[(math_floor_ret + 1) % 36 + 1]) * v315;
            v310 = math.max(v310, v316);
            local Y = v314.Y;
            local math_floor_ret2 = math.floor((90 - v314.Rotation) % 360 / 10);
            local v317 = Y + math.max(Measure.Reach[math_floor_ret2 % 36 + 1], Measure.Reach[(math_floor_ret2 + 1) % 36 + 1]) * v315;
            v311 = math.max(v311, v317);
            local X2 = v314.X;
            local math_floor_ret3 = math.floor((180 - v314.Rotation) % 360 / 10);
            local v318 = X2 - math.max(Measure.Reach[math_floor_ret3 % 36 + 1], Measure.Reach[(math_floor_ret3 + 1) % 36 + 1]) * v315;
            v312 = math.min(v312, v318);
            local Y2 = v314.Y;
            local math_floor_ret4 = math.floor((270 - v314.Rotation) % 360 / 10);
            local v319 = Y2 - math.max(Measure.Reach[math_floor_ret4 % 36 + 1], Measure.Reach[(math_floor_ret4 + 1) % 36 + 1]) * v315;
            v313 = math.min(v313, v319);
        end;
    end;

    if v310 < v312 then
        return p305;
    end;

    local v320 = (1 - (v309 + 0.2) / 100 * 2) / math.max(v310 - v312, v311 - v313, 0.0001);
    local v321 = (v312 + v310) / 2;
    local v322 = (v313 + v311) / 2;

    for _, v in ipairs(p305.Pictures) do
        v.X = 0.5 + (v.X - v321) * v320;
        v.Y = 0.5 + (v.Y - v322) * v320;
        v.Size = v.Size * v320;
    end;

    return p305;
end;

function u1.Encode(p323) -- Line: 1173
    -- upvalues: u1 (copy), HttpService (copy)
    local v324 = {
        V = 1,
        P = {}
    };
    local Stroke = p323.Stroke;
    local v325 = u1.SETTINGS[1];
    local v326;

    if type(Stroke) == "number" and (Stroke == Stroke and v325.Min <= Stroke) then
        v326 = Stroke <= v325.Max;
    else
        v326 = false;
    end;

    if v326 then
        v324.S = math.floor(p323.Stroke * 100 + 0.5);
    end;

    for _, v in ipairs(p323.Pictures) do
        local v327 = {
            X = math.floor(v.X * 10000 + 0.5),
            Y = math.floor(v.Y * 10000 + 0.5),
            S = math.floor(v.Size * 10000 + 0.5),
            R = math.floor(v.Turn * 10 + 0.5)
        };

        if type(v.Image) == "string" then
            v327.I = v.Image;
        else
            local Type = v.Type;
            v327.C = v.Category;
            v327.T = Type;
        end;

        table.insert(v324.P, v327);
    end;

    return HttpService:JSONEncode(v324);
end;

function u1.Decode(u328) -- Line: 1191
    -- upvalues: HttpService (copy), u1 (copy)
    if type(u328) ~= "string" then
        return nil, "Not text";
    end;

    if #u328 > 6000 then
        return nil, "The text is longer than " .. 6000 .. " characters";
    end;

    local success, result = pcall(function() -- Line: 1196
        -- upvalues: HttpService (ref), u328 (copy)
        return HttpService:JSONDecode(u328);
    end);

    if not success or type(result) ~= "table" then
        return nil, "That isn\'t a bundle\'s text";
    end;

    if result.V ~= 1 then
        return nil, "That text is from another version of the Bundle Editor";
    end;

    if type(result.P) ~= "table" or #result.P == 0 then
        return nil, "There are no pictures in it";
    end;

    if #result.P > 40 then
        return nil, "A bundle is " .. 40 .. " pictures at most";
    end;

    local v329 = {
        Pictures = {}
    };

    if result.S ~= nil then
        local v330 = u1.SETTINGS[1];
        local S = result.S;
        local v331 = v330.Min * 100;
        local v332 = v330.Max * 100;
        local v333;

        if type(S) == "number" and (S == S and v331 <= S) then
            v333 = S <= v332;
        else
            v333 = false;
        end;

        if not v333 then
            return nil, "Its stroke isn\'t a width from " .. v330.Min .. " to " .. v330.Max;
        end;

        v329.Stroke = result.S / 100;
    end;

    for i, v in ipairs(result.P) do
        if type(v) ~= "table" then
            return nil, "Picture " .. i .. " isn\'t a picture";
        end;

        local X = v.X;
        local v334;

        if type(X) == "number" and (X == X and X >= -10000) then
            v334 = X <= 20000;
        else
            v334 = false;
        end;

        if not v334 then
            return nil, "Picture " .. i .. " has no place";
        end;

        local Y = v.Y;
        local v335;

        if type(Y) == "number" and (Y == Y and Y >= -10000) then
            v335 = Y <= 20000;
        else
            v335 = false;
        end;

        if not v335 then
            return nil, "Picture " .. i .. " has no place";
        end;

        local S = v.S;
        local v336;

        if type(S) == "number" and (S == S and S >= 50) then
            v336 = S <= 30000;
        else
            v336 = false;
        end;

        if not v336 then
            return nil, "Picture " .. i .. " has no size";
        end;

        local R = v.R;
        local v337;

        if type(R) == "number" and (R == R and R >= -3600) then
            v337 = R <= 3600;
        else
            v337 = false;
        end;

        if not v337 then
            return nil, "Picture " .. i .. " has no turn";
        end;

        local v338 = {
            X = v.X / 10000,
            Y = v.Y / 10000,
            Size = v.S / 10000,
            Turn = v.R / 10
        };

        if v.I == nil then
            local C = v.C;
            local v339;

            if type(C) == "string" and (#C >= 1 and #C <= 40) then
                v339 = not string.find(C, "%c");
            else
                v339 = false;
            end;

            if not v339 then
                return nil, "Picture " .. i .. " names no item";
            end;

            local T = v.T;
            local v340;

            if type(T) == "string" and (#T >= 1 and #T <= 60) then
                v340 = not string.find(T, "%c");
            else
                v340 = false;
            end;

            if not v340 then
                return nil, "Picture " .. i .. " names no item";
            end;

            local T2 = v.T;
            v338.Category = v.C;
            v338.Type = T2;
        else
            local I = v.I;
            local v341;

            if type(I) == "string" and (#I >= 1 and #I <= 40) then
                v341 = not string.find(I, "%c");
            else
                v341 = false;
            end;

            if not (v341 and string.match(v.I, "^rbxassetid://%d+$")) then
                return nil, "Picture " .. i .. " isn\'t a picture\'s id";
            end;

            v338.Image = v.I;
        end;

        table.insert(v329.Pictures, v338);
    end;

    return v329;
end;

function u1.Draw(p342, p343) -- Line: 1227
    -- upvalues: u1 (copy), draw (copy)
    local v344 = p343 or {};

    if type(p342) == "string" then
        local v345;
        p342, v345 = u1.Decode(p342);

        if not p342 then
            return nil, v345;
        end;
    end;

    if type(p342) ~= "table" or type(p342.Pictures) ~= "table" then
        return nil, "Not a bundle";
    end;

    local v346 = tonumber(v344.Size) or 150;
    local math_max_ret = math.max(8, v346);
    local Settings = u1.GetSettings(v344.Settings);
    local Stroke = p342.Stroke;
    local v347 = u1.SETTINGS[1];
    local v348;

    if type(Stroke) == "number" and (Stroke == Stroke and v347.Min <= Stroke) then
        v348 = Stroke <= v347.Max;
    else
        v348 = false;
    end;

    local v349 = v348 and p342.Stroke or Settings.StrokeWidth;
    local v350 = {};
    local v351 = 0;

    for i, v in ipairs(p342.Pictures) do
        local v352 = u1.Placement(v);

        if v352 then
            v352.Index = i;
            table.insert(v350, v352);
        else
            v351 = v351 + 1;
        end;
    end;

    local v353 = {
        Drawn = #v350,
        Missing = v351,
        Settings = Settings,
        StrokeWidth = v349
    };
    local Frame = Instance.new("Frame");
    Frame.Name = "ItemClump";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.new(0, math_max_ret, 0, math_max_ret);
    draw(Frame, v350, math_max_ret, v344.Stroke or "Baked", v349, v353, v344.Track);

    return Frame, v353;
end;

local u354 = nil;

function u1.PlaceBundles() -- Line: 1276
    -- upvalues: u354 (ref)
    if u354 == nil then
        u354 = false;
        local Bundles = script:FindFirstChild("Bundles");

        if Bundles then
            local success, result = pcall(require, Bundles);

            if success and type(result) == "table" then
                u354 = result;
            else
                warn("[ItemClump] The place file\'s bundles (ItemClump." .. "Bundles" .. ") could not be read, so none of them is shown: " .. (success and "it does not return a list" or tostring(result)));
            end;
        end;
    end;

    return u354 or {};
end;

function u1.TextOf(p355) -- Line: 1294
    -- upvalues: ReplicatedStorage (copy), u1 (copy)
    if type(p355) ~= "string" then
        return nil;
    end;

    local ItemClumpBundles = ReplicatedStorage:FindFirstChild("ItemClumpBundles");

    if ItemClumpBundles then
        ItemClumpBundles = ItemClumpBundles:FindFirstChild(p355);
    end;

    if ItemClumpBundles and (ItemClumpBundles:IsA("StringValue") and ItemClumpBundles.Value ~= "") then
        return ItemClumpBundles.Value;
    end;

    local v356 = u1.PlaceBundles()[p355];

    return type(v356) == "string" and v356 and v356 or nil;
end;

function u1.Tags() -- Line: 1304
    -- upvalues: ReplicatedStorage (copy), u1 (copy)
    local ItemClumpBundles = ReplicatedStorage:FindFirstChild("ItemClumpBundles");
    local v357 = {};
    local v358 = {};

    for _, v in ipairs(ItemClumpBundles and ItemClumpBundles:GetChildren() or {}) do
        if v:IsA("StringValue") and not v357[v.Name] then
            v357[v.Name] = true;
            table.insert(v358, v.Name);
        end;
    end;

    for i, v in pairs(u1.PlaceBundles()) do
        if type(i) == "string" and (type(v) == "string" and not v357[i]) then
            v357[i] = true;
            table.insert(v358, i);
        end;
    end;

    table.sort(v358);

    return v358;
end;

function u1.FromTag(p359, p360) -- Line: 1324
    -- upvalues: u1 (copy)
    local v361 = u1.TextOf(p359);

    if v361 then
        return u1.Draw(v361, p360);
    end;

    return nil, "There is no bundle with the tag \"" .. tostring(p359) .. "\"";
end;

function u1.Show(u362, u363, p364) -- Line: 1332
    -- upvalues: u1 (copy), ReplicatedStorage (copy)
    local u365 = p364 or {};
    local u366 = false;
    local u367 = 0;
    local u368 = nil;
    local u369 = {};
    local u370 = nil;

    local function redraw() -- Line: 1345
        -- upvalues: u367 (ref), u366 (ref), u362 (copy), u365 (ref), u1 (ref), u363 (copy), u368 (ref)
        u367 = u367 + 1;
        local u371 = u367;
        task.defer(function() -- Line: 1348
            -- upvalues: u366 (ref), u371 (copy), u367 (ref), u362 (ref), u365 (ref), u1 (ref), u363 (ref), u368 (ref)
            if u366 or u371 ~= u367 then
                return;
            end;

            local AbsoluteSize = u362.AbsoluteSize;
            local v372 = tonumber(u365.Size);

            if not v372 then
                local math_min_ret = math.min(AbsoluteSize.X, AbsoluteSize.Y);
                v372 = math.floor(math_min_ret);
            end;

            local v373;

            if v372 >= 8 then
                local table_clone_ret = table.clone(u365);
                table_clone_ret.Size = v372;
                v373 = u1.FromTag(u363, table_clone_ret);
            else
                v373 = nil;
            end;

            if u366 or u371 ~= u367 then
                if v373 then
                    v373:Destroy();
                end;

                return;
            end;

            if u368 then
                u368:Destroy();
            end;

            u368 = v373;

            if v373 then
                v373.AnchorPoint = Vector2.new(0.5, 0.5);
                v373.Position = UDim2.new(0.5, 0, 0.5, 0);
                v373.Parent = u362;
            end;
        end);
    end;

    local function hook(p374) -- Line: 1372
        -- upvalues: u370 (ref), redraw (copy)
        if u370 then
            u370:Disconnect();
        end;

        u370 = nil;

        if p374 and p374:IsA("StringValue") then
            u370 = p374:GetPropertyChangedSignal("Value"):Connect(redraw);
        end;
    end;

    local function watch(u375) -- Line: 1380
        -- upvalues: u369 (copy), u363 (copy), u370 (ref), redraw (copy), u367 (ref), u366 (ref), u362 (copy), u365 (ref), u1 (ref), u368 (ref)
        table.insert(u369, u375.ChildAdded:Connect(function(p376) -- Line: 1381
            -- upvalues: u363 (ref), u370 (ref), redraw (ref), u367 (ref), u366 (ref), u362 (ref), u365 (ref), u1 (ref), u368 (ref)
            if p376.Name == u363 then
                if u370 then
                    u370:Disconnect();
                end;

                u370 = nil;

                if p376 and p376:IsA("StringValue") then
                    u370 = p376:GetPropertyChangedSignal("Value"):Connect(redraw);
                end;

                u367 = u367 + 1;
                local u377 = u367;
                task.defer(function() -- Line: 1348
                    -- upvalues: u366 (ref), u377 (copy), u367 (ref), u362 (ref), u365 (ref), u1 (ref), u363 (ref), u368 (ref)
                    if u366 or u377 ~= u367 then
                        return;
                    end;

                    local AbsoluteSize = u362.AbsoluteSize;
                    local v378 = tonumber(u365.Size);

                    if not v378 then
                        local math_min_ret = math.min(AbsoluteSize.X, AbsoluteSize.Y);
                        v378 = math.floor(math_min_ret);
                    end;

                    local v379;

                    if v378 >= 8 then
                        local table_clone_ret = table.clone(u365);
                        table_clone_ret.Size = v378;
                        v379 = u1.FromTag(u363, table_clone_ret);
                    else
                        v379 = nil;
                    end;

                    if u366 or u377 ~= u367 then
                        if v379 then
                            v379:Destroy();
                        end;

                        return;
                    end;

                    if u368 then
                        u368:Destroy();
                    end;

                    u368 = v379;

                    if v379 then
                        v379.AnchorPoint = Vector2.new(0.5, 0.5);
                        v379.Position = UDim2.new(0.5, 0, 0.5, 0);
                        v379.Parent = u362;
                    end;
                end);
            end;
        end));
        table.insert(u369, u375.ChildRemoved:Connect(function(p380) -- Line: 1387
            -- upvalues: u363 (ref), u375 (copy), u370 (ref), redraw (ref), u367 (ref), u366 (ref), u362 (ref), u365 (ref), u1 (ref), u368 (ref)
            if p380.Name == u363 then
                local v381 = u375:FindFirstChild(u363);

                if u370 then
                    u370:Disconnect();
                end;

                u370 = nil;

                if v381 and v381:IsA("StringValue") then
                    u370 = v381:GetPropertyChangedSignal("Value"):Connect(redraw);
                end;

                u367 = u367 + 1;
                local u382 = u367;
                task.defer(function() -- Line: 1348
                    -- upvalues: u366 (ref), u382 (copy), u367 (ref), u362 (ref), u365 (ref), u1 (ref), u363 (ref), u368 (ref)
                    if u366 or u382 ~= u367 then
                        return;
                    end;

                    local AbsoluteSize = u362.AbsoluteSize;
                    local v383 = tonumber(u365.Size);

                    if not v383 then
                        local math_min_ret = math.min(AbsoluteSize.X, AbsoluteSize.Y);
                        v383 = math.floor(math_min_ret);
                    end;

                    local v384;

                    if v383 >= 8 then
                        local table_clone_ret = table.clone(u365);
                        table_clone_ret.Size = v383;
                        v384 = u1.FromTag(u363, table_clone_ret);
                    else
                        v384 = nil;
                    end;

                    if u366 or u382 ~= u367 then
                        if v384 then
                            v384:Destroy();
                        end;

                        return;
                    end;

                    if u368 then
                        u368:Destroy();
                    end;

                    u368 = v384;

                    if v384 then
                        v384.AnchorPoint = Vector2.new(0.5, 0.5);
                        v384.Position = UDim2.new(0.5, 0, 0.5, 0);
                        v384.Parent = u362;
                    end;
                end);
            end;
        end));
        local v385 = u375:FindFirstChild(u363);

        if u370 then
            u370:Disconnect();
        end;

        u370 = nil;

        if v385 and v385:IsA("StringValue") then
            u370 = v385:GetPropertyChangedSignal("Value"):Connect(redraw);
        end;
    end;

    local function stop() -- Line: 1396
        -- upvalues: u366 (ref), u369 (copy), u370 (ref), u368 (ref)
        if u366 then
            return;
        end;

        u366 = true;

        for _, v in ipairs(u369) do
            v:Disconnect();
        end;

        if u370 then
            u370:Disconnect();
        end;

        if u368 then
            u368:Destroy();
        end;

        u368 = nil;
    end;

    local ItemClumpBundles = ReplicatedStorage:FindFirstChild("ItemClumpBundles");

    if ItemClumpBundles then
        watch(ItemClumpBundles);
    else
        table.insert(u369, ReplicatedStorage.ChildAdded:Connect(function(p386) -- Line: 1411
            -- upvalues: ItemClumpBundles (ref), watch (copy), u367 (ref), u366 (ref), u362 (copy), u365 (ref), u1 (ref), u363 (copy), u368 (ref)
            if p386.Name == "ItemClumpBundles" and not ItemClumpBundles then
                ItemClumpBundles = p386;
                watch(p386);
                u367 = u367 + 1;
                local u387 = u367;
                task.defer(function() -- Line: 1348
                    -- upvalues: u366 (ref), u387 (copy), u367 (ref), u362 (ref), u365 (ref), u1 (ref), u363 (ref), u368 (ref)
                    if u366 or u387 ~= u367 then
                        return;
                    end;

                    local AbsoluteSize = u362.AbsoluteSize;
                    local v388 = tonumber(u365.Size);

                    if not v388 then
                        local math_min_ret = math.min(AbsoluteSize.X, AbsoluteSize.Y);
                        v388 = math.floor(math_min_ret);
                    end;

                    local v389;

                    if v388 >= 8 then
                        local table_clone_ret = table.clone(u365);
                        table_clone_ret.Size = v388;
                        v389 = u1.FromTag(u363, table_clone_ret);
                    else
                        v389 = nil;
                    end;

                    if u366 or u387 ~= u367 then
                        if v389 then
                            v389:Destroy();
                        end;

                        return;
                    end;

                    if u368 then
                        u368:Destroy();
                    end;

                    u368 = v389;

                    if v389 then
                        v389.AnchorPoint = Vector2.new(0.5, 0.5);
                        v389.Position = UDim2.new(0.5, 0, 0.5, 0);
                        v389.Parent = u362;
                    end;
                end);
            end;
        end));
    end;

    if not tonumber(u365.Size) then
        local PropertyChangedSignal = u362:GetPropertyChangedSignal("AbsoluteSize");
        table.insert(u369, PropertyChangedSignal:Connect(redraw));
    end;

    table.insert(u369, u362.Destroying:Connect(stop));
    u367 = u367 + 1;
    local u390 = u367;
    task.defer(function() -- Line: 1348
        -- upvalues: u366 (ref), u390 (copy), u367 (ref), u362 (copy), u365 (ref), u1 (ref), u363 (copy), u368 (ref)
        if u366 or u390 ~= u367 then
            return;
        end;

        local AbsoluteSize = u362.AbsoluteSize;
        local v391 = tonumber(u365.Size);

        if not v391 then
            local math_min_ret = math.min(AbsoluteSize.X, AbsoluteSize.Y);
            v391 = math.floor(math_min_ret);
        end;

        local v392;

        if v391 >= 8 then
            local table_clone_ret = table.clone(u365);
            table_clone_ret.Size = v391;
            v392 = u1.FromTag(u363, table_clone_ret);
        else
            v392 = nil;
        end;

        if u366 or u390 ~= u367 then
            if v392 then
                v392:Destroy();
            end;

            return;
        end;

        if u368 then
            u368:Destroy();
        end;

        u368 = v392;

        if v392 then
            v392.AnchorPoint = Vector2.new(0.5, 0.5);
            v392.Position = UDim2.new(0.5, 0, 0.5, 0);
            v392.Parent = u362;
        end;
    end);

    return stop;
end;

return u1;