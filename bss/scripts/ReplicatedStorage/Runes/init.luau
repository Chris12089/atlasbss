-- Decompiled with Potassium's decompiler.

local u1 = {};
local script_Config = require(script.Config);
local HiveCombos = require(game.ReplicatedStorage.HiveCombos);
u1.Enabled = true;
u1.Config = script_Config;
local u2 = { { 0, 2 }, { 0, -2 }, { 1, 1 }, { 1, -1 }, { -1, 1 }, { -1, -1 } };

local function makeShape(p3) -- Line: 108
    if #p3 <= 0 then
        return nil;
    end;

    local v4 = (1 / 0);
    local v5 = (1 / 0);

    for _, v in ipairs(p3) do
        v4 = math.min(v4, v[1]);
        v5 = math.min(v5, v[2]);
    end;

    local v6 = {};

    for i, v in ipairs(p3) do
        v6[i] = { v[1] - v4, v[2] - v5 };
    end;

    table.sort(v6, function(p7, p8) -- Line: 128
        if p7[1] == p8[1] then
            return p7[2] < p8[2];
        end;

        return p7[1] < p8[1];
    end);
    local v9 = {};

    for i, v in ipairs(v6) do
        v9[i] = v[1] .. ":" .. v[2];
    end;

    return {
        Key = table.concat(v9, ","),
        Steps = v6
    };
end;

function u1.ShapeFromSlots(p10) -- Line: 147
    -- upvalues: HiveCombos (copy), makeShape (copy)
    if type(p10) ~= "table" then
        return nil;
    end;

    local v11 = {};

    for i, v in ipairs(p10) do
        if type(v) ~= "table" or (type(v[1]) ~= "number" or type(v[2]) ~= "number") then
            return nil;
        end;

        v11[i] = { v[1], HiveCombos.GetSlotHeight(v[1], v[2]) };
    end;

    return makeShape(v11);
end;

function u1.ShapeFromKey(p12) -- Line: 169
    -- upvalues: makeShape (copy)
    if type(p12) ~= "string" then
        return nil;
    end;

    local v13 = {};

    for i in string.gmatch(p12, "[^,]+") do
        local string_match_ret, v14 = string.match(i, "^%s*(%d+):(%d+)%s*$");

        if not string_match_ret then
            return nil;
        end;

        local v15 = { tonumber(string_match_ret), (tonumber(v14)) };
        table.insert(v13, v15);
    end;

    return makeShape(v13);
end;

function u1.ShapeOfCombo(p16) -- Line: 188
    -- upvalues: HiveCombos (copy), u1 (copy)
    local v17 = HiveCombos.Get(p16);

    if v17 then
        return u1.ShapeFromSlots(v17.Slots);
    end;

    return nil;
end;

function u1.FindShapeProblem(p18) -- Line: 200
    -- upvalues: u2 (copy), HiveCombos (copy)
    if type(p18) ~= "table" or type(p18.Steps) ~= "table" then
        return "it isn\'t a shape";
    end;

    local Steps = p18.Steps;

    if #Steps < 3 then
        return "it has fewer than 3 slots (no Hive Combo is that small)";
    end;

    local v19 = {};
    local v20 = nil;

    for i, v in ipairs(Steps) do
        local v21 = v[1] * 1000 + v[2];

        if v19[v21] then
            return "slot " .. i .. " is written twice";
        end;

        v19[v21] = true;
        local v22 = (v[1] + v[2]) % 2 == 1;

        if v20 == nil then
            v20 = v22;
        elseif v20 ~= v22 then
            return "slot " .. i .. " isn\'t where a hive slot can be";
        end;
    end;

    local v23 = {
        [Steps[1][1] * 1000 + Steps[1][2]] = true
    };
    local v24 = { Steps[1] };
    local v25 = 0;

    while #v24 > 0 do
        local table_remove_ret = table.remove(v24);
        v25 = v25 + 1;

        for _, v in ipairs(u2) do
            local v26 = table_remove_ret[1] + v[1];
            local v27 = table_remove_ret[2] + v[2];
            local v28 = v26 * 1000 + v27;

            if v26 >= 0 and (v27 >= 0 and (v19[v28] and not v23[v28])) then
                v23[v28] = true;
                table.insert(v24, { v26, v27 });
            end;
        end;
    end;

    if v25 < #Steps then
        return "its slots don\'t all touch";
    end;

    local HiveSize, v29 = HiveCombos.GetHiveSize();
    local v30 = 0;
    local v31 = 0;

    for _, v in ipairs(Steps) do
        v30 = math.max(v30, v[1]);
        v31 = math.max(v31, v[2]);
    end;

    return HiveSize < v30 + 1 and "it is wider than a hive" or (v29 * 2 - 1 < v31 and "it is taller than a hive" or nil);
