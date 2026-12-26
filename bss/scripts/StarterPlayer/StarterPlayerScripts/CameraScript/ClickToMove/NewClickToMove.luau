-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local PathfindingService = game:GetService("PathfindingService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local v1 = script:FindFirstAncestor("CameraScript");
local Invisicam = require(v1:WaitForChild("Invisicam"));
local OrbitalCamera = require(v1:WaitForChild("RootCamera"):WaitForChild("OrbitalCamera"));
local LocalPlayer = Players.LocalPlayer;
local PlayerScripts = LocalPlayer.PlayerScripts;
local ControlScript = PlayerScripts:FindFirstChild("ControlScript");
local u2 = nil;

if ControlScript then
    local MasterControl = ControlScript:FindFirstChild("MasterControl");

    if MasterControl then
        local TouchJump = MasterControl:FindFirstChild("TouchJump");

        if TouchJump then
            u2 = require(TouchJump);
        end;
    end;
end;

local workspace_FindPartOnRayWithIgnoreList = workspace.FindPartOnRayWithIgnoreList;
local math_min = math.min;
local math_max = math.max;
local math_atan2 = math.atan2;
local Vector3_new = Vector3.new;
local Vector2_new = Vector2.new;
local _ = CFrame.new;
local u3 = nil;
local u4 = nil;
local u5 = Vector2_new(0, 0);
local u6;

if UserInputService.TouchEnabled then
    u6 = Instance.new("BindableEvent");
    u6.Name = "OnClickToMoveFailStateChange";
    u6.Parent = PlayerScripts;
else
    u6 = nil;
end;

local u20 = {
    Signal = {
        Create = function() -- Line: 64, Name: Create
            local v7 = {};
            local BindableEvent = Instance.new("BindableEvent");
            local u8 = nil;
            local u9 = nil;

            function v7.fire(p10, ...) -- Line: 72
                -- upvalues: u8 (ref), u9 (ref), BindableEvent (copy)
                u8 = { ... };
                u9 = select("#", ...);
                BindableEvent:Fire();
            end;

            function v7.connect(p11, u12) -- Line: 78
                -- upvalues: BindableEvent (copy), u8 (ref), u9 (ref)
                if not u12 then
                    error("connect(nil)", 2);
                end;

                return BindableEvent.Event:connect(function() -- Line: 80
                    -- upvalues: u12 (copy), u8 (ref), u9 (ref)
                    u12(unpack(u8, 1, u9));
                end);
            end;

            function v7.wait(p13) -- Line: 85
                -- upvalues: BindableEvent (copy), u8 (ref), u9 (ref)
                BindableEvent.Event:wait();
                assert(u8, "Missing arg data, likely due to :TweenSize/Position corrupting threadrefs.");

                return unpack(u8, 1, u9);
            end;

            return v7;
        end
    },

    Create = function(u14) -- Line: 95, Name: Create
        return function(p15) -- Line: 96
            -- upvalues: u14 (copy)
            local Instance_new_ret = Instance.new(u14);

            for i, v in pairs(p15) do
                if type(i) == "number" then
                    v.Parent = Instance_new_ret;
                else
                    Instance_new_ret[i] = v;
                end;
            end;

            return Instance_new_ret;
        end;
    end,

    ViewSizeX = function() -- Line: 109, Name: ViewSizeX
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v16 = workspace_CurrentCamera and (workspace_CurrentCamera.ViewportSize.X or 0) or 0;
        local v17 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize.Y or 0;

        if v16 == 0 then
            return 1024;
        end;

        if v17 < v16 then
            return v16;
        end;

        return v17;
    end,

    ViewSizeY = function() -- Line: 125, Name: ViewSizeY
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v18 = workspace_CurrentCamera and (workspace_CurrentCamera.ViewportSize.X or 0) or 0;
        local v19 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize.Y or 0;

        if v19 == 0 then
            return 768;
        end;

        if v19 < v18 then
            return v19;
        end;

        return v18;
    end
};

local function FindChacterAncestor(p21) -- Line: 141
    -- upvalues: FindChacterAncestor (copy)
    if p21 then
        local Humanoid = p21:FindFirstChild("Humanoid");

        if Humanoid then
            return p21, Humanoid;
        end;

        return FindChacterAncestor(p21.Parent);
    end;
end;

u20.FindChacterAncestor = FindChacterAncestor;

local function Raycast(p22, p23, p24) -- Line: 153
    -- upvalues: workspace_FindPartOnRayWithIgnoreList (copy), Raycast (copy)
    local v25 = p24 or {};
    local v26, v27, v28, v29 = workspace_FindPartOnRayWithIgnoreList(workspace, p22, v25);

    if not v26 then
        return nil, nil;
    end;

    if not p23 or v26.CanCollide ~= false then
        return v26, v27, v28, v29;
    end;

    table.insert(v25, v26);

    return Raycast(p22, p23, v25);
end;

u20.Raycast = Raycast;

function u20.AveragePoints(p30) -- Line: 167
    -- upvalues: u5 (copy)
    local v31 = u5;

    if #p30 > 0 then
        for i = 1, #p30 do
            v31 = v31 + p30[i];
            local _ = i;
        end;

        v31 = v31 / #p30;
    end;

    return v31;
end;

function u20.FuzzyEquals(p32, p33) -- Line: 179
    local v34;

    if p33 < p32 + 0.1 then
        v34 = p32 - 0.1 < p33;
    else
        v34 = false;
    end;

    return v34;
end;

local u35 = 0;
UserInputService.InputBegan:connect(function(p36, p37) -- Line: 185
    -- upvalues: u35 (ref)
    if not (p37 or p36.UserInputType ~= Enum.UserInputType.Touch and (p36.UserInputType ~= Enum.UserInputType.MouseButton1 and p36.UserInputType ~= Enum.UserInputType.MouseButton2)) then
        u35 = tick();
    end;
end);

function u20.GetLastInput() -- Line: 194
    -- upvalues: u35 (ref)
    return u35;
end;

local u38 = {};

local function findPlayerHumanoid(p39) -- Line: 200
    -- upvalues: u38 (copy)
    local v40;

    if p39 then
        v40 = p39.Character;
    else
        v40 = p39;
    end;

    if v40 then
        local v41 = u38[p39];

        if v41 and v41.Parent == v40 then
            return v41;
        end;

        u38[p39] = nil;
        local v42 = v40:FindFirstChildOfClass("Humanoid");

        if v42 then
            u38[p39] = v42;
        end;

        return v42;
    end;
end;

local Signal = u20.Signal;
local _ = u20.Create;
local u43 = nil;

local function GetCharacter() -- Line: 225
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer and LocalPlayer.Character;
end;

local function GetTorso() -- Line: 229
    -- upvalues: LocalPlayer (copy), u38 (copy)
    local v44 = LocalPlayer;
    local v45;

    if v44 then
        v45 = v44.Character;
    else
        v45 = v44;
    end;

    local v46;

    if v45 then
        v46 = u38[v44];

        if not v46 or v46.Parent ~= v45 then
            u38[v44] = nil;
            v46 = v45:FindFirstChildOfClass("Humanoid");

            if v46 then
                u38[v44] = v46;
            end;
        end;
    else
        v46 = nil;
    end;

    if v46 then
        v46 = v46.Torso;
    end;

    return v46;
end;

local function getIgnoreList() -- Line: 234
    -- upvalues: u43 (ref), LocalPlayer (copy)
    if u43 then
        return u43;
    end;

    u43 = {};
    table.insert(u43, LocalPlayer and LocalPlayer.Character);

    return u43;
end;

local function createNewPopup(p47) -- Line: 247
    -- upvalues: u5 (copy), TweenService (copy)
    local ImageHandleAdornment = Instance.new("ImageHandleAdornment");
    ImageHandleAdornment.AlwaysOnTop = false;
    ImageHandleAdornment.Image = "rbxasset://textures/Cursors/Gamepad/Pointer@2x.png";
    ImageHandleAdornment.ZIndex = 2;
    local u48 = u5;

    if p47 == "DestinationPopup" then
        ImageHandleAdornment.Color3 = Color3.fromRGB(0, 175, 255);
        u48 = Vector2.new(4, 4);
    elseif p47 == "DirectWalkPopup" then
        ImageHandleAdornment.Color3 = Color3.fromRGB(255, 255, 100);
        u48 = Vector2.new(4, 4);
    elseif p47 == "FailurePopup" then
        ImageHandleAdornment.Color3 = Color3.fromRGB(255, 100, 100);
        u48 = Vector2.new(4, 4);
    elseif p47 == "PatherPopup" then
        ImageHandleAdornment.Color3 = Color3.fromRGB(255, 255, 255);
        u48 = Vector2.new(3, 3);
        ImageHandleAdornment.ZIndex = 1;
    end;

    return {
        Model = ImageHandleAdornment,

        TweenIn = function(p49) -- Line: 274, Name: TweenIn
            -- upvalues: TweenService (ref), u48 (ref)
            local v50 = TweenService:Create(p49.Model, TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false, 0), {
                Size = u48
            });
            v50:Play();

            return v50;
        end,

        TweenOut = function(p51) -- Line: 291, Name: TweenOut
            -- upvalues: TweenService (ref), u5 (ref)
            local v52 = TweenService:Create(p51.Model, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, 0), {
                Size = u5
            });
            v52:Play();

            return v52;
        end,

        Place = function(p53, p54, p55) -- Line: 308, Name: Place
            if not p53.Model.Parent then
                p53.Model.Parent = workspace.Terrain;
                p53.Model.Adornee = workspace.Terrain;
                p53.Model.CFrame = CFrame.new(p54, p55) * CFrame.Angles(1.5707963267948966, 0, 0) - Vector3.new(0, -0.2, 0);
            end;
        end
    };
