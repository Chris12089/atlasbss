-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = { 10, 16 };
local u3 = { 12, 24 };
local u4 = { 15, 30, 45, 60, 75, 90 };
local Players = game:GetService("Players");
local PathfindingService = game:GetService("PathfindingService");
local u5 = nil;
local u6 = 3;
local u7 = nil;
local u8 = 10;
local u9 = nil;
local u10 = false;
local u11 = nil;
local u12 = Vector3.new(0, 0, 0);
local u13 = 0;
local u14 = nil;
local u15 = nil;
local u16 = nil;
local u17 = 0;
local u18 = false;
local u19 = nil;
local u20 = nil;
local u21 = 0;
local u22 = 0;
local u23 = nil;
local u24 = nil;
local u25 = 0;

local function flat(p26) -- Line: 103
    return Vector3.new(p26.X, 0, p26.Z);
end;

local function ignored() -- Line: 108
    -- upvalues: u5 (ref), Players (copy)
    local v27 = { u5 };

    for _, v in ipairs(Players:GetPlayers()) do
        if v.Character then
            table.insert(v27, v.Character);
        end;
    end;

    return v27;
end;

local function castParams(p28) -- Line: 118
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = p28;
    RaycastParams_new_ret.RespectCanCollide = true;

    return RaycastParams_new_ret;
end;