end;

function u1.FindCombo(p32, p33) -- Line: 266
    -- upvalues: u1 (copy)
    if type(p32) ~= "table" or type(p33) ~= "string" then
        return nil;
    end;

    for _, v in ipairs(p32) do
        if type(v) == "table" then
            local v34 = u1.ShapeFromSlots(v.Slots);

            if v34 and v34.Key == p33 then
                return v;
            end;
        end;
    end;

    return nil;
end;

function u1.GetCombosOfShape(p35) -- Line: 293
    -- upvalues: HiveCombos (copy), u1 (copy)
    local v36 = {};

    for _, v in ipairs(HiveCombos.GetAll()) do
        local v37 = u1.ShapeFromSlots(v.Slots);

        if v37 and v37.Key == p35 then
            table.insert(v36, v);
        end;
    end;

    return v36;
end;

local function clean(p38) -- Line: 314
    return string.gsub(string.lower((tostring(p38))), "[^%a%d]", "");
end;

local function lettersApart(p39, p40) -- Line: 320
    local string_len_ret = string.len(p39);
    local string_len_ret2 = string.len(p40);

    if string_len_ret == 0 then
        return string_len_ret2;
    end;

    if string_len_ret2 == 0 then
        return string_len_ret;
    end;

    local v41 = {};
    local v42 = nil;

    for i = 0, string_len_ret2 do
        v41[i] = i;
        local _ = i;
    end;

    for i = 1, string_len_ret do
        local string_byte_ret = string.byte(p39, i);
        local v43 = i;
        local v44 = { i };

        for i2 = 1, string_len_ret2 do
            local string_byte_ret2 = string.byte(p40, i2);
            local math_min_ret = math.min(v41[i2] + 1, v44[i2 - 1] + 1, v41[i2 - 1] + (string_byte_ret == string_byte_ret2 and 0 or 1));

            if v42 and (i2 > 1 and (string_byte_ret == string.byte(p40, i2 - 1) and string.byte(p39, v43 - 1) == string_byte_ret2)) then
                math_min_ret = math.min(math_min_ret, v42[i2 - 2] + 1);
            end;

            v44[i2] = math_min_ret;
            local _ = i2;
        end;

        v42 = v41;
        v41 = v44;
    end;

    return v41[string_len_ret2];
end;

local function nearest(p45, p46) -- Line: 363
    -- upvalues: lettersApart (copy)
    local v47 = p46[p45];

    if v47 ~= nil then
        return v47, false;
    end;

    local string_len_ret = string.len(p45);

    if string_len_ret < 4 then
        return nil;
    end;

    local v48 = (1 / 0);
    local v49 = nil;
    local v50 = false;

    for i, v in pairs(p46) do
        local v51 = lettersApart(p45, i);

        if v51 < v48 then
            v49 = v;
            v48 = v51;
            v50 = false;
        elseif v51 == v48 and v ~= v49 then
            v50 = true;
        end;
    end;

    if v49 == nil or (v48 > (string_len_ret >= 8 and 2 or 1) or v50) then
        return nil;
    end;

    return v49, true;
end;

local u52 = {
    id = "ID",
    runeid = "ID",
    rune = "ID",
    anomaly = "Anomaly",
    fieldanomaly = "Anomaly",
    field = "Anomaly",
    event = "Anomaly",
    cooldown = "Cooldown",
    cooldownseconds = "Cooldown",
    cd = "Cooldown",
    cooldownminutes = "CooldownMinutes",
    cooldownhours = "CooldownHours",
    shapes = "Shapes",
    shape = "Shapes",
    potentialshapes = "Shapes",
    shapepool = "Shapes"
};
local u53 = nil;

