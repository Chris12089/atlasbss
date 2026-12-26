-- Decompiled with Potassium's decompiler.

local success, result = pcall(function() -- Line: 5
    return UserSettings():IsUserFeatureEnabled("UserNavigationClickToMoveNoDirectPath");
end);
local u1 = success and result;
local UserInputService = game:GetService("UserInputService");
local PathfindingService = game:GetService("PathfindingService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local LocalPlayer = Players.LocalPlayer;
local _ = LocalPlayer.PlayerScripts;
local v2 = script:FindFirstAncestor("CameraScript");
local u3;

if v2 then
    u3 = require(v2:WaitForChild("Invisicam"));
else
    u3 = nil;
end;

local script_Parent = script.Parent;
local v4 = require(script_Parent);
local u5 = nil;

if v4 then
    local TouchJump = script_Parent:FindFirstChild("TouchJump");

    if TouchJump then
        u5 = require(TouchJump);
    end;
end;

local workspace_FindPartOnRayWithIgnoreList = workspace.FindPartOnRayWithIgnoreList;
local math_min = math.min;
local math_max = math.max;
local math_atan2 = math.atan2;
local Vector3_new = Vector3.new;
local Vector2_new = Vector2.new;
local _ = CFrame.new;
local u6 = nil;
local u7 = nil;
local u8 = Vector2_new(0, 0);
local u9;

if UserInputService.TouchEnabled then
    u9 = v4:GetClickToMoveFailStateChanged();
else
    u9 = nil;
end;

local u14 = {
    ViewSizeX = function() -- Line: 67, Name: ViewSizeX
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v10 = workspace_CurrentCamera and (workspace_CurrentCamera.ViewportSize.X or 0) or 0;
        local v11 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize.Y or 0;

        if v10 == 0 then
            return 1024;
        end;

        if v11 < v10 then
            return v10;
        end;

        return v11;
    end,

    ViewSizeY = function() -- Line: 83, Name: ViewSizeY
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v12 = workspace_CurrentCamera and (workspace_CurrentCamera.ViewportSize.X or 0) or 0;
        local v13 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize.Y or 0;

        if v13 == 0 then
            return 768;
        end;

        if v13 < v12 then
            return v13;
        end;

        return v12;
    end
};

local function FindCharacterAncestor(p15) -- Line: 99
    -- upvalues: FindCharacterAncestor (copy)
    if p15 then
        local Humanoid = p15:FindFirstChild("Humanoid");

        if Humanoid then
            return p15, Humanoid;
        end;

        return FindCharacterAncestor(p15.Parent);
    end;
end;

u14.FindCharacterAncestor = FindCharacterAncestor;

local function Raycast(p16, p17, p18) -- Line: 111
    -- upvalues: workspace_FindPartOnRayWithIgnoreList (copy), Raycast (copy)
    local v19 = p18 or {};
    local v20, v21, v22, v23 = workspace_FindPartOnRayWithIgnoreList(workspace, p16, v19);

    if not v20 then
        return nil, nil;
    end;

    if not p17 or v20.CanCollide ~= false then
        return v20, v21, v22, v23;
    end;

    table.insert(v19, v20);

    return Raycast(p16, p17, v19);
end;

u14.Raycast = Raycast;

function u14.AveragePoints(p24) -- Line: 125
    -- upvalues: u8 (copy)
    local v25 = u8;

    if #p24 > 0 then
        for i = 1, #p24 do
            v25 = v25 + p24[i];
            local _ = i;
        end;

        v25 = v25 / #p24;
    end;

    return v25;
end;

local u26 = {};

local function findPlayerHumanoid(p27) -- Line: 139
    -- upvalues: u26 (copy)
    local v28;

    if p27 then
        v28 = p27.Character;
    else
        v28 = p27;
    end;

    if v28 then
        local v29 = u26[p27];

        if v29 and v29.Parent == v28 then
            return v29;
        end;

        u26[p27] = nil;
        local v30 = v28:FindFirstChildOfClass("Humanoid");

        if v30 then
            u26[p27] = v30;
        end;

        return v30;
    end;
end;

local u31 = nil;

local function GetCharacter() -- Line: 161
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer and LocalPlayer.Character;
end;

local function GetTorso() -- Line: 165
    -- upvalues: LocalPlayer (copy), u26 (copy)
    local v32 = LocalPlayer;
    local v33;

    if v32 then
        v33 = v32.Character;
    else
        v33 = v32;
    end;

    local v34;

    if v33 then
        v34 = u26[v32];

        if not v34 or v34.Parent ~= v33 then
            u26[v32] = nil;
            v34 = v33:FindFirstChildOfClass("Humanoid");

            if v34 then
                u26[v32] = v34;
            end;
        end;
    else
        v34 = nil;
    end;

    if v34 then
        v34 = v34.RootPart;
    end;

    return v34;
end;

local function getIgnoreList() -- Line: 170
    -- upvalues: u31 (ref), LocalPlayer (copy)
    if u31 then
        return u31;
    end;

    u31 = {};
    table.insert(u31, LocalPlayer and LocalPlayer.Character);

    return u31;
end;

local u35 = nil;

local function getPopupAdorneePart() -- Line: 184
    -- upvalues: u35 (ref)
    if u35 and not u35.Parent then
        u35 = nil;
    end;

    if not u35 then
        u35 = Instance.new("Part");
        u35.Name = "ClickToMovePopupAdornee";
        u35.Transparency = 1;
        u35.CanCollide = false;
        u35.Anchored = true;
        u35.Size = Vector3.new(2, 2, 2);
        u35.CFrame = CFrame.new();
        u35.Parent = workspace.CurrentCamera;
    end;

    return u35;
end;

local u36 = {};

local function createNewPopup(p37) -- Line: 207
    -- upvalues: u8 (copy), u36 (copy), TweenService (copy), u35 (ref), LocalPlayer (copy)
    local ImageHandleAdornment = Instance.new("ImageHandleAdornment");
    ImageHandleAdornment.AlwaysOnTop = false;
    ImageHandleAdornment.Transparency = 1;
    ImageHandleAdornment.Size = u8;
    ImageHandleAdornment.SizeRelativeOffset = Vector3.new(0, 0, 0);
    ImageHandleAdornment.Image = "rbxasset://textures/ui/move.png";
    ImageHandleAdornment.ZIndex = 20;
    local u38 = 0;

    if p37 == "DestinationPopup" then
        ImageHandleAdornment.Color3 = Color3.fromRGB(0, 175, 255);
        u38 = 1.25;
    elseif p37 == "DirectWalkPopup" then
        ImageHandleAdornment.Color3 = Color3.fromRGB(0, 175, 255);
        u38 = 1.25;
    elseif p37 == "FailurePopup" then
        ImageHandleAdornment.Color3 = Color3.fromRGB(255, 100, 100);
        u38 = 1.25;
    elseif p37 == "PatherPopup" then
        ImageHandleAdornment.Color3 = Color3.fromRGB(255, 255, 255);
        ImageHandleAdornment.ZIndex = 10;
        u38 = 1;
    end;

    ImageHandleAdornment.Size = Vector2.new(5, 0.1) * u38;
    local v39 = {
        Model = ImageHandleAdornment
    };
    u36[#u36 + 1] = ImageHandleAdornment;

    function v39.TweenIn(p40) -- Line: 239
        -- upvalues: TweenService (ref), ImageHandleAdornment (copy), u38 (ref)
        local v41 = TweenService:Create(ImageHandleAdornment, TweenInfo.new(1.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
            Size = Vector2.new(2, 2) * u38
        });
        v41:Play();
        TweenService:Create(ImageHandleAdornment, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0.1), {
            Transparency = 0,
            SizeRelativeOffset = Vector3.new(0, u38 * 1.5, 0)
        }):Play();

        return v41;
    end;

    function v39.TweenOut(p42) -- Line: 247
        -- upvalues: TweenService (ref), ImageHandleAdornment (copy), u8 (ref), u36 (ref)
        local u43 = TweenService:Create(ImageHandleAdornment, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = u8
        });
        u43:Play();
        coroutine.wrap(function() -- Line: 252
            -- upvalues: u43 (copy), u36 (ref), ImageHandleAdornment (ref)
            u43.Completed:Wait();

            for i = 1, #u36 do
                if u36[i] == ImageHandleAdornment then
                    table.remove(u36, i);

                    return;
                end;

                local _ = i;
            end;
        end)();

        return u43;
    end;

    function v39.Place(p44, p45, p46) -- Line: 265
        -- upvalues: u35 (ref), LocalPlayer (ref), u38 (ref)
        if not p44.Model.Parent then
            if u35 and not u35.Parent then
                u35 = nil;
            end;

            if not u35 then
                u35 = Instance.new("Part");
                u35.Name = "ClickToMovePopupAdornee";
                u35.Transparency = 1;
                u35.CanCollide = false;
                u35.Anchored = true;
                u35.Size = Vector3.new(2, 2, 2);
                u35.CFrame = CFrame.new();
                u35.Parent = workspace.CurrentCamera;
            end;

            local v47 = u35;
            p44.Model.Parent = v47;
            p44.Model.Adornee = v47;
            local Ray_new_ret = Ray.new(p45 + Vector3.new(0, 2.5, 0), Vector3.new(0, -10, 0));
            local _, v48, _ = workspace:FindPartOnRayWithIgnoreList(Ray_new_ret, { workspace.CurrentCamera, LocalPlayer.Character });
            p44.Model.CFrame = CFrame.new(v48) + Vector3.new(0, -u38, 0);
        end;
    end;

    return v39;