local function groundUnder(p29, p30) -- Line: 127
    local l_workspace = workspace;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = p30;
    RaycastParams_new_ret.RespectCanCollide = true;
    local v31 = l_workspace:Raycast(p29 + Vector3.new(0, 10, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret);

    return v31 and v31.Position.Y or nil;
end;

local function clear(p32, p33, p34, p35) -- Line: 133
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = p35;
    RaycastParams_new_ret.RespectCanCollide = true;

    if workspace:Raycast(p32, p33 * p34, RaycastParams_new_ret) then
        return false;
    end;

    return workspace:Spherecast(p32, 0.75, p33 * p34, RaycastParams_new_ret) == nil;
end;

local function build() -- Line: 140
    -- upvalues: u6 (ref), u5 (ref)
    local Honeycombs = workspace:FindFirstChild("Honeycombs");

    if not Honeycombs then
        return;
    end;

    local v36 = nil;

    for _, child in ipairs(Honeycombs:GetChildren()) do
        local patharrow = child:FindFirstChild("patharrow");

        if patharrow and (patharrow:IsA("Model") and (patharrow.PrimaryPart and patharrow:FindFirstChild("Beam"))) then
            v36 = patharrow;
            break;
        end;
    end;

    if not v36 then
        return;
    end;

    local Position = v36:GetPrimaryPartCFrame().Position;
    local l_workspace = workspace;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { v36 };
    RaycastParams_new_ret.RespectCanCollide = true;
    local v37 = l_workspace:Raycast(Position + Vector3.new(0, 10, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret);
    local v38 = v37 and v37.Position.Y or nil;

    if v38 and (Position.Y - v38 > 0.1 and Position.Y - v38 < 12) then
        u6 = Position.Y - v38;
    end;

    u5 = v36:Clone();
    u5.Name = "GuidedTutorialArrow";

    for _, descendant in ipairs(u5:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanTouch = false;
            descendant.CanQuery = false;
        end;
    end;

    u5.Beam.Attachment1 = nil;
    u5.Parent = workspace;
end;

local function show(p39) -- Line: 179
    -- upvalues: u5 (ref), u10 (ref)
    u5.Beam.Attachment1 = p39;

    if u10 then
        return;
    end;

    u10 = true;

    for _, v in ipairs({ "Point1", "Point2", "Base" }) do
        local v40 = u5:FindFirstChild(v);

        if v40 then
            v40.Transparency = 0;
        end;
    end;
end;

local function hide() -- Line: 190
    -- upvalues: u11 (ref), u12 (ref), u13 (ref), u14 (ref), u5 (ref), u10 (ref)
    u11 = nil;
    u12 = Vector3.new(0, 0, 0);
    u13 = 0;
    u14 = nil;

    if not (u5 and u10) then
        return;
    end;

    u10 = false;
    u5.Beam.Attachment1 = nil;

    for _, v in ipairs({ "Point1", "Point2", "Base" }) do
        local v41 = u5:FindFirstChild(v);

        if v41 then
            v41.Transparency = 1;
        end;
    end;
end;

local u42 = { {
        AgentRadius = 2,
        AgentHeight = 5,
        AgentCanJump = false
    }, {
        AgentRadius = 2,
        AgentHeight = 5,
        AgentCanJump = true
    } };

local function compute(u43, u44, p45) -- Line: 213
    -- upvalues: u42 (copy), PathfindingService (copy)
    for i, v in ipairs(u42) do
        if p45 and i > 1 then
            break;
        end;

        local u46 = nil;
        local u47 = 0;
        pcall(function() -- Line: 217
            -- upvalues: PathfindingService (ref), v (copy), u43 (copy), u44 (copy), u46 (ref), u47 (ref)
            local v48 = PathfindingService:CreatePath(v);
            v48:ComputeAsync(u43, u44);

            if v48.Status == Enum.PathStatus.Success then
                local Waypoints = v48:GetWaypoints();

                if #Waypoints >= 2 then
                    u46 = {};

                    for i2, v2 in ipairs(Waypoints) do
                        u46[i2] = v2.Position;

                        if i2 > 1 then
                            u47 = u47 + (u46[i2] - u46[i2 - 1]).Magnitude;
                        end;
                    end;
                end;
            end;
        end);

        if u46 then
            return u46, u47;
        end;
    end;

    return nil;
end;

local function ring(p49, p50, p51) -- Line: 239
    local v52 = {};

    for _, v in ipairs(p50) do
        local v53 = v;

        for i = 0, 7 do
            local v54 = i * 3.141592653589793 / 4;
            local v55 = math.cos(v54) * v53;
            local v56 = math.sin(v54) * v53;
            local v57 = p49 + Vector3.new(v55, 0, v56);
            local l_workspace = workspace;
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            RaycastParams_new_ret.FilterDescendantsInstances = p51;
            RaycastParams_new_ret.RespectCanCollide = true;
            local v58 = l_workspace:Raycast(v57 + Vector3.new(0, 10, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret);
            local v59 = v58 and v58.Position.Y or nil;
            local v60;

            if v59 then
                local Vector3_new_ret = Vector3.new(v57.X, v59 + 3, v57.Z);
                table.insert(v52, Vector3_new_ret);
                v60 = i;
            else
                v60 = i;
            end;
        end;
    end;

    return v52;
end;

local function findRoute(u61, u62) -- Line: 256
    -- upvalues: u18 (ref), compute (copy), ignored (copy), u9 (ref), u19 (ref), u20 (ref), ring (copy), u2 (copy), u3 (copy), u15 (ref), u16 (ref), u17 (ref)
    u18 = true;
    task.spawn(function() -- Line: 258
        -- upvalues: compute (ref), u61 (copy), u62 (copy), ignored (ref), u9 (ref), u19 (ref), u20 (ref), ring (ref), u2 (ref), u3 (ref), u15 (ref), u16 (ref), u17 (ref), u18 (ref)
        local u63 = nil;
        pcall(function() -- Line: 260
            -- upvalues: u63 (ref), compute (ref), u61 (ref), u62 (ref), ignored (ref), u9 (ref), u19 (ref), u20 (ref), ring (ref), u2 (ref), u3 (ref)
            u63 = compute(u61, u62);

            if u63 then
                return;
            end;

            local v64 = ignored();
            local v65 = u62;

            if u9 then
                local v66;

                if u19 then
                    local v67 = u19 - u62;

                    if Vector3.new(v67.X, 0, v67.Z).Magnitude <= 6 then
                        v65 = u20;
                    else
                        v65 = nil;

                        if compute(u9, u62, true) then
                            v65 = u62;
                        else
                            v66 = ring(u62, u2, v64);
                            table.sort(v66, function(p68, p69) -- Line: 280
                                -- upvalues: u61 (ref)
                                local v70 = p68 - u61;
                                local Magnitude = Vector3.new(v70.X, 0, v70.Z).Magnitude;
                                local v71 = p69 - u61;

                                return Magnitude < Vector3.new(v71.X, 0, v71.Z).Magnitude;
                            end);

                            for _, v in ipairs(v66) do
                                if compute(u9, v, true) then
                                    v65 = v;
                                    break;
                                end;
                            end;
                        end;

                        u19 = u62;
                        u20 = v65;
                    end;
                else
                    v65 = nil;

                    if compute(u9, u62, true) then
                        v65 = u62;
                    else
                        v66 = ring(u62, u2, v64);
                        table.sort(v66, function(p68, p69) -- Line: 280
                            -- upvalues: u61 (ref)
                            local v70 = p68 - u61;
                            local Magnitude = Vector3.new(v70.X, 0, v70.Z).Magnitude;
                            local v71 = p69 - u61;

                            return Magnitude < Vector3.new(v71.X, 0, v71.Z).Magnitude;
                        end);

                        for _, v in ipairs(v66) do
                            if compute(u9, v, true) then
                                v65 = v;
                                break;
                            end;
                        end;
                    end;

                    u19 = u62;
                    u20 = v65;
                end;

                if not v65 then
                    return;
                end;

                if v65 ~= u62 then
                    u63 = compute(u61, v65);

                    if u63 then
                        table.insert(u63, u62);

                        return;
                    end;
                end;
            end;

            local v72 = (1 / 0);
            local v73 = nil;

            for _, v in ipairs((ring(u61, u3, v64))) do
                local v74, v75 = compute(v, v65, true);

                if v74 then
                    local v76 = v - u61;
                    local Vector3_new_ret = Vector3.new(v76.X, 0, v76.Z);
                    local v77 = v75 + Vector3_new_ret.Magnitude;
                    local v78 = u61;
                    local Unit = Vector3_new_ret.Unit;
                    local Magnitude = Vector3_new_ret.Magnitude;
                    local RaycastParams_new_ret = RaycastParams.new();
                    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                    RaycastParams_new_ret.FilterDescendantsInstances = v64;
                    RaycastParams_new_ret.RespectCanCollide = true;
                    local v79;

                    if workspace:Raycast(v78, Unit * Magnitude, RaycastParams_new_ret) then
                        v79 = false;
                    else
                        v79 = workspace:Spherecast(v78, 0.75, Unit * Magnitude, RaycastParams_new_ret) == nil;
                    end;

                    if not v79 then
                        v77 = v77 + 1000;
                    end;

                    if v77 < v72 then
                        v73 = v74;
                        v72 = v77;
                    end;
                end;
            end;

            if v73 then
                table.insert(v73, 1, u61);

                if v65 ~= u62 then
                    table.insert(v73, u62);
                end;

                u63 = v73;
            end;
        end);
        u15 = u63;
        u16 = u62;
        u17 = os.clock();
        u18 = false;
    end);
end;

local function straight(p80, p81, p82) -- Line: 337
    local v83 = p81 - p80;
    local Vector3_new_ret = Vector3.new(v83.X, 0, v83.Z);
    local Magnitude = Vector3_new_ret.Magnitude;

    if Magnitude < 0.5 then
        return true;
    end;

    local Unit = Vector3_new_ret.Unit;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = p82;
    RaycastParams_new_ret.RespectCanCollide = true;
    local v84;

    if workspace:Raycast(p80, Unit * Magnitude, RaycastParams_new_ret) then
        v84 = false;
    else
        v84 = workspace:Spherecast(p80, 0.75, Unit * Magnitude, RaycastParams_new_ret) == nil;
    end;

    if v84 then
        local v85 = p80 - Vector3.new(0, 1.8, 0);
        local RaycastParams_new_ret2 = RaycastParams.new();
        RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret2.FilterDescendantsInstances = p82;
        RaycastParams_new_ret2.RespectCanCollide = true;

        if workspace:Raycast(v85, Unit * Magnitude, RaycastParams_new_ret2) then
            return false;
        end;

        v84 = workspace:Spherecast(v85, 0.75, Unit * Magnitude, RaycastParams_new_ret2) == nil;
    end;

    return v84;
end;

local function nearestOnRoute(p86) -- Line: 346
    -- upvalues: u15 (ref)
    local v87 = (1 / 0);
    local v88 = 1;

    for i, v in ipairs(u15) do
        local v89 = v - p86;
        local Magnitude = Vector3.new(v89.X, 0, v89.Z).Magnitude;

        if Magnitude < v87 then
            v88 = i;
            v87 = Magnitude;
        end;
    end;

    return v88, v87;
end;

local function furthestStraight(p90, p91, p92) -- Line: 360
    -- upvalues: u15 (ref)
    local v93 = p91;
    local v94 = 0;

    for i = p91 + 1, #u15 do
        local v95 = u15[i] - u15[i - 1];
        v94 = v94 + Vector3.new(v95.X, 0, v95.Z).Magnitude;

        if v94 > 60 then
            break;
        end;

        p91 = i;
        local v96 = p91;
        local v97 = p91;
        p91 = v96;
        v97 = v96;
    end;

    for i = p91, v93 + 1, -1 do
        local v98 = u15[i] - p90;
        local Vector3_new_ret = Vector3.new(v98.X, 0, v98.Z);
        local Magnitude = Vector3_new_ret.Magnitude;
        local v99;

        if Magnitude < 0.5 then
            v99 = true;
        else
            local Unit = Vector3_new_ret.Unit;
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            RaycastParams_new_ret.FilterDescendantsInstances = p92;
            RaycastParams_new_ret.RespectCanCollide = true;

            if workspace:Raycast(p90, Unit * Magnitude, RaycastParams_new_ret) then
                v99 = false;
            else
                v99 = workspace:Spherecast(p90, 0.75, Unit * Magnitude, RaycastParams_new_ret) == nil;
            end;

            if v99 then
                local v100 = p90 - Vector3.new(0, 1.8, 0);
                local RaycastParams_new_ret2 = RaycastParams.new();
                RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Exclude;
                RaycastParams_new_ret2.FilterDescendantsInstances = p92;
                RaycastParams_new_ret2.RespectCanCollide = true;

                if workspace:Raycast(v100, Unit * Magnitude, RaycastParams_new_ret2) then
                    v99 = false;
                else
                    v99 = workspace:Spherecast(v100, 0.75, Unit * Magnitude, RaycastParams_new_ret2) == nil;
                end;
            end;
        end;

        if v99 then
            return i;
        end;

        local _ = i;
    end;

    return nil;
end;

local function onRoute(p101, p102) -- Line: 378
    -- upvalues: u15 (ref)
    local v103 = u15[p102];
    local v104 = p102 + 1;
    local v105 = (1 / 0);

    for i = math.max(1, p102 - 1), math.min(#u15 - 1, p102) do
        local v106 = u15[i];
        local v107 = u15[i + 1];
        local v108 = v107 - v106;
        local Vector3_new_ret = Vector3.new(v108.X, 0, v108.Z);
        local v109 = Vector3_new_ret:Dot(Vector3_new_ret);
        local v110;

        if v109 > 0.0001 then
            local v111 = p101 - v106;
            local v112 = Vector3.new(v111.X, 0, v111.Z):Dot(Vector3_new_ret) / v109;
            v110 = math.clamp(v112, 0, 1) or 0;
        else
            v110 = 0;
        end;

        local v113 = v106:Lerp(v107, v110);
        local v114 = v113 - p101;
        local Magnitude = Vector3.new(v114.X, 0, v114.Z).Magnitude;
        local v115;

        if Magnitude < v105 then
            v104 = i + 1;
            v103 = v113;
            v105 = Magnitude;
            v115 = i;
        else
            v115 = i;
        end;
    end;

    return v103, v104;
end;

local function pointAhead(p116, p117, p118) -- Line: 399
    -- upvalues: u15 (ref), onRoute (copy)
    local v119;

    if p118 then
        v119 = Vector3.new(p116.X, u15[p118].Y, p116.Z);
    else
        v119, p118 = onRoute(p116, p117);
    end;

    local v120 = 20;
    local v121 = nil;

    for i = p118, #u15 do
        local v122 = u15[i] - v119;
        local Magnitude = Vector3.new(v122.X, 0, v122.Z).Magnitude;

        if Magnitude > 0.01 then
            v121 = Vector3.new(v122.X, 0, v122.Z).Unit;

            if v120 <= Magnitude then
                return v119 + v122 * (v120 / Magnitude), v121, false;
            end;

            v120 = v120 - Magnitude;
        end;

        v119 = u15[i];
        local _ = i;
    end;

    return v119, v121, true;
end;

local function feel(p123, u124, p125) -- Line: 430
    -- upvalues: u22 (ref), ignored (copy), u21 (ref), u4 (copy)
    local os_clock_ret = os.clock();

    if os_clock_ret - u22 >= 0.2 then
        u22 = os_clock_ret;
        local math_min_ret = math.min(20, p125);
        local v126 = ignored();

        local function turned(p127) -- Line: 437
            -- upvalues: u124 (copy)
            return CFrame.Angles(0, math.rad(p127), 0):VectorToWorldSpace(u124);
        end;

        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = v126;
        RaycastParams_new_ret.RespectCanCollide = true;
        local v128;

        if workspace:Raycast(p123, u124 * math_min_ret, RaycastParams_new_ret) then
            v128 = false;
        else
            v128 = workspace:Spherecast(p123, 0.75, u124 * math_min_ret, RaycastParams_new_ret) == nil;
        end;

        if v128 then
            u21 = 0;
        else
            local v129 = u21 < 0 and -1 or 1;
            local v130 = nil;

            for _, v in ipairs(u4) do
                local v131 = v;

                for _, v2 in ipairs({ v129, -v129 }) do
                    local v132 = CFrame.Angles(0, math.rad(v131 * v2), 0):VectorToWorldSpace(u124);
                    local RaycastParams_new_ret2 = RaycastParams.new();
                    RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Exclude;
                    RaycastParams_new_ret2.FilterDescendantsInstances = v126;
                    RaycastParams_new_ret2.RespectCanCollide = true;
                    local v133;

                    if workspace:Raycast(p123, v132 * math_min_ret, RaycastParams_new_ret2) then
                        v133 = false;
                    else
                        v133 = workspace:Spherecast(p123, 0.75, v132 * math_min_ret, RaycastParams_new_ret2) == nil;
                    end;

                    if v133 then
                        v130 = v131 * v2;
                        break;
                    end;
                end;

                if v130 then
                    break;
                end;
            end;

            u21 = v130 or 0;
        end;
    end;

    return CFrame.Angles(0, math.rad(u21), 0):VectorToWorldSpace(u124);
end;

local function glide(p134, p135, p136, p137, p138) -- Line: 467
    local v139 = 2 / p137;
    local v140 = v139 * p138;
    local v141 = 1 / (1 + v140 + 0.48 * v140 * v140 + 0.235 * v140 * v140 * v140);
    local v142 = p134 - p135;
    local v143 = (p136 + v142 * v139) * p138;

    return p135 + (v142 + v143) * v141, (p136 - v143 * v139) * v141;
end;

function v1.SetTarget(p144, p145) -- Line: 481
    -- upvalues: u7 (ref), u8 (ref)
    u7 = p144;
    u8 = p145 and 6 or 10;
end;

function v1.SetAnchor(p146) -- Line: 488
    -- upvalues: u9 (ref)
    u9 = p146;
end;

function v1.Step(p147) -- Line: 493
    -- upvalues: Players (copy), u7 (ref), hide (copy), u5 (ref), u10 (ref), build (copy), u8 (ref), u16 (ref), u15 (ref), nearestOnRoute (copy), u24 (ref), u25 (ref), u23 (ref), furthestStraight (copy), ignored (copy), pointAhead (copy), u18 (ref), u17 (ref), compute (copy), u9 (ref), u19 (ref), u20 (ref), ring (copy), u2 (copy), u3 (copy), feel (copy), u21 (ref), u11 (ref), u14 (ref), u12 (ref), u13 (ref), u6 (ref), show (copy)
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character;
    end;

    local v148;

    if LocalPlayer then
        v148 = LocalPlayer.PrimaryPart;
    else
        v148 = LocalPlayer;
    end;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChild("LowerTorso");
    end;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChild("WaistFrontAttachment");
    end;

    if not (u7 and (v148 and LocalPlayer)) then
        hide();

        return;
    end;

    if not (u5 and u5.Parent) then
        u5 = nil;
        u10 = false;
        build();

        if not u5 then
            return;
        end;

        u10 = false;
    end;

    local Position = v148.Position;
    local v149 = u7 - Position;
    local Magnitude = Vector3.new(v149.X, 0, v149.Z).Magnitude;

    if Magnitude <= u8 then
        hide();

        return;
    end;

    local v150 = u7 - Position;
    local Unit = Vector3.new(v150.X, 0, v150.Z).Unit;
    local v151;

    if u16 == nil then
        v151 = false;
    else
        local v152 = u16 - u7;
        v151 = Vector3.new(v152.X, 0, v152.Z).Magnitude <= 6;
    end;

    local v153 = nil;
    local v154 = nil;
    local v155 = false;

    if u15 and v151 then
        local v156, v157 = nearestOnRoute(Position);
        local os_clock_ret = os.clock();

        if u24 ~= u15 or (os_clock_ret - u25 >= 0.2 or u23 and u23 <= v156) then
            u24 = u15;
            u25 = os_clock_ret;
            u23 = furthestStraight(Position, v156, (ignored()));
        end;

        if u23 or v157 <= 10 then
            v153, v154, v155 = pointAhead(Position, v156, u23);
        end;
    else
        u24 = nil;
    end;

    if not (u18 or v151 and (v153 or (u15 and 1 or 4) > os.clock() - u17)) then
        local u158 = u7;
        u18 = true;
        task.spawn(function() -- Line: 258
            -- upvalues: compute (ref), Position (copy), u158 (copy), ignored (ref), u9 (ref), u19 (ref), u20 (ref), ring (ref), u2 (ref), u3 (ref), u15 (ref), u16 (ref), u17 (ref), u18 (ref)
            local u159 = nil;
            pcall(function() -- Line: 260
                -- upvalues: u159 (ref), compute (ref), Position (ref), u158 (ref), ignored (ref), u9 (ref), u19 (ref), u20 (ref), ring (ref), u2 (ref), u3 (ref)
                u159 = compute(Position, u158);

                if u159 then
                    return;
                end;

                local v160 = ignored();
                local v161 = u158;

                if u9 then
                    local v162;

                    if u19 then
                        local v163 = u19 - u158;

                        if Vector3.new(v163.X, 0, v163.Z).Magnitude <= 6 then
                            v161 = u20;
                        else
                            v161 = nil;

                            if compute(u9, u158, true) then
                                v161 = u158;
                            else
                                v162 = ring(u158, u2, v160);
                                table.sort(v162, function(p164, p165) -- Line: 280
                                    -- upvalues: Position (ref)
                                    local v166 = p164 - Position;
                                    local Magnitude2 = Vector3.new(v166.X, 0, v166.Z).Magnitude;
                                    local v167 = p165 - Position;

                                    return Magnitude2 < Vector3.new(v167.X, 0, v167.Z).Magnitude;
                                end);

                                for _, v in ipairs(v162) do
                                    if compute(u9, v, true) then
                                        v161 = v;
                                        break;
                                    end;
                                end;
                            end;

                            u19 = u158;
                            u20 = v161;
                        end;
                    else
                        v161 = nil;

                        if compute(u9, u158, true) then
                            v161 = u158;
                        else
                            v162 = ring(u158, u2, v160);
                            table.sort(v162, function(p164, p165) -- Line: 280
                                -- upvalues: Position (ref)
                                local v166 = p164 - Position;
                                local Magnitude2 = Vector3.new(v166.X, 0, v166.Z).Magnitude;
                                local v167 = p165 - Position;

                                return Magnitude2 < Vector3.new(v167.X, 0, v167.Z).Magnitude;
                            end);

                            for _, v in ipairs(v162) do
                                if compute(u9, v, true) then
                                    v161 = v;
                                    break;
                                end;
                            end;
                        end;

                        u19 = u158;
                        u20 = v161;
                    end;

                    if not v161 then
                        return;
                    end;

                    if v161 ~= u158 then
                        u159 = compute(Position, v161);

                        if u159 then
                            table.insert(u159, u158);

                            return;
                        end;
                    end;
                end;

                local v168 = (1 / 0);
                local v169 = nil;

                for _, v in ipairs((ring(Position, u3, v160))) do
                    local v170, v171 = compute(v, v161, true);

                    if v170 then
                        local v172 = v - Position;
                        local Vector3_new_ret = Vector3.new(v172.X, 0, v172.Z);
                        local v173 = v171 + Vector3_new_ret.Magnitude;
                        local v174 = Position;
                        local Unit2 = Vector3_new_ret.Unit;
                        local Magnitude2 = Vector3_new_ret.Magnitude;
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                        RaycastParams_new_ret.FilterDescendantsInstances = v160;
                        RaycastParams_new_ret.RespectCanCollide = true;
                        local v175;

                        if workspace:Raycast(v174, Unit2 * Magnitude2, RaycastParams_new_ret) then
                            v175 = false;
                        else
                            v175 = workspace:Spherecast(v174, 0.75, Unit2 * Magnitude2, RaycastParams_new_ret) == nil;
                        end;

                        if not v175 then
                            v173 = v173 + 1000;
                        end;

                        if v173 < v168 then
                            v169 = v170;
                            v168 = v173;
                        end;
                    end;
                end;

                if v169 then
                    table.insert(v169, 1, Position);

                    if v161 ~= u158 then
                        table.insert(v169, u158);
                    end;

                    u159 = v169;
                end;
            end);
            u15 = u159;
            u16 = u158;
            u17 = os.clock();
            u18 = false;
        end);
    end;

    local v176 = nil;
    local v177 = nil;
    local v178 = Vector3.new(u7.X, Position.Y, u7.Z) - Unit * 5;

    if v153 and (v155 or not v154) then
        v154 = Unit;
        v153 = v178;
    elseif not v153 then
        v154 = v177;
        v153 = v176;
    end;

    if v153 then
        v178 = v153;
    else
        v154 = feel(Position, Unit, Magnitude);

        if u21 ~= 0 or Magnitude > 25 then
            v178 = Position + v154 * math.min(20, Magnitude);
        end;
    end;

    local math_clamp_ret = math.clamp(p147 or 0, 0, 0.1);
    local v179 = ignored();
    local math_atan2_ret = math.atan2(-v154.X, -v154.Z);

    if u11 and u14 then
        local v180 = u11;
        local Vector3_new_ret = Vector3.new(v180.X, 0, v180.Z);
        local Vector3_new_ret2 = Vector3.new(v178.X, 0, v178.Z);
        local v181 = u12;
        local v182 = 8 * math_clamp_ret;
        local v183 = 1 / (1 + v182 + 0.48 * v182 * v182 + 0.235 * v182 * v182 * v182);
        local v184 = Vector3_new_ret - Vector3_new_ret2;
        local v185 = (v181 + v184 * 8) * math_clamp_ret;
        local v186 = Vector3_new_ret2 + (v184 + v185) * v183;
        u12 = (v181 - v185 * 8) * v183;
        local Vector3_new_ret3 = Vector3.new(v186.X, Position.Y, v186.Z);
        local l_workspace = workspace;
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = v179;
        RaycastParams_new_ret.RespectCanCollide = true;
        local v187 = l_workspace:Raycast(Vector3_new_ret3 + Vector3.new(0, 10, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret);
        local v188 = (v187 and v187.Position.Y or nil or Position.Y - 3) + u6;
        local v189 = u13;
        local v190 = 5 * math_clamp_ret;
        local v191 = 1 / (1 + v190 + 0.48 * v190 * v190 + 0.235 * v190 * v190 * v190);
        local v192 = u11.Y - v188;
        local v193 = (v189 + v192 * 5) * math_clamp_ret;
        u13 = (v189 - v193 * 5) * v191;
        u11 = Vector3.new(v186.X, v188 + (v192 + v193) * v191, v186.Z);
        u14 = u14 + ((math_atan2_ret - u14 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * (1 - math.exp(-6 * math_clamp_ret));
    else
        local Vector3_new_ret = Vector3.new(v178.X, Position.Y, v178.Z);
        local l_workspace = workspace;
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = v179;
        RaycastParams_new_ret.RespectCanCollide = true;
        local v194 = l_workspace:Raycast(Vector3_new_ret + Vector3.new(0, 10, 0), Vector3.new(0, -60, 0), RaycastParams_new_ret);
        u11 = Vector3.new(v178.X, (v194 and v194.Position.Y or nil or Position.Y - 3) + u6, v178.Z);
        u12 = Vector3.new(0, 0, 0);
        u13 = 0;
        u14 = math_atan2_ret;
    end;

    local v195 = -math.sin(u14);
    local v196 = -math.cos(u14);
    local Vector3_new_ret = Vector3.new(v195, 0, v196);
    u5:SetPrimaryPartCFrame(CFrame.new(u11, u11 + Vector3_new_ret) * CFrame.fromOrientation(-1.5707963267948966, 0, 0));
    show(LocalPlayer);
end;

function v1.Remove() -- Line: 607
    -- upvalues: u7 (ref), u5 (ref), u10 (ref), u11 (ref), u12 (ref), u13 (ref), u14 (ref)
    u7 = nil;

    if u5 then
        u5:Destroy();
        u5 = nil;
    end;

    u10 = false;
    u11 = nil;
    u12 = Vector3.new(0, 0, 0);
    u13 = 0;
    u14 = nil;
end;

function v1.Route() -- Line: 620
    -- upvalues: u15 (ref)
    return u15;
end;

function v1.Describe() -- Line: 625
    -- upvalues: u16 (ref), u7 (ref), u15 (ref), u18 (ref), u21 (ref)
    local v197;

    if u16 == nil or u7 == nil then
        v197 = false;
    else
        local v198 = u16 - u7;
        v197 = Vector3.new(v198.X, 0, v198.Z).Magnitude <= 6;
    end;

    return string.format("route %s (%s points)%s turn %d", u15 and v197 and "yes" or "no", u15 and #u15 or 0, u18 and " looking" or "", u21);
end;

return v1;