function u1.FindField(p54) -- Line: 410
    -- upvalues: u53 (ref), script_Config (copy), nearest (copy)
    if type(p54) ~= "string" then
        return nil;
    end;

    if not u53 then
        u53 = {};

        for i, v in pairs(script_Config.ANOMALIES) do
            u53[string.gsub(string.lower((tostring(i))), "[^%a%d]", "")] = i;
            local string_gsub_ret = string.gsub(i, "%s*[Ff]ield%s*$", "");
            u53[string.gsub(string.lower((tostring(string_gsub_ret))), "[^%a%d]", "")] = i;
            u53[string.gsub(string.lower((tostring(v))), "[^%a%d]", "")] = i;
            local v55 = i;

            for _, v2 in ipairs(script_Config.ANOMALY_NAMES[i] or {}) do
                u53[string.gsub(string.lower((tostring(v2))), "[^%a%d]", "")] = v55;
            end;
        end;
    end;

    return nearest(string.gsub(string.lower((tostring(p54))), "[^%a%d]", ""), u53);
end;

function u1.ShapeFromText(p56) -- Line: 435
    -- upvalues: u1 (copy), HiveCombos (copy)
    if type(p56) ~= "string" then
        return nil;
    end;

    local v57 = u1.ShapeFromKey((string.gsub(p56, "%s", "")));

    if v57 then
        return v57;
    end;

    local string_lower_ret = string.lower((string.gsub(p56, "^%s*(.-)%s*$", "%1")));

    if string_lower_ret == "" then
        return nil;
    end;

    for _, v in ipairs(HiveCombos.GetAll()) do
        if string.lower(v.Name) == string_lower_ret or type(v.DisplayName) == "string" and string.lower(v.DisplayName) == string_lower_ret or type(v.PlainName) == "string" and string.lower(v.PlainName) == string_lower_ret then
            return u1.ShapeFromSlots(v.Slots);
        end;
    end;

    return nil;
end;

local function readSeconds(p58) -- Line: 462
    if type(p58) == "number" then
        return p58;
    end;

    if type(p58) ~= "string" then
        return nil;
    end;

    local string_lower_ret = string.lower((string.gsub(p58, "%s", "")));
    local string_match_ret, v59, v60 = string.match(string_lower_ret, "^(%d+):(%d+):(%d+)$");

    if string_match_ret then
        return tonumber(string_match_ret) * 3600 + tonumber(v59) * 60 + tonumber(v60);
    end;

    local string_match_ret2, v61 = string.match(string_lower_ret, "^([%d%.]+)(%a*)$");
    local v62 = tonumber(string_match_ret2);

    if not v62 then
        return nil;
    end;

    if v61 == "" or string.sub(v61, 1, 1) == "s" then
        return v62;
    end;

    if v61 == "m" or string.sub(v61, 1, 3) == "min" then
        return v62 * 60;
    end;

    if string.sub(v61, 1, 1) == "h" then
        return v62 * 3600;
    end;

    if string.sub(v61, 1, 1) == "d" then
        return v62 * 86400;
    end;

    return nil;
end;

function u1.GetCooldownTag(p63) -- Line: 491
    return "Rune" .. tostring(p63);
end;

