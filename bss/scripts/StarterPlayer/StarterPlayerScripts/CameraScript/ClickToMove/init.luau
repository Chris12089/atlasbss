-- Decompiled with Potassium's decompiler.

local NewClickToMove = script:FindFirstChild("NewClickToMove");

if NewClickToMove then
    local success, result = pcall(function() -- Line: 5
        return UserSettings():IsUserFeatureEnabled("UserUseNewClickToMove");
    end);

    if success and result then
        return require(NewClickToMove);
    end;
end;

local UserInputService = game:GetService("UserInputService");
local PathfindingService = game:GetService("PathfindingService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
game:GetService("ReplicatedStorage");
local ClassicCamera = require(script.Parent:WaitForChild("RootCamera"):WaitForChild("ClassicCamera"));
local localPlayer = Players.localPlayer;
local Mouse = localPlayer:GetMouse();
local Vector2_new_ret = Vector2.new(0, 0);
local workspace_FindPartOnRayWithIgnoreList = workspace.FindPartOnRayWithIgnoreList;
local _ = workspace.FindPartsInRegion3;
local math_min = math.min;
local math_max = math.max;
local math_floor = math.floor;
local math_abs = math.abs;
local math_deg = math.deg;
local math_acos = math.acos;
local math_sin = math.sin;
local math_atan2 = math.atan2;
local Vector3_new = Vector3.new;
local Vector2_new = Vector2.new;
local CFrame_new = CFrame.new;
local u1 = nil;
local u2 = nil;
local u3, u4;

if UserInputService.TouchEnabled then
    u3 = Instance.new("BindableEvent");
    u3.Name = "OnClickToMoveFailStateChange";
    u4 = Instance.new("BindableEvent");
    u4.Name = "EnableTouchJump";
    local Parent = script.Parent.Parent;
    u3.Parent = Parent;
    u4.Parent = Parent;
else
    u4 = nil;
    u3 = nil;
end;

local function clamp(p5, p6, p7) -- Line: 72
    if p6 < p7 and p6 then
        p7 = p6;
    elseif p7 < p5 then
        p7 = p5 or p7;
    end;

    return p7;
end;

local u25 = {
    Signal = {
        Create = function() -- Line: 81, Name: Create
            local v8 = {};
            local BindableEvent = Instance.new("BindableEvent");
            local u9 = nil;
            local u10 = nil;

            function v8.fire(p11, ...) -- Line: 89
                -- upvalues: u9 (ref), u10 (ref), BindableEvent (copy)
                u9 = { ... };
                u10 = select("#", ...);
                BindableEvent:Fire();
            end;

            function v8.connect(p12, u13) -- Line: 95
                -- upvalues: BindableEvent (copy), u9 (ref), u10 (ref)
                if not u13 then
                    error("connect(nil)", 2);
                end;

                return BindableEvent.Event:connect(function() -- Line: 97
                    -- upvalues: u13 (copy), u9 (ref), u10 (ref)
                    u13(unpack(u9, 1, u10));
                end);
            end;

            function v8.wait(p14) -- Line: 102
                -- upvalues: BindableEvent (copy), u9 (ref), u10 (ref)
                BindableEvent.Event:wait();
                assert(u9, "Missing arg data, likely due to :TweenSize/Position corrupting threadrefs.");

                return unpack(u9, 1, u10);
            end;

            return v8;
        end
    },

    Create = function(u15) -- Line: 112, Name: Create
        return function(p16) -- Line: 113
            -- upvalues: u15 (copy)
            local Instance_new_ret = Instance.new(u15);

            for i, v in pairs(p16) do
                if type(i) == "number" then
                    v.Parent = Instance_new_ret;
                else
                    Instance_new_ret[i] = v;
                end;
            end;

            return Instance_new_ret;
        end;
    end,

    ViewSizeX = function() -- Line: 126, Name: ViewSizeX
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v17 = workspace_CurrentCamera and (workspace_CurrentCamera.ViewportSize.X or 0) or 0;
        local v18 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize.Y or 0;

        if v17 == 0 then
            return 1024;
        end;

        if v18 < v17 then
            return v17;
        end;

        return v18;
    end,

    ViewSizeY = function() -- Line: 142, Name: ViewSizeY
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v19 = workspace_CurrentCamera and (workspace_CurrentCamera.ViewportSize.X or 0) or 0;
        local v20 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize.Y or 0;

        if v20 == 0 then
            return 768;
        end;

        if v20 < v19 then
            return v20;
        end;

        return v19;
    end,

    AspectRatio = function() -- Line: 158, Name: AspectRatio
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v21 = workspace_CurrentCamera and (workspace_CurrentCamera.ViewportSize.X or 0) or 0;
        local v22 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize.Y or 0;

        if v21 == 0 then
            v22 = 1024;
        elseif v22 < v21 then
            v22 = v21;
        end;

        local workspace_CurrentCamera2 = workspace.CurrentCamera;
        local v23 = workspace_CurrentCamera2 and (workspace_CurrentCamera2.ViewportSize.X or 0) or 0;
        local v24 = workspace_CurrentCamera2 and workspace_CurrentCamera2.ViewportSize.Y or 0;

        if v24 == 0 then
            v23 = 768;
        elseif v24 < v23 then
            v23 = v24;
        end;

        return v22 / v23;
    end
};

local function FindChacterAncestor(p26) -- Line: 163
    -- upvalues: FindChacterAncestor (copy)
    if p26 then
        local Humanoid = p26:FindFirstChild("Humanoid");

        if Humanoid then
            return p26, Humanoid;
        end;

        return FindChacterAncestor(p26.Parent);
    end;
end;

u25.FindChacterAncestor = FindChacterAncestor;

function u25.GetUnitRay(p27, p28, p29, p30, p31) -- Line: 176
    return p31:ScreenPointToRay(p27, p28);
end;

local function Raycast(p32, p33, p34) -- Line: 181
    -- upvalues: workspace_FindPartOnRayWithIgnoreList (copy), Raycast (copy)
    local v35 = p34 or {};
    local v36, v37 = workspace_FindPartOnRayWithIgnoreList(workspace, p32, v35);

    if not v36 then
        return nil, nil;
    end;

    if not p33 or v36.CanCollide ~= false then
        return v36, v37;
    end;

    table.insert(v35, v36);

    return Raycast(p32, p33, v35);
end;

u25.Raycast = Raycast;

function u25.Round(p38, p39) -- Line: 196
    -- upvalues: math_floor (copy)
    local v40 = p39 or 1;

    return math_floor((p38 + v40 / 2) / v40) * v40;
end;

function u25.AveragePoints(p41) -- Line: 201
    -- upvalues: Vector2_new_ret (copy)
    local v42 = Vector2_new_ret;

    if #p41 > 0 then
        for i = 1, #p41 do
            v42 = v42 + p41[i];
            local _ = i;
        end;

        v42 = v42 / #p41;
    end;

    return v42;
end;

function u25.FuzzyEquals(p43, p44) -- Line: 213
    local v45;

    if p44 < p43 + 0.1 then
        v45 = p43 - 0.1 < p44;
    else
        v45 = false;
    end;

    return v45;
end;

local u46 = 0;
UserInputService.InputBegan:connect(function(p47, p48) -- Line: 219
    -- upvalues: u46 (ref)
    if not (p48 or p47.UserInputType ~= Enum.UserInputType.Touch and (p47.UserInputType ~= Enum.UserInputType.MouseButton1 and p47.UserInputType ~= Enum.UserInputType.MouseButton2)) then
        u46 = tick();
    end;
end);

function u25.GetLastInput() -- Line: 228
    -- upvalues: u46 (ref)
    return u46;
end;

local u49 = {};

local function findPlayerHumanoid(p50) -- Line: 234
    -- upvalues: u49 (copy)
    local v51;

    if p50 then
        v51 = p50.Character;
    else
        v51 = p50;
    end;

    if v51 then
        local v52 = u49[p50];

        if v52 and v52.Parent == v51 then
            return v52;
        end;

        u49[p50] = nil;
        local v53 = v51:FindFirstChildOfClass("Humanoid");

        if v53 then
            u49[p50] = v53;
        end;

        return v53;
    end;
end;

local components = CFrame.new().components;
local inverse = CFrame.new().inverse;
local math_acos2 = math.acos;

local function u60(p54, p55) -- Line: 256
    -- upvalues: components (copy), inverse (copy), math_acos2 (copy)
    local _, _, _, v56, _, _, _, v57, _, _, _, v58 = components(inverse(p54) * p55);
    local v59 = (v56 + v57 + v58 - 1) / 2;

    return v59 >= 0.999 and 0 or (v59 <= -0.999 and 3.141592653589793 or math_acos2(v59));
end;

local Signal = u25.Signal;
local Create = u25.Create;
local u72 = (function() -- Line: 280, Name: CreateController
    -- upvalues: localPlayer (copy), u49 (copy), Vector3_new (copy)
    local u61 = {
        TorsoLookPoint = nil
    };

    function u61.SetTorsoLookPoint(p62, u63) -- Line: 285
        -- upvalues: localPlayer (ref), u49 (ref), u61 (copy)
        local v64 = localPlayer;
        local v65;

        if v64 then
            v65 = v64.Character;
        else
            v65 = v64;
        end;

        local u66;

        if v65 then
            u66 = u49[v64];

            if not u66 or u66.Parent ~= v65 then
                u49[v64] = nil;
                u66 = v65:FindFirstChildOfClass("Humanoid");

                if u66 then
                    u49[v64] = u66;
                end;
            end;
        else
            u66 = nil;
        end;

        if u66 then
            u66.AutoRotate = false;
        end;

        u61.TorsoLookPoint = u63;
        p62:UpdateTorso();
        delay(2, function() -- Line: 293
            -- upvalues: u61 (ref), u63 (copy), u66 (copy)
            if u61.TorsoLookPoint == u63 then
                u61.TorsoLookPoint = nil;

                if u66 then
                    u66.AutoRotate = true;
                end;
            end;
        end);
    end;

    function u61.UpdateTorso(p67, p68) -- Line: 304
        -- upvalues: u61 (copy), localPlayer (ref), u49 (ref), Vector3_new (ref)
        if not u61.TorsoLookPoint then
            return;
        end;

        local TorsoLookPoint = u61.TorsoLookPoint;
        local v69 = localPlayer;
        local v70;

        if v69 then
            v70 = v69.Character;
        else
            v70 = v69;
        end;

        local v71;

        if v70 then
            v71 = u49[v69];

            if not v71 or v71.Parent ~= v70 then
                u49[v69] = nil;
                v71 = v70:FindFirstChildOfClass("Humanoid");

                if v71 then
                    u49[v69] = v71;
                end;
            end;
        else
            v71 = nil;
        end;

        if v71 then
            v71 = v71.Torso;
        end;

        if v71 then
            local unit = (TorsoLookPoint - v71.CFrame.p).unit;
            local unit2 = Vector3_new(unit.X, 0, unit.Z).unit;
            v71.CFrame = CFrame.new(v71.CFrame.p, v71.CFrame.p + unit2);
        end;
    end;

    return u61;
end)();

local function GetCharacter() -- Line: 328
    -- upvalues: localPlayer (copy)
    return localPlayer and localPlayer.Character;
end;

local function GetTorso() -- Line: 332
    -- upvalues: localPlayer (copy), u49 (copy)
    local v73 = localPlayer;
    local v74;

    if v73 then
        v74 = v73.Character;
    else
        v74 = v73;
    end;

    local v75;

    if v74 then
        v75 = u49[v73];

        if not v75 or v75.Parent ~= v74 then
            u49[v73] = nil;
            v75 = v74:FindFirstChildOfClass("Humanoid");

            if v75 then
                u49[v73] = v75;
            end;
        end;
    else
        v75 = nil;
    end;

    if v75 then
        v75 = v75.Torso;
    end;

    return v75;
end;

local function IsPartAHumanoid(p76) -- Line: 337
    local v77 = p76 and p76.Parent and p76.Parent:FindFirstChild("Humanoid") ~= nil;

    return v77;
end;

local function doAutoJump() -- Line: 341
    -- upvalues: localPlayer (copy), u49 (copy), Vector3_new (copy), workspace_FindPartOnRayWithIgnoreList (copy)
    local v78 = localPlayer and localPlayer.Character;

    if v78 == nil then
        return;
    end;

    local v79 = localPlayer;
    local v80;

    if v79 then
        v80 = v79.Character;
    else
        v80 = v79;
    end;

    local v81;

    if v80 then
        v81 = u49[v79];

        if not v81 or v81.Parent ~= v80 then
            u49[v79] = nil;
            v81 = v80:FindFirstChildOfClass("Humanoid");

            if v81 then
                u49[v79] = v81;
            end;
        end;
    else
        v81 = nil;
    end;

    if v81 == nil then
        return;
    end;

    local v82 = localPlayer;
    local v83;

    if v82 then
        v83 = v82.Character;
    else
        v83 = v82;
    end;

    local v84;

    if v83 then
        v84 = u49[v82];

        if not v84 or v84.Parent ~= v83 then
            u49[v82] = nil;
            v84 = v83:FindFirstChildOfClass("Humanoid");

            if v84 then
                u49[v82] = v84;
            end;
        end;
    else
        v84 = nil;
    end;

    if v84 then
        v84 = v84.Torso;
    end;

    if v84 == nil then
        return;
    end;

    local CFrame2 = v84.CFrame;
    local lookVector = CFrame2.lookVector;
    local p = CFrame2.p;
    local Ray_new_ret = Ray.new(p + Vector3_new(0, -v84.Size.Y / 2, 0), lookVector * 1.5);
    local Ray_new_ret2 = Ray.new(p + Vector3_new(0, 7 - v84.Size.Y, 0), lookVector * 1.5);
    local v85, _ = workspace_FindPartOnRayWithIgnoreList(workspace, Ray_new_ret, { v78 }, false);
    local v86, _ = workspace_FindPartOnRayWithIgnoreList(workspace, Ray_new_ret2, { v78 }, false);

    if v85 and (v86 == nil and v85.CanCollide == true) then
        local v87 = v85 and v85.Parent and v85.Parent:FindFirstChild("Humanoid") ~= nil;

        if not v87 then
            v81.Jump = true;
        end;
    end;
end;

local u88 = {
    [Enum.HumanoidStateType.FallingDown] = false,
    [Enum.HumanoidStateType.Flying] = false,
    [Enum.HumanoidStateType.Freefall] = false,
    [Enum.HumanoidStateType.GettingUp] = false,
    [Enum.HumanoidStateType.Ragdoll] = false,
    [Enum.HumanoidStateType.Running] = false,
    [Enum.HumanoidStateType.Seated] = false,
    [Enum.HumanoidStateType.Swimming] = false,
    [Enum.HumanoidStateType.Climbing] = false
};

local function enableAutoJump() -- Line: 394
    -- upvalues: localPlayer (copy), u49 (copy), u88 (copy)
    local v89 = localPlayer;
    local v90;

    if v89 then
        v90 = v89.Character;
    else
        v90 = v89;
    end;

    local v91;

    if v90 then
        v91 = u49[v89];

        if not v91 or v91.Parent ~= v90 then
            u49[v89] = nil;
            v91 = v90:FindFirstChildOfClass("Humanoid");

            if v91 then
                u49[v89] = v91;
            end;
        end;
    else
        v91 = nil;
    end;

    if v91 then
        v91 = v91:GetState();
    end;

    if v91 then
        return u88[v91] == nil;
    end;

    return false;
end;

local function getAutoJump() -- Line: 403
    return true;
end;

local function vec3IsZero(p92) -- Line: 407
    return p92.magnitude < 0.05;
end;

local function calcDesiredWalkVelocity() -- Line: 413
    return Vector3.new(1, 1, 1);
end;

local function preStepSimulatorSide(p93) -- Line: 418
    -- upvalues: localPlayer (copy), u49 (copy), u88 (copy), doAutoJump (copy)
    if true then
        local v94 = localPlayer;
        local v95;

        if v94 then
            v95 = v94.Character;
        else
            v95 = v94;
        end;

        local v96;

        if v95 then
            v96 = u49[v94];

            if not v96 or v96.Parent ~= v95 then
                u49[v94] = nil;
                v96 = v95:FindFirstChildOfClass("Humanoid");

                if v96 then
                    u49[v94] = v96;
                end;
            end;
        else
            v96 = nil;
        end;

        if v96 then
            v96 = v96:GetState();
        end;

        local v97;

        if v96 then
            v97 = u88[v96] == nil;
        else
            v97 = false;
        end;

        if v97 and (Vector3.new(1, 1, 1)).magnitude >= 0.05 then
            doAutoJump();
        end;
    end;
end;

local function AutoJumper() -- Line: 427
    -- upvalues: localPlayer (copy), u49 (copy), u88 (copy), doAutoJump (copy)
    local u98 = {};
    local u99 = false;
    local u100 = nil;

    function u98.Run(p101) -- Line: 432
        -- upvalues: u99 (ref), u100 (ref), u98 (copy)
        u99 = true;
        local u102 = nil;
        u102 = coroutine.create(function() -- Line: 435
            -- upvalues: u99 (ref), u102 (ref), u100 (ref), u98 (ref)
            while u99 and u102 == u100 do
                u98:Step();
                task.wait();
            end;
        end);
        u100 = u102;
        coroutine.resume(u102);
    end;

    function u98.Stop(p103) -- Line: 445
        -- upvalues: u99 (ref)
        u99 = false;
    end;

    function u98.Step(p104) -- Line: 449
        -- upvalues: localPlayer (ref), u49 (ref), u88 (ref), doAutoJump (ref)
        if true then
            local v105 = localPlayer;
            local v106;

            if v105 then
                v106 = v105.Character;
            else
                v106 = v105;
            end;

            local v107;

            if v106 then
                v107 = u49[v105];

                if not v107 or v107.Parent ~= v106 then
                    u49[v105] = nil;
                    v107 = v106:FindFirstChildOfClass("Humanoid");

                    if v107 then
                        u49[v105] = v107;
                    end;
                end;
            else
                v107 = nil;
            end;

            if v107 then
                v107 = v107:GetState();
            end;

            local v108;

            if v107 then
                v108 = u88[v107] == nil;
            else
                v108 = false;
            end;

            if v108 and (Vector3.new(1, 1, 1)).magnitude >= 0.05 then
                doAutoJump();
            end;
        end;
    end;

    return u98;
end;

local function CreateDestinationIndicator(p109) -- Line: 460
    -- upvalues: Create (copy)
    return Create("Part")({
        Name = "PathGlobe",
        TopSurface = "Smooth",
        BottomSurface = "Smooth",
        Shape = "Ball",
        CanCollide = false,
        Size = Vector3.new(2, 2, 2),
        Transparency = 0,
        Anchored = true,
        BrickColor = BrickColor.new("Institutional white"),
        CFrame = CFrame.new(p109)
    });
end;

local function Pather(u110, u111) -- Line: 477
    -- upvalues: Signal (copy), localPlayer (copy), u49 (copy), u72 (copy), Vector3_new (copy), u25 (copy), math_floor (copy), math_abs (copy), PathfindingService (copy), u1 (ref), math_acos (copy), math_deg (copy)
    local u112 = {
        Cancelled = false,
        Started = false,
        Finished = Signal.Create(),
        PathFailed = Signal.Create(),
        PathStarted = Signal.Create(),
        PathComputed = false
    };

    function u112.YieldUntilPointReached(p113, p114, p115, p116) -- Line: 489
        -- upvalues: localPlayer (ref), u49 (ref), u112 (copy), u72 (ref)
        local v117 = localPlayer;
        local v118;

        if v117 then
            v118 = v117.Character;
        else
            v118 = v117;
        end;

        local v119;

        if v118 then
            v119 = u49[v117];

            if not v119 or v119.Parent ~= v118 then
                u49[v117] = nil;
                v119 = v118:FindFirstChildOfClass("Humanoid");

                if v119 then
                    u49[v117] = v119;
                end;
            end;
        else
            v119 = nil;
        end;

        local v120;

        if v119 then
            v120 = v119.Torso;
        else
            v120 = v119;
        end;

        local v121 = tick();
        local v122 = v121;

        while v120 and (tick() - v121 < (p116 or 10000000) and u112.Cancelled == false) do
            local v123 = p115 - v120.CFrame.p;
            local magnitude = (v123 * Vector3.new(1, 0, 1)).magnitude;

            if magnitude < 6 and v123.Y >= 2.2 then
                v119.Jump = true;
            end;

            if magnitude < 2 then
                return true;
            end;

            if tick() - v122 > 1.5 then
                v119:MoveTo(p115);
                v122 = tick();
            end;

            u72:UpdateTorso(p115);
            task.wait();
        end;

        return false;
    end;

    function u112.Cancel(p124) -- Line: 520
        -- upvalues: u112 (copy), localPlayer (ref), u49 (ref)
        u112.Cancelled = true;
        local v125 = localPlayer;
        local v126;

        if v125 then
            v126 = v125.Character;
        else
            v126 = v125;
        end;

        local v127;

        if v126 then
            v127 = u49[v125];

            if not v127 or v127.Parent ~= v126 then
                u49[v125] = nil;
                v127 = v126:FindFirstChildOfClass("Humanoid");

                if v127 then
                    u49[v125] = v127;
                end;
            end;
        else
            v127 = nil;
        end;

        local v128;

        if v127 then
            v128 = v127.Torso;
        else
            v128 = v127;
        end;

        if v127 and v128 then
            v127:MoveTo(v128.CFrame.p);
        end;
    end;

    function u112.CheckOcclusion(p129, p130, p131, p132, p133) -- Line: 529
        -- upvalues: localPlayer (ref), u49 (ref), Vector3_new (ref), u25 (ref), math_floor (ref)
        local v134 = localPlayer;
        local v135;

        if v134 then
            v135 = v134.Character;
        else
            v135 = v134;
        end;

        local v136;

        if v135 then
            v136 = u49[v134];

            if not v136 or v136.Parent ~= v135 then
                u49[v134] = nil;
                v136 = v135:FindFirstChildOfClass("Humanoid");

                if v136 then
                    u49[v134] = v136;
                end;
            end;
        else
            v136 = nil;
        end;

        if v136 then
            v136 = v136.Torso;
        end;

        local v137 = p133 == nil and (v136 and Vector3_new(v136.Size.X / 2, 0, v136.Size.Z / 2) or Vector3.new(1, 0, 1)) or p133;
        local v138 = p131 - p130;
        local unit = v138.unit;
        local v139 = (Vector3.new(0, 1, 0)):Cross(unit) * v137;
        local v140, _ = u25.Raycast(Ray.new(p130 + v139, v138 + v139), true, { p132 });
        local v141, _ = u25.Raycast(Ray.new(p130, v138), true, { p132 });
        local v142, _ = u25.Raycast(Ray.new(p130 - v139, v138 - v139), true, { p132 });

        if v140 or (v141 or v142) then
            return false;
        end;

        local _ = (p131 + p130) / 2;

        for i = 1, math_floor(v138.magnitude / 2) do
            local v143, _ = u25.Raycast(Ray.new(p130 + unit * i * 2, Vector3.new(0, -7, 0)), true, { p132 });

            if not v143 then
                return false;
            end;

            local _ = i;
        end;

        return true;
    end;

    function u112.SmoothPoints(p144, p145) -- Line: 562
        -- upvalues: localPlayer (ref), u49 (ref), Vector3_new (ref), u25 (ref), u112 (copy), u110 (copy)
        local v146 = {};
        local v147 = localPlayer;
        local v148;

        if v147 then
            v148 = v147.Character;
        else
            v148 = v147;
        end;

        local v149;

        if v148 then
            v149 = u49[v147];

            if not v149 or v149.Parent ~= v148 then
                u49[v147] = nil;
                v149 = v148:FindFirstChildOfClass("Humanoid");

                if v149 then
                    u49[v147] = v149;
                end;
            end;
        else
            v149 = nil;
        end;

        if v149 then
            v149 = v149.Torso;
        end;

        for i = 1, #p145 do
            table.insert(v146, p145[i]);
            local _ = i;
        end;

        for i = #v146 - 1, 1, -1 do
            local v150;

            if i + 1 <= #v146 then
                local v151 = v146[i + 1];
                local v152 = v146[i];
                local v153 = v146[i - 1];

                if v153 == nil then
                    if v149 then
                        v153 = Vector3_new(v149.CFrame.p.X, v152.Y, v149.CFrame.p.Z);
                    else
                        v153 = v149;
                    end;
                end;

                if v153 and (u25.FuzzyEquals(v152.Y, v153.Y) and (u25.FuzzyEquals(v152.Y, v151.Y) and u112:CheckOcclusion(v153, v151, u110))) then
                    table.remove(v146, i);
                    local _ = i + 1;
                    v150 = i;
                else
                    v150 = i;
                end;
            else
                v150 = i;
            end;
        end;

        return v146;
    end;

    function u112.CheckNeighboringCells(p154, p155) -- Line: 596
        -- upvalues: localPlayer (ref), u49 (ref), u25 (ref), Vector3_new (ref), u112 (copy)
        local v156 = {};
        local v157 = localPlayer;
        local v158;

        if v157 then
            v158 = v157.Character;
        else
            v158 = v157;
        end;

        local v159;

        if v158 then
            v159 = u49[v157];

            if not v159 or v159.Parent ~= v158 then
                u49[v157] = nil;
                v159 = v158:FindFirstChildOfClass("Humanoid");

                if v159 then
                    u49[v157] = v159;
                end;
            end;
        else
            v159 = nil;
        end;

        if p155 then
            if v159 then
                v159 = v159.Torso;
            end;
        else
            v159 = p155;
        end;

        if v159 then
            local p = v159.CFrame.p;
            local v160 = Vector3_new(u25.Round(p.X - 2, 4) + 2, u25.Round(p.Y - 2, 4) + 2, u25.Round(p.Z - 2, 4) + 2);
            local v161 = {};
            table.insert(v161, v160 + Vector3.new(-4, 0, -4));
            table.insert(v161, v160 + Vector3.new(-4, 0, 4));
            table.insert(v161, v160 + Vector3.new(4, 0, -4));
            table.insert(v161, v160 + Vector3.new(4, 0, 4));

            for _, v in pairs(v161) do
                if u112:CheckOcclusion(v160, v, p155, Vector3.new(0, 0, 0)) then
                    table.insert(v156, v);
                end;
            end;
        end;

        return v156;
    end;

    function u112.ComputeDirectPath(p162) -- Line: 621
        -- upvalues: localPlayer (ref), u49 (ref), u111 (copy), u112 (copy), u110 (copy)
        local v163 = localPlayer;
        v163 = v163;
        local v164;

        if v163 then
            v164 = v163.Character;
        else
            v164 = v163;
        end;

        local v165;

        if v164 then
            v165 = u49[v163];

            if not v165 or v165.Parent ~= v164 then
                u49[v163] = nil;
                v165 = v164:FindFirstChildOfClass("Humanoid");

                if v165 then
                    u49[v163] = v165;
                end;
            end;
        else
            v165 = nil;
        end;

        if v165 then
            v165 = v165.Torso;
        end;

        if v165 then
            local p = v165.CFrame.p;
            local v166 = u111;

            if (v166 - p).magnitude < 150 then
                local u167 = v166 - (v166 - p).unit * 2;

                if u112:CheckOcclusion(p, u167, u110, Vector3.new(0, 0, 0)) then
                    return {
                        Status = Enum.PathStatus.Success,

                        GetPointCoordinates = function(p168) -- Line: 633, Name: GetPointCoordinates
                            -- upvalues: u167 (ref)
                            return { u167 };
                        end
                    };
                end;
            end;
        end;
    end;

    local function AllAxisInThreshhold(p169, p170, p171) -- Line: 642
        -- upvalues: math_abs (ref)
        local v172;

        if math_abs(p169.X - p170.X) <= p171 and math_abs(p169.Y - p170.Y) <= p171 then
            v172 = math_abs(p169.Z - p170.Z) <= p171;
        else
            v172 = false;
        end;

        return v172;
    end;

    function u112.ComputePath(p173) -- Line: 648
        -- upvalues: localPlayer (ref), u49 (ref), u112 (copy), PathfindingService (ref), u111 (copy), math_abs (ref), u110 (copy)
        local u174 = false;
        local v175 = localPlayer;
        local v176;

        if v175 then
            v176 = v175.Character;
        else
            v176 = v175;
        end;

        local u177;

        if v176 then
            u177 = u49[v175];

            if not u177 or u177.Parent ~= v176 then
                u49[v175] = nil;
                u177 = v176:FindFirstChildOfClass("Humanoid");

                if u177 then
                    u49[v175] = u177;
                end;
            end;
        else
            u177 = nil;
        end;

        if u177 then
            u177 = u177.Torso;
        end;

        if u177 then
            if u112.PathComputed then
                return;
            end;

            u112.PathComputed = true;

            if not pcall(function() -- Line: 657
                -- upvalues: u112 (ref), PathfindingService (ref), u177 (copy), u111 (ref), u174 (ref)
                u112.pathResult = PathfindingService:ComputeSmoothPathAsync(u177.CFrame.p - Vector3.new(0, 3, 0), u111, 400);
                u174 = true;
            end) then
                u112.pathResult = PathfindingService:ComputeRawPathAsync(u177.CFrame.p - Vector3.new(0, 3, 0), u111, 400);
                u174 = false;
            end;

            local v178 = u112.pathResult and u112.pathResult:GetPointCoordinates();
            u112.pointList = v178;
            local v179 = false;

            if u112.pathResult.Status == Enum.PathStatus.FailFinishNotEmpty then
                local v180 = u111 - workspace.CurrentCamera.CoordinateFrame.p;

                if v180.magnitude > 2 then
                    local u181 = u111 - v180.unit * 2.1;

                    if not pcall(function() -- Line: 674
                        -- upvalues: u112 (ref), PathfindingService (ref), u177 (copy), u181 (copy), u174 (ref)
                        u112.pathResult = PathfindingService:ComputeSmoothPathAsync(u177.CFrame.p, u181, 400);
                        u174 = true;
                    end) then
                        u112.pathResult = PathfindingService:ComputeRawPathAsync(u177.CFrame.p, u181, 400);
                        u174 = false;
                    end;

                    local v182 = u112.pathResult and u112.pathResult:GetPointCoordinates();
                    u112.pointList = v182;
                    v179 = true;
                end;
            end;

            if u112.pathResult.Status == Enum.PathStatus.ClosestNoPath and (#u112.pointList >= 1 and v179 == false) then
                local v183 = u112.pointList[#u112.pointList];
                local v184 = u111;
                local v185;

                if math_abs(v184.X - v183.X) <= 4 and math_abs(v184.Y - v183.Y) <= 4 then
                    v185 = math_abs(v184.Z - v183.Z) <= 4;
                else
                    v185 = false;
                end;

                if v185 and (u177.CFrame.p - u111).magnitude > (v183 - u111).magnitude then
                    u112.pathResult = {
                        Status = Enum.PathStatus.Success,

                        GetPointCoordinates = function(p186) -- Line: 691, Name: GetPointCoordinates
                            -- upvalues: u112 (ref)
                            return { u112.pointList };
                        end
                    };
                    v179 = true;
                end;
            end;

            if (u112.pathResult.Status == Enum.PathStatus.FailStartNotEmpty or u112.pathResult.Status == Enum.PathStatus.ClosestNoPath) and v179 == false then
                local v187 = u112:CheckNeighboringCells(u110);

                for _, v in pairs(v187) do
                    local u188 = nil;

                    if not pcall(function() -- Line: 702
                        -- upvalues: u188 (ref), PathfindingService (ref), v (copy), u111 (ref), u174 (ref)
                        u188 = PathfindingService:ComputeSmoothPathAsync(v, u111, 400);
                        u174 = true;
                    end) then
                        u188 = PathfindingService:ComputeRawPathAsync(v, u111, 400);
                        u174 = false;
                    end;

                    if u188 and u188.Status == Enum.PathStatus.Success then
                        u112.pathResult = u188;

                        if u112.pathResult then
                            u112.pointList = u112.pathResult:GetPointCoordinates();
                            table.insert(u112.pointList, 1, v);
                        end;

                        break;
                    end;
                end;
            end;
        end;

        return u174;
    end;

    function u112.IsValidPath(p189) -- Line: 733
        -- upvalues: u112 (copy)
        u112:ComputePath();

        return u112.pathResult.Status == Enum.PathStatus.Success;
    end;

    function u112.GetPathStatus(p190) -- Line: 739
        -- upvalues: u112 (copy)
        u112:ComputePath();

        return u112.pathResult.Status;
    end;

    function u112.Start(p191) -- Line: 744
        -- upvalues: u1 (ref), localPlayer (ref), u49 (ref), u112 (copy), math_abs (ref), math_acos (ref), math_deg (ref), u25 (ref), u110 (copy)
        if u1 then
            return;
        end;

        task.spawn(function() -- Line: 748
            -- upvalues: localPlayer (ref), u49 (ref), u112 (ref), math_abs (ref), math_acos (ref), math_deg (ref), u25 (ref), u110 (ref)
            task.wait();
            local v192 = localPlayer;
            local v193;

            if v192 then
                v193 = v192.Character;
            else
                v193 = v192;
            end;

            local v194;

            if v193 then
                v194 = u49[v192];

                if not v194 or v194.Parent ~= v193 then
                    u49[v192] = nil;
                    v194 = v193:FindFirstChildOfClass("Humanoid");

                    if v194 then
                        u49[v192] = v194;
                    end;
                end;
            else
                v194 = nil;
            end;

            local v195;

            if v194 then
                v195 = v194.Torso;
            else
                v195 = v194;
            end;

            if v195 then
                if u112.Started then
                    return;
                end;

                u112.Started = true;
                local v196 = u112:ComputePath();

                if u112:IsValidPath() then
                    u112.PathStarted:fire();
                    local v197 = v196 and u112.pointList or u112:SmoothPoints(u112.pointList);

                    for i, v in pairs(v197) do
                        if v194 then
                            if u112.Cancelled then
                                return;
                            end;

                            v194:MoveTo(v);
                            local magnitude = ((v195.CFrame.p - v) * Vector3.new(1, 0, 1)).magnitude;
                            local v198 = math_abs(v194.WalkSpeed) <= 0 and 10 or magnitude / math_abs(v194.WalkSpeed);
                            local u199 = true;

                            if i == 1 and CameraModule then
                                local v200 = CameraModule:LookAtPreserveHeight(v197[#v197]);
                                local _, _ = CameraModule:TweenCameraLook(v200);
                            end;

                            if (v194.Torso.CFrame.p - v).magnitude > 9 then
                                task.spawn(function() -- Line: 796
                                    -- upvalues: u199 (ref), u112 (ref), v (copy), math_acos (ref), math_deg (ref), u25 (ref)
                                    task.wait();

                                    while u199 and u112.Cancelled == false do
                                        if CameraModule then
                                            local v201 = math_deg((math_acos(((CameraModule:GetCameraLook() * Vector3.new(1, 0, 1)).unit:Dot(((v - CameraModule.cframe.p) * Vector3.new(1, 0, 1)).unit)))));

                                            if tick() - u25.GetLastInput() > 2 and workspace.CurrentCamera.FieldOfView / 2 < v201 then
                                                local v202 = CameraModule:LookAtPreserveHeight(v);
                                                local _, _ = CameraModule:TweenCameraLook(v202);
                                            end;
                                        end;

                                        task.wait(0.1);
                                    end;
                                end);
                            end;

                            local v203 = u112:YieldUntilPointReached(u110, v, v198 * 3 + 1);
                            u199 = false;

                            if not v203 then
                                u112.PathFailed:fire();

                                return;
                            end;
                        end;
                    end;

                    u112.Finished:fire();

                    return;
                end;
            end;

            u112.PathFailed:fire();
        end);
    end;

    return u112;
end;

local function FlashRed(u204) -- Line: 845
    local BrickColor2 = u204.BrickColor;
    local BrickColor_new_ret = BrickColor.new("Really red");
    local u205 = tick();
    task.spawn(function() -- Line: 850
        -- upvalues: u204 (copy), u205 (copy), BrickColor2 (copy), BrickColor_new_ret (copy)
        task.wait();

        while u204 and tick() - u205 < 4 do
            u204.BrickColor = BrickColor2;
            task.wait(0.13);

            if u204 then
                u204.BrickColor = BrickColor_new_ret;
            end;

            task.wait(0.13);
        end;
    end);
end;

local function IsInBottomLeft(p206) -- Line: 865
    -- upvalues: u25 (copy)
    local v207 = u25.ViewSizeY() * 0.33;
    local math_min_ret = math.min(v207, 250);
    local v208;

    if p206.X <= math_min_ret then
        v208 = p206.Y > u25.ViewSizeY() - math_min_ret;
    else
        v208 = false;
    end;

    return v208;
end;

local function IsInBottomRight(p209) -- Line: 871
    -- upvalues: u25 (copy)
    local v210 = u25.ViewSizeY() * 0.33;
    local math_min_ret = math.min(v210, 250);
    local v211;

    if p209.X >= u25.ViewSizeX() - math_min_ret then
        v211 = p209.Y > u25.ViewSizeY() - math_min_ret;
    else
        v211 = false;
    end;

    return v211;
end;

local function CheckAlive(p212) -- Line: 877
    -- upvalues: localPlayer (copy), u49 (copy)
    local v213 = localPlayer;
    local v214;

    if v213 then
        v214 = v213.Character;
    else
        v214 = v213;
    end;

    local v215;

    if v214 then
        v215 = u49[v213];

        if not v215 or v215.Parent ~= v214 then
            u49[v213] = nil;
            v215 = v214:FindFirstChildOfClass("Humanoid");

            if v215 then
                u49[v213] = v215;
            end;
        end;
    else
        v215 = nil;
    end;

    local v216;

    if v215 == nil then
        v216 = false;
    else
        v216 = v215.Health > 0;
    end;

    return v216;
end;

local function GetEquippedTool(p217) -- Line: 882
    if p217 ~= nil then
        for _, child in pairs(p217:GetChildren()) do
            if child:IsA("Tool") then
                return child;
            end;
        end;
    end;
end;

local function ExploreWithRayCast(p218, u219) -- Line: 892
    -- upvalues: u25 (copy), localPlayer (copy)
    local v220 = {};

    for i = 0, 15 do
        local v221 = CFrame.Angles(0, 0.39269908169872414 * i, 0) * u219;
        table.insert(v220, v221);
        local _ = i;
    end;

    local u222 = {};

    local function ExploreHeuristic() -- Line: 904
        -- upvalues: u222 (copy), u219 (copy)
        for _, v in pairs(u222) do
            v.Value = ((-1 * u219):Dot(v.Vector) + 1) / 2 * (v.Distance / 40);
        end;
    end;

    for _, v in pairs(v220) do
        local _, v223 = u25.Raycast(Ray.new(p218, v * 40), true, { localPlayer.Character });

        if v223 then
            table.insert(u222, {
                Vector = v,
                Distance = (v223 - p218).magnitude
            });
        else
            table.insert(u222, {
                Distance = 40,
                Vector = v
            });
        end;
    end;

    ExploreHeuristic();
    table.sort(u222, function(p224, p225) -- Line: 924
        return p224.Value > p225.Value;
    end);

    return u222;
end;

local u226 = 1;
local u227 = nil;
local u228 = nil;
local u229 = nil;
local u230 = nil;

local function CleanupPath() -- Line: 935
    -- upvalues: u2 (ref), u227 (ref), u229 (ref), u230 (ref), u228 (ref), Debris (copy)
    u2 = nil;

    if u227 then
        u227:Cancel();
    end;

    if u229 then
        u229:disconnect();
        u229 = nil;
    end;

    if u230 then
        u230:disconnect();
        u230 = nil;
    end;

    if u228 then
        Debris:AddItem(u228, 0);
        u228 = nil;
    end;
end;

local function getExtentsSize(p231) -- Line: 954
    -- upvalues: math_max (copy), math_min (copy), Vector3_new (copy)
    local X = p231[1].Position.X;
    local Y = p231[1].Position.Y;
    local Z = p231[1].Position.Z;
    local X2 = p231[1].Position.X;
    local Y2 = p231[1].Position.Y;
    local Z2 = p231[1].Position.Z;

    for i = 2, #p231 do
        X = math_max(X, p231[i].Position.X);
        Y = math_max(Y, p231[i].Position.Y);
        Z = math_max(Z, p231[i].Position.Z);
        X2 = math_min(X2, p231[i].Position.X);
        Y2 = math_min(Y2, p231[i].Position.Y);
        Z2 = math_min(Z2, p231[i].Position.Z);
        local _ = i;
    end;

    return Region3.new(Vector3_new(X2, Y2, Z2), (Vector3_new(X, Y, Z)));
end;

local function inExtents(p232, p233) -- Line: 972
    if p233.X < p232.CFrame.p.X - p232.Size.X / 2 or p233.X > p232.CFrame.p.X + p232.Size.X / 2 then
        return false;
    end;

    return p233.Z >= p232.CFrame.p.Z - p232.Size.Z / 2 and p233.Z <= p232.CFrame.p.Z + p232.Size.Z / 2;
end;

local u234 = nil;
local u235 = 0;
local u236 = 0;

local function OnTap(p237, u238) -- Line: 986
    -- upvalues: u226 (ref), localPlayer (copy), u49 (copy), u25 (copy), Mouse (copy), u2 (ref), u227 (ref), u229 (ref), u230 (ref), u228 (ref), Debris (copy), u235 (ref), GetEquippedTool (copy), u1 (ref), Pather (copy), u236 (ref), u3 (ref), CreateDestinationIndicator (copy), u234 (ref), ExploreWithRayCast (copy), getExtentsSize (copy), inExtents (copy), OnTap (copy)
    u226 = u226 + 1;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Character = localPlayer.Character;
    local v239 = localPlayer;
    v239 = v239;
    local v240;

    if v239 then
        v240 = v239.Character;
    else
        v240 = v239;
    end;

    local v241;

    if v240 then
        v241 = u49[v239];

        if not v241 or v241.Parent ~= v240 then
            u49[v239] = nil;
            v241 = v240:FindFirstChildOfClass("Humanoid");

            if v241 then
                u49[v239] = v241;
            end;
        end;
    else
        v241 = nil;
    end;

    local v242;

    if v241 == nil then
        v242 = false;
    else
        v242 = v241.Health > 0;
    end;

    if not v242 then
        return;
    end;

    if #p237 == 1 or u238 then
        if workspace_CurrentCamera then
            local UnitRay = u25.GetUnitRay(p237[1].x, p237[1].y, Mouse.ViewSizeX, Mouse.ViewSizeY, workspace_CurrentCamera);
            local Ray_new_ret = Ray.new(UnitRay.Origin, UnitRay.Direction * 400);
            local v243, v244 = u25.Raycast(Ray_new_ret, true, { Character });
            local u245, v246 = u25.FindChacterAncestor(v243);
            local u247 = Character and Character:FindFirstChild("Humanoid") and Character:FindFirstChild("Humanoid").Torso;
            local p = u247.CFrame.p;

            if u238 then
                u245 = nil;
            else
                u238 = v244;
            end;

            if u245 and (v246 and (v246.Torso and (v246.Torso.CFrame.p - u247.CFrame.p).magnitude < 7)) then
                u2 = nil;

                if u227 then
                    u227:Cancel();
                end;

                if u229 then
                    u229:disconnect();
                    u229 = nil;
                end;

                if u230 then
                    u230:disconnect();
                    u230 = nil;
                end;

                if u228 then
                    Debris:AddItem(u228, 0);
                    u228 = nil;
                end;

                local v248 = localPlayer;
                v248 = v248;
                local v249;

                if v248 then
                    v249 = v248.Character;
                else
                    v249 = v248;
                end;

                local v250;

                if v249 then
                    v250 = u49[v248];

                    if not v250 or v250.Parent ~= v249 then
                        u49[v248] = nil;
                        v250 = v249:FindFirstChildOfClass("Humanoid");

                        if v250 then
                            u49[v248] = v250;
                        end;
                    end;
                else
                    v250 = nil;
                end;

                if v250 then
                    v250:MoveTo(u238);
                end;

                u235 = u235 + 1;
                local v251 = GetEquippedTool(Character);

                if v251 then
                    v251:Activate();
                    LastFired = tick();
                end;
            elseif u238 and (Character and not u1) then
                local v252 = Pather(Character, u238);

                if v252:IsValidPath() then
                    u236 = 0;
                    localPlayer:Move(Vector3.new(1, 0, 0));
                    localPlayer:Move(Vector3.new(0, 0, 0));
                    v252:Start();

                    if u3 then
                        u3:Fire(false);
                    end;

                    u2 = nil;

                    if u227 then
                        u227:Cancel();
                    end;

                    if u229 then
                        u229:disconnect();
                        u229 = nil;
                    end;

                    if u230 then
                        u230:disconnect();
                        u230 = nil;
                    end;

                    if u228 then
                        Debris:AddItem(u228, 0);
                        u228 = nil;
                    end;

                    local u253 = CreateDestinationIndicator(u238);
                    u253.Parent = workspace_CurrentCamera;
                    u227 = v252;
                    u228 = u253;

                    if u234 then
                        u234:Run();
                    end;

                    u229 = v252.Finished:connect(function() -- Line: 1051
                        -- upvalues: u234 (ref), u253 (ref), u228 (ref), Debris (ref), u245 (ref), localPlayer (ref), u49 (ref), u235 (ref), GetEquippedTool (ref), Character (copy), u238 (ref), u247 (copy), p (copy), u25 (ref), ExploreWithRayCast (ref)
                        if u234 then
                            u234:Stop();
                        end;

                        if u253 then
                            if u228 == u253 then
                                u228 = nil;
                            end;

                            Debris:AddItem(u253, 0);
                            u253 = nil;
                        end;

                        if u245 then
                            local v254 = localPlayer;
                            local v255;

                            if v254 then
                                v255 = v254.Character;
                            else
                                v255 = v254;
                            end;

                            local v256;

                            if v255 then
                                v256 = u49[v254];

                                if not v256 or v256.Parent ~= v255 then
                                    u49[v254] = nil;
                                    v256 = v255:FindFirstChildOfClass("Humanoid");

                                    if v256 then
                                        u49[v254] = v256;
                                    end;
                                end;
                            else
                                v256 = nil;
                            end;

                            u235 = u235 + 1;
                            local v257 = GetEquippedTool(Character);

                            if v257 then
                                v257:Activate();
                                LastFired = tick();
                            end;

                            if v256 then
                                v256:MoveTo(u238);
                            end;
                        end;

                        local v258 = u247 and u247.CFrame.p;

                        if v258 and (p and tick() - u25.GetLastInput() > 2) then
                            local v259 = ExploreWithRayCast(v258, ((p - v258) * Vector3.new(1, 0, 1)).unit);

                            if v259[1] and (v259[1].Vector and (v259[1].Vector.magnitude >= 0.5 and (v259[1].Distance > 3 and CameraModule))) then
                                local v260 = CameraModule:LookAtPreserveHeight(v258 + v259[1].Vector * v259[1].Distance);
                                local _, _ = CameraModule:TweenCameraLook(v260);
                            end;
                        end;
                    end);
                    u230 = v252.PathFailed:connect(function() -- Line: 1088
                        -- upvalues: u234 (ref), u253 (ref), Debris (ref)
                        if u234 then
                            u234:Stop();
                        end;

                        if u253 then
                            local u261 = u253;
                            local BrickColor2 = u261.BrickColor;
                            local BrickColor_new_ret = BrickColor.new("Really red");
                            local u262 = tick();
                            task.spawn(function() -- Line: 850
                                -- upvalues: u261 (copy), u262 (copy), BrickColor2 (copy), BrickColor_new_ret (copy)
                                task.wait();

                                while u261 and tick() - u262 < 4 do
                                    u261.BrickColor = BrickColor2;
                                    task.wait(0.13);

                                    if u261 then
                                        u261.BrickColor = BrickColor_new_ret;
                                    end;

                                    task.wait(0.13);
                                end;
                            end);
                            Debris:AddItem(u253, 3);
                        end;
                    end);
                elseif u238 then
                    local u263 = CreateDestinationIndicator(u238);
                    local BrickColor2 = u263.BrickColor;
                    local BrickColor_new_ret = BrickColor.new("Really red");
                    local u264 = tick();
                    task.spawn(function() -- Line: 850
                        -- upvalues: u263 (copy), u264 (copy), BrickColor2 (copy), BrickColor_new_ret (copy)
                        task.wait();

                        while u263 and tick() - u264 < 4 do
                            u263.BrickColor = BrickColor2;
                            task.wait(0.13);

                            if u263 then
                                u263.BrickColor = BrickColor_new_ret;
                            end;

                            task.wait(0.13);
                        end;
                    end);
                    Debris:AddItem(u263, 1);
                    u263.Parent = workspace_CurrentCamera;

                    if u228 == nil then
                        u236 = u236 + 1;

                        if u236 >= 3 then
                            if u3 then
                                u3:Fire(true);
                            end;

                            u2 = nil;

                            if u227 then
                                u227:Cancel();
                            end;

                            if u229 then
                                u229:disconnect();
                                u229 = nil;
                            end;

                            if u230 then
                                u230:disconnect();
                                u230 = nil;
                            end;

                            if u228 then
                                Debris:AddItem(u228, 0);
                                u228 = nil;
                            end;
                        end;
                    end;
                end;
            elseif u238 and (Character and u1) then
                local v265 = CreateDestinationIndicator(u238);
                v265.Parent = workspace_CurrentCamera;
                u228 = v265;
                u2 = u238;
                local ConnectedParts = u1:GetConnectedParts(true);

                while task.wait() do
                    if not u1 or u228 ~= v265 then
                        Debris:AddItem(v265, 0);

                        if u1 == nil and v265 == u228 then
                            u2 = nil;
                            OnTap(p237, u238);
                        end;

                        break;
                    end;

                    if inExtents(getExtentsSize(ConnectedParts), v265.Position) then
                        Debris:AddItem(v265, 0);
                        u2 = nil;
                        break;
                    end;
                end;
            end;
        end;
    elseif #p237 >= 2 and workspace_CurrentCamera then
        u235 = u235 + 1;
        local v266 = u25.AveragePoints(p237);
        u25.GetUnitRay(v266.x, v266.y, Mouse.ViewSizeX, Mouse.ViewSizeY, workspace_CurrentCamera);
        local v267 = GetEquippedTool(Character);

        if v267 then
            v267:Activate();
            LastFired = tick();
        end;
    end;
end;

return function() -- Line: 1163, Name: CreateClickToMoveModule
    -- upvalues: RunService (copy), math_atan2 (copy), ClassicCamera (copy), Vector3_new (copy), math_sin (copy), CFrame_new (copy), u60 (ref), math_abs (copy), Vector2_new (copy), UserInputService (copy), u25 (copy), u3 (ref), u2 (ref), u227 (ref), u229 (ref), u230 (ref), u228 (ref), Debris (copy), OnTap (copy), u234 (ref), AutoJumper (copy), math_acos (copy), math_deg (copy), u1 (ref), math_min (copy), math_max (copy), u4 (ref), localPlayer (copy)
    local v268 = {};
    local _ = Enum.HumanoidStateType.Running;
    local u269 = {};
    local u270 = 0;
    local u271 = tick();
    local Vector2_new_ret2 = Vector2.new();
    local u272 = tick();
    local Vector2_new_ret3 = Vector2.new();
    local u273 = tick();
    local u274 = {
        [Enum.KeyCode.W] = true,
        [Enum.KeyCode.A] = true,
        [Enum.KeyCode.S] = true,
        [Enum.KeyCode.D] = true,
        [Enum.KeyCode.Up] = true,
        [Enum.KeyCode.Down] = true
    };
    local u275 = nil;
    local u276 = nil;
    local u277 = nil;
    local u278 = nil;
    local u279 = nil;
    local u280 = nil;
    local u281 = nil;
    local u282 = nil;
    local u283 = nil;
    local u284 = nil;

    local function disconnectEvent(p285) -- Line: 1197
        if p285 then
            p285:disconnect();
        end;
    end;

    local function DisconnectEvents() -- Line: 1203
        -- upvalues: u275 (ref), u276 (ref), u277 (ref), u278 (ref), u279 (ref), u280 (ref), u281 (ref), u283 (ref), u282 (ref), RunService (ref), u284 (ref)
        local v286 = u275;

        if v286 then
            v286:disconnect();
        end;

        local v287 = u276;

        if v287 then
            v287:disconnect();
        end;

        local v288 = u277;

        if v288 then
            v288:disconnect();
        end;

        local v289 = u278;

        if v289 then
            v289:disconnect();
        end;

        local v290 = u279;

        if v290 then
            v290:disconnect();
        end;

        local v291 = u280;

        if v291 then
            v291:disconnect();
        end;

        local v292 = u281;

        if v292 then
            v292:disconnect();
        end;

        local v293 = u283;

        if v293 then
            v293:disconnect();
        end;

        local v294 = u282;

        if v294 then
            v294:disconnect();
        end;

        pcall(function() -- Line: 1213
            -- upvalues: RunService (ref)
            RunService:UnbindFromRenderStep("ClickToMoveRenderUpdate");
        end);
        local v295 = u284;

        if v295 then
            v295:disconnect();
        end;
    end;

    local function IsFinite(p296) -- Line: 1219
        local v297;

        if p296 == p296 and p296 ~= (1 / 0) then
            v297 = p296 ~= (-1 / 0);
        else
            v297 = false;
        end;

        return v297;
    end;

    local function findAngleBetweenXZVectors(p298, p299) -- Line: 1223
        -- upvalues: math_atan2 (ref)
        return math_atan2(p299.X * p298.Z - p299.Z * p298.X, p299.X * p298.X + p299.Z * p298.Z);
    end;

    CameraModule = ClassicCamera();

    function CameraModule.LookAtPreserveHeight(p300, p301) -- Line: 1232
        -- upvalues: Vector3_new (ref)
        local p = workspace.CurrentCamera.Focus.p;
        local CameraModule_cframe = CameraModule.cframe;
        local magnitude = Vector3_new(CameraModule_cframe.lookVector.x, 0, CameraModule_cframe.lookVector.z).magnitude;
        local v302 = (Vector3_new(p301.x, p.y, p301.z) - p).unit * magnitude + Vector3_new(0, CameraModule_cframe.lookVector.y, 0);
        local v303 = p - v302.unit * (p - CameraModule_cframe.p).magnitude;

        return CFrame.new(v303, v303 + v302);
    end;

    local lerp = CFrame.new().lerp;

    function CameraModule.TweenCameraLook(u304, p305, p306) -- Line: 1249
        -- upvalues: math_sin (ref), CFrame_new (ref), u60 (ref), lerp (copy), math_atan2 (ref), math_abs (ref), Vector2_new (ref)
        local function SCurve(p307) -- Line: 1252
            return 1 / (1 + 2.718281828459 ^ (-p307 * 1.5));
        end;

        local function easeOutSine(p308, p309, p310, p311) -- Line: 1256
            -- upvalues: math_sin (ref)
            if p311 <= p308 then
                return p309 + p310;
            end;

            return p310 * math_sin(p308 / p311 * 1.5707963267948966) + p309;
        end;

        local u312 = CFrame_new(Vector3.new(0, 0, 0), u304:GetCameraLook());
        local u313 = p305 - p305.p;
        local v314 = u60(u312, u313);
        local v315 = v314 > 3.141592653589793 and 3.141592653589793 or (v314 < 0 and 0 or v314);
        local u316 = 0.65 * (1 / (1 + 2.718281828459 ^ (-(v315 - 0.7853981633974483) * 1.5))) + 0.15;

        if p306 then
            u316 = v315 / p306;
        end;

        local u317 = tick();
        local u318 = u317 + u316;

        function u304.UpdateTweenFunction() -- Line: 1271
            -- upvalues: u317 (copy), u316 (ref), math_sin (ref), lerp (ref), u312 (copy), u313 (copy), u304 (copy), math_atan2 (ref), math_abs (ref), Vector2_new (ref), u318 (copy)
            local v319 = tick() - u317;
            local v320 = u316;
            local v321 = v320 <= v319 and 1 or 1 * math_sin(v319 / v320 * 1.5707963267948966) + 0;
            local v322 = v321 > 1 and 1 or (v321 < 0 and 0 or v321);
            local lookVector = lerp(u312, u313, v322).lookVector;
            local CameraLook = u304:GetCameraLook();
            local v323 = math_atan2(CameraLook.X * lookVector.Z - CameraLook.Z * lookVector.X, CameraLook.X * lookVector.X + CameraLook.Z * lookVector.Z);
            local v324;

            if v323 == v323 and v323 ~= (1 / 0) then
                v324 = v323 ~= (-1 / 0);
            else
                v324 = false;
            end;

            if v324 and math_abs(v323) > 0.0001 then
                u304.RotateInput = u304.RotateInput + Vector2_new(v323, 0);
            end;

            return u318 <= v319 and true or v322 >= 1;
        end;
    end;

    local function OnTouchBegan(p325, p326) -- Line: 1286
        -- upvalues: u269 (copy), u270 (ref)
        if u269[p325] == nil and not p326 then
            u270 = u270 + 1;
        end;

        u269[p325] = p326;
    end;

    local function OnTouchChanged(p327, p328) -- Line: 1293
        -- upvalues: u269 (copy), u270 (ref)
        if u269[p327] == nil then
            u269[p327] = p328;

            if not p328 then
                u270 = u270 + 1;
            end;
        end;
    end;

    local function OnTouchEnded(p329, p330) -- Line: 1302
        -- upvalues: u269 (copy), u270 (ref)
        if u269[p329] ~= nil and u269[p329] == false then
            u270 = u270 - 1;
        end;

        u269[p329] = nil;
    end;

    local function OnCharacterAdded(p331) -- Line: 1314
        -- upvalues: DisconnectEvents (copy), u276 (ref), UserInputService (ref), u269 (copy), u270 (ref), u25 (ref), u3 (ref), u274 (copy), u2 (ref), u227 (ref), u229 (ref), u230 (ref), u228 (ref), Debris (ref), u271 (ref), Vector2_new_ret2 (ref), u272 (ref), Vector2_new_ret3 (ref), u277 (ref), u278 (ref), u273 (ref), OnTap (ref), u275 (ref), u234 (ref), AutoJumper (ref), Vector3_new (ref), math_acos (ref), math_deg (ref), u1 (ref), math_min (ref), math_max (ref), RunService (ref), u283 (ref), u4 (ref), u279 (ref), u284 (ref), u280 (ref), u282 (ref)
        DisconnectEvents();
        u276 = UserInputService.InputBegan:connect(function(p332, p333) -- Line: 1317
            -- upvalues: u269 (ref), u270 (ref), u25 (ref), u3 (ref), u274 (ref), u2 (ref), u227 (ref), u229 (ref), u230 (ref), u228 (ref), Debris (ref), u271 (ref), Vector2_new_ret2 (ref), u272 (ref), Vector2_new_ret3 (ref)
            if p332.UserInputType == Enum.UserInputType.Touch then
                if u269[p332] == nil and not p333 then
                    u270 = u270 + 1;
                end;

                u269[p332] = p333;
                local Position = p332.Position;
                local v334 = u25.ViewSizeY() * 0.33;
                local math_min_ret = math.min(v334, 250);
                local v335;

                if Position.X <= math_min_ret then
                    v335 = Position.Y > u25.ViewSizeY() - math_min_ret;
                else
                    v335 = false;
                end;

                local Position2 = p332.Position;
                local v336 = u25.ViewSizeY() * 0.33;
                local math_min_ret2 = math.min(v336, 250);
                local v337;

                if Position2.X >= u25.ViewSizeX() - math_min_ret2 then
                    v337 = Position2.Y > u25.ViewSizeY() - math_min_ret2;
                else
                    v337 = false;
                end;

                if v337 or v335 then
                    for i, _ in pairs(u269) do
                        if i ~= p332 then
                            local Position3 = i.Position;
                            local v338 = u25.ViewSizeY() * 0.33;
                            local math_min_ret3 = math.min(v338, 250);
                            local v339;

                            if Position3.X <= math_min_ret3 then
                                v339 = Position3.Y > u25.ViewSizeY() - math_min_ret3;
                            else
                                v339 = false;
                            end;

                            local Position4 = i.Position;
                            local v340 = u25.ViewSizeY() * 0.33;
                            local math_min_ret4 = math.min(v340, 250);
                            local v341;

                            if Position4.X >= u25.ViewSizeX() - math_min_ret4 then
                                v341 = Position4.Y > u25.ViewSizeY() - math_min_ret4;
                            else
                                v341 = false;
                            end;

                            if i.UserInputState ~= Enum.UserInputState.End and (v335 and v341 or v337 and v339) then
                                if u3 then
                                    u3:Fire(true);
                                end;

                                return;
                            end;
                        end;
                    end;
                end;
            end;

            if p333 == false and (p332.UserInputType == Enum.UserInputType.Keyboard and u274[p332.KeyCode]) then
                u2 = nil;

                if u227 then
                    u227:Cancel();
                end;

                if u229 then
                    u229:disconnect();
                    u229 = nil;
                end;

                if u230 then
                    u230:disconnect();
                    u230 = nil;
                end;

                if u228 then
                    Debris:AddItem(u228, 0);
                    u228 = nil;
                end;
            end;

            if p332.UserInputType == Enum.UserInputType.MouseButton1 then
                u271 = tick();
                Vector2_new_ret2 = p332.Position;
            end;

            if p332.UserInputType == Enum.UserInputType.MouseButton2 then
                u272 = tick();
                Vector2_new_ret3 = p332.Position;
            end;
        end);
        u277 = UserInputService.InputChanged:connect(function(p342, p343) -- Line: 1355
            -- upvalues: u269 (ref), u270 (ref)
            if p342.UserInputType == Enum.UserInputType.Touch and u269[p342] == nil then
                u269[p342] = p343;

                if not p343 then
                    u270 = u270 + 1;
                end;
            end;
        end);
        u278 = UserInputService.InputEnded:connect(function(p344, p345) -- Line: 1361
            -- upvalues: u269 (ref), u270 (ref), u273 (ref), u272 (ref), Vector2_new_ret3 (ref), OnTap (ref)
            if p344.UserInputType == Enum.UserInputType.Touch then
                if u269[p344] ~= nil and u269[p344] == false then
                    u270 = u270 - 1;
                end;

                u269[p344] = nil;
            end;

            if p344.UserInputType == Enum.UserInputType.MouseButton2 then
                u273 = tick();
                local Position = p344.Position;

                if u273 - u272 < 0.25 and (Position - Vector2_new_ret3).magnitude < 5 then
                    OnTap({ Position });
                end;
            end;
        end);
        u275 = UserInputService.TouchTap:connect(function(p346, p347) -- Line: 1376
            -- upvalues: OnTap (ref)
            if not p347 then
                OnTap(p346);
            end;
        end);

        if not UserInputService.TouchEnabled then
            if u234 then
                u234:Stop();
                u234 = nil;
            end;

            u234 = AutoJumper();
        end;

        local function getThrottleAndSteer(p348, p349) -- Line: 1390
            -- upvalues: Vector3_new (ref), math_acos (ref), math_deg (ref), u1 (ref), u2 (ref), math_min (ref), math_max (ref)
            local v350 = p349 - p348.Position;
            local unit = Vector3_new(v350.X, 0, v350.Z).unit;
            local unit2 = Vector3_new(p348.CFrame.lookVector.X, 0, p348.CFrame.lookVector.Z).unit;
            local magnitude = (unit - unit2).magnitude;
            local v351 = math_deg((math_acos((unit:Dot(unit2)))));
            local v352 = p348.CFrame:pointToObjectSpace(p349).X > 0;
            local v353 = magnitude > 1.8 and -1 or (magnitude < 0.25 and 1 or 0);
            local v354 = u1.Position - u2;
            local Velocity = u1.Velocity;

            if Velocity.magnitude * 1.5 > v354.magnitude then
                v353 = Velocity.magnitude * 0.5 <= v354.magnitude and 0 or -v353;
            end;

            local v355 = v351 > 5 and v351 < 175 and (v352 and 1 or -1) or 0;
            local v356 = math_deg(u1.RotVelocity.magnitude);
            local v357 = math_max(math_min(v351, 180 - v351), 10);

            if u1.RotVelocity.X < 0 == (v355 < 0) and v357 < v356 * 1.5 then
                v355 = v357 >= v356 * 0.5 and 0 or -v355;
            end;

            return v353, v355;
        end;

        local function Update() -- Line: 1436
            -- upvalues: u1 (ref), u2 (ref), getThrottleAndSteer (copy)
            if CameraModule then
                if CameraModule.UserPanningTheCamera then
                    CameraModule.UpdateTweenFunction = nil;
                elseif CameraModule.UpdateTweenFunction and CameraModule.UpdateTweenFunction() then
                    CameraModule.UpdateTweenFunction = nil;
                end;

                CameraModule:Update();
            end;

            if u1 and u2 then
                local v358, v359 = getThrottleAndSteer(u1, u2);
                u1.Throttle = v358;
                u1.Steer = v359;
            end;
        end;

        if not pcall(function() -- Line: 1460
            -- upvalues: RunService (ref), Update (copy)
            RunService:BindToRenderStep("ClickToMoveRenderUpdate", Enum.RenderPriority.Camera.Value - 1, Update);
        end) then
            if u283 then
                u283:disconnect();
            end;

            u283 = RunService.RenderStepped:connect(Update);
        end;

        local u360 = false;
        local u361 = false;

        local function onSeated(p362, p363, p364) -- Line: 1470
            -- upvalues: u4 (ref), u1 (ref), u234 (ref), u360 (ref), u361 (ref), AutoJumper (ref)
            if p363 then
                if u4 then
                    u4:Fire(true);
                end;

                if p364 and p364.ClassName == "VehicleSeat" then
                    u1 = p364;

                    if u234 then
                        u234:Stop();
                        u234 = nil;
                        u360 = true;
                    else
                        u360 = false;
                    end;

                    if p362.AutoJumpEnabled then
                        u361 = true;
                        p362.AutoJumpEnabled = false;
                    end;
                end;
            else
                u1 = nil;

                if u4 then
                    u4:Fire(false);
                end;

                if u360 then
                    u234 = AutoJumper();
                    u360 = false;
                end;

                if u361 then
                    p362.AutoJumpEnabled = true;
                    u361 = false;
                end;
            end;
        end;

        local function OnCharacterChildAdded(u365) -- Line: 1505
            -- upvalues: UserInputService (ref), u279 (ref), Debris (ref), u228 (ref), u234 (ref), u284 (ref), onSeated (copy), u4 (ref), u1 (ref), u360 (ref), u361 (ref)
            if UserInputService.TouchEnabled and u365:IsA("Tool") then
                u365.ManualActivationOnly = true;
            end;

            if u365:IsA("Humanoid") then
                local v366 = u279;

                if v366 then
                    v366:disconnect();
                end;

                u279 = u365.Died:connect(function() -- Line: 1513
                    -- upvalues: Debris (ref), u228 (ref), u234 (ref)
                    Debris:AddItem(u228, 1);

                    if u234 then
                        u234:Stop();
                        u234 = nil;
                    end;
                end);
                u284 = u365.Seated:connect(function(p367, p368) -- Line: 1522
                    -- upvalues: onSeated (ref), u365 (copy)
                    onSeated(u365, p367, p368);
                end);

                if u365.SeatPart then
                    local SeatPart = u365.SeatPart;

                    if u4 then
                        u4:Fire(true);
                    end;

                    if SeatPart and SeatPart.ClassName == "VehicleSeat" then
                        u1 = SeatPart;

                        if u234 then
                            u234:Stop();
                            u234 = nil;
                            u360 = true;
                        else
                            u360 = false;
                        end;

                        if u365.AutoJumpEnabled then
                            u361 = true;
                            u365.AutoJumpEnabled = false;
                        end;
                    end;
                end;
            end;
        end;

        u280 = p331.ChildAdded:connect(function(p369) -- Line: 1529
            -- upvalues: OnCharacterChildAdded (copy)
            OnCharacterChildAdded(p369);
        end);
        u282 = p331.ChildRemoved:connect(function(p370) -- Line: 1532
            -- upvalues: UserInputService (ref)
            if UserInputService.TouchEnabled and p370:IsA("Tool") then
                p370.ManualActivationOnly = false;
            end;
        end);

        for _, child in pairs(p331:GetChildren()) do
            OnCharacterChildAdded(child);
        end;
    end;

    local u371 = false;

    function v268.Stop(p372) -- Line: 1546
        -- upvalues: u371 (ref), DisconnectEvents (copy), u2 (ref), u227 (ref), u229 (ref), u230 (ref), u228 (ref), Debris (ref), u234 (ref), UserInputService (ref), localPlayer (ref)
        if u371 then
            DisconnectEvents();
            u2 = nil;

            if u227 then
                u227:Cancel();
            end;

            if u229 then
                u229:disconnect();
                u229 = nil;
            end;

            if u230 then
                u230:disconnect();
                u230 = nil;
            end;

            if u228 then
                Debris:AddItem(u228, 0);
                u228 = nil;
            end;

            if u234 then
                u234:Stop();
                u234 = nil;
            end;

            if CameraModule then
                CameraModule.UpdateTweenFunction = nil;
                CameraModule:SetEnabled(false);
            end;

            local v373 = UserInputService.TouchEnabled and localPlayer.Character;

            if v373 then
                for _, child in pairs(v373:GetChildren()) do
                    if child:IsA("Tool") then
                        child.ManualActivationOnly = false;
                    end;
                end;
            end;

            u2 = nil;
            u371 = false;
        end;
    end;

    function v268.Start(p374) -- Line: 1574
        -- upvalues: u371 (ref), localPlayer (ref), OnCharacterAdded (copy), u281 (ref)
        if not u371 then
            if localPlayer.Character then
                OnCharacterAdded(localPlayer.Character);
            end;

            u281 = localPlayer.CharacterAdded:connect(OnCharacterAdded);

            if CameraModule then
                CameraModule:SetEnabled(true);
            end;

            u371 = true;
        end;
    end;

    return v268;
end;