end;

local function createPopupPath(u49, u50) -- Line: 284
    -- upvalues: createNewPopup (copy)
    local u51 = {};
    local u52 = false;

    local function killPopup(p53) -- Line: 289
        -- upvalues: u51 (copy)
        for i, v in pairs(u51) do
            if i <= p53 then
                local u54 = v:TweenOut();
                task.spawn(function() -- Line: 294
                    -- upvalues: u54 (copy), v (copy)
                    task.wait();
                    u54.Completed:Wait();
                    v.Model:Destroy();
                end);
                u51[i] = nil;
            end;
        end;
    end;

    local function stopFunction() -- Line: 304
        -- upvalues: u52 (ref), killPopup (copy), u49 (copy)
        u52 = true;
        killPopup(#u49);
    end;

    task.spawn(function() -- Line: 309
        -- upvalues: u49 (copy), u52 (ref), u50 (copy), createNewPopup (ref), u51 (copy)
        task.wait();

        for i = 1, #u49 do
            if u52 then
                break;
            end;

            local v55;

            if i % u50 == 0 and i < #u49 then
                v55 = (u49[#u49].Position - u49[i].Position).magnitude > 4;
            else
                v55 = false;
            end;

            local v56;

            if v55 then
                local v57 = createNewPopup("PatherPopup");
                u51[i] = v57;
                local v58 = u49[i + 1];
                v57:Place(u49[i].Position, v58 and v58.Position or u49[#u49].Position);
                v57:TweenIn();
                task.wait(0.2);
                v56 = i;
            else
                v56 = i;
            end;
        end;
    end);

    return stopFunction, killPopup;
end;

local function Pather(p59, p60, p61) -- Line: 333
    -- upvalues: LocalPlayer (copy), u26 (copy), PathfindingService (copy), createPopupPath (copy), u6 (ref), workspace_FindPartOnRayWithIgnoreList (copy), u31 (ref)
    local u62 = {
        Cancelled = false,
        Started = false,
        Finished = Instance.new("BindableEvent"),
        PathFailed = Instance.new("BindableEvent"),
        PathComputing = false,
        PathComputed = false,
        TargetPoint = p60,
        TargetSurfaceNormal = p61,
        DiedConn = nil,
        SeatedConn = nil,
        MoveToConn = nil,
        BlockedConn = nil,
        CurrentPoint = 0,
        stopTraverseFunc = nil,
        setPointFunc = nil,
        pointList = nil,
        pathResult = nil
    };

    function u62.Cleanup(p63) -- Line: 359
        -- upvalues: u62 (copy)
        if u62.stopTraverseFunc then
            u62.stopTraverseFunc();
            u62.stopTraverseFunc = nil;
        end;

        if u62.MoveToConn then
            u62.MoveToConn:Disconnect();
            u62.MoveToConn = nil;
        end;

        if u62.BlockedConn then
            u62.BlockedConn:Disconnect();
            u62.BlockedConn = nil;
        end;

        if u62.DiedConn then
            u62.DiedConn:Disconnect();
            u62.DiedConn = nil;
        end;

        if u62.SeatedConn then
            u62.SeatedConn:Disconnect();
            u62.SeatedConn = nil;
        end;

        u62.humanoid = nil;
    end;

    function u62.Cancel(p64) -- Line: 388
        -- upvalues: u62 (copy)
        u62.Cancelled = true;
        u62:Cleanup();
    end;

    function u62.OnPathInterrupted(p65) -- Line: 393
        -- upvalues: u62 (copy)
        u62.Cancelled = true;
        u62:OnPointReached(false);
    end;

    function u62.ComputePath(p66) -- Line: 399
        -- upvalues: LocalPlayer (ref), u26 (ref), u62 (copy), PathfindingService (ref)
        local v67 = LocalPlayer;
        local v68;

        if v67 then
            v68 = v67.Character;
        else
            v68 = v67;
        end;

        local u69;

        if v68 then
            u69 = u26[v67];

            if not u69 or u69.Parent ~= v68 then
                u26[v67] = nil;
                u69 = v68:FindFirstChildOfClass("Humanoid");

                if u69 then
                    u26[v67] = u69;
                end;
            end;
        else
            u69 = nil;
        end;

        if u69 then
            u69 = u69.Torso;
        end;

        if u69 then
            if u62.PathComputed or u62.PathComputing then
                return;
            end;

            u62.PathComputing = true;
            pcall(function() -- Line: 406
                -- upvalues: u62 (ref), PathfindingService (ref), u69 (copy)
                u62.pathResult = PathfindingService:FindPathAsync(u69.CFrame.p, u62.TargetPoint);
            end);
            local v70 = u62.pathResult and u62.pathResult:GetWaypoints();
            u62.pointList = v70;

            if u62.pathResult then
                u62.BlockedConn = u62.pathResult.Blocked:Connect(function(p71) -- Line: 411
                    -- upvalues: u62 (ref)
                    u62:OnPathBlocked(p71);
                end);
            end;

            u62.PathComputing = false;
            u62.PathComputed = u62.pathResult and u62.pathResult.Status == Enum.PathStatus.Success and true or false;
        end;

        return true;
    end;

    function u62.IsValidPath(p72) -- Line: 419
        -- upvalues: u62 (copy)
        if not u62.pathResult then
            u62:ComputePath();
        end;

        return u62.pathResult.Status == Enum.PathStatus.Success;
    end;

    u62.Recomputing = false;

    function u62.OnPathBlocked(p73, p74) -- Line: 427
        -- upvalues: u62 (copy), createPopupPath (ref), LocalPlayer (ref), u26 (ref)
        if u62.CurrentPoint > p74 or u62.Recomputing then
            return;
        end;

        u62.Recomputing = true;

        if u62.stopTraverseFunc then
            u62.stopTraverseFunc();
            u62.stopTraverseFunc = nil;
        end;

        u62.pathResult:ComputeAsync(u62.humanoid.Torso.CFrame.p, u62.TargetPoint);
        u62.pointList = u62.pathResult:GetWaypoints();
        u62.PathComputed = u62.pathResult and u62.pathResult.Status == Enum.PathStatus.Success and true or false;
        local v75, v76 = createPopupPath(u62.pointList, 4);
        u62.stopTraverseFunc = v75;
        u62.setPointFunc = v76;

        if u62.PathComputed then
            local v77 = LocalPlayer;
            local v78;

            if v77 then
                v78 = v77.Character;
            else
                v78 = v77;
            end;

            local v79;

            if v78 then
                v79 = u26[v77];

                if not v79 or v79.Parent ~= v78 then
                    u26[v77] = nil;
                    v79 = v78:FindFirstChildOfClass("Humanoid");

                    if v79 then
                        u26[v77] = v79;
                    end;
                end;
            else
                v79 = nil;
            end;

            u62.humanoid = v79;
            u62.CurrentPoint = 1;
            u62:OnPointReached(true);
        else
            u62.PathFailed:Fire();
            u62:Cleanup();
        end;

        u62.Recomputing = false;
    end;

    function u62.OnPointReached(p80, p81) -- Line: 459
        -- upvalues: u62 (copy)
        if not p81 or u62.Cancelled then
            u62.PathFailed:Fire();
            u62:Cleanup();

            return;
        end;

        local v82 = u62.CurrentPoint + 1;

        if #u62.pointList < v82 then
            if u62.stopTraverseFunc then
                u62.stopTraverseFunc();
            end;

            u62.Finished:Fire();
            u62:Cleanup();

            return;
        end;

        local v83 = u62.pointList[u62.CurrentPoint];
        local v84 = u62.pointList[v82];
        local State = u62.humanoid:GetState();

        if (State == Enum.HumanoidStateType.FallingDown or State == Enum.HumanoidStateType.Freefall) and true or State == Enum.HumanoidStateType.Jumping then
            local v85 = v84.Action == Enum.PathWaypointAction.Jump;

            if not v85 and u62.CurrentPoint > 1 then
                local v86 = v83.Position - u62.pointList[u62.CurrentPoint - 1].Position;
                local v87 = v84.Position - v83.Position;
                v85 = Vector2.new(v86.x, v86.z).Unit:Dot(Vector2.new(v87.x, v87.z).Unit) < 0.996;
            end;

            if v85 then
                u62.humanoid.FreeFalling:Wait();
                task.wait(0.1);
            end;
        end;

        local v88 = v83.Position - v84.Position;
        local v89;

        if v88.Magnitude > 1e-6 then
            local Unit = v88.Unit;
            local v90 = Unit:Dot(v84.Position);
            v89 = Unit:Dot(u62.humanoid.RootPart.Position - Vector3.new(0, 0.5 * u62.humanoid.RootPart.Size.y + u62.humanoid.HipHeight, 0)) - v90 < 1;
        else
            v89 = true;
        end;

        if u62.setPointFunc then
            u62.setPointFunc(v82);
        end;

        u62.CurrentPoint = v82;

        if v89 then
            u62:OnPointReached(true);

            return;
        end;

        if v84.Action == Enum.PathWaypointAction.Jump then
            u62.humanoid.Jump = true;
        end;

        u62.humanoid:MoveTo(v84.Position);
    end;

    function u62.Start(p91) -- Line: 550
        -- upvalues: u6 (ref), u62 (copy), LocalPlayer (ref), u26 (ref), createPopupPath (ref)
        if u6 then
            return;
        end;

        local v92 = LocalPlayer;
        local v93;

        if v92 then
            v93 = v92.Character;
        else
            v93 = v92;
        end;

        local v94;

        if v93 then
            v94 = u26[v92];

            if not v94 or v94.Parent ~= v93 then
                u26[v92] = nil;
                v94 = v93:FindFirstChildOfClass("Humanoid");

                if v94 then
                    u26[v92] = v94;
                end;
            end;
        else
            v94 = nil;
        end;

        u62.humanoid = v94;

        if not u62.humanoid then
            u62.PathFailed:Fire();

            return;
        end;

        if u62.Started then
            return;
        end;

        u62.Started = true;
        local v95, v96 = createPopupPath(u62.pointList, 4);
        u62.stopTraverseFunc = v95;
        u62.setPointFunc = v96;

        if #u62.pointList <= 0 then
            u62.PathFailed:Fire();

            if u62.stopTraverseFunc then
                u62.stopTraverseFunc();
            end;

            return;
        end;

        u62.SeatedConn = u62.humanoid.Seated:Connect(function(p97) -- Line: 570
            -- upvalues: u62 (ref)
            u62:OnPathInterrupted();
        end);
        u62.DiedConn = u62.humanoid.Died:Connect(function(p98) -- Line: 571
            -- upvalues: u62 (ref)
            u62:OnPathInterrupted();
        end);
        u62.MoveToConn = u62.humanoid.MoveToFinished:Connect(function(p99) -- Line: 572
            -- upvalues: u62 (ref)
            u62:OnPointReached(p99);
        end);
        u62.CurrentPoint = 1;
        u62:OnPointReached(true);
    end;

    u62:ComputePath();

    if not u62.PathComputed then
        local Ray_new_ret = Ray.new(u62.TargetPoint + u62.TargetSurfaceNormal * 1.5, Vector3.new(0, -50, 0));
        local l_workspace = workspace;
        local v100;

        if u31 then
            v100 = u31;
        else
            u31 = {};
            table.insert(u31, LocalPlayer and LocalPlayer.Character);
            v100 = u31;
        end;

        local v101, v102 = workspace_FindPartOnRayWithIgnoreList(l_workspace, Ray_new_ret, v100);

        if v101 then
            u62.TargetPoint = v102;
        end;

        u62:ComputePath();
    end;

    return u62;
end;

local function IsInBottomLeft(p103) -- Line: 602
    -- upvalues: u14 (copy), math_min (copy)
    local v104 = math_min(u14.ViewSizeY() * 0.33, 250);
    local v105;

    if p103.X <= v104 then
        v105 = p103.Y > u14.ViewSizeY() - v104;
    else
        v105 = false;
    end;

    return v105;
end;

local function IsInBottomRight(p106) -- Line: 608
    -- upvalues: u14 (copy), math_min (copy)
    local v107 = math_min(u14.ViewSizeY() * 0.33, 250);
    local v108;

    if p106.X >= u14.ViewSizeX() - v107 then
        v108 = p106.Y > u14.ViewSizeY() - v107;
    else
        v108 = false;
    end;

    return v108;
end;

local function CheckAlive(p109) -- Line: 614
    -- upvalues: LocalPlayer (copy), u26 (copy)
    local v110 = LocalPlayer;
    local v111;

    if v110 then
        v111 = v110.Character;
    else
        v111 = v110;
    end;

    local v112;

    if v111 then
        v112 = u26[v110];

        if not v112 or v112.Parent ~= v111 then
            u26[v110] = nil;
            v112 = v111:FindFirstChildOfClass("Humanoid");

            if v112 then
                u26[v110] = v112;
            end;
        end;
    else
        v112 = nil;
    end;

    local v113;

    if v112 == nil then
        v113 = false;
    else
        v113 = v112.Health > 0;
    end;

    return v113;
end;

local function GetEquippedTool(p114) -- Line: 619
    if p114 ~= nil then
        for _, child in pairs(p114:GetChildren()) do
            if child:IsA("Tool") then
                return child;
            end;
        end;
    end;
end;

local u115 = nil;
local u116 = nil;
local u117 = nil;
local u118 = nil;

local function CleanupPath() -- Line: 634
    -- upvalues: u7 (ref), u115 (ref), u117 (ref), u118 (ref), u116 (ref)
    u7 = nil;

    if u115 then
        u115:Cancel();
    end;

    if u117 then
        u117:Disconnect();
        u117 = nil;
    end;

    if u118 then
        u118:Disconnect();
        u118 = nil;
    end;

    if u116 then
        local u119 = u116;
        local v120 = u119:TweenOut();
        local u121 = nil;
        u121 = v120.Completed:connect(function() -- Line: 651
            -- upvalues: u121 (ref), u119 (copy)
            u121:Disconnect();
            u119.Model:Destroy();
        end);
        u116 = nil;
    end;
end;

local function getExtentsSize(p122) -- Line: 659
    -- upvalues: math_max (copy), math_min (copy), Vector3_new (copy)
    local v123 = (1 / 0);
    local v124 = (1 / 0);
    local v125 = (-1 / 0);
    local v126 = (-1 / 0);
    local v127 = (-1 / 0);
    local v128 = (1 / 0);

    for i = 1, #p122 do
        v125 = math_max(v125, p122[i].Position.X);
        v126 = math_max(v126, p122[i].Position.Y);
        v127 = math_max(v127, p122[i].Position.Z);
        v128 = math_min(v128, p122[i].Position.X);
        v123 = math_min(v123, p122[i].Position.Y);
        v124 = math_min(v124, p122[i].Position.Z);
        local _ = i;
    end;

    return Region3.new(Vector3_new(v128, v123, v124), (Vector3_new(v125, v126, v127)));
end;

local function inExtents(p129, p130) -- Line: 669
    if p130.X < p129.CFrame.p.X - p129.Size.X / 2 or p130.X > p129.CFrame.p.X + p129.Size.X / 2 then
        return false;
    end;

    return p130.Z >= p129.CFrame.p.Z - p129.Size.Z / 2 and p130.Z <= p129.CFrame.p.Z + p129.Size.Z / 2;
end;

local function showQuickPopupAsync(p131, p132) -- Line: 680
    -- upvalues: createNewPopup (copy), Vector3_new (copy)
    local v133 = createNewPopup(p132);
    v133:Place(p131, (Vector3_new(0, p131.y, 0)));
    v133:TweenIn().Completed:Wait();
    v133:TweenOut().Completed:Wait();
    v133.Model:Destroy();
end;

local u134 = 0;

local function OnTap(p135, u136) -- Line: 692
    -- upvalues: LocalPlayer (copy), u26 (copy), u31 (ref), u3 (ref), u14 (copy), u1 (copy), GetEquippedTool (copy), u6 (ref), Pather (copy), u134 (ref), u9 (ref), CleanupPath (copy), createNewPopup (copy), Vector3_new (copy), u115 (ref), u116 (ref), u117 (ref), u118 (ref), showQuickPopupAsync (copy), u7 (ref), getExtentsSize (copy), inExtents (copy), OnTap (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Character = LocalPlayer.Character;
    local v137 = LocalPlayer;
    local v138;

    if v137 then
        v138 = v137.Character;
    else
        v138 = v137;
    end;

    local v139;

    if v138 then
        v139 = u26[v137];

        if not v139 or v139.Parent ~= v138 then
            u26[v137] = nil;
            v139 = v138:FindFirstChildOfClass("Humanoid");

            if v139 then
                u26[v137] = v139;
            end;
        end;
    else
        v139 = nil;
    end;

    local v140;

    if v139 == nil then
        v140 = false;
    else
        v140 = v139.Health > 0;
    end;

    if not v140 then
        return;
    end;

    if #p135 == 1 or u136 then
        if workspace_CurrentCamera then
            local v141 = workspace_CurrentCamera:ScreenPointToRay(p135[1].x, p135[1].y);
            local Ray_new_ret = Ray.new(v141.Origin, v141.Direction * 1000);
            local v142;

            if u31 then
                v142 = u31;
            else
                u31 = {};
                table.insert(u31, LocalPlayer and LocalPlayer.Character);
                v142 = u31;
            end;

            local v143 = u3 and u3:GetObscuredParts() or {};
            local v144 = {};

            for i, _ in pairs(v143) do
                v144[#v144 + 1] = i;
            end;

            for i = 1, #v142 do
                v144[#v144 + 1] = v142[i];
                local _ = i;
            end;

            local v145 = LocalPlayer;
            local v146;

            if v145 then
                v146 = v145.Character;
            else
                v146 = v145;
            end;

            local v147;

            if v146 then
                v147 = u26[v145];

                if not v147 or v147.Parent ~= v146 then
                    u26[v145] = nil;
                    v147 = v146:FindFirstChildOfClass("Humanoid");

                    if v147 then
                        u26[v145] = v147;
                    end;
                end;
            else
                v147 = nil;
            end;

            local v148, v149, v150, _ = u14.Raycast(Ray_new_ret, true, v144);
            local u151, v152 = u14.FindCharacterAncestor(v148);
            local v153 = LocalPlayer;
            local v154;

            if v153 then
                v154 = v153.Character;
            else
                v154 = v153;
            end;

            local v155;

            if v154 then
                v155 = u26[v153];

                if not v155 or v155.Parent ~= v154 then
                    u26[v153] = nil;
                    v155 = v154:FindFirstChildOfClass("Humanoid");

                    if v155 then
                        u26[v153] = v155;
                    end;
                end;
            else
                v155 = nil;
            end;

            if v155 then
                v155 = v155.RootPart;
            end;

            local p = v155.CFrame.p;

            if u136 then
                u151 = nil;
            else
                u136 = v149;
            end;

            if u1 or not (u151 and (v152 and (v152.RootPart and (v152.Torso.CFrame.p - v155.CFrame.p).magnitude < 7))) then
                if u136 and (Character and not u6) then
                    local v156 = Pather(Character, u136, v150);

                    if v156:IsValidPath() then
                        u134 = 0;
                        v156:Start();

                        if u9 then
                            u9:Fire(false);
                        end;

                        CleanupPath();
                        local u157 = createNewPopup("DestinationPopup");
                        u157:Place(u136, (Vector3_new(0, u136.y, 0)));
                        local u158 = createNewPopup("FailurePopup");
                        u157:TweenIn();
                        u115 = v156;
                        u116 = u157;
                        u117 = v156.Finished.Event:Connect(function() -- Line: 754
                            -- upvalues: u157 (ref), u116 (ref), u1 (ref), u151 (ref), GetEquippedTool (ref), Character (copy), LocalPlayer (ref), u26 (ref), u136 (ref)
                            if u157 then
                                if u116 == u157 then
                                    u116 = nil;
                                end;

                                local v159 = u157:TweenOut();
                                local u160 = nil;
                                u160 = v159.Completed:Connect(function() -- Line: 761
                                    -- upvalues: u160 (ref), u157 (ref)
                                    u160:Disconnect();
                                    u157.Model:Destroy();
                                    u157 = nil;
                                end);
                            end;

                            if u1 then
                                local v161 = u151 and GetEquippedTool(Character);

                                if v161 then
                                    v161:Activate();
                                end;
                            elseif u151 then
                                local v162 = LocalPlayer;
                                v162 = v162;
                                local v163;

                                if v162 then
                                    v163 = v162.Character;
                                else
                                    v163 = v162;
                                end;

                                local v164;

                                if v163 then
                                    v164 = u26[v162];

                                    if not v164 or v164.Parent ~= v163 then
                                        u26[v162] = nil;
                                        v164 = v163:FindFirstChildOfClass("Humanoid");

                                        if v164 then
                                            u26[v162] = v164;
                                        end;
                                    end;
                                else
                                    v164 = nil;
                                end;

                                local v165 = GetEquippedTool(Character);

                                if v165 then
                                    v165:Activate();
                                end;

                                if v164 then
                                    v164:MoveTo(u136);
                                end;
                            end;
                        end);
                        u118 = v156.PathFailed.Event:Connect(function() -- Line: 787
                            -- upvalues: CleanupPath (ref), u158 (ref), u136 (ref), Vector3_new (ref)
                            CleanupPath();

                            if u158 then
                                u158:Place(u136, (Vector3_new(0, u136.y, 0)));
                                u158:TweenIn().Completed:Wait();
                                u158:TweenOut().Completed:Wait();
                                u158.Model:Destroy();
                                u158 = nil;
                            end;
                        end);
                    elseif not u1 and u136 then
                        local v166;

                        if (u136 - p).Magnitude < 25 and (p.y - u136.y > -3 and v147) then
                            if v147.Sit then
                                v147.Jump = true;
                            end;

                            v147:MoveTo(u136);
                            v166 = true;
                        else
                            v166 = false;
                        end;

                        coroutine.wrap(showQuickPopupAsync)(u136, v166 and "DirectWalkPopup" or "FailurePopup");
                    end;
                elseif u136 and (Character and u6) then
                    local u167 = createNewPopup("DestinationPopup");
                    u116 = u167;
                    u167:Place(u136, (Vector3_new(0, u136.y, 0)));
                    u167:TweenIn();
                    u7 = u136;
                    local ConnectedParts = u6:GetConnectedParts(true);

                    while task.wait() do
                        if not u6 or u116 ~= u167 then
                            if u6 == nil and u167 == u116 then
                                u7 = nil;
                                OnTap(p135, u136);
                            end;

                            task.spawn(function() -- Line: 847
                                -- upvalues: u167 (copy)
                                task.wait();
                                u167:TweenOut().Completed:Wait();
                                u167.Model:Destroy();
                            end);
                            break;
                        end;

                        if inExtents(getExtentsSize(ConnectedParts), u136) then
                            task.spawn(function() -- Line: 831
                                -- upvalues: u167 (copy)
                                task.wait();
                                u167:TweenOut().Completed:Wait();
                                u167.Model:Destroy();
                            end);
                            u7 = nil;
                            break;
                        end;
                    end;
                end;
            else
                local v168 = GetEquippedTool(Character);

                if v168 then
                    v168:Activate();
                end;
            end;
        end;
    elseif #p135 >= 2 and workspace_CurrentCamera then
        local v169 = u14.AveragePoints(p135);
        workspace_CurrentCamera:ScreenPointToRay(v169.x, v169.y);
        local v170 = GetEquippedTool(Character);

        if v170 then
            v170:Activate();
        end;
    end;
end;

return (function() -- Line: 873, Name: CreateClickToMoveModule
    -- upvalues: Vector2_new (copy), RunService (copy), math_atan2 (copy), UserInputService (copy), u14 (copy), math_min (copy), u9 (ref), CleanupPath (copy), OnTap (copy), u6 (ref), u7 (ref), u36 (copy), u5 (ref), u116 (ref), Debris (copy), LocalPlayer (copy)
    local u171 = {};
    local _ = Enum.HumanoidStateType.Running;
    local u172 = {};
    local u173 = 0;
    local u174 = tick();
    local u175 = Vector2_new();
    local u176 = tick();
    local u177 = Vector2_new();
    local u178 = tick();
    local u179 = {
        [Enum.KeyCode.W] = true,
        [Enum.KeyCode.A] = true,
        [Enum.KeyCode.S] = true,
        [Enum.KeyCode.D] = true,
        [Enum.KeyCode.Up] = true,
        [Enum.KeyCode.Down] = true
    };
    local u180 = nil;
    local u181 = nil;
    local u182 = nil;
    local u183 = nil;
    local u184 = nil;
    local u185 = nil;
    local u186 = nil;
    local u187 = nil;
    local u188 = nil;

    local function disconnectEvent(p189) -- Line: 907
        if p189 then
            p189:Disconnect();
        end;
    end;

    local function DisconnectEvents() -- Line: 913
        -- upvalues: u180 (ref), u181 (ref), u182 (ref), u183 (ref), u184 (ref), u185 (ref), u186 (ref), u187 (ref), RunService (ref), u188 (ref)
        local v190 = u180;

        if v190 then
            v190:Disconnect();
        end;

        local v191 = u181;

        if v191 then
            v191:Disconnect();
        end;

        local v192 = u182;

        if v192 then
            v192:Disconnect();
        end;

        local v193 = u183;

        if v193 then
            v193:Disconnect();
        end;

        local v194 = u184;

        if v194 then
            v194:Disconnect();
        end;

        local v195 = u185;

        if v195 then
            v195:Disconnect();
        end;

        local v196 = u186;

        if v196 then
            v196:Disconnect();
        end;

        local v197 = u187;

        if v197 then
            v197:Disconnect();
        end;

        pcall(function() -- Line: 923
            -- upvalues: RunService (ref)
            RunService:UnbindFromRenderStep("ClickToMoveRenderUpdate");
        end);
        local v198 = u188;

        if v198 then
            v198:Disconnect();
        end;
    end;

    local function IsFinite(p199) -- Line: 929
        local v200;

        if p199 == p199 and p199 ~= (1 / 0) then
            v200 = p199 ~= (-1 / 0);
        else
            v200 = false;
        end;

        return v200;
    end;

    local function findAngleBetweenXZVectors(p201, p202) -- Line: 933
        -- upvalues: math_atan2 (ref)
        return math_atan2(p202.X * p201.Z - p202.Z * p201.X, p202.X * p201.X + p202.Z * p201.Z);
    end;

    local function OnTouchBegan(p203, p204) -- Line: 937
        -- upvalues: u172 (copy), u173 (ref)
        if u172[p203] == nil and not p204 then
            u173 = u173 + 1;
        end;

        u172[p203] = p204;
    end;

    local function OnTouchChanged(p205, p206) -- Line: 944
        -- upvalues: u172 (copy), u173 (ref)
        if u172[p205] == nil then
            u172[p205] = p206;

            if not p206 then
                u173 = u173 + 1;
            end;
        end;
    end;

    local function OnTouchEnded(p207, p208) -- Line: 953
        -- upvalues: u172 (copy), u173 (ref)
        if u172[p207] ~= nil and u172[p207] == false then
            u173 = u173 - 1;
        end;

        u172[p207] = nil;
    end;

    local function OnCharacterAdded(p209) -- Line: 961
        -- upvalues: DisconnectEvents (copy), u181 (ref), UserInputService (ref), u172 (copy), u173 (ref), u14 (ref), math_min (ref), u9 (ref), u179 (copy), CleanupPath (ref), u174 (ref), u175 (ref), u176 (ref), u177 (ref), u182 (ref), u183 (ref), u178 (ref), OnTap (ref), u180 (ref), math_atan2 (ref), u6 (ref), u7 (ref), u36 (ref), RunService (ref), u5 (ref), u184 (ref), u116 (ref), Debris (ref), u188 (ref), u185 (ref), u187 (ref)
        DisconnectEvents();
        u181 = UserInputService.InputBegan:Connect(function(p210, p211) -- Line: 964
            -- upvalues: u172 (ref), u173 (ref), u14 (ref), math_min (ref), u9 (ref), u179 (ref), CleanupPath (ref), u174 (ref), u175 (ref), u176 (ref), u177 (ref)
            if p210.UserInputType == Enum.UserInputType.Touch then
                if u172[p210] == nil and not p211 then
                    u173 = u173 + 1;
                end;

                u172[p210] = p211;
                local Position = p210.Position;
                local v212 = math_min(u14.ViewSizeY() * 0.33, 250);
                local v213;

                if Position.X <= v212 then
                    v213 = Position.Y > u14.ViewSizeY() - v212;
                else
                    v213 = false;
                end;

                local Position2 = p210.Position;
                local v214 = math_min(u14.ViewSizeY() * 0.33, 250);
                local v215;

                if Position2.X >= u14.ViewSizeX() - v214 then
                    v215 = Position2.Y > u14.ViewSizeY() - v214;
                else
                    v215 = false;
                end;

                if v215 or v213 then
                    for i, _ in pairs(u172) do
                        if i ~= p210 then
                            local Position3 = i.Position;
                            local v216 = math_min(u14.ViewSizeY() * 0.33, 250);
                            local v217;

                            if Position3.X <= v216 then
                                v217 = Position3.Y > u14.ViewSizeY() - v216;
                            else
                                v217 = false;
                            end;

                            local Position4 = i.Position;
                            local v218 = math_min(u14.ViewSizeY() * 0.33, 250);
                            local v219;

                            if Position4.X >= u14.ViewSizeX() - v218 then
                                v219 = Position4.Y > u14.ViewSizeY() - v218;
                            else
                                v219 = false;
                            end;

                            if i.UserInputState ~= Enum.UserInputState.End and (v213 and v219 or v215 and v217) then
                                if u9 then
                                    u9:Fire(true);
                                end;

                                return;
                            end;
                        end;
                    end;
                end;
            end;

            if p211 == false and (p210.UserInputType == Enum.UserInputType.Keyboard and u179[p210.KeyCode]) then
                CleanupPath();
            end;

            if p210.UserInputType == Enum.UserInputType.MouseButton1 then
                u174 = tick();
                u175 = p210.Position;
            end;

            if p210.UserInputType == Enum.UserInputType.MouseButton2 then
                u176 = tick();
                u177 = p210.Position;
            end;
        end);
        u182 = UserInputService.InputChanged:Connect(function(p220, p221) -- Line: 1001
            -- upvalues: u172 (ref), u173 (ref)
            if p220.UserInputType == Enum.UserInputType.Touch and u172[p220] == nil then
                u172[p220] = p221;

                if not p221 then
                    u173 = u173 + 1;
                end;
            end;
        end);
        u183 = UserInputService.InputEnded:Connect(function(p222, p223) -- Line: 1007
            -- upvalues: u172 (ref), u173 (ref), u178 (ref), u176 (ref), u177 (ref), OnTap (ref)
            if p222.UserInputType == Enum.UserInputType.Touch then
                if u172[p222] ~= nil and u172[p222] == false then
                    u173 = u173 - 1;
                end;

                u172[p222] = nil;
            end;

            if p222.UserInputType == Enum.UserInputType.MouseButton2 then
                u178 = tick();
                local Position = p222.Position;

                if u178 - u176 < 0.25 and (Position - u177).magnitude < 5 then
                    OnTap({ Position });
                end;
            end;
        end);
        u180 = UserInputService.TouchTap:Connect(function(p224, p225) -- Line: 1022
            -- upvalues: OnTap (ref)
            if not p225 then
                OnTap(p224);
            end;
        end);

        local function computeThrottle(p226) -- Line: 1028
            return p226 <= 0.2 and 0 or 0.5 + p226 ^ 2 / 2;
        end;

        local u227 = 0;

        local function getThrottleAndSteer(p228, p229) -- Line: 1042
            -- upvalues: math_min (ref), math_atan2 (ref), u227 (ref)
            local v230 = p228.CFrame:pointToObjectSpace(p229);
            local v231 = -v230.z;
            local v232 = math_min(1, v230.magnitude / 50);
            local v233 = (v232 <= 0.2 and 0 or 0.5 + v232 ^ 2 / 2) * math.sign(v231);
            local v234 = -math_atan2(-v230.x, -v230.z) / 0.7853981633974483;
            local _ = v234 - u227;
            u227 = v234;

            return v233, v234 * 1 + v234 * 0.5;
        end;

        RunService:BindToRenderStep("ClickToMoveRenderUpdate", Enum.RenderPriority.Camera.Value - 1, function() -- Line: 1063, Name: Update
            -- upvalues: u6 (ref), u7 (ref), getThrottleAndSteer (copy), u36 (ref)
            if u6 then
                if u7 then
                    local v235, v236 = getThrottleAndSteer(u6, u7);
                    u6.ThrottleFloat = v235;
                    u6.SteerFloat = v236;
                else
                    u6.ThrottleFloat = 0;
                    u6.SteerFloat = 0;
                end;
            end;

            local p = workspace.CurrentCamera.CFrame.p;

            for i = 1, #u36 do
                local v237 = u36[i];
                v237.CFrame = CFrame.new(v237.CFrame.p, p);
                local _ = i;
            end;
        end);

        local function onSeated(p238, p239, p240) -- Line: 1084
            -- upvalues: u5 (ref), UserInputService (ref), u6 (ref)
            if p239 then
                if u5 and UserInputService.TouchEnabled then
                    u5:Enable();
                end;

                if p240 and p240.ClassName == "VehicleSeat" then
                    u6 = p240;
                end;
            else
                u6 = nil;

                if u5 and UserInputService.TouchEnabled then
                    u5:Disable();
                end;
            end;
        end;

        local function OnCharacterChildAdded(u241) -- Line: 1100
            -- upvalues: UserInputService (ref), u184 (ref), u116 (ref), Debris (ref), u188 (ref), u5 (ref), u6 (ref)
            if UserInputService.TouchEnabled and u241:IsA("Tool") then
                u241.ManualActivationOnly = true;
            end;

            if u241:IsA("Humanoid") then
                local v242 = u184;

                if v242 then
                    v242:Disconnect();
                end;

                u184 = u241.Died:Connect(function() -- Line: 1108
                    -- upvalues: u116 (ref), Debris (ref)
                    if u116 then
                        Debris:AddItem(u116.Model, 1);
                    end;
                end);
                u188 = u241.Seated:Connect(function(p243, p244) -- Line: 1113
                    -- upvalues: u241 (copy), u5 (ref), UserInputService (ref), u6 (ref)
                    if p243 then
                        if u5 and UserInputService.TouchEnabled then
                            u5:Enable();
                        end;

                        if p244 and p244.ClassName == "VehicleSeat" then
                            u6 = p244;
                        end;
                    else
                        u6 = nil;

                        if u5 and UserInputService.TouchEnabled then
                            u5:Disable();
                        end;
                    end;
                end);

                if u241.SeatPart then
                    local SeatPart = u241.SeatPart;

                    if u5 and UserInputService.TouchEnabled then
                        u5:Enable();
                    end;

                    if SeatPart and SeatPart.ClassName == "VehicleSeat" then
                        u6 = SeatPart;
                    end;
                end;
            end;
        end;

        u185 = p209.ChildAdded:Connect(function(p245) -- Line: 1120
            -- upvalues: OnCharacterChildAdded (copy)
            OnCharacterChildAdded(p245);
        end);
        u187 = p209.ChildRemoved:Connect(function(p246) -- Line: 1123
            -- upvalues: UserInputService (ref)
            if UserInputService.TouchEnabled and p246:IsA("Tool") then
                p246.ManualActivationOnly = false;
            end;
        end);

        for _, child in pairs(p209:GetChildren()) do
            OnCharacterChildAdded(child);
        end;
    end;

    local u247 = false;

    function u171.Disable(p248) -- Line: 1137
        -- upvalues: u247 (ref), DisconnectEvents (copy), CleanupPath (ref), UserInputService (ref), LocalPlayer (ref), u7 (ref)
        if u247 then
            DisconnectEvents();
            CleanupPath();
            local v249 = UserInputService.TouchEnabled and LocalPlayer.Character;

            if v249 then
                for _, child in pairs(v249:GetChildren()) do
                    if child:IsA("Tool") then
                        child.ManualActivationOnly = false;
                    end;
                end;
            end;

            u7 = nil;
            u247 = false;
        end;
    end;

    function u171.Stop(p250) -- Line: 1156
        -- upvalues: u171 (copy)
        u171:Disable();
    end;

    function u171.Enable(p251) -- Line: 1160
        -- upvalues: u247 (ref), LocalPlayer (ref), OnCharacterAdded (copy), u186 (ref)
        if not u247 then
            if LocalPlayer.Character then
                OnCharacterAdded(LocalPlayer.Character);
            end;

            u186 = LocalPlayer.CharacterAdded:Connect(OnCharacterAdded);
            u247 = true;
        end;
    end;

    function u171.Start(p252) -- Line: 1169
        -- upvalues: u171 (copy)
        u171:Enable();
    end;

    function u171.GetName(p253) -- Line: 1173
        return "ClickToMoveController";
    end;

    return u171;
end)();