function u1.ReadDeclaration(p64) -- Line: 497
    -- upvalues: nearest (copy), u52 (copy), u1 (copy), script_Config (copy), readSeconds (copy)
    local u65 = {};

    if typeof(p64) ~= "Instance" or not p64:IsA("BasePart") then
        return nil, { "it isn\'t a part" };
    end;

    local u66 = {};
    local u67 = {};

    local function take(p68, p69, p70) -- Line: 517
        -- upvalues: nearest (ref), u52 (ref), u65 (copy), u67 (copy), u66 (copy)
        local string_gsub_ret = string.gsub(string.lower((tostring(p68))), "[^%a%d]", "");
        local v71, v72 = nearest(string_gsub_ret, u52);
        local v73 = not v71 and string.sub(string_gsub_ret, 1, 5) == "shape" and "Shapes" or v71;

        if not v73 then
            return;
        end;

        if v72 then
            table.insert(u65, "\"" .. p68 .. "\" is read as " .. v73);
        end;

        if v73 == "Shapes" then
            table.insert(u67, p70);

            return;
        end;

        if u66[v73] == nil then
            u66[v73] = p69;
        end;
    end;

    for _, child in ipairs(p64:GetChildren()) do
        local Name = child.Name;
        local v74;

        if child:IsA("ValueBase") then
            v74 = child.Value;
        else
            v74 = nil;
        end;

        take(Name, v74, child);
    end;

    for i, v in pairs(p64:GetAttributes()) do
        local v75;

        if type(v) == "string" then
            v75 = v;
        else
            v75 = nil;
        end;

        take(i, v, v75);
    end;

    local ID = u66.ID;

    if type(ID) == "string" then
        ID = tonumber(ID) or tonumber(string.match(ID, "%d+"));
    end;

    if type(ID) ~= "number" or (ID ~= ID or ID < 1) then
        table.insert(u65, "it has no ID: a NumberValue named ID, 1 or higher");

        return nil, u65;
    end;

    if ID ~= math.floor(ID) then
        local v76 = tostring(ID);
        local math_floor_ret = math.floor(ID + 0.5);
        local v77 = "its ID " .. v76 .. " is read as " .. tostring(math_floor_ret);
        table.insert(u65, v77);
        ID = math.floor(ID + 0.5);
    end;

    local v78, v79;

    if type(u66.Anomaly) == "string" then
        v78, v79 = u1.FindField(u66.Anomaly);
    else
        v78 = nil;
        v79 = false;
    end;

    if not v78 then
        local v80 = {};

        for i in pairs(script_Config.ANOMALIES) do
            table.insert(v80, i);
        end;

        table.sort(v80);
        local v81 = "its Anomaly (" .. (u66.Anomaly == nil and "none written" or "\"" .. tostring(u66.Anomaly) .. "\"") .. ") is not a field anomaly this game has. A StringValue named Anomaly, for one of: " .. table.concat(v80, ", ");
        table.insert(u65, v81);

        return nil, u65;
    end;

    if v79 then
        table.insert(u65, "its Anomaly \"" .. u66.Anomaly .. "\" is read as the " .. v78 .. "\'s");
    end;

    local v82 = nil;
    local v83 = nil;

    if u66.Cooldown == nil then
        if u66.CooldownHours == nil then
            if u66.CooldownMinutes ~= nil then
                v83 = u66.CooldownMinutes;
                v82 = (tonumber(u66.CooldownMinutes) or (0 / 0)) * 60;
            end;
        else
            v83 = u66.CooldownHours;
            v82 = (tonumber(u66.CooldownHours) or (0 / 0)) * 3600;
        end;
    else
        v83 = u66.Cooldown;
        v82 = readSeconds(u66.Cooldown);
    end;

    if type(v82) ~= "number" or (v82 ~= v82 or v82 < 0) then
        if v83 ~= nil then
            local v84 = "its Cooldown \"" .. tostring(v83) .. "\" can\'t be read: the Config\'s " .. tostring(script_Config.COOLDOWN) .. " seconds is used";
            table.insert(u65, v84);
        end;

        v82 = script_Config.COOLDOWN;
    end;

    local u85 = {};

    local function addTexts(p86) -- Line: 610
        -- upvalues: u85 (copy)
        for i in string.gmatch(tostring(p86), "[^;|/\n]+") do
            local string_gsub_ret = string.gsub(i, "^%s*(.-)%s*$", "%1");

            if string_gsub_ret ~= "" then
                table.insert(u85, string_gsub_ret);
            end;
        end;
    end;

    for _, v in ipairs(u67) do
        if type(v) == "string" then
            addTexts(v);
        else
            local Children = v:GetChildren();

            if #Children > 0 then
                local v87 = true;

                for _, v2 in ipairs(Children) do
                    if not tonumber(v2.Name) then
                        v87 = false;
                    end;
                end;

                if v87 then
                    table.sort(Children, function(p88, p89) -- Line: 638
                        return tonumber(p88.Name) < tonumber(p89.Name);
                    end);
                end;

                for _, v2 in ipairs(Children) do
                    if v2:IsA("StringValue") and string.find(v2.Value, "%S") then
                        addTexts(v2.Value);
                    else
                        addTexts(v2.Name);
                    end;
                end;
            elseif v:IsA("StringValue") then
                addTexts(v.Value);
            end;
        end;
    end;

    local v90 = {};
    local v91 = {};

    for _, v in ipairs(u85) do
        local v92 = u1.ShapeFromText(v);
        local v93 = not v92 and "it is neither a shape\'s Key nor a Hive Combo\'s name" or u1.FindShapeProblem(v92);

        if v93 then
            table.insert(u65, "the shape \"" .. v .. "\" is left out: " .. v93);
        elseif v90[v92.Key] then
            table.insert(u65, "the shape " .. v92.Key .. " is declared twice: counted once");
        elseif #u1.GetCombosOfShape(v92.Key) <= 0 then
            table.insert(u65, "the shape " .. v92.Key .. " is left out: no Hive Combo has it, so no player could open the Rune");
        else
            v90[v92.Key] = true;
            table.insert(v91, v92.Key);

            if v92.Key ~= string.gsub(v, "%s", "") then
                table.insert(u65, "the shape \"" .. v .. "\" is read as " .. v92.Key);
            end;
        end;
    end;

    if #v91 > 0 then
        return {
            ID = ID,
            Name = "Rune " .. tostring(ID),
            Part = p64,
            Field = v78,
            Shapes = v91,
            Cooldown = v82,
            CooldownTag = u1.GetCooldownTag(ID),
            Rank = ID,
            Scale = script_Config.SCALE
        }, u65;
    end;

    table.insert(u65, "it declares no shape a Rune can take: a Folder named Shapes, with a StringValue in it for each shape\'s Key");

    return nil, u65;
