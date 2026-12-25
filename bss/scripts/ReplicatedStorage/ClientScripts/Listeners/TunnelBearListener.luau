-- Decompiled with Potassium's decompiler.

local v1 = {};
local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local Events = require(game.ReplicatedStorage.Events);
local u2 = nil;

local function smooth(p3) -- Line: 105
    local math_clamp_ret = math.clamp(p3, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function finish(p4) -- Line: 111
    -- upvalues: u2 (ref), RunService (copy)
    if p4.Finished then
        return;
    end;

    p4.Finished = true;

    if u2 == p4 then
        u2 = nil;
    end;

    RunService:UnbindFromRenderStep("TunnelBearFade");
    p4.Gui:Destroy();
end;

local function leave(u5) -- Line: 123
    -- upvalues: u2 (ref), RunService (copy), Players (copy)
    if u2 then
        local v6 = u2;

        if not v6.Finished then
            v6.Finished = true;

            if u2 == v6 then
                u2 = nil;
            end;

            RunService:UnbindFromRenderStep("TunnelBearFade");
            v6.Gui:Destroy();
        end;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "TunnelBearFade";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 1000;
    local Frame = Instance.new("Frame");
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui");
    local u7 = {
        Gui = ScreenGui,
        Start = os.clock()
    };
    u2 = u7;
    RunService:BindToRenderStep("TunnelBearFade", Enum.RenderPriority.Camera.Value + 2, function() -- Line: 145
        -- upvalues: u7 (copy), u5 (copy), u2 (ref), RunService (ref), Frame (copy)
        local v8 = os.clock() - u7.Start;

        if not u7.ArrivedAt and u5.Fade + 8 < v8 then
            u7.ArrivedAt = os.clock();
        end;

        if not u7.ArrivedAt then
            local math_clamp_ret = math.clamp(v8 / u5.Fade, 0, 1);
            Frame.BackgroundTransparency = 1 - math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);

            return;
        end;

        local v9 = (os.clock() - u7.ArrivedAt) / u5.Return;

        if v9 < 1 then
            local math_clamp_ret = math.clamp(v9, 0, 1);
            Frame.BackgroundTransparency = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);

            return;
        end;

        local v10 = u7;

        if v10.Finished then
            return;
        end;

        v10.Finished = true;

        if u2 == v10 then
            u2 = nil;
        end;

        RunService:UnbindFromRenderStep("TunnelBearFade");
        v10.Gui:Destroy();
    end);
end;

local CollectionService = game:GetService("CollectionService");

local function lowestFoot(p11, p12, p13) -- Line: 185
    for _, v in ipairs({ p12 .. "UpperLeg", p12 .. "LowerLeg", p12 .. "Foot" }) do
        local v14 = p11[v]:FindFirstChildOfClass("Motor6D");
        p13 = p13 * v14.C0 * v14.Transform * v14.C1:Inverse();
    end;

    local v15 = p11[p12 .. "Foot"].Size / 2;
    local Y = p13.UpVector.Y;
    local Y2 = p13.LookVector.Y;

    return p13.Position.Y - (math.abs(p13.RightVector.Y) * v15.X + math.abs(Y) * v15.Y + math.abs(Y2) * v15.Z);
end;

