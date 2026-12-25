-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local StarterPlayer = game:GetService("StarterPlayer");
local u1 = {};
local Color3_new_ret = Color3.new(0, 0, 0);
local u2 = { 0, 35, 0, -35 };
local u3 = {};
local Color3_fromRGB_ret = Color3.fromRGB(215, 215, 215);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 250, 235);
local u4 = { "ScreenGui", "Menus", "Children", "Eggs", "Children", "Sticker Book", "Backstage", "StickerInspector" };
local u5 = { "HiveSkinShowcase", "Hive" };
local LocalPlayer = Players.LocalPlayer;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = nil;
local u10 = nil;
local u11 = {};
local u12 = {};
local u13 = {};
local u14 = 0;
local u15 = nil;
local u16 = nil;
local u17 = nil;
local u18 = nil;
local u19 = 0;
local u20 = 0;
local NumberValue = Instance.new("NumberValue");
local u21 = nil;
local u22 = 0;
local u23 = nil;
local u24 = nil;
local u25 = nil;
local u26 = 1;
local u27 = false;
local u28 = nil;

local function cameraFrame(p29, p30) -- Line: 216
    local math_rad_ret = math.rad(p30);
    local v31 = -math.sin(math_rad_ret) * 0.984807753012208;
    local v32 = -math.cos(math_rad_ret) * 0.984807753012208;
    local Vector3_new_ret = Vector3.new(v31, 0.17364817766693033, v32);

    return CFrame.lookAt(p29.Middle + Vector3_new_ret * 20, p29.Middle);
end;

local function stiff(p33) -- Line: 224
    if p33 < 0.18 then
        return 1.2195121951219512 * p33 * p33 / 0.36;
    end;

    if p33 <= 0.8200000000000001 then
        return 1.2195121951219512 * (p33 - 0.09);
    end;

    local v34 = 1 - p33;

    return 1 - 1.2195121951219512 * v34 * v34 / 0.36;
end;