end;

local function createPopupPath(u56, u57) -- Line: 320
    -- upvalues: createNewPopup (copy)
    local u58 = {};
    local u59 = false;

    local function killPopup(p60) -- Line: 325
        -- upvalues: u58 (copy)
        for i, v in pairs(u58) do
            if i <= p60 then
                local u61 = v:TweenOut();
                task.spawn(function() -- Line: 330
                    -- upvalues: u61 (copy), v (copy)
                    task.wait();
                    u61.Completed:wait();
                    v.Model:Destroy();
                end);
                u58[i] = nil;
            end;
        end;
    end;

    local function stopFunction() -- Line: 340
        -- upvalues: u59 (ref), killPopup (copy), u56 (copy)
        u59 = true;
        killPopup(#u56);
    end;

    task.spawn(function() -- Line: 345
        -- upvalues: u56 (copy), u59 (ref), u57 (copy), createNewPopup (ref), u58 (copy)
        task.wait();

        for i = 1, #u56 do
            if u59 then
                break;
            end;

            local v62;

            if i % u57 == 0 and i < #u56 then
                v62 = (u56[#u56].Position - u56[i].Position).magnitude > 4;
            else
                v62 = false;
            end;

            local v63;

            if v62 then
                local v64 = createNewPopup("PatherPopup");
                u58[i] = v64;
                local v65 = u56[i + 1];
                v64:Place(u56[i].Position, v65 and v65.Position or u56[#u56].Position);
                v64:TweenIn();
                task.wait(0.2);
                v63 = i;
            else
                v63 = i;
            end;
        end;
    end);

    return stopFunction, killPopup;
end;

local function Pather(p66, p67, p68) -- Line: 369
    -- upvalues: Signal (copy), LocalPlayer (copy), u38 (copy), PathfindingService (copy), u3 (ref), createPopupPath (copy), workspace_FindPartOnRayWithIgnoreList (copy), u43 (ref)
    local u69 = {
        Cancelled = false,
        Started = false,
        Finished = Signal.Create(),
        PathFailed = Signal.Create(),
        PathStarted = Signal.Create(),
        PathComputing = false,
        PathComputed = false,
        TargetPoint = p67,
        TargetSurfaceNormal = p68,
        MoveToConn = nil,
        CurrentPoint = 0
    };

    function u69.Cleanup(p70) -- Line: 388
        -- upvalues: u69 (copy)
        if u69.stopTraverseFunc then
            u69.stopTraverseFunc();
        end;

        if u69.MoveToConn then
            u69.MoveToConn:disconnect();
            u69.MoveToConn = nil;
            u69.humanoid = nil;
        end;

        u69.humanoid = nil;
    end;

    function u69.Cancel(p71) -- Line: 402
        -- upvalues: u69 (copy)
        u69.Cancelled = true;
        u69:Cleanup();
    end;

    function u69.ComputePath(p72) -- Line: 407
        -- upvalues: LocalPlayer (ref), u38 (ref), u69 (copy), PathfindingService (ref)
        local v73 = LocalPlayer;
        local v74;

        if v73 then
            v74 = v73.Character;
        else
            v74 = v73;
        end;

        local u75;

        if v74 then
            u75 = u38[v73];

            if not u75 or u75.Parent ~= v74 then
                u38[v73] = nil;
                u75 = v74:FindFirstChildOfClass("Humanoid");

                if u75 then
                    u38[v73] = u75;
                end;
            end;
        else
            u75 = nil;
        end;

        if u75 then
            u75 = u75.Torso;
        end;

        if u75 then
            if u69.PathComputed or u69.PathComputing then
                return;
            end;

            u69.PathComputing = true;
            pcall(function() -- Line: 414
                -- upvalues: u69 (ref), PathfindingService (ref), u75 (copy)
                u69.pathResult = PathfindingService:FindPathAsync(u75.CFrame.p, u69.TargetPoint);
            end);
            local v76 = u69.pathResult and u69.pathResult:GetWaypoints();
            u69.pointList = v76;
            u69.PathComputing = false;
            u69.PathComputed = u69.pathResult and u69.pathResult.Status == Enum.PathStatus.Success and true or false;
        end;

        return true;
    end;

    function u69.IsValidPath(p77) -- Line: 424
        -- upvalues: u69 (copy)
        if not u69.pathResult then
            u69:ComputePath();
        end;

        return u69.pathResult.Status == Enum.PathStatus.Success;
    end;

    function u69.OnPointReached(p78, p79) -- Line: 431
        -- upvalues: u69 (copy)
        if not p79 or u69.Cancelled then
            u69.PathFailed:fire();
            u69:Cleanup();

            return;
        end;

        u69.CurrentPoint = u69.CurrentPoint + 1;

        if u69.CurrentPoint > #u69.pointList then
            if u69.stopTraverseFunc then
                u69.stopTraverseFunc();
            end;

            u69.Finished:fire();
            u69:Cleanup();

            return;
        end;

        if u69.CurrentPoint + 1 <= #u69.pointList and u69.pointList[u69.CurrentPoint + 1].Action == Enum.PathWaypointAction.Jump then
            local State = u69.humanoid:GetState();

            if State == Enum.HumanoidStateType.FallingDown or (State == Enum.HumanoidStateType.Freefall or State == Enum.HumanoidStateType.Jumping) then
                u69.humanoid.FreeFalling:wait();
                task.wait(0.1);
            end;
        end;

        if u69.setPointFunc then
            u69.setPointFunc(u69.CurrentPoint);
        end;

        local v80 = u69.pointList[u69.CurrentPoint];

        if v80.Action == Enum.PathWaypointAction.Jump then
            u69.humanoid.Jump = true;
        end;

        u69.humanoid:MoveTo(v80.Position);
    end;

    function u69.Start(p81) -- Line: 484
        -- upvalues: u3 (ref), u69 (copy), LocalPlayer (ref), u38 (ref), createPopupPath (ref)
        if u3 then
            return;
        end;

        local v82 = LocalPlayer;
        local v83;

        if v82 then
            v83 = v82.Character;
        else
            v83 = v82;
        end;

        local v84;

        if v83 then
            v84 = u38[v82];

            if not v84 or v84.Parent ~= v83 then
                u38[v82] = nil;
                v84 = v83:FindFirstChildOfClass("Humanoid");

                if v84 then
                    u38[v82] = v84;
                end;
            end;
        else
            v84 = nil;
        end;

        u69.humanoid = v84;

        if u69.Started then
            return;
        end;

        u69.Started = true;
        local v85, v86 = createPopupPath(u69.pointList, 4);
        u69.stopTraverseFunc = v85;
        u69.setPointFunc = v86;

        if #u69.pointList <= 0 then
            u69.PathFailed:fire();

            if u69.stopTraverseFunc then
                u69.stopTraverseFunc();
            end;

            return;
        end;

        u69.MoveToConn = u69.humanoid.MoveToFinished:connect(function(p87) -- Line: 499
            -- upvalues: u69 (ref)
            u69:OnPointReached(p87);
        end);
        u69.CurrentPoint = 1;
        u69:OnPointReached(true);
    end;

    u69:ComputePath();

    if not u69.PathComputed then
        local Ray_new_ret = Ray.new(u69.TargetPoint + u69.TargetSurfaceNormal * 1.5, Vector3.new(0, -50, 0));
        local l_workspace = workspace;
        local v88;

        if u43 then
            v88 = u43;
        else
            u43 = {};
            table.insert(u43, LocalPlayer and LocalPlayer.Character);
            v88 = u43;
        end;

        local v89, v90 = workspace_FindPartOnRayWithIgnoreList(l_workspace, Ray_new_ret, v88);

        if v89 then
            u69.TargetPoint = v90;
        end;

        u69:ComputePath();
    end;

    return u69;
end;

local function IsInBottomLeft(p91) -- Line: 528
    -- upvalues: u20 (copy), math_min (copy)
    local v92 = math_min(u20.ViewSizeY() * 0.33, 250);
    local v93;

    if p91.X <= v92 then
        v93 = p91.Y > u20.ViewSizeY() - v92;
    else
        v93 = false;
    end;

    return v93;
end;

local function IsInBottomRight(p94) -- Line: 534
    -- upvalues: u20 (copy), math_min (copy)
    local v95 = math_min(u20.ViewSizeY() * 0.33, 250);
    local v96;

    if p94.X >= u20.ViewSizeX() - v95 then
        v96 = p94.Y > u20.ViewSizeY() - v95;
    else
        v96 = false;
    end;

    return v96;
end;

local function CheckAlive(p97) -- Line: 540
    -- upvalues: LocalPlayer (copy), u38 (copy)
    local v98 = LocalPlayer;
    local v99;

    if v98 then
        v99 = v98.Character;
    else
        v99 = v98;
    end;

    local v100;

    if v99 then
        v100 = u38[v98];

        if not v100 or v100.Parent ~= v99 then
            u38[v98] = nil;
            v100 = v99:FindFirstChildOfClass("Humanoid");

            if v100 then
                u38[v98] = v100;
            end;
        end;
    else
        v100 = nil;
    end;

    local v101;

    if v100 == nil then
        v101 = false;
    else
        v101 = v100.Health > 0;
    end;

    return v101;
end;

local function GetEquippedTool(p102) -- Line: 545
    if p102 ~= nil then
        for _, child in pairs(p102:GetChildren()) do
            if child:IsA("Tool") then
                return child;
            end;
        end;
    end;
end;

local u103 = nil;
local u104 = nil;
local u105 = nil;
local u106 = nil;

local function CleanupPath() -- Line: 560
    -- upvalues: u4 (ref), u103 (ref), u105 (ref), u106 (ref), u104 (ref)
    u4 = nil;

    if u103 then
        u103:Cancel();
    end;

    if u105 then
        u105:disconnect();
        u105 = nil;
    end;

    if u106 then
        u106:disconnect();
        u106 = nil;
    end;

    if u104 then
        local u107 = u104;
        local v108 = u107:TweenOut();
        local u109 = nil;
        u109 = v108.Completed:connect(function() -- Line: 577
            -- upvalues: u109 (ref), u107 (copy)
            u109:disconnect();
            u107.Model:Destroy();
        end);
        u104 = nil;
    end;
end;

local function getExtentsSize(p110) -- Line: 585
    -- upvalues: math_max (copy), math_min (copy), Vector3_new (copy)
    local v111 = (1 / 0);
    local v112 = (1 / 0);
    local v113 = (-1 / 0);
    local v114 = (-1 / 0);
    local v115 = (-1 / 0);
    local v116 = (1 / 0);

    for i = 1, #p110 do
        v113 = math_max(v113, p110[i].Position.X);
        v114 = math_max(v114, p110[i].Position.Y);
        v115 = math_max(v115, p110[i].Position.Z);
        v116 = math_min(v116, p110[i].Position.X);
        v111 = math_min(v111, p110[i].Position.Y);
        v112 = math_min(v112, p110[i].Position.Z);
        local _ = i;
    end;

    return Region3.new(Vector3_new(v116, v111, v112), (Vector3_new(v113, v114, v115)));
end;

local function inExtents(p117, p118) -- Line: 595
    if p118.X < p117.CFrame.p.X - p117.Size.X / 2 or p118.X > p117.CFrame.p.X + p117.Size.X / 2 then
        return false;
    end;

    return p118.Z >= p117.CFrame.p.Z - p117.Size.Z / 2 and p118.Z <= p117.CFrame.p.Z + p117.Size.Z / 2;
end;

local u119 = 0;

local function OnTap(p120, u121) -- Line: 607
    -- upvalues: LocalPlayer (copy), u38 (copy), u43 (ref), Invisicam (copy), u20 (copy), CleanupPath (copy), GetEquippedTool (copy), u3 (ref), Pather (copy), u119 (ref), u6 (ref), createNewPopup (copy), Vector3_new (copy), u103 (ref), u104 (ref), u105 (ref), u106 (ref), u4 (ref), getExtentsSize (copy), inExtents (copy), OnTap (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Character = LocalPlayer.Character;
    local v122 = LocalPlayer;
    local v123;

    if v122 then
        v123 = v122.Character;
    else
        v123 = v122;
    end;

    local v124;

    if v123 then
        v124 = u38[v122];

        if not v124 or v124.Parent ~= v123 then
            u38[v122] = nil;
            v124 = v123:FindFirstChildOfClass("Humanoid");

            if v124 then
                u38[v122] = v124;
            end;
        end;
    else
        v124 = nil;
    end;

    local v125;

    if v124 == nil then
        v125 = false;
    else
        v125 = v124.Health > 0;
    end;

    if not v125 then
        return;
    end;

    if #p120 == 1 or u121 then
        if workspace_CurrentCamera then
            local v126 = workspace_CurrentCamera:ScreenPointToRay(p120[1].x, p120[1].y);
            local Ray_new_ret = Ray.new(v126.Origin, v126.Direction * 400);
            local v127;

            if u43 then
                v127 = u43;
            else
                u43 = {};
                table.insert(u43, LocalPlayer and LocalPlayer.Character);
                v127 = u43;
            end;

            local ObscuredParts = Invisicam:GetObscuredParts();
            local v128 = {};

            for i, _ in pairs(ObscuredParts) do
                v128[#v128 + 1] = i;
            end;

            for i = 1, #v127 do
                v128[#v128 + 1] = v127[i];
                local _ = i;
            end;

            local v129 = LocalPlayer;
            local v130;

            if v129 then
                v130 = v129.Character;
            else
                v130 = v129;
            end;

            local v131;

            if v130 then
                v131 = u38[v129];

                if not v131 or v131.Parent ~= v130 then
                    u38[v129] = nil;
                    v131 = v130:FindFirstChildOfClass("Humanoid");

                    if v131 then
                        u38[v129] = v131;
                    end;
                end;
            else
                v131 = nil;
            end;

            local v132, v133, v134, _ = u20.Raycast(Ray_new_ret, true, v128);
            local u135, v136 = u20.FindChacterAncestor(v132);
            local v137 = LocalPlayer;
            local v138;

            if v137 then
                v138 = v137.Character;
            else
                v138 = v137;
            end;

            local v139;

            if v138 then
                v139 = u38[v137];

                if not v139 or v139.Parent ~= v138 then
                    u38[v137] = nil;
                    v139 = v138:FindFirstChildOfClass("Humanoid");

                    if v139 then
                        u38[v137] = v139;
                    end;
                end;
            else
                v139 = nil;
            end;

            if v139 then
                v139 = v139.Torso;
            end;

            local p = v139.CFrame.p;

            if u121 then
                u135 = nil;
            else
                u121 = v133;
            end;

            if u135 and (v136 and (v136.Torso and (v136.Torso.CFrame.p - v139.CFrame.p).magnitude < 7)) then
                CleanupPath();

                if v131 then
                    v131:MoveTo(u121);
                end;

                local v140 = GetEquippedTool(Character);

                if v140 then
                    v140:Activate();
                    LastFired = tick();
                end;
            elseif u121 and (Character and not u3) then
                local v141 = Pather(Character, u121, v134);

                if v141:IsValidPath() then
                    u119 = 0;
                    v141:Start();

                    if u6 then
                        u6:Fire(false);
                    end;

                    CleanupPath();
                    local u142 = createNewPopup("DestinationPopup");
                    u142:Place(u121, (Vector3_new(0, u121.y, 0)));
                    local u143 = createNewPopup("FailurePopup");
                    u142:TweenIn();
                    u103 = v141;
                    u104 = u142;
                    u105 = v141.Finished:connect(function() -- Line: 675
                        -- upvalues: u142 (ref), u104 (ref), u135 (ref), LocalPlayer (ref), u38 (ref), GetEquippedTool (ref), Character (copy), u121 (ref)
                        if u142 then
                            if u104 == u142 then
                                u104 = nil;
                            end;

                            local v144 = u142:TweenOut();
                            local u145 = nil;
                            u145 = v144.Completed:connect(function() -- Line: 682
                                -- upvalues: u145 (ref), u142 (ref)
                                u145:disconnect();
                                u142.Model:Destroy();
                                u142 = nil;
                            end);
                        end;

                        if u135 then
                            local v146 = LocalPlayer;
                            v146 = v146;
                            local v147;

                            if v146 then
                                v147 = v146.Character;
                            else
                                v147 = v146;
                            end;

                            local v148;

                            if v147 then
                                v148 = u38[v146];

                                if not v148 or v148.Parent ~= v147 then
                                    u38[v146] = nil;
                                    v148 = v147:FindFirstChildOfClass("Humanoid");

                                    if v148 then
                                        u38[v146] = v148;
                                    end;
                                end;
                            else
                                v148 = nil;
                            end;

                            local v149 = GetEquippedTool(Character);

                            if v149 then
                                v149:Activate();
                                LastFired = tick();
                            end;

                            if v148 then
                                v148:MoveTo(u121);
                            end;
                        end;
                    end);
                    u106 = v141.PathFailed:connect(function() -- Line: 701
                        -- upvalues: u143 (ref), u121 (ref), Vector3_new (ref)
                        if u143 then
                            u143:Place(u121, (Vector3_new(0, u121.y, 0)));
                            u143:TweenIn().Completed:wait();
                            u143:TweenOut().Completed:wait();
                            u143.Model:Destroy();
                            u143 = nil;
                        end;
                    end);
                elseif u121 then
                    local u150;

                    if (u121 - p).Magnitude < 25 and (p.y - u121.y > -3 and v131) then
                        if v131.Sit then
                            v131.Jump = true;
                        end;

                        v131:MoveTo(u121);
                        u150 = true;
                    else
                        u150 = false;
                    end;

                    task.spawn(function() -- Line: 728
                        -- upvalues: createNewPopup (ref), u150 (ref), u121 (ref), Vector3_new (ref)
                        task.wait();
                        local v151 = createNewPopup(u150 and "DirectWalkPopup" or "FailurePopup");
                        v151:Place(u121, (Vector3_new(0, u121.y, 0)));
                        v151:TweenIn().Completed:wait();
                        v151:TweenOut().Completed:wait();
                        v151.Model:Destroy();
                    end);
                end;
            elseif u121 and (Character and u3) then
                local u152 = createNewPopup("DestinationPopup");
                u104 = u152;
                u152:Place(u121, (Vector3_new(0, u121.y, 0)));
                u152:TweenIn();
                u4 = u121;
                local ConnectedParts = u3:GetConnectedParts(true);

                while task.wait() do
                    if not u3 or u104 ~= u152 then
                        if u3 == nil and u152 == u104 then
                            u4 = nil;
                            OnTap(p120, u121);
                        end;

                        task.spawn(function() -- Line: 770
                            -- upvalues: u152 (copy)
                            task.wait();
                            u152:TweenOut().Completed:wait();
                            u152.Model:Destroy();
                        end);
                        break;
                    end;

                    if inExtents(getExtentsSize(ConnectedParts), u121) then
                        task.spawn(function() -- Line: 755
                            -- upvalues: u152 (copy)
                            u152:TweenOut().Completed:wait();
                            u152.Model:Destroy();
                        end);
                        u4 = nil;
                        break;
                    end;
                end;
            end;
        end;
    elseif #p120 >= 2 and workspace_CurrentCamera then
        local v153 = u20.AveragePoints(p120);
        workspace_CurrentCamera:ScreenPointToRay(v153.x, v153.y);
        local v154 = GetEquippedTool(Character);

        if v154 then
            v154:Activate();
            LastFired = tick();
        end;
    end;
end;

return function() -- Line: 797, Name: CreateClickToMoveModule
    -- upvalues: Vector2_new (copy), RunService (copy), math_atan2 (copy), OrbitalCamera (copy), UserInputService (copy), u20 (copy), math_min (copy), u6 (ref), CleanupPath (copy), OnTap (copy), u3 (ref), u4 (ref), u2 (ref), u104 (ref), Debris (copy), LocalPlayer (copy)
    local v155 = {};
    local _ = Enum.HumanoidStateType.Running;
    local u156 = {};
    local u157 = 0;
    local u158 = tick();
    local u159 = Vector2_new();
    local u160 = tick();
    local u161 = Vector2_new();
    local u162 = tick();
    local u163 = {
        [Enum.KeyCode.W] = true,
        [Enum.KeyCode.A] = true,
        [Enum.KeyCode.S] = true,
        [Enum.KeyCode.D] = true,
        [Enum.KeyCode.Up] = true,
        [Enum.KeyCode.Down] = true
    };
    local u164 = nil;
    local u165 = nil;
    local u166 = nil;
    local u167 = nil;
    local u168 = nil;
    local u169 = nil;
    local u170 = nil;
    local u171 = nil;
    local u172 = nil;

    local function disconnectEvent(p173) -- Line: 831
        if p173 then
            p173:disconnect();
        end;
    end;

    local function DisconnectEvents() -- Line: 837
        -- upvalues: u164 (ref), u165 (ref), u166 (ref), u167 (ref), u168 (ref), u169 (ref), u170 (ref), u171 (ref), RunService (ref), u172 (ref)
        local v174 = u164;

        if v174 then
            v174:disconnect();
        end;

        local v175 = u165;

        if v175 then
            v175:disconnect();
        end;

        local v176 = u166;

        if v176 then
            v176:disconnect();
        end;

        local v177 = u167;

        if v177 then
            v177:disconnect();
        end;

        local v178 = u168;

        if v178 then
            v178:disconnect();
        end;

        local v179 = u169;

        if v179 then
            v179:disconnect();
        end;

        local v180 = u170;

        if v180 then
            v180:disconnect();
        end;

        local v181 = u171;

        if v181 then
            v181:disconnect();
        end;

        pcall(function() -- Line: 847
            -- upvalues: RunService (ref)
            RunService:UnbindFromRenderStep("ClickToMoveRenderUpdate");
        end);
        local v182 = u172;

        if v182 then
            v182:disconnect();
        end;
    end;

    local function IsFinite(p183) -- Line: 853
        local v184;

        if p183 == p183 and p183 ~= (1 / 0) then
            v184 = p183 ~= (-1 / 0);
        else
            v184 = false;
        end;

        return v184;
    end;

    local function findAngleBetweenXZVectors(p185, p186) -- Line: 857
        -- upvalues: math_atan2 (ref)
        return math_atan2(p186.X * p185.Z - p186.Z * p185.X, p186.X * p185.X + p186.Z * p185.Z);
    end;

    CameraModule = OrbitalCamera();

    local function OnTouchBegan(p187, p188) -- Line: 864
        -- upvalues: u156 (copy), u157 (ref)
        if u156[p187] == nil and not p188 then
            u157 = u157 + 1;
        end;

        u156[p187] = p188;
    end;

    local function OnTouchChanged(p189, p190) -- Line: 871
        -- upvalues: u156 (copy), u157 (ref)
        if u156[p189] == nil then
            u156[p189] = p190;

            if not p190 then
                u157 = u157 + 1;
            end;
        end;
    end;

    local function OnTouchEnded(p191, p192) -- Line: 880
        -- upvalues: u156 (copy), u157 (ref)
        if u156[p191] ~= nil and u156[p191] == false then
            u157 = u157 - 1;
        end;

        u156[p191] = nil;
    end;

    local function OnCharacterAdded(p193) -- Line: 888
        -- upvalues: DisconnectEvents (copy), u165 (ref), UserInputService (ref), u156 (copy), u157 (ref), u20 (ref), math_min (ref), u6 (ref), u163 (copy), CleanupPath (ref), u158 (ref), u159 (ref), u160 (ref), u161 (ref), u166 (ref), u167 (ref), u162 (ref), OnTap (ref), u164 (ref), math_atan2 (ref), u3 (ref), u4 (ref), RunService (ref), u2 (ref), u168 (ref), u104 (ref), Debris (ref), u172 (ref), u169 (ref), u171 (ref)
        DisconnectEvents();
        u165 = UserInputService.InputBegan:connect(function(p194, p195) -- Line: 891
            -- upvalues: u156 (ref), u157 (ref), u20 (ref), math_min (ref), u6 (ref), u163 (ref), CleanupPath (ref), u158 (ref), u159 (ref), u160 (ref), u161 (ref)
            if p194.UserInputType == Enum.UserInputType.Touch then
                if u156[p194] == nil and not p195 then
                    u157 = u157 + 1;
                end;

                u156[p194] = p195;
                local Position = p194.Position;
                local v196 = math_min(u20.ViewSizeY() * 0.33, 250);
                local v197;

                if Position.X <= v196 then
                    v197 = Position.Y > u20.ViewSizeY() - v196;
                else
                    v197 = false;
                end;

                local Position2 = p194.Position;
                local v198 = math_min(u20.ViewSizeY() * 0.33, 250);
                local v199;

                if Position2.X >= u20.ViewSizeX() - v198 then
                    v199 = Position2.Y > u20.ViewSizeY() - v198;
                else
                    v199 = false;
                end;

                if v199 or v197 then
                    for i, _ in pairs(u156) do
                        if i ~= p194 then
                            local Position3 = i.Position;
                            local v200 = math_min(u20.ViewSizeY() * 0.33, 250);
                            local v201;

                            if Position3.X <= v200 then
                                v201 = Position3.Y > u20.ViewSizeY() - v200;
                            else
                                v201 = false;
                            end;

                            local Position4 = i.Position;
                            local v202 = math_min(u20.ViewSizeY() * 0.33, 250);
                            local v203;

                            if Position4.X >= u20.ViewSizeX() - v202 then
                                v203 = Position4.Y > u20.ViewSizeY() - v202;
                            else
                                v203 = false;
                            end;

                            if i.UserInputState ~= Enum.UserInputState.End and (v197 and v203 or v199 and v201) then
                                if u6 then
                                    u6:Fire(true);
                                end;

                                return;
                            end;
                        end;
                    end;
                end;
            end;

            if p195 == false and (p194.UserInputType == Enum.UserInputType.Keyboard and u163[p194.KeyCode]) then
                CleanupPath();
            end;

            if p194.UserInputType == Enum.UserInputType.MouseButton1 then
                u158 = tick();
                u159 = p194.Position;
            end;

            if p194.UserInputType == Enum.UserInputType.MouseButton2 then
                u160 = tick();
                u161 = p194.Position;
            end;
        end);
        u166 = UserInputService.InputChanged:connect(function(p204, p205) -- Line: 928
            -- upvalues: u156 (ref), u157 (ref)
            if p204.UserInputType == Enum.UserInputType.Touch and u156[p204] == nil then
                u156[p204] = p205;

                if not p205 then
                    u157 = u157 + 1;
                end;
            end;
        end);
        u167 = UserInputService.InputEnded:connect(function(p206, p207) -- Line: 934
            -- upvalues: u156 (ref), u157 (ref), u162 (ref), u160 (ref), u161 (ref), OnTap (ref)
            if p206.UserInputType == Enum.UserInputType.Touch then
                if u156[p206] ~= nil and u156[p206] == false then
                    u157 = u157 - 1;
                end;

                u156[p206] = nil;
            end;

            if p206.UserInputType == Enum.UserInputType.MouseButton2 then
                u162 = tick();
                local Position = p206.Position;

                if u162 - u160 < 0.25 and (Position - u161).magnitude < 5 then
                    OnTap({ Position });
                end;
            end;
        end);
        u164 = UserInputService.TouchTap:connect(function(p208, p209) -- Line: 949
            -- upvalues: OnTap (ref)
            if not p209 then
                OnTap(p208);
            end;
        end);

        local function computeThrottle(p210) -- Line: 955
            return p210 <= 0.2 and 0 or 0.5 + p210 ^ 2 / 2;
        end;

        local function getThrottleAndSteer(p211, p212) -- Line: 963
            -- upvalues: math_min (ref), math_atan2 (ref)
            local v213 = p211.CFrame:pointToObjectSpace(p212);
            local v214 = -v213.z;
            local v215 = math_min(1, v213.magnitude / 50);

            return (v215 <= 0.2 and 0 or 0.5 + v215 ^ 2 / 2) * math.sign(v214), -math_atan2(-v213.x, -v213.z) / 0.7853981633974483;
        end;

        RunService:BindToRenderStep("ClickToMoveRenderUpdate", Enum.RenderPriority.Camera.Value - 1, function() -- Line: 980, Name: Update
            -- upvalues: u3 (ref), u4 (ref), math_min (ref), math_atan2 (ref)
            if CameraModule then
                CameraModule.UserPanningTheCamera = true;

                if CameraModule.UserPanningTheCamera then
                    CameraModule.UpdateTweenFunction = nil;
                elseif CameraModule.UpdateTweenFunction and CameraModule.UpdateTweenFunction() then
                    CameraModule.UpdateTweenFunction = nil;
                end;

                CameraModule:Update();
            end;

            if u3 then
                if u4 then
                    local v216 = u3.CFrame:pointToObjectSpace(u4);
                    local v217 = -v216.z;
                    local v218 = math_min(1, v216.magnitude / 50);
                    local v219 = (v218 <= 0.2 and 0 or 0.5 + v218 ^ 2 / 2) * math.sign(v217);
                    local v220 = -math_atan2(-v216.x, -v216.z) / 0.7853981633974483;
                    u3.ThrottleFloat = v219;
                    u3.SteerFloat = v220;

                    return;
                end;

                u3.ThrottleFloat = 0;
                u3.SteerFloat = 0;
            end;
        end);

        local function onSeated(p221, p222, p223) -- Line: 1010
            -- upvalues: u2 (ref), UserInputService (ref), u3 (ref)
            if p222 then
                if u2 and UserInputService.TouchEnabled then
                    u2:Enable();
                end;

                if p223 and p223.ClassName == "VehicleSeat" then
                    u3 = p223;
                end;
            else
                u3 = nil;

                if u2 and UserInputService.TouchEnabled then
                    u2:Disable();
                end;
            end;
        end;

        local function OnCharacterChildAdded(u224) -- Line: 1026
            -- upvalues: UserInputService (ref), u168 (ref), u104 (ref), Debris (ref), u172 (ref), u2 (ref), u3 (ref)
            if UserInputService.TouchEnabled and u224:IsA("Tool") then
                u224.ManualActivationOnly = true;
            end;

            if u224:IsA("Humanoid") then
                local v225 = u168;

                if v225 then
                    v225:disconnect();
                end;

                u168 = u224.Died:connect(function() -- Line: 1034
                    -- upvalues: u104 (ref), Debris (ref)
                    if u104 then
                        Debris:AddItem(u104.Model, 1);
                    end;
                end);
                u172 = u224.Seated:connect(function(p226, p227) -- Line: 1039
                    -- upvalues: u224 (copy), u2 (ref), UserInputService (ref), u3 (ref)
                    if p226 then
                        if u2 and UserInputService.TouchEnabled then
                            u2:Enable();
                        end;

                        if p227 and p227.ClassName == "VehicleSeat" then
                            u3 = p227;
                        end;
                    else
                        u3 = nil;

                        if u2 and UserInputService.TouchEnabled then
                            u2:Disable();
                        end;
                    end;
                end);

                if u224.SeatPart then
                    local SeatPart = u224.SeatPart;

                    if u2 and UserInputService.TouchEnabled then
                        u2:Enable();
                    end;

                    if SeatPart and SeatPart.ClassName == "VehicleSeat" then
                        u3 = SeatPart;
                    end;
                end;
            end;
        end;

        u169 = p193.ChildAdded:connect(function(p228) -- Line: 1046
            -- upvalues: OnCharacterChildAdded (copy)
            OnCharacterChildAdded(p228);
        end);
        u171 = p193.ChildRemoved:connect(function(p229) -- Line: 1049
            -- upvalues: UserInputService (ref)
            if UserInputService.TouchEnabled and p229:IsA("Tool") then
                p229.ManualActivationOnly = false;
            end;
        end);

        for _, child in pairs(p193:GetChildren()) do
            OnCharacterChildAdded(child);
        end;
    end;

    local u230 = false;

    function v155.Stop(p231) -- Line: 1063
        -- upvalues: u230 (ref), DisconnectEvents (copy), CleanupPath (ref), UserInputService (ref), LocalPlayer (ref), u4 (ref)
        if u230 then
            DisconnectEvents();
            CleanupPath();

            if CameraModule then
                CameraModule.UpdateTweenFunction = nil;
                CameraModule:SetEnabled(false);
            end;

            local v232 = UserInputService.TouchEnabled and LocalPlayer.Character;

            if v232 then
                for _, child in pairs(v232:GetChildren()) do
                    if child:IsA("Tool") then
                        child.ManualActivationOnly = false;
                    end;
                end;
            end;

            u4 = nil;
            u230 = false;
        end;
    end;

    function v155.Start(p233) -- Line: 1087
        -- upvalues: u230 (ref), LocalPlayer (ref), OnCharacterAdded (copy), u170 (ref)
        if not u230 then
            if LocalPlayer.Character then
                OnCharacterAdded(LocalPlayer.Character);
            end;

            u170 = LocalPlayer.CharacterAdded:connect(OnCharacterAdded);

            if CameraModule then
                CameraModule:SetEnabled(true);
            end;

            u230 = true;
        end;
    end;

    return v155;
end;