end;

function u1.GetWallCFrame(p94, p95) -- Line: 703
    -- upvalues: script_Config (copy)
    local CFrame2 = p94.CFrame;
    local LookVector = CFrame2.LookVector;
    local Unit = (math.abs(LookVector.Y) <= 0.95 and Vector3.new(0, 1, 0) or CFrame2.UpVector):Cross(LookVector).Unit;
    local Unit2 = LookVector:Cross(Unit).Unit;
    local Position = p94.Position;
    local WALL_SEARCH = script_Config.WALL_SEARCH;
    local table_clone_ret = table.clone(p95 or {});

    for i = 1, 6 do
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = table_clone_ret;
        local v96 = workspace:Raycast(p94.Position + LookVector * WALL_SEARCH, -LookVector * (WALL_SEARCH * 2), RaycastParams_new_ret);

        if not v96 then
            break;
        end;

        if v96.Instance.Transparency < 1 and v96.Normal:Dot(LookVector) > 0.9 then
            Position = v96.Position;
            break;
        end;

        table.insert(table_clone_ret, v96.Instance);
        local _ = i;
    end;

    return CFrame.fromMatrix(Position, Unit, Unit2, LookVector);
end;

function u1.GetFieldMiddle(p97) -- Line: 752
    -- upvalues: script_Config (copy)
    local FlowerZones = workspace:FindFirstChild("FlowerZones");

    if FlowerZones then
        FlowerZones = FlowerZones:FindFirstChild(p97);
    end;

    if FlowerZones and FlowerZones:IsA("BasePart") then
        return FlowerZones.Position + Vector3.new(0, FlowerZones.Size.Y / 2 + script_Config.FIELD_TARGET_ABOVE, 0);
    end;

    return nil;
end;

function u1.ReadState(p98, p99) -- Line: 772
    local v100 = {};

    for _, v in ipairs(p99) do
        v100[v] = true;
    end;

    local v101 = {};
    local v102 = {};

    if type(p98) == "table" and type(p98.Used) == "table" then
        for _, v in ipairs(p98.Used) do
            if type(v) == "string" and (v100[v] and not v102[v]) then
                v102[v] = true;
                table.insert(v101, v);
            end;
        end;
    end;

    local v103;

    if type(p98) == "table" then
        v103 = p98.Shape;
    else
        v103 = false;
    end;

    if type(v103) ~= "string" or not v100[v103] then
        local v104 = nil;

        for _, v in ipairs(p99) do
            if not v102[v] then
                v104 = v;
                break;
            end;
        end;

        v103 = v104 or p99[1];
    end;

    if not v102[v103] then
        table.insert(v101, v103);
    end;

    return v103, v101;
end;

function u1.NextShape(p105, p106, p107, p108) -- Line: 820
    local v109 = {
        [p106] = true
    };

    for _, v in ipairs(p107) do
        v109[v] = true;
    end;

    local v110 = {};

    for _, v in ipairs(p105) do
        if not v109[v] then
            table.insert(v110, v);
        end;
    end;

    local table_clone_ret = table.clone(p107);

    if #v110 <= 0 then
        table_clone_ret = {};

        for _, v in ipairs(p105) do
            if v ~= p106 then
                table.insert(v110, v);
            end;
        end;

        if #v110 <= 0 then
            return p106, { p106 };
        end;
    end;

    local v111 = v110[(p108 or Random.new()):NextInteger(1, #v110)];
    table.insert(table_clone_ret, v111);

    return v111, table_clone_ret;
end;

function u1.GetDeclarations() -- Line: 871
    -- upvalues: script_Config (copy)
    return workspace:FindFirstChild(script_Config.FOLDER_NAME);
end;

function u1.GetFolder() -- Line: 877
    -- upvalues: script_Config (copy)
    return workspace:FindFirstChild(script_Config.LOCAL_FOLDER_NAME);
end;

function u1.GetCooldownLeft(p112, p113) -- Line: 883
    -- upvalues: script_Config (copy)
    if type(p112) ~= "number" then
        return 0;
    end;

    if type(p113) ~= "number" or (p113 < 0 or p113 ~= p113) then
        p113 = script_Config.COOLDOWN;
    end;

    local OsTime = require(game.ReplicatedStorage.OsTime);
    local v114 = p112 + p113 - OsTime();

    return math.max(0, v114);
end;

function u1.GetChangeLeft(p115) -- Line: 903
    -- upvalues: script_Config (copy)
    if not script_Config.CHANGE_SHAPE_ENABLED then
        return nil;
    end;

    if type(p115) ~= "number" then
        return nil;
    end;

    local OsTime = require(game.ReplicatedStorage.OsTime);
    local v116 = p115 + script_Config.CHANGE_SHAPE_SECONDS - OsTime();

    return math.max(0, v116);
end;

function u1.GetHolePosition(p117) -- Line: 921
    local v118 = p117.PrimaryPart or p117:FindFirstChild("Base");

    if v118 and v118:IsA("BasePart") then
        return v118.Position;
    end;

    return p117:GetPivot().Position;
end;

function u1.IsInReach(p119, p120, p121, p122) -- Line: 931
    -- upvalues: script_Config (copy)
    local v123 = p121 or script_Config.REACH;
    local v124 = p120 - p119;

    if (p122 or script_Config.REACH_HEIGHT) < math.abs(v124.Y) then
        return false;
    end;

    return v124.X * v124.X + v124.Z * v124.Z <= v123 * v123;
end;

function u1.GetHive(p125) -- Line: 954
    local Honeycombs = workspace:FindFirstChild("Honeycombs");

    if not Honeycombs then
        return nil;
    end;

    for _, child in ipairs(Honeycombs:GetChildren()) do
        local Owner = child:FindFirstChild("Owner");

        if Owner and (Owner:IsA("ObjectValue") and Owner.Value == p125) then
            return child;
        end;
    end;

    return nil;
end;

function u1.MeasureHive(p126) -- Line: 973
    -- upvalues: script_Config (copy)
    local Cells = p126:FindFirstChild("Cells");
    local v127;

    if Cells then
        v127 = Cells:FindFirstChild("C1,1");
    else
        v127 = Cells;
    end;

    if not (v127 and v127:IsA("PVInstance")) then
        return nil;
    end;

    local Pivot = v127:GetPivot();
    local v128 = {
        CellFront = 1.185,
        ColumnStep = script_Config.COLUMN_STEP,
        HalfRow = script_Config.HALF_ROW
    };
    local v129 = Cells:FindFirstChild("C2,1");

    if v129 and v129:IsA("PVInstance") then
        local X = Pivot:PointToObjectSpace(v129:GetPivot().Position).X;

        if X > 0.5 then
            v128.ColumnStep = X;
        end;
    end;

    local v130 = Cells:FindFirstChild("C1,2");

    if v130 and v130:IsA("PVInstance") then
        local Y = Pivot:PointToObjectSpace(v130:GetPivot().Position).Y;

        if Y > 0.5 then
            v128.HalfRow = Y / 2;
        end;
    end;

    if v127:IsA("Model") and v127.PrimaryPart then
        v128.CellFront = v127.PrimaryPart.Size.Z / 2;
    end;

    return Pivot, v128;
end;

function u1.GetSlotsPlace(p131, p132) -- Line: 1013
    -- upvalues: u1 (copy), HiveCombos (copy)
    local v133, v134 = u1.MeasureHive(p131);

    if not v133 then
        return nil;
    end;

    if type(p132) ~= "table" then
        return nil;
    end;

    local SlotHeight = HiveCombos.GetSlotHeight(1, 1);
    local v135 = v134.ColumnStep * 2 / 3;
    local v136 = (-1 / 0);
    local v137 = (1 / 0);
    local v138 = (-1 / 0);
    local v139 = (1 / 0);

    for _, v in ipairs(p132) do
        if type(v) == "table" and (type(v[1]) == "number" and type(v[2]) == "number") then
            local v140 = (v[1] - 1) * v134.ColumnStep;
            local v141 = (HiveCombos.GetSlotHeight(v[1], v[2]) - SlotHeight) * v134.HalfRow;
            v137 = math.min(v137, v140 - v135);
            v138 = math.max(v138, v140 + v135);
            v139 = math.min(v139, v141 - v134.HalfRow);
            v136 = math.max(v136, v141 + v134.HalfRow);
        end;
    end;

    if v138 < v137 then
        return nil;
    end;

    return v133 * CFrame.new((v137 + v138) / 2, (v139 + v136) / 2, v134.CellFront), Vector2.new(v138 - v137, v136 - v139);
end;

function u1.GetHiveSlots(p142) -- Line: 1056
    local v143 = {};
    local v144 = {};
    local Cells = p142:FindFirstChild("Cells");

    if not Cells then
        return v143;
    end;

    for _, child in ipairs(Cells:GetChildren()) do
        local CellX = child:FindFirstChild("CellX");
        local CellY = child:FindFirstChild("CellY");

        if CellX and (CellY and (CellX:IsA("IntValue") and CellY:IsA("IntValue"))) then
            local v145 = { CellX.Value, CellY.Value };
            table.insert(v144, v145);

            if child:FindFirstChild("Backplate") then
                table.insert(v143, v145);
            end;
        end;
    end;

    if #v143 <= 0 then
        return v144;
    end;

    return v143;
end;

function u1.GetLaunchDelay() -- Line: 1097
    -- upvalues: script_Config (copy)
    return script_Config.HIVE_HOLD + script_Config.ZOOM_TIME + script_Config.LAUNCH_AFTER_ZOOM;
end;

function u1.GetFlightTime(p146) -- Line: 1103
    -- upvalues: script_Config (copy)
    local math_max_ret = math.max(p146, 0);

    return 0.2 + math.pow(math_max_ret, 0.7) / script_Config.PROJECTILE_SPEED;
end;

function u1.GetCameraTime() -- Line: 1109
    -- upvalues: u1 (copy), script_Config (copy)
    return u1.GetLaunchDelay() + script_Config.CAMERA_AFTER_LAUNCH;
end;

function u1.GetMicroTime() -- Line: 1115
    -- upvalues: script_Config (copy)
    return script_Config.MICRO_BEFORE + script_Config.MICRO_CHANGE + script_Config.MICRO_AFTER;
end;

function u1.FindNewShapes(p147, p148) -- Line: 1121
    local v149 = {};

    for _, v in pairs(p147) do
        v149[v] = true;
    end;

    local v150 = nil;

    for i, v in pairs(p148) do
        if p147[i] == nil and not v149[v] then
            v150 = v150 or {};
            v150[v] = true;
        end;
    end;

    return v150;
end;

return u1;