local function viewAt(p35) -- Line: 238
    -- upvalues: u2 (copy)
    local v36 = p35 % (#u2 * 1.45);
    local v37 = math.floor(v36 / 1.45) + 1;
    local v38 = u2[v37];
    local v39 = v36 - (v37 - 1) * 1.45;

    if v39 <= 1 then
        return v38;
    end;

    local v40 = (v39 - 1) / 0.45;
    local v41;

    if v40 < 0.18 then
        v41 = 1.2195121951219512 * v40 * v40 / 0.36;
    elseif v40 > 0.8200000000000001 then
        local v42 = 1 - v40;
        v41 = 1 - 1.2195121951219512 * v42 * v42 / 0.36;
    else
        v41 = 1.2195121951219512 * (v40 - 0.09);
    end;

    return v38 + (u2[v37 % #u2 + 1] - v38) * v41;
end;

local function aim(p43) -- Line: 250
    -- upvalues: u8 (ref), u16 (ref), u7 (ref)
    if not (u8 and u16) then
        return;
    end;

    local v44 = u16;
    local math_rad_ret = math.rad(p43);
    local v45 = -math.sin(math_rad_ret) * 0.984807753012208;
    local v46 = -math.cos(math_rad_ret) * 0.984807753012208;
    local Vector3_new_ret = Vector3.new(v45, 0.17364817766693033, v46);
    u8.CFrame = CFrame.lookAt(v44.Middle + Vector3_new_ret * 20, v44.Middle);
    u7.LightDirection = CFrame.Angles(0, math.rad(p43), 0) * Vector3.new(-0.45, -1, 0.6);
end;

local function corners(p47) -- Line: 258
    local v48 = p47.Size / 2;
    local v49 = {};

    for i = -1, 1, 2 do
        local v50 = i;

        for i2 = -1, 1, 2 do
            local v51 = p47.CFrame * Vector3.new(v48.X * v50, v48.Y * i2, v48.Z * -1);
            table.insert(v49, v51);
            local v52 = p47.CFrame * Vector3.new(v48.X * v50, v48.Y * i2, v48.Z * 1);
            table.insert(v49, v52);
            local _ = i2;
        end;
    end;

    return v49;
end;

local function drawnCorners(p53, p54) -- Line: 273
    -- upvalues: corners (copy)
    local v55 = p53.Boxes[p54];

    if not v55 then
        return corners(p54);
    end;

    local v56 = v55.Size / 2;
    local v57 = p54.Position + v55.Offset;
    local v58 = {};

    for i = -1, 1, 2 do
        local v59 = i;

        for i2 = -1, 1, 2 do
            local v60 = v57 + Vector3.new(v56.X * v59, v56.Y * i2, v56.Z * -1);
            table.insert(v58, v60);
            local v61 = v57 + Vector3.new(v56.X * v59, v56.Y * i2, v56.Z * 1);
            table.insert(v58, v61);
            local _ = i2;
        end;
    end;

    return v58;
end;

local function standIn(p62) -- Line: 291
    local Part = Instance.new("Part");
    Part.Name = p62;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.SmoothPlastic;
    local Smooth = Enum.SurfaceType.Smooth;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Smooth;

    return Part;
end;

local function localCubs() -- Line: 304
    -- upvalues: LocalPlayer (copy), StarterPlayer (copy)
    local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts");

    if PlayerScripts then
        PlayerScripts = PlayerScripts:FindFirstChild("LocalCubs");
    end;

    if not PlayerScripts then
        PlayerScripts = StarterPlayer:FindFirstChild("StarterPlayerScripts");

        if PlayerScripts then
            PlayerScripts = PlayerScripts:FindFirstChild("LocalCubs");
        end;
    end;

    return PlayerScripts;
end;

local function plain(p63) -- Line: 316
    for _, descendant in ipairs(p63:GetDescendants()) do
        if descendant:IsA("LuaSourceContainer") or descendant:IsA("ParticleEmitter") then
            descendant:Destroy();
        end;
    end;

    if p63:IsA("BasePart") then
        p63.Anchored = true;
        p63.CanCollide = false;
        p63.Reflectance = 0;
    end;

    return p63;
end;

local function addRods(p64, p65) -- Line: 335
    for _, descendant in ipairs(p64.Model:GetDescendants()) do
        if descendant:IsA("Beam") and (descendant.Enabled and (descendant.Attachment0 and descendant.Attachment1)) then
            local v66 = (math.abs(descendant.CurveSize0) > 0.001 and true or math.abs(descendant.CurveSize1) > 0.001) and 8 or 1;
            local v67 = {
                From = descendant.Attachment0,
                To = descendant.Attachment1,
                Curve0 = descendant.CurveSize0,
                Curve1 = descendant.CurveSize1,
                Parts = {},
                Widths = {}
            };
            local v68 = descendant;

            for i = 1, v66 do
                local Part = Instance.new("Part");
                Part.Name = "Rod";
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CastShadow = false;
                Part.Material = Enum.Material.SmoothPlastic;
                local Smooth = Enum.SurfaceType.Smooth;
                Part.TopSurface = Enum.SurfaceType.Smooth;
                Part.BottomSurface = Smooth;
                Part.Shape = Enum.PartType.Cylinder;
                Part.Color = v68.Color.Keypoints[1].Value;
                Part.Transparency = v68.Transparency.Keypoints[1].Value;
                Part.Parent = p65;
                v67.Parts[i] = Part;
                v67.Widths[i] = v68.Width0 + (v68.Width1 - v68.Width0) * ((i - 0.5) / v66);
                local _ = i;
            end;

            table.insert(p64.Rods, v67);
        end;
    end;
end;

local function addFaces(p69, p70) -- Line: 364
    for _, descendant in ipairs(p69.Model:GetDescendants()) do
        local v71 = descendant:IsA("SurfaceGui") and (descendant.Adornee or descendant.Parent);

        if v71 and (v71:IsA("BasePart") and (descendant.Enabled and descendant.Face == Enum.NormalId.Front)) then
            local v72 = descendant;
            local v73 = {};

            for _, child in ipairs(descendant:GetChildren()) do
                if child:IsA("ImageLabel") and (child.Visible and child.Image ~= "") then
                    table.insert(v73, child);
                end;
            end;

            table.sort(v73, function(p74, p75) -- Line: 379
                return p74.ZIndex < p75.ZIndex;
            end);

            for i, v in ipairs(v73) do
                local X = v71.Size.X;
                local Y = v71.Size.Y;
                local Scale = v.Size.X.Scale;
                local Scale2 = v.Size.Y.Scale;
                local v76 = v.Position.X.Scale + (0.5 - v.AnchorPoint.X) * Scale;
                local v77 = v.Position.Y.Scale + (0.5 - v.AnchorPoint.Y) * Scale2;

                if Scale > 1 then
                    v76 = 0.5;
                    Scale = 1;
                end;

                if Scale2 > 1 then
                    v77 = 0.5;
                    Scale2 = 1;
                end;

                local Part = Instance.new("Part");
                Part.Name = "Face";
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CastShadow = false;
                Part.Material = Enum.Material.SmoothPlastic;
                local Smooth = Enum.SurfaceType.Smooth;
                Part.TopSurface = Enum.SurfaceType.Smooth;
                Part.BottomSurface = Smooth;
                Part.Transparency = 1;
                Part.Size = Vector3.new(X * Scale, Y * Scale2, 0.02);
                local math_max_ret = math.max(v72.Brightness, 1);
                local ImageColor3 = v.ImageColor3;
                local Decal = Instance.new("Decal");
                Decal.Face = Enum.NormalId.Front;
                Decal.Texture = v.Image;
                Decal.Color3 = Color3.new(ImageColor3.R * math_max_ret, ImageColor3.G * math_max_ret, ImageColor3.B * math_max_ret);
                Decal.Transparency = v.ImageTransparency;
                Decal.Parent = Part;
                Part.Parent = p70;
                local Faces = p69.Faces;
                local v78 = {
                    Part = Part,
                    On = v71,
                    At = CFrame.new(-(v76 - 0.5) * X, (0.5 - v77) * Y, -(v71.Size.Z / 2 + 0.01 * i))
                };
                table.insert(Faces, v78);
            end;
        end;
    end;
end;

local function addCogsAndCloud(p79, p80) -- Line: 426
    -- upvalues: LocalPlayer (copy), StarterPlayer (copy), plain (copy)
    local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts");

    if PlayerScripts then
        PlayerScripts = PlayerScripts:FindFirstChild("LocalCubs");
    end;

    if not PlayerScripts then
        PlayerScripts = StarterPlayer:FindFirstChild("StarterPlayerScripts");

        if PlayerScripts then
            PlayerScripts = PlayerScripts:FindFirstChild("LocalCubs");
        end;
    end;

    if not PlayerScripts then
        return;
    end;

    for _, descendant in ipairs(p79.Model:GetDescendants()) do
        if descendant.Name == "CogAttach" and descendant:IsA("Attachment") then
            local CogName = descendant:FindFirstChild("CogName");
            local Cogs = PlayerScripts:FindFirstChild("Cogs");

            if CogName then
                if Cogs then
                    Cogs = Cogs:FindFirstChild(CogName.Value);
                end;
            else
                Cogs = CogName;
            end;

            if Cogs then
                local v81 = plain(Cogs:Clone());
                v81.Parent = p80;
                local CogRotation = descendant:FindFirstChild("CogRotation");
                local CogRotDir = descendant:FindFirstChild("CogRotDir");
                local v82 = CogRotation and CogRotation.Value or Vector3.new(0, 0, 0);
                local Cogs2 = p79.Cogs;
                local v83 = {
                    Part = v81,
                    Attach = descendant,
                    Rot = CFrame.Angles(math.rad(v82.X), math.rad(v82.Y), (math.rad(v82.Z))),
                    Dir = CogRotDir and CogRotDir.Value or 1
                };
                table.insert(Cogs2, v83);
            end;
        elseif descendant.Name == "CloudAttach" and descendant:IsA("Attachment") then
            local CloudPart = PlayerScripts:FindFirstChild("CloudPart");

            if CloudPart then
                local v84 = plain(CloudPart:Clone());
                v84.Parent = p80;
                table.insert(p79.Clouds, {
                    Part = v84,
                    Attach = descendant
                });
                local v85 = v84:FindFirstChildOfClass("SpecialMesh");
                p79.Boxes[v84] = {
                    Size = Vector3.new(4.8, 3.6, 4.3),
                    Offset = v85 and v85.Offset or Vector3.new(0, 0, 0)
                };
            end;
        end;
    end;
end;

local function placeRod(p86, p87, p88, p89) -- Line: 473
    local Magnitude = (p88 - p87).Magnitude;

    if Magnitude < 0.001 then
        return;
    end;

    p86.Size = Vector3.new(Magnitude, p89, p89);
    p86.CFrame = CFrame.lookAt((p87 + p88) / 2, p88) * CFrame.Angles(0, 1.5707963267948966, 0);
end;

local function placeExtras(p90, p91) -- Line: 481
    for _, v in ipairs(p90.Rods) do
        local WorldCFrame = v.From.WorldCFrame;
        local WorldCFrame2 = v.To.WorldCFrame;
        local v92 = #v.Parts;

        if v92 == 1 then
            local v93 = v.Parts[1];
            local Position = WorldCFrame.Position;
            local Position2 = WorldCFrame2.Position;
            local v94 = v.Widths[1];
            local Magnitude = (Position2 - Position).Magnitude;

            if Magnitude >= 0.001 then
                v93.Size = Vector3.new(Magnitude, v94, v94);
                v93.CFrame = CFrame.lookAt((Position + Position2) / 2, Position2) * CFrame.Angles(0, 1.5707963267948966, 0);
            end;
        else
            local Position = WorldCFrame.Position;
            local Position2 = WorldCFrame2.Position;
            local v95 = Position + WorldCFrame.RightVector * v.Curve0;
            local v96 = Position2 - WorldCFrame2.RightVector * v.Curve1;
            local v97 = Position;
            local v98 = v;

            for i = 1, v92 do
                local v99 = i / v92;
                local v100 = 1 - v99;
                local v101 = v97 * (v100 * v100 * v100) + v95 * (v100 * 3 * v100 * v99) + v96 * (v100 * 3 * v99 * v99) + Position2 * (v99 * v99 * v99);
                local v102 = v98.Parts[i];
                local v103 = v98.Widths[i];
                local Magnitude = (v101 - Position).Magnitude;

                if Magnitude >= 0.001 then
                    v102.Size = Vector3.new(Magnitude, v103, v103);
                    v102.CFrame = CFrame.lookAt((Position + v101) / 2, v101) * CFrame.Angles(0, 1.5707963267948966, 0);
                end;

                local _ = i;
                Position = v101;
            end;
        end;
    end;

    for _, v in ipairs(p90.Faces) do
        v.Part.CFrame = v.On.CFrame * v.At;
    end;

    if #p90.Cogs > 0 then
        local v104 = p91 * 1.5707963267948966;

        for _, v in ipairs(p90.Cogs) do
            v.Part.CFrame = v.Attach.WorldCFrame * v.Rot * CFrame.Angles(0, v.Dir > 0 and v104 and v104 or -v104, 0);
        end;
    end;

    for _, v in ipairs(p90.Clouds) do
        local WorldPosition = v.Attach.WorldPosition;
        local v105 = math.sin(p91 * 2.5) * 0.4 + 1.5;
        local v106 = WorldPosition + Vector3.new(0, v105, 0);
        local LookVector = v.Attach.Parent.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        v.Part.CFrame = CFrame.lookAt(v106, v106 + (Vector3_new_ret.Magnitude < 0.01 and Vector3.new(0, 0, -1) or Vector3_new_ret));
    end;
end;

local function rollIdle(p107) -- Line: 530
    local v108 = 0;

    for _, v in ipairs(p107.Idles) do
        v108 = v108 + v.Weight;
    end;

    if v108 <= 0 then
        return nil;
    end;

    local v109 = math.random() * v108;

    for _, v in ipairs(p107.Idles) do
        v109 = v109 - v.Weight;

        if v109 <= 0 then
            return v;
        end;
    end;

    return p107.Idles[#p107.Idles];
end;

local function playIdle(u110, p111) -- Line: 545
    -- upvalues: rollIdle (copy), u16 (ref), playIdle (copy)
    if not u110.Animator then
        return;
    end;

    local u112 = rollIdle(u110);

    if not u112 then
        return;
    end;

    local Track = u110.Track;

    if u112 == u110.Playing and (Track and Track.IsPlaying) then
        return;
    end;

    u110.Track = nil;
    u110.Playing = nil;

    if Track then
        Track:Stop(p111);
    end;

    local u113 = u110.Tracks[u112];

    if not u113 then
        local success, result = pcall(function() -- Line: 562
            -- upvalues: u110 (copy), u112 (copy)
            return u110.Animator:LoadAnimation(u112.Animation);
        end);

        if not (success and result) then
            return;
        end;

        u113 = result;
        u113.Priority = Enum.AnimationPriority.Core;
        u110.Tracks[u112] = u113;

        local function next() -- Line: 569
            -- upvalues: u110 (copy), u113 (ref), u16 (ref), playIdle (ref)
            if u110.Track == u113 and u16 == u110 then
                playIdle(u110, 0.15);
            end;
        end;

        u113.DidLoop:Connect(next);
        u113.Stopped:Connect(next);
    end;

    u113:Play(p111);
    u110.Track = u113;
    u110.Playing = u112;
end;

local function stopIdle(p114) -- Line: 584
    p114.Track = nil;
    p114.Playing = nil;

    for _, v in pairs(p114.Tracks) do
        pcall(function() -- Line: 588
            -- upvalues: v (copy)
            v:Stop(0);
            v:Destroy();
        end);
    end;

    p114.Tracks = {};
end;

local function measure(p115) -- Line: 599
    -- upvalues: u2 (copy), cameraFrame (copy), drawnCorners (copy)
    local v116 = {};
    local v117 = (-1 / 0);
    local v118 = (1 / 0);
    local v119 = (-1 / 0);
    local v120 = (1 / 0);

    for _, v in ipairs(u2) do
        table.insert(v116, cameraFrame(p115, v));
    end;

    for _, descendant in ipairs(p115.Model:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
            for _, v in ipairs((drawnCorners(p115, descendant))) do
                local v121 = v;

                for _, v2 in ipairs(v116) do
                    local v122 = v2:PointToObjectSpace(v121);

                    if v122.Z < -0.1 then
                        local v123 = v122.X / -v122.Z / 0.2679491924311227;
                        local v124 = v122.Y / -v122.Z / 0.2679491924311227;
                        v118 = math.min(v118, v123);
                        v119 = math.max(v119, v123);
                        v120 = math.min(v120, v124);
                        v117 = math.max(v117, v124);
                    end;
                end;
            end;
        end;
    end;

    return v119 < v118 and {
        X = 0,
        Y = 0
    } or {
        X = (v118 + v119) / 2,
        Y = (v120 + v117) / 2
    };
end;

local function makeShadow() -- Line: 634
    -- upvalues: Color3_new_ret (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "CubSkinShowcaseShadow";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.DisplayOrder = -1;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Shadow";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Active = false;
    ImageLabel.Image = "rbxassetid://867619398";
    ImageLabel.ImageColor3 = Color3_new_ret;
    ImageLabel.ImageTransparency = 1;
    ImageLabel.Visible = false;
    ImageLabel.Parent = ScreenGui;

    return ImageLabel, ScreenGui;
end;

local function shade(p125) -- Line: 665
    -- upvalues: u10 (ref)
    u10.ImageTransparency = 1 - math.clamp(p125, 0, 1) * 0.51;
end;

local function makeGui() -- Line: 671
    -- upvalues: u6 (ref), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u10 (ref), makeShadow (copy), LocalPlayer (copy), u7 (ref), u8 (ref), u9 (ref)
    if u6 then
        return;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "CubSkinShowcase";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.DisplayOrder = 1000;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    local ViewportFrame = Instance.new("ViewportFrame");
    ViewportFrame.Name = "Cub";
    ViewportFrame.BackgroundTransparency = 1;
    ViewportFrame.BorderSizePixel = 0;
    ViewportFrame.AnchorPoint = Vector2.new(0.5, 0.5);
    ViewportFrame.Active = false;
    ViewportFrame.Ambient = Color3_fromRGB_ret;
    ViewportFrame.LightColor = Color3_fromRGB_ret2;
    ViewportFrame.LightDirection = Vector3.new(-0.45, -1, 0.6);
    ViewportFrame.ImageTransparency = 1;
    ViewportFrame.Visible = false;
    local Camera = Instance.new("Camera");
    Camera.FieldOfView = 30;
    Camera.Parent = ViewportFrame;
    ViewportFrame.CurrentCamera = Camera;
    local WorldModel = Instance.new("WorldModel");
    WorldModel.Name = "World";
    WorldModel.Parent = ViewportFrame;
    local v126, v127 = makeShadow();
    u10 = v126;
    v127.Parent = LocalPlayer:WaitForChild("PlayerGui");
    ViewportFrame.Parent = ScreenGui;
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
    u6 = ScreenGui;
    u7 = ViewportFrame;
    u8 = Camera;
    u9 = WorldModel;
end;

local function build(p128) -- Line: 718
    -- upvalues: ReplicatedStorage (copy), makeGui (copy), u3 (copy), addRods (copy), addFaces (copy), addCogsAndCloud (copy), placeExtras (copy), drawnCorners (copy), measure (copy)
    local Type = require(ReplicatedStorage.Cubs.CubSkins).GetType(p128);

    if not (Type and Type.Model) then
        error("there is no Cub Skin named " .. tostring(p128));
    end;

    makeGui();
    local v129 = Type.Model:Clone();
    v129.Name = "Cub";
    local v130 = {
        Name = p128,
        Model = v129,
        Idles = {},
        Tracks = {},
        Rods = {},
        Faces = {},
        Cogs = {},
        Clouds = {},
        Boxes = {}
    };
    local CubAnimator = v129:FindFirstChild("CubAnimator");

    if CubAnimator then
        CubAnimator = CubAnimator:FindFirstChild("idle");
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "Idle";

    if CubAnimator then
        for _, child in ipairs(CubAnimator:GetChildren()) do
            if child:IsA("Animation") and not u3[string.match(child.AnimationId, "%d+$") or ""] then
                local Weight = child:FindFirstChild("Weight");
                local Idles = v130.Idles;
                local v131 = {
                    Animation = child,
                    Weight = Weight and tonumber(Weight.Value) or 1
                };
                table.insert(Idles, v131);
                child.Parent = Folder;
            end;
        end;
    end;

    Folder.Parent = v129;

    for _, descendant in ipairs(v129:GetDescendants()) do
        if descendant:IsA("LuaSourceContainer") then
            descendant:Destroy();
        elseif descendant:IsA("BasePart") then
            descendant.Reflectance = 0;
        end;
    end;

    local v132 = v129.PrimaryPart or v129:FindFirstChild("HumanoidRootPart");
    v129:PivotTo(CFrame.new());

    if v132 then
        v132.Anchored = true;
    end;

    local u133 = v129:FindFirstChildOfClass("Humanoid");

    if u133 then
        u133:Destroy();
        local AnimationController = Instance.new("AnimationController");
        AnimationController.Parent = v129;
        v130.Animator = Instance.new("Animator");
        v130.Animator.Parent = AnimationController;
        u133 = nil;
    end;

    if u133 then
        pcall(function() -- Line: 777
            -- upvalues: u133 (ref)
            u133.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
        end);
        pcall(function() -- Line: 778
            -- upvalues: u133 (ref)
            u133.EvaluateStateMachine = false;
        end);
        v130.Animator = u133:FindFirstChildOfClass("Animator");

        if not v130.Animator then
            v130.Animator = Instance.new("Animator");
            v130.Animator.Parent = u133;
        end;
    end;

    local Folder2 = Instance.new("Folder");
    Folder2.Name = "StandIns";
    addRods(v130, Folder2);
    addFaces(v130, Folder2);
    pcall(addCogsAndCloud, v130, Folder2);
    Folder2.Parent = v129;
    v130.Middle = Vector3.new(0, 0, 0);
    placeExtras(v130, 0);
    local v134 = Vector3.new(inf, inf, inf);
    local v135 = Vector3.new(-inf, -inf, -inf);

    for _, descendant in ipairs(v129:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
            for _, v in ipairs((drawnCorners(v130, descendant))) do
                v134 = v134:Min(v);
                v135 = v135:Max(v);
            end;
        end;
    end;

    if v134.X <= v135.X then
        v130.Middle = Vector3.new(0, (v134.Y + v135.Y) / 2, 0);
    end;

    v130.Fit = measure(v130);

    return v130;
end;

local function middleOf(p136) -- Line: 815
    -- upvalues: GuiService (copy)
    return p136.AbsolutePosition + p136.AbsoluteSize / 2 + GuiService:GetGuiInset();
end;

local function fromPoint() -- Line: 822
    -- upvalues: u17 (ref), middleOf (copy), u18 (ref), u19 (ref)
    if u17 and u17:IsDescendantOf(game) then
        local success, result = pcall(middleOf, u17);

        if success then
            u18 = result;
            u19 = math.min(u17.AbsoluteSize.X, u17.AbsoluteSize.Y);
        end;
    end;

    return u18, u19;
end;

local function hiveOnShow() -- Line: 835
    -- upvalues: LocalPlayer (copy), u5 (copy)
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui");

    for _, v in ipairs(u5) do
        if PlayerGui then
            PlayerGui = PlayerGui:FindFirstChild(v);
        end;
    end;

    local v137;

    if PlayerGui == nil then
        v137 = false;
    else
        v137 = PlayerGui:IsA("GuiObject") and PlayerGui.Visible;
    end;

    return v137;
end;

local function menusEdge() -- Line: 845
    -- upvalues: u24 (ref), GuiService (copy)
    local v138 = u24;

    if not (v138 and (v138:IsA("GuiObject") and v138:IsDescendantOf(game))) then
        return nil;
    end;

    local v139 = 0;

    while v138 do
        if v138:IsA("GuiObject") then
            if not v138.Visible then
                return nil;
            end;

            local AbsoluteSize = v138.AbsoluteSize;
            local math_rad_ret = math.rad(v138.AbsoluteRotation);
            local X = AbsoluteSize.X;
            local math_cos_ret = math.cos(math_rad_ret);
            local v140 = X * math.abs(math_cos_ret);
            local Y = AbsoluteSize.Y;
            local math_sin_ret = math.sin(math_rad_ret);
            local v141 = (v140 + Y * math.abs(math_sin_ret)) / 2;
            v139 = math.max(v139, v138.AbsolutePosition.X + AbsoluteSize.X / 2 + v141);
        elseif v138:IsA("LayerCollector") then
            if not v138.Enabled then
                return nil;
            end;

            break;
        end;

        v138 = v138.Parent;
    end;

    return v139 + GuiService:GetGuiInset().X;
end;

local function restAt(p142, p143) -- Line: 866
    -- upvalues: u15 (ref), u13 (copy), menusEdge (copy)
    local v144 = p142 / 2;

    if not u15 or u15 ~= u13.StickerInspector then
        return v144, 1;
    end;

    local v145 = menusEdge();

    if not v145 then
        return v144, 1;
    end;

    local v146 = v145 + 16;
    local v147 = p143 * 1;
    local math_clamp_ret = math.clamp((p142.X - v146) / v147, 0.6, 1);
    local v148 = v147 * math_clamp_ret;
    local math_max_ret = math.max(v144.X, v146 + v148 / 2);
    local math_max_ret2 = math.max(v144.X, p142.X - v148 / 2);
    local math_min_ret = math.min(math_max_ret, math_max_ret2);

    return Vector2.new(math_min_ret, v144.Y), math_clamp_ret;
end;

local function layout() -- Line: 884
    -- upvalues: u6 (ref), u16 (ref), NumberValue (copy), hiveOnShow (copy), u7 (ref), u10 (ref), u22 (ref), u25 (ref), u26 (ref), restAt (copy), u17 (ref), middleOf (copy), u18 (ref), u19 (ref)
    if not (u6 and u16) then
        return;
    end;

    local Value = NumberValue.Value;
    local v149;

    if Value > 0.001 then
        v149 = not hiveOnShow();
    else
        v149 = false;
    end;

    u7.Visible = v149;
    u10.Visible = v149 and true;

    if not v149 then
        return;
    end;

    local AbsoluteSize = u6.AbsoluteSize;
    local v150 = math.min(AbsoluteSize.X, AbsoluteSize.Y) * 0.5;

    if u22 ~= 0 or not u25 then
        local v151, v152 = restAt(AbsoluteSize, v150);
        u25 = v151;
        u26 = v152;
    end;

    local v153 = u25;
    local v154 = v150 * u26;

    if u17 and u17:IsDescendantOf(game) then
        local success, result = pcall(middleOf, u17);

        if success then
            u18 = result;
            u19 = math.min(u17.AbsoluteSize.X, u17.AbsoluteSize.Y);
        end;
    end;

    local v155 = u18 or v153;
    u10.Position = UDim2.fromOffset(v153.X, v153.Y);
    u10.Size = UDim2.fromOffset(v154 * 2.56, v154 * 2.56);
    u10.ImageTransparency = 1 - math.clamp(Value, 0, 1) * 0.51;
    local math_max_ret = math.max(u19 * 0.3, 2);
    local v156 = 2 * (math_max_ret + (v154 - math_max_ret) * Value) * 20 * 0.2679491924311227 / 5.07;
    local Fit = u16.Fit;
    local v157 = v155 + (v153 - v155) * Value + Vector2.new(-Fit.X * v156 / 2, Fit.Y * v156 / 2);
    local math_clamp_ret = math.clamp(Value / 0.2, 0, 1);
    u7.Size = UDim2.fromOffset(v156, v156);
    u7.Position = UDim2.fromOffset(v157.X, v157.Y);
    u7.ImageTransparency = 1 - math_clamp_ret;
end;

local function setCurrent(p158) -- Line: 935
    -- upvalues: u16 (ref), stopIdle (copy), u9 (ref), playIdle (copy)
    if u16 == p158 then
        return;
    end;

    if u16 then
        stopIdle(u16);
        u16.Model.Parent = nil;
    end;

    u16 = p158;

    if p158 then
        p158.Model.Parent = u9;
        p158.ShownAt = os.clock();
        playIdle(p158, 0);
    end;
end;

local function tweenTo(p159, p160, p161) -- Line: 951
    -- upvalues: u22 (ref), u21 (ref), TweenService (copy), NumberValue (copy)
    if u22 == p159 and (u21 and u21.PlaybackState == Enum.PlaybackState.Playing) then
        return;
    end;

    if u21 then
        u21:Cancel();
    end;

    u22 = p159;
    u21 = TweenService:Create(NumberValue, TweenInfo.new(p160, Enum.EasingStyle.Quad, p161), {
        Value = p159
    });
    u21:Play();
end;

local function snapAway() -- Line: 960
    -- upvalues: u21 (ref), u22 (ref), NumberValue (copy)
    if u21 then
        u21:Cancel();
    end;

    u21 = nil;
    u22 = 0;
    NumberValue.Value = 0;
end;

local function prepare(u162) -- Line: 968
    -- upvalues: u11 (copy), u12 (copy), build (copy), u15 (ref), u28 (ref)
    if u11[u162] ~= nil or u12[u162] then
        return;
    end;

    u12[u162] = true;
    task.spawn(function() -- Line: 972
        -- upvalues: build (ref), u162 (copy), u12 (ref), u11 (ref), u15 (ref), u28 (ref)
        local success, result = pcall(build, u162);
        u12[u162] = nil;

        if success and result then
            u11[u162] = result;
        else
            u11[u162] = false;
            warn("Cub Buddy showcase: the " .. tostring(u162) .. " cub could not be made: " .. tostring(result));
        end;

        if u15 and u15.Skin == u162 then
            u28();
        end;
    end);
end;

u28 = function() -- Line: 988
    -- upvalues: u13 (copy), u15 (ref), u11 (copy), u12 (copy), build (copy), u28 (ref), u16 (ref), tweenTo (copy), u21 (ref), u22 (ref), NumberValue (copy), stopIdle (copy), u9 (ref), playIdle (copy), u17 (ref), u20 (ref), u2 (copy), u8 (ref), u7 (ref)
    local v163 = nil;

    for _, v in pairs(u13) do
        if not v163 or v.At > v163.At then
            v163 = v;
        end;
    end;

    u15 = v163;
    local v164;

    if v163 then
        v164 = u11[v163.Skin];

        if v164 == nil then
            local Skin = v163.Skin;

            if u11[Skin] == nil then
                if u12[Skin] then
                    return;
                end;

                u12[Skin] = true;
                task.spawn(function() -- Line: 972
                    -- upvalues: build (ref), Skin (copy), u12 (ref), u11 (ref), u15 (ref), u28 (ref)
                    local success, result = pcall(build, Skin);
                    u12[Skin] = nil;

                    if success and result then
                        u11[Skin] = result;
                    else
                        u11[Skin] = false;
                        warn("Cub Buddy showcase: the " .. tostring(Skin) .. " cub could not be made: " .. tostring(result));
                    end;

                    if u15 and u15.Skin == Skin then
                        u28();
                    end;
                end);
            end;

            return;
        end;
    else
        v164 = nil;
    end;

    if not v164 then
        if u16 then
            tweenTo(0, 0.2, Enum.EasingDirection.In);
        end;

        return;
    end;

    if u16 ~= v164 then
        if u21 then
            u21:Cancel();
        end;

        u21 = nil;
        u22 = 0;
        NumberValue.Value = 0;

        if u16 ~= v164 then
            if u16 then
                stopIdle(u16);
                u16.Model.Parent = nil;
            end;

            u16 = v164;

            if v164 then
                v164.Model.Parent = u9;
                v164.ShownAt = os.clock();
                playIdle(v164, 0);
            end;
        end;
    end;

    u17 = v163.From;

    if NumberValue.Value <= 0.001 then
        u20 = os.clock();
        local v165 = u2[1];

        if u8 and u16 then
            local v166 = u16;
            local math_rad_ret = math.rad(v165);
            local v167 = -math.sin(math_rad_ret) * 0.984807753012208;
            local v168 = -math.cos(math_rad_ret) * 0.984807753012208;
            local Vector3_new_ret = Vector3.new(v167, 0.17364817766693033, v168);
            u8.CFrame = CFrame.lookAt(v166.Middle + Vector3_new_ret * 20, v166.Middle);
            u7.LightDirection = CFrame.Angles(0, math.rad(v165), 0) * Vector3.new(-0.45, -1, 0.6);
        end;
    end;

    tweenTo(1, 0.4, Enum.EasingDirection.InOut);
end;

local function onShow(p169) -- Line: 1036
    while p169 do
        if p169:IsA("GuiObject") then
            if not p169.Visible then
                return false;
            end;
        elseif p169:IsA("LayerCollector") then
            return p169.Enabled;
        end;

        p169 = p169.Parent;
    end;

    return false;
end;

local function inspected() -- Line: 1051
    -- upvalues: u24 (ref), LocalPlayer (copy), u4 (copy), onShow (copy), ReplicatedStorage (copy)
    if not (u24 and u24.Parent) then
        local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui");

        for _, v in ipairs(u4) do
            if PlayerGui then
                PlayerGui = PlayerGui:FindFirstChild(v);
            end;
        end;

        u24 = PlayerGui;
    end;

    if not (u24 and (u24:IsA("GuiObject") and onShow(u24))) then
        return nil;
    end;

    local Inspector = require(ReplicatedStorage.Gui.StickerMenus.StickerBookMenu).GetInspector();

    if not (Inspector and (Inspector.IsOpen and Inspector.Sticker)) then
        return nil;
    end;

    local Mode = Inspector.Mode;

    if Mode ~= "Index" then
        local _ = Mode == "Book";

        return nil;
    end;

    local TypeDef = Inspector.Sticker:GetTypeDef();

    if TypeDef and TypeDef.HiveSkinType then
        return nil, nil, true;
    end;

    if TypeDef then
        TypeDef = TypeDef.CubSkinType;
    end;

    local v170 = Inspector.InfoBox and Inspector.InfoBox.StickerLabel;

    if TypeDef and (v170 and onShow(v170)) then
        return TypeDef, v170;
    end;

    return nil;
end;

local function watch() -- Line: 1084
    -- upvalues: inspected (copy), u1 (copy), u13 (copy), u21 (ref), u22 (ref), NumberValue (copy)
    local v171, v172, v173, v174 = pcall(inspected);

    if v171 and v172 then
        u1.Show(v172, v173, "StickerInspector");

        return;
    end;

    if u13.StickerInspector then
        if v171 and v174 then
            if u21 then
                u21:Cancel();
            end;

            u21 = nil;
            u22 = 0;
            NumberValue.Value = 0;
        end;

        u1.Hide("StickerInspector");
    end;
end;

local function step() -- Line: 1100
    -- upvalues: inspected (copy), u1 (copy), u13 (copy), u21 (ref), u22 (ref), NumberValue (copy), u16 (ref), hiveOnShow (copy), u27 (ref), u15 (ref), u28 (ref), u20 (ref), u2 (copy), u8 (ref), u7 (ref), placeExtras (copy), stopIdle (copy), playIdle (copy), layout (copy)
    local v175, v176, v177, v178 = pcall(inspected);

    if v175 and v176 then
        u1.Show(v176, v177, "StickerInspector");
    elseif u13.StickerInspector then
        if v175 and v178 then
            if u21 then
                u21:Cancel();
            end;

            u21 = nil;
            u22 = 0;
            NumberValue.Value = 0;
        end;

        u1.Hide("StickerInspector");
    end;

    if not u16 then
        return;
    end;

    if hiveOnShow() then
        if NumberValue.Value > 0 or u22 ~= 0 then
            if u21 then
                u21:Cancel();
            end;

            u21 = nil;
            u22 = 0;
            NumberValue.Value = 0;
        end;

        u27 = u15 ~= nil;
    elseif u27 then
        u27 = false;

        if u15 then
            u28();
        end;
    end;

    if NumberValue.Value > 0.001 then
        local v179 = (os.clock() - u20) % (#u2 * 1.45);
        local v180 = math.floor(v179 / 1.45) + 1;
        local v181 = u2[v180];
        local v182 = u2[v180 % #u2 + 1];
        local v183 = v179 - (v180 - 1) * 1.45;

        if v183 > 1 then
            local v184 = (v183 - 1) / 0.45;
            local v185;

            if v184 < 0.18 then
                v185 = 1.2195121951219512 * v184 * v184 / 0.36;
            elseif v184 > 0.8200000000000001 then
                local v186 = 1 - v184;
                v185 = 1 - 1.2195121951219512 * v186 * v186 / 0.36;
            else
                v185 = 1.2195121951219512 * (v184 - 0.09);
            end;

            v181 = v181 + (v182 - v181) * v185;
        end;

        if u8 and u16 then
            local v187 = u16;
            local math_rad_ret = math.rad(v181);
            local v188 = -math.sin(math_rad_ret) * 0.984807753012208;
            local v189 = -math.cos(math_rad_ret) * 0.984807753012208;
            local Vector3_new_ret = Vector3.new(v188, 0.17364817766693033, v189);
            u8.CFrame = CFrame.lookAt(v187.Middle + Vector3_new_ret * 20, v187.Middle);
            u7.LightDirection = CFrame.Angles(0, math.rad(v181), 0) * Vector3.new(-0.45, -1, 0.6);
        end;

        placeExtras(u16, os.clock() - u16.ShownAt);
    elseif not u15 and u16.Track then
        stopIdle(u16);
    end;

    if NumberValue.Value > 0.001 and not u16.Track then
        playIdle(u16, 0);
    end;

    layout();
end;

local function start() -- Line: 1134
    -- upvalues: u23 (ref), RunService (copy), step (copy)
    if u23 then
        return;
    end;

    u23 = RunService.RenderStepped:Connect(step);
end;

function u1.Prepare(u190) -- Line: 1140
    -- upvalues: u11 (copy), u12 (copy), build (copy), u15 (ref), u28 (ref)
    if not u190 then
        return;
    end;

    if u11[u190] == nil then
        if u12[u190] then
            return;
        end;

        u12[u190] = true;
        task.spawn(function() -- Line: 972
            -- upvalues: build (ref), u190 (copy), u12 (ref), u11 (ref), u15 (ref), u28 (ref)
            local success, result = pcall(build, u190);
            u12[u190] = nil;

            if success and result then
                u11[u190] = result;
            else
                u11[u190] = false;
                warn("Cub Buddy showcase: the " .. tostring(u190) .. " cub could not be made: " .. tostring(result));
            end;

            if u15 and u15.Skin == u190 then
                u28();
            end;
        end);
    end;
end;

function u1.Show(p191, p192, p193) -- Line: 1147
    -- upvalues: u13 (copy), u14 (ref), u23 (ref), RunService (copy), step (copy), u28 (ref)
    if not p191 then
        return;
    end;

    local v194 = p193 or "Someone";
    local v195 = u13[v194];

    if v195 and (v195.Skin == p191 and v195.From == p192) then
        return;
    end;

    u14 = u14 + 1;
    u13[v194] = {
        Skin = p191,
        From = p192,
        At = u14
    };

    if not u23 then
        u23 = RunService.RenderStepped:Connect(step);
    end;

    u28();
end;

function u1.Hide(p196) -- Line: 1159
    -- upvalues: u13 (copy), u28 (ref)
    local v197 = p196 or "Someone";

    if not u13[v197] then
        return;
    end;

    u13[v197] = nil;
    u28();
end;

function u1.Init() -- Line: 1167
    -- upvalues: u23 (ref), RunService (copy), step (copy)
    if u23 then
        return;
    end;

    u23 = RunService.RenderStepped:Connect(step);
end;

return u1;