local function steadyWalk(u16) -- Line: 203
    -- upvalues: RunService (copy), lowestFoot (copy)
    local HumanoidRootPart = u16:WaitForChild("HumanoidRootPart", 15);
    local Humanoid = u16:WaitForChild("Humanoid", 15);
    local LowerTorso = u16:WaitForChild("LowerTorso", 15);

    for _, v in ipairs({ "Left", "Right" }) do
        local v17 = v;

        for _, v2 in ipairs({ "UpperLeg", "LowerLeg", "Foot" }) do
            local v18 = u16:WaitForChild(v17 .. v2, 15);

            if not (v18 and v18:FindFirstChildOfClass("Motor6D")) then
                return;
            end;
        end;
    end;

    if LowerTorso then
        LowerTorso = LowerTorso:FindFirstChild("Root");
    end;

    if not (HumanoidRootPart and (Humanoid and LowerTorso)) then
        return;
    end;

    local u19 = os.clock() + 0.6;
    local u20 = {};
    local u21 = {};
    local u22 = false;
    local u23 = nil;
    local u24 = nil;

    for _, descendant in ipairs(u16:GetDescendants()) do
        if descendant:IsA("Motor6D") then
            table.insert(u20, descendant);
        end;
    end;

    local function whole() -- Line: 230
        -- upvalues: u16 (copy), u20 (copy)
        if not u16:IsDescendantOf(workspace) then
            return false;
        end;

        for _, v in ipairs(u20) do
            if not v:IsDescendantOf(u16) then
                return false;
            end;
        end;

        return true;
    end;

    local u25 = nil;
    u25 = RunService.PreSimulation:Connect(function(p26) -- Line: 240
        -- upvalues: whole (copy), u25 (ref), u16 (copy), u20 (copy), u22 (ref), u23 (ref), u19 (ref), u24 (ref), LowerTorso (copy), lowestFoot (ref), Humanoid (copy), HumanoidRootPart (copy), u21 (copy)
        if not whole() then
            u25:Disconnect();

            return;
        end;

        local os_clock_ret = os.clock();
        local v27 = u16:GetAttribute("Locked") == true;

        if v27 then
            for _, v in ipairs(u20) do
                v.Transform = CFrame.identity;
            end;

            if not u22 then
                local v28;

                if u19 + 3 < os_clock_ret then
                    v28 = u24;
                else
                    v28 = u23;
                end;

                u23 = v28;
            end;

            u19 = os_clock_ret + 0.6;
        end;

        u22 = v27;
        local Rotation = LowerTorso.Transform.Rotation;
        local v29 = LowerTorso.C0 * Rotation * LowerTorso.C1:Inverse();
        local v30 = lowestFoot(u16, "Left", v29);
        local v31 = lowestFoot(u16, "Right", v29);
        local math_min_ret = math.min(v30, v31);
        local v32 = -(Humanoid.HipHeight + HumanoidRootPart.Size.Y / 2);

        if os_clock_ret < u19 then
            table.clear(u21);
            u24 = nil;
            LowerTorso.Transform = CFrame.new(0, v32 - math_min_ret, 0) * Rotation;

            return;
        end;

        u24 = u24 or u23;
        local v33 = u21[#u21];

        if v33 and os_clock_ret - v33.When < 0.25 then
            v33.Low = math.min(v33.Low, math_min_ret);
        else
            table.insert(u21, {
                When = os_clock_ret,
                Low = math_min_ret
            });

            if os_clock_ret - u21[1].When > 3 then
                table.remove(u21, 1);
            end;
        end;

        local v34 = (1 / 0);

        for _, v in ipairs(u21) do
            v34 = math.min(v34, v.Low);
        end;

        local v35 = v32 - v34;

        if u24 then
            if u24 >= v35 then
                v35 = math.max(v35, u24 - p26 * 0.5);
            end;

            u24 = v35;
        else
            u24 = v35;
        end;

        LowerTorso.Transform = CFrame.new(0, u24, 0) * Rotation;
    end);
end;

CollectionService:GetInstanceAddedSignal("GiantTunnelBear"):Connect(function(p36) -- Line: 300
    -- upvalues: steadyWalk (copy)
    task.spawn(steadyWalk, p36);
end);

local function findGiant() -- Line: 173
    -- upvalues: CollectionService (copy), Players (copy)
    for _, v in ipairs(CollectionService:GetTagged("GiantTunnelBear")) do
        local Hunter = v:FindFirstChild("Hunter");

        if Hunter and (Hunter.Value == Players.LocalPlayer.UserId and v:IsDescendantOf(workspace)) then
            return v:FindFirstChild("HumanoidRootPart");
        end;
    end;

    return nil;
end;

for _, v in ipairs(CollectionService:GetTagged("GiantTunnelBear")) do
    task.spawn(steadyWalk, v);
end;

local u37 = nil;

local function startBlack(u38, u39) -- Line: 316
    -- upvalues: Players (copy), RunService (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "TunnelBearBlack";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 1000;
    ScreenGui.Enabled = false;
    local Frame = Instance.new("Frame");
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui");
    u38.Black = ScreenGui;
    local u40 = 0;
    local u41 = 0;
    local u42 = 0;
    local u43 = false;
    RunService:BindToRenderStep("TunnelBearBlack", Enum.RenderPriority.Camera.Value + 2, function() -- Line: 340
        -- upvalues: Players (ref), u39 (copy), u43 (ref), u38 (copy), u40 (ref), u41 (ref), u42 (ref), ScreenGui (copy), Frame (copy)
        local Character = Players.LocalPlayer.Character;

        if Character then
            Character = Character.PrimaryPart;
        end;

        if Character then
            Character = Character.Position - u39;
        end;

        local v44 = u43;
        local v45;

        if Character then
            if Character.X > 0 and (Character.X < u38.Studs + 10 and math.abs(Character.Z) < 20) then
                v45 = math.abs(Character.Y) < 40;
            else
                v45 = false;
            end;
        else
            v45 = Character;
        end;

        u43 = v45;

        if u43 then
            u40 = math.clamp(Character.X / u38.Studs, 0, 1);
        elseif u40 > 0 then
            if v44 then
                if Character then
                    Character = Character.Y < -500;
                end;

                u41 = Character and 1 or u40;
                u42 = os.clock() + (Character and 0.3 or 0);
            end;

            local v46 = (os.clock() - u42) / 1.2;
            local math_clamp_ret = math.clamp(v46, 0, 1);
            u40 = u41 * (1 - math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
        end;

        ScreenGui.Enabled = u40 > 0;
        Frame.BackgroundTransparency = 1 - u40;
    end);
end;

local function setTunnel(p47) -- Line: 368
    -- upvalues: u37 (ref), RunService (copy), startBlack (copy)
    if u37 and u37.Studs == p47 then
        return;
    end;

    local MusicPlayer = require(game.ReplicatedStorage.MusicPlayer);

    if u37 then
        for i, v in pairs(u37.Moved) do
            i.CFrame = v;
        end;

        u37.Folder:Destroy();
        RunService:UnbindFromRenderStep("TunnelBearBlack");

        if u37.Black then
            u37.Black:Destroy();
        end;

        u37 = nil;
        MusicPlayer.SetExtraZone("Crawlers", nil);
    end;

    if p47 <= 0 then
        return;
    end;

    local TrapTunnel = workspace:WaitForChild("Decorations"):WaitForChild("TrapTunnel");
    local Folder = Instance.new("Folder");
    Folder.Name = "LongerTunnel";
    u37 = {
        Studs = p47,
        Folder = Folder,
        Moved = {}
    };

    for _, child in ipairs(TrapTunnel:GetChildren()) do
        if child.Name == "BackWall" or child.Name == "BackWallDecal" then
            u37.Moved[child] = child.CFrame;
            child.CFrame = child.CFrame + Vector3.new(1, 0, 0) * p47;
        elseif child:IsA("BasePart") and child.Name ~= "FrontWall" then
            local v48 = child:Clone();
            local v49 = child;

            for _, child2 in ipairs(v48:GetChildren()) do
                if child2:IsA("LuaSourceContainer") then
                    child2:Destroy();
                end;
            end;

            local v50 = v49.CFrame:ToOrientation();
            local v51 = v49.CFrame * Vector3.new(v49.Size.X / 2, 0, 0);
            local v52 = p47 + 4;
            v48.Size = Vector3.new(v52, v49.Size.Y, v49.Size.Z);
            v48.CFrame = CFrame.new(v51 + Vector3.new(1, 0, 0) * v52 / 2) * CFrame.fromOrientation(v50, 0, 0);
            v48.Parent = Folder;
        end;
    end;

    Folder.Parent = workspace;
    startBlack(u37, u37.Moved[TrapTunnel.BackWallDecal].Position);
    local Tunnel = game.ReplicatedStorage.MusicPlayer.Crawlers.Zones.Tunnel;
    local v53 = Tunnel.Position - Tunnel.Size / 2;
    local v54 = Tunnel.Position + Tunnel.Size / 2;
    MusicPlayer.SetExtraZone("Crawlers", Vector3.new(v54.X - 1, v53.Y, v53.Z), v54 + Vector3.new(1, 0, 0) * p47);
end;

local function updateTunnel() -- Line: 425
    -- upvalues: setTunnel (copy), Players (copy)
    setTunnel(tonumber(Players.LocalPlayer:GetAttribute("TunnelLonger")) or 0);
end;

Players.LocalPlayer:GetAttributeChangedSignal("TunnelLonger"):Connect(updateTunnel);
task.spawn(updateTunnel);

local function facePart() -- Line: 436
    local Part = Instance.new("Part");
    Part.Name = "TunnelBearFace";
    Part.Size = Vector3.new(180, 180, 1);
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    local Decal = Instance.new("Decal");
    Decal.Texture = "rbxassetid://2036627197";
    Decal.Face = Enum.NormalId.Front;
    Decal.Parent = Part;

    return Part;
end;

local function floorHeight() -- Line: 456
    local MainGround = workspace.Map.Ground.WhitePlane.Floors.MainGround;

    return MainGround.Position.Y + MainGround.Size.Y / 2;
end;

local u55 = nil;

local function inView(p56, p57, p58) -- Line: 470
    local MainGround = workspace.Map.Ground.WhitePlane.Floors.MainGround;

    if MainGround.Position.Y + MainGround.Size.Y / 2 + 500 < p56.CFrame.Position.Y then
        return false;
    end;

    local v59 = p56.CFrame:PointToObjectSpace(p57);
    local v60 = -v59.Z;

    if v60 <= -p58 then
        return false;
    end;

    local math_rad_ret = math.rad(p56.FieldOfView / 2);
    local math_tan_ret = math.tan(math_rad_ret);
    local v61 = math_tan_ret * p56.ViewportSize.X / p56.ViewportSize.Y;
    local v62;

    if (math.abs(v59.X) - v60 * v61) / math.sqrt(1 + v61 * v61) < p58 then
        v62 = (math.abs(v59.Y) - v60 * math_tan_ret) / math.sqrt(math_tan_ret * math_tan_ret + 1) < p58;
    else
        v62 = false;
    end;

    return v62;
end;

local function placeOpposite(p63, p64) -- Line: 484
    local v65 = (p63 - p64.Position) * Vector3.new(1, 0, 1);

    if v65.Magnitude < 1 then
        return nil;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map.Ground.WhitePlane };
    local MainGround = workspace.Map.Ground.WhitePlane.Floors.MainGround;
    local v66 = workspace:Raycast(Vector3.new(p63.X, MainGround.Position.Y + MainGround.Size.Y / 2 + 50, p63.Z), v65.Unit * 500, RaycastParams_new_ret);
    local v67 = p63 + v65.Unit * (not v66 and 500 or math.max(v66.Distance - 10, 50));
    local MainGround2 = workspace.Map.Ground.WhitePlane.Floors.MainGround;

    return Vector3.new(v67.X, MainGround2.Position.Y + MainGround2.Size.Y / 2 + 90, v67.Z);
end;

local function updateFace() -- Line: 500
    -- upvalues: u55 (ref), inView (copy), RunService (copy), placeOpposite (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (u55 and workspace_CurrentCamera) then
        return;
    end;

    local Part = u55.Part;
    local Position = workspace_CurrentCamera.CFrame.Position;

    if u55.Body and not u55.Body:IsDescendantOf(workspace) then
        u55.Over = true;
    end;

    if u55.State == "First" or u55.State == "Shown" then
        if inView(workspace_CurrentCamera, Part.Position, 127.8) then
            if u55.State == "First" then
                Part.CFrame = CFrame.lookAt(u55.Pos, (Vector3.new(Position.X, u55.Pos.Y, Position.Z)));
            end;

            return;
        end;

        if u55.State == "First" and not (u55.Body or u55.Over) then
            return;
        end;

        Part.Parent = nil;
        u55.State = "Unseen";
    end;

    if not u55.Over then
        if u55.State == "Kept" then
            if u55.Body then
                u55.State = "Unseen";

                return;
            end;

            if not inView(workspace_CurrentCamera, u55.Pos, 127.8) then
                Part.CFrame = CFrame.lookAt(u55.Pos, (Vector3.new(Position.X, u55.Pos.Y, Position.Z)));
                Part.Parent = workspace;
                u55.State = "First";

                return;
            end;
        else
            if inView(workspace_CurrentCamera, u55.Body.Position, 0) then
                u55.State = "Waiting";

                return;
            end;

            if u55.State == "Waiting" then
                local v68 = placeOpposite(Position, u55.Body);

                if v68 and inView(workspace_CurrentCamera, v68, 127.8) then
                    Part.CFrame = CFrame.lookAt(v68, (Vector3.new(Position.X, v68.Y, Position.Z)));
                    Part.Parent = workspace;
                    u55.State = "Shown";
                end;
            end;
        end;

        return;
    end;

    RunService:UnbindFromRenderStep("TunnelBearFace");
    Part:Destroy();
    u55 = nil;
end;

local function startFace(p69, p70) -- Line: 562
    -- upvalues: RunService (copy), u55 (ref), updateFace (copy)
    RunService:UnbindFromRenderStep("TunnelBearFace");

    if u55 then
        u55.Part:Destroy();
    end;

    local v71 = {};
    local Part = Instance.new("Part");
    Part.Name = "TunnelBearFace";
    Part.Size = Vector3.new(180, 180, 1);
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    local Decal = Instance.new("Decal");
    Decal.Texture = "rbxassetid://2036627197";
    Decal.Face = Enum.NormalId.Front;
    Decal.Parent = Part;
    v71.Part = Part;
    v71.State = p69;

    if p70 then
        local MainGround = workspace.Map.Ground.WhitePlane.Floors.MainGround;
        p70 = Vector3.new(p70.X, MainGround.Position.Y + MainGround.Size.Y / 2 + 90, p70.Z);
    end;

    v71.Pos = p70;
    u55 = v71;
    RunService:BindToRenderStep("TunnelBearFace", Enum.RenderPriority.Camera.Value + 3, updateFace);
end;

local u72 = {
    TouchGui = true,
    TunnelBearFade = true,
    TunnelBearBlack = true,
    ClaudeTunnelDemo = true
};
local u73 = false;

local function isDown() -- Line: 587
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    if not Character then
        return nil;
    end;

    local MainGround = workspace.Map.Ground.WhitePlane.Floors.MainGround;

    return Character.Position.Y < MainGround.Position.Y + MainGround.Size.Y / 2 + 500;
end;

local function hideInterfaceBelow() -- Line: 595
    -- upvalues: u73 (ref), Players (copy), RunService (copy), u72 (copy)
    if u73 then
        return;
    end;

    u73 = true;
    local v74 = os.clock() + 5;

    while true do
        local Character = Players.LocalPlayer.Character;

        if Character then
            Character = Character.PrimaryPart;
        end;

        local v75;

        if Character then
            local MainGround = workspace.Map.Ground.WhitePlane.Floors.MainGround;
            v75 = Character.Position.Y < MainGround.Position.Y + MainGround.Size.Y / 2 + 500;
        else
            v75 = nil;
        end;

        if v75 or os.clock() >= v74 then
            break;
        end;

        RunService.Heartbeat:Wait();
    end;

    local StarterGui = game:GetService("StarterGui");
    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
    local v76 = {};
    local u77 = {};
    local u78 = false;

    while true do
        local Character = Players.LocalPlayer.Character;

        if Character then
            Character = Character.PrimaryPart;
        end;

        local v79;

        if Character then
            local MainGround = workspace.Map.Ground.WhitePlane.Floors.MainGround;
            v79 = Character.Position.Y < MainGround.Position.Y + MainGround.Size.Y / 2 + 500;
        else
            v79 = nil;
        end;

        if v79 == false then
            for i in pairs(v76) do
                if i.Parent then
                    i.Enabled = true;
                end;
            end;

            for i in pairs(u77) do
                pcall(function() -- Line: 648
                    -- upvalues: StarterGui (copy), i (copy)
                    StarterGui:SetCoreGuiEnabled(i, true);
                end);
            end;

            if u78 then
                pcall(function() -- Line: 651
                    -- upvalues: StarterGui (copy)
                    StarterGui:SetCore("TopbarEnabled", true);
                end);
            end;

            u73 = false;

            return;
        end;

        for _, child in ipairs(PlayerGui:GetChildren()) do
            if child:IsA("ScreenGui") and (child.Enabled and not u72[child.Name]) then
                child.Enabled = false;
                v76[child] = true;
            end;
        end;

        for _, v in ipairs(Enum.CoreGuiType:GetEnumItems()) do
            if v ~= Enum.CoreGuiType.All then
                pcall(function() -- Line: 624
                    -- upvalues: StarterGui (copy), v (copy), u77 (copy)
                    if StarterGui:GetCoreGuiEnabled(v) then
                        StarterGui:SetCoreGuiEnabled(v, false);
                        u77[v] = true;
                    end;
                end);
            end;
        end;

        pcall(function() -- Line: 633
            -- upvalues: StarterGui (copy), u78 (ref)
            if StarterGui:GetCore("TopbarEnabled") == true then
                StarterGui:SetCore("TopbarEnabled", false);
                u78 = true;
            end;
        end);
        RunService.Heartbeat:Wait();
    end;
end;

local u80 = false;

local function musicOnBelow() -- Line: 667
    -- upvalues: u80 (ref), Players (copy), RunService (copy)
    if u80 then
        return;
    end;

    u80 = true;
    local MusicPlayer = require(game.ReplicatedStorage.MusicPlayer);
    local v81 = os.clock() + 5;

    while true do
        local Character = Players.LocalPlayer.Character;

        if Character then
            Character = Character.PrimaryPart;
        end;

        local v82;

        if Character then
            local MainGround = workspace.Map.Ground.WhitePlane.Floors.MainGround;
            v82 = Character.Position.Y < MainGround.Position.Y + MainGround.Size.Y / 2 + 500;
        else
            v82 = nil;
        end;

        if v82 or os.clock() >= v81 then
            break;
        end;

        RunService.Heartbeat:Wait();
    end;

    MusicPlayer.SetForcedOn("GiantTunnelBear", true);

    while true do
        local Character = Players.LocalPlayer.Character;

        if Character then
            Character = Character.PrimaryPart;
        end;

        local v83;

        if Character then
            local MainGround = workspace.Map.Ground.WhitePlane.Floors.MainGround;
            v83 = Character.Position.Y < MainGround.Position.Y + MainGround.Size.Y / 2 + 500;
        else
            v83 = nil;
        end;

        if v83 == false then
            MusicPlayer.SetForcedOn("GiantTunnelBear", false);
            u80 = false;

            return;
        end;

        RunService.Heartbeat:Wait();
    end;
end;

local u84 = {
    FogStart = 100,
    FogEnd = 2000,
    FogColor = Color3.new(1, 1, 1)
};
local Lighting = game:GetService("Lighting");
local u85 = nil;
local u86 = u84.FogEnd + 60;
local u87 = nil;
local u88 = nil;

local function placeRing() -- Line: 709
    -- upvalues: u87 (ref), u84 (copy), u86 (copy), u88 (ref)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not u87 then
        u87 = Instance.new("Model");
        u87.Name = "TunnelBearFogRing";

        for i = 1, 16 do
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.SmoothPlastic;
            Part.Color = u84.FogColor;
            Part.Size = Vector3.new(2 * u86 * 0.198912367379658 + 20, 2048, 1);
            Part.Parent = u87;
            local _ = i;
        end;

        u88 = nil;
    end;

    local MainGround = workspace.Map.Ground.WhitePlane.Floors.MainGround;
    local Vector3_new_ret = Vector3.new(workspace_CurrentCamera.CFrame.Position.X, MainGround.Position.Y + MainGround.Size.Y / 2 + 900, workspace_CurrentCamera.CFrame.Position.Z);

    if not u88 or (Vector3_new_ret - u88).Magnitude > 40 then
        u88 = Vector3_new_ret;

        for i, child in ipairs(u87:GetChildren()) do
            child.CFrame = CFrame.new(Vector3_new_ret) * CFrame.Angles(0, i * 2 * 3.141592653589793 / 16, 0) * CFrame.new(0, 0, -u86);
        end;
    end;

    if not u87.Parent then
        u87.Parent = workspace;
    end;
end;

local function removeRing() -- Line: 739
    -- upvalues: u87 (ref)
    if u87 then
        u87:Destroy();
    end;

    u87 = nil;
end;

local function isInWhiteArea() -- Line: 745
    -- upvalues: Players (copy), u85 (ref)
    local Character = Players.LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    if not Character then
        return u85 ~= nil;
    end;

    local Position = Character.Position;

    if Position.Y > -500 then
        return false;
    end;

    local MainGround = workspace.Map.Ground.WhitePlane.Floors.MainGround;
    local v89 = Position.Y - (MainGround.Position.Y + MainGround.Size.Y / 2);
    local v90;

    if v89 > -50 and (v89 < 500 and math.abs(Position.X) < 3100) then
        v90 = math.abs(Position.Z) < 3100;
    else
        v90 = false;
    end;

    return v90;
end;

local function holdWhiteFog() -- Line: 756
    -- upvalues: isInWhiteArea (copy), u85 (ref), u84 (copy), Lighting (copy), placeRing (copy), u87 (ref)
    if not isInWhiteArea() then
        if u85 then
            if u87 then
                u87:Destroy();
            end;

            u87 = nil;

            for i, v in pairs(u85) do
                Lighting[i] = v;
            end;

            u85 = nil;
        end;

        return;
    end;

    u85 = u85 or {};

    for i, v in pairs(u84) do
        if u85[i] == nil or Lighting[i] ~= v then
            u85[i] = Lighting[i];
            Lighting[i] = v;
        end;
    end;

    placeRing();
end;

RunService:BindToRenderStep("TunnelBearFog", Enum.RenderPriority.Camera.Value + 1, holdWhiteFog);

for i in pairs(u84) do
    Lighting:GetPropertyChangedSignal(i):Connect(function() -- Line: 775
        -- upvalues: u85 (ref), holdWhiteFog (copy)
        if u85 then
            holdWhiteFog();
        end;
    end);
end;

local function giantIsThere(p91) -- Line: 781
    -- upvalues: findGiant (copy), u55 (ref), startFace (copy), Players (copy)
    local v92 = os.clock() + 15;

    while true do
        local v93 = findGiant();

        if not v93 then
            task.wait(0.1);
        end;

        if v93 or v92 < os.clock() then
            if not v93 or v93:FindFirstChild("CrawlersSong") then
                return;
            end;

            if not u55 then
                startFace("Unseen");
            end;

            u55.Body = v93;
            local MusicPlayer = require(game.ReplicatedStorage.MusicPlayer);
            local Crawlers = game.ReplicatedStorage.MusicPlayer.Crawlers;
            local v94 = Crawlers.Sound:Clone();
            v94.Name = "CrawlersSong";
            v94.Looped = true;
            v94.RollOffMode = Enum.RollOffMode.Linear;
            v94.RollOffMinDistance = 9000;
            v94.RollOffMaxDistance = 10000;
            v94.Volume = 0;
            v94.Parent = v93;
            v94:Play();
            local v95 = MusicPlayer.AddSoundDampener(v93, 10000, 0);
            v95.InvRad = 0;
            local v96 = p91.Change - p91.Blend / 2;
            local v97 = p91.Change + p91.Blend / 2;
            local v98 = 0;
            local v99 = 0;

            while v93:IsDescendantOf(workspace) and v94.Parent do
                local Character = Players.LocalPlayer.Character;

                if Character then
                    Character = Character.PrimaryPart;
                end;

                if Character then
                    local Magnitude = ((Character.Position - v93.Position) * Vector3.new(1, 0, 1)).Magnitude;
                    v99 = Magnitude < v96 and 1 or (v97 < Magnitude and 0 or v99);
                    local v100 = 0.1 / p91.Seconds;

                    if v98 < v99 then
                        v98 = math.min(v98 + v100, 1);
                    else
                        v98 = math.max(v98 - v100, 0);
                    end;

                    local math_clamp_ret = math.clamp((Magnitude - v97) / (p91.Far - v97), 0, 1);
                    local math_clamp_ret2 = math.clamp((v96 - Magnitude) / (v96 - p91.Near), 0, 1);
                    v95.Power = 1 - (math_clamp_ret * 0.5 + 0.5) * (1 - v98);
                    v94.Volume = MusicPlayer.GetMuted() and 0 or Crawlers.BaseVolume.Value * ((math_clamp_ret2 * 0.4 + 0.6) * v98);
                end;

                task.wait(0.1);
            end;

            return;
        end;
    end;
end;

local function onEvent(p101, p102) -- Line: 853
    -- upvalues: startFace (copy), hideInterfaceBelow (copy), musicOnBelow (copy), u55 (ref), giantIsThere (copy), leave (copy), u2 (ref)
    if p101 == "Below" then
        if type(p102) ~= "table" or typeof(p102.Face) ~= "Vector3" then
            return;
        end;

        startFace("Kept", p102.Face);
        task.spawn(hideInterfaceBelow);

        if p102.FirstTime == true then
            task.spawn(musicOnBelow);
        end;
    elseif p101 == "Over" then
        if u55 then
            u55.Over = true;
        end;
    else
        if p101 == "Giant" then
            if type(p102) ~= "table" then
                return;
            end;

            local v103 = {
                Near = tonumber(p102.Near) or 60,
                Change = tonumber(p102.Change) or 250,
                Blend = tonumber(p102.Blend) or 40
            };
            local v104 = tonumber(p102.Seconds) or 1.5;
            v103.Seconds = math.max(v104, 0.1);
            v103.Far = tonumber(p102.Far) or 450;
            giantIsThere(v103);

            return;
        end;

        if p101 == "Leave" then
            if type(p102) ~= "table" then
                return;
            end;

            local v105 = {};
            local v106 = tonumber(p102.Fade) or 1.5;
            v105.Fade = math.max(0.1, v106);
            local v107 = tonumber(p102.Return) or 1.2;
            v105.Return = math.max(0.1, v107);
            leave(v105);

            return;
        end;

        if p101 == "Arrived" and u2 then
            u2.ArrivedAt = u2.ArrivedAt or os.clock();
        end;
    end;
end;

local success, result = pcall(function() -- Line: 896
    -- upvalues: Events (copy), onEvent (copy)
    Events.ClientListen("TunnelBearEvent", onEvent);
end);

if not success then
    warn("TunnelBearListener: not listening (" .. tostring(result) .. ")");
end;

return v1;