-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local u1 = {};
local Color3_new_ret = Color3.new(0, 0, 0);
local u2 = { 37.2496, 0, -37.2496, 0 };
local Color3_fromRGB_ret = Color3.fromRGB(255, 237, 88);
local Arimo = Enum.Font.Arimo;
local Color3_fromRGB_ret2 = Color3.fromRGB(205, 205, 205);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 250, 235);
local Color3_fromRGB_ret4 = Color3.fromRGB(223, 223, 222);
local Color3_fromRGB_ret5 = Color3.fromRGB(135, 114, 28);
local u3 = {
    HexTrimHiveSkin = {
        ColorSpeed = 0.07,
        Blend = 1,
        Lighten = 0.1,
        Rainbow = 0.5,
        WaveLength = 12,
        Pulse = 0.15,
        PulseSpeed = 0.5,
        ColumnStep = 3.7435,
        RowStep = 3.52,
        Colors = {
            Color3.fromRGB(243, 73, 45),
            Color3.fromRGB(255, 150, 50),
            Color3.fromRGB(255, 221, 51),
            Color3.fromRGB(110, 255, 96),
            Color3.fromRGB(75, 246, 224),
            Color3.fromRGB(59, 142, 209),
            Color3.fromRGB(189, 164, 255),
            Color3.fromRGB(255, 130, 200),
            Color3.fromRGB(255, 255, 255)
        }
    }
};
local u4 = { "ScreenGui", "Menus", "Children", "Eggs", "Children", "Sticker Book", "Backstage", "StickerInspector" };
local LocalPlayer = Players.LocalPlayer;
local Color3_new_ret2 = Color3.new(1, 1, 1);
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = nil;
local u10 = nil;
local u11 = nil;
local u12 = nil;
local u13 = nil;
local u14 = {};
local u15 = {};
local u16 = {};
local u17 = 0;
local u18 = nil;
local u19 = nil;
local u20 = nil;
local u21 = nil;
local u22 = 0;
local u23 = 0;
local u24 = 0;
local Vector2_zero = Vector2.zero;
local NumberValue = Instance.new("NumberValue");
local u25 = nil;
local u26 = 0;
local u27 = nil;
local u28 = nil;
local u29 = nil;
local u30 = nil;
local u31 = 1;
local u32 = nil;

local function cameraFrame(p33) -- Line: 273
    local math_rad_ret = math.rad(p33);
    local v34 = -math.sin(math_rad_ret) * 0.9485200725557059;
    local v35 = math.cos(math_rad_ret) * 0.9485200725557059;
    local Vector3_new_ret = Vector3.new(v34, 0.31671702189638984, v35);

    return CFrame.lookAt(Vector3.new(7.3296, 6.4646, 10.2881) + Vector3_new_ret * 52.9654, Vector3.new(7.3296, 6.4646, 10.2881)) * CFrame.Angles(0, 0, 0.022661355007894374);
end;

local function stiff(p36) -- Line: 281
    if p36 < 0.18 then
        return 1.2195121951219512 * p36 * p36 / 0.36;
    end;

    if p36 <= 0.8200000000000001 then
        return 1.2195121951219512 * (p36 - 0.09);
    end;

    local v37 = 1 - p36;

    return 1 - 1.2195121951219512 * v37 * v37 / 0.36;
end;

local function viewAt(p38) -- Line: 295
    -- upvalues: u2 (copy)
    local v39 = p38 % (#u2 * 1.45);
    local v40 = math.floor(v39 / 1.45) + 1;
    local v41 = u2[v40];
    local v42 = v39 - (v40 - 1) * 1.45;

    if v42 <= 1 then
        return v41;
    end;

    local v43 = (v42 - 1) / 0.45;
    local v44;

    if v43 < 0.18 then
        v44 = 1.2195121951219512 * v43 * v43 / 0.36;
    elseif v43 > 0.8200000000000001 then
        local v45 = 1 - v43;
        v44 = 1 - 1.2195121951219512 * v45 * v45 / 0.36;
    else
        v44 = 1.2195121951219512 * (v43 - 0.09);
    end;

    return v41 + (u2[v40 % #u2 + 1] - v41) * v44;
end;

local function aim(p46) -- Line: 307
    -- upvalues: u8 (ref), cameraFrame (copy), u9 (ref), u6 (ref), u7 (ref)
    if not u8 then
        return;
    end;

    local v47 = cameraFrame(p46);
    local v48 = CFrame.Angles(0, -math.rad(p46 - 37.2496), 0) * Vector3.new(0.45, -1, -0.6);
    u8.CFrame = v47;
    u9.CFrame = v47;
    u6.LightDirection = v48;
    u7.LightDirection = v48;
end;

local function corners(p49) -- Line: 317
    local v50 = p49.Size / 2;
    local v51 = {};

    for i = -1, 1, 2 do
        local v52 = i;

        for i2 = -1, 1, 2 do
            local v53 = p49.CFrame * Vector3.new(v50.X * v52, v50.Y * i2, v50.Z * -1);
            table.insert(v51, v53);
            local v54 = p49.CFrame * Vector3.new(v50.X * v52, v50.Y * i2, v50.Z * 1);
            table.insert(v51, v54);
            local _ = i2;
        end;
    end;

    return v51;
end;

local function move(p55, p56) -- Line: 332
    for _, descendant in ipairs(p55:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.CFrame = p56 * descendant.CFrame;
        end;
    end;
end;

local function readWorld() -- Line: 342
    -- upvalues: u28 (ref)
    if u28 then
        return u28;
    end;

    local u57 = {
        RowStep = 3.52,
        Canvas = CFrame.new(Vector3.new(7.33, -1.678, 14.109)) * CFrame.Angles(0, 3.141592653589793, 0),
        CircleIn = CFrame.new(Vector3.new(7.33, -1.68, 14.11)) * CFrame.Angles(0, 0, 1.5707963267948966)
    };
    local Honeycombs = workspace:FindFirstChild("Honeycombs");

    if not Honeycombs then
        return u57;
    end;

    for _, child in ipairs(Honeycombs:GetChildren()) do
        local Cells = child:FindFirstChild("Cells");
        local v58;

        if Cells then
            v58 = Cells:FindFirstChild("C1,1");
        else
            v58 = Cells;
        end;

        local v59;

        if Cells then
            v59 = Cells:FindFirstChild("C2,1");
        else
            v59 = Cells;
        end;

        if v58 and (v59 and (v58:IsA("PVInstance") and v59:IsA("PVInstance"))) then
            local Position = v58:GetPivot().Position;
            local v60 = v59:GetPivot().Position - Position;
            local Vector3_new_ret = Vector3.new(v60.X, 0, v60.Z);
            local u61 = child;
            local v62 = nil;
            local v63 = nil;

            for _, child2 in ipairs(Cells:GetChildren()) do
                local CellType = child2:FindFirstChild("CellType");
                local Backplate = child2:FindFirstChild("Backplate");

                if CellType and (CellType.Value == "Empty" and (Backplate and Backplate:IsA("BasePart"))) then
                    v62 = child2;
                    v63 = Backplate;
                    break;
                end;
            end;

            if v63 and Vector3_new_ret.Magnitude > 0.5 then
                local CFrame_fromMatrix_ret = CFrame.fromMatrix(Position, Vector3_new_ret.Unit, Vector3.new(0, 1, 0));
                u57.Plate = v63:Clone();
                u57.PlateIn = CFrame_fromMatrix_ret:ToObjectSpace(v63.CFrame);
                u57.PlateFrom = u57.PlateIn.Position - CFrame_fromMatrix_ret:PointToObjectSpace(v62:GetPivot().Position);
                u57.Cells = {};

                for i = 1, 5 do
                    local v64 = i;

                    for i2 = 1, 5 do
                        local v65 = Cells:FindFirstChild("C" .. v64 .. "," .. i2);
                        local v66;

                        if v65 and v65:IsA("PVInstance") then
                            local Cells2 = u57.Cells;
                            local Position2 = v65:GetPivot().Position;
                            table.insert(Cells2, CFrame_fromMatrix_ret:PointToObjectSpace(Position2));
                            v66 = i2;
                        else
                            v66 = i2;
                        end;
                    end;
                end;

                local v67 = Cells:FindFirstChild("C1,2");

                if v67 and v67:IsA("PVInstance") then
                    local v68 = v67:GetPivot().Position.Y - Position.Y;

                    if v68 > 0.5 then
                        u57.RowStep = v68;
                    end;
                end;

                pcall(function() -- Line: 407
                    -- upvalues: u57 (copy), CFrame_fromMatrix_ret (copy), u61 (copy)
                    u57.Canvas = CFrame_fromMatrix_ret:ToObjectSpace(u61.StickerCanvas.Value.PrimaryPart.CFrame);
                end);
                pcall(function() -- Line: 411
                    -- upvalues: u61 (copy), u57 (copy), CFrame_fromMatrix_ret (copy)
                    local Circle = u61.Platform.Value.Circle;
                    local v69 = Circle:Clone();
                    v69:ClearAllChildren();
                    v69.Anchored = true;
                    u57.Circle = v69;
                    u57.CircleIn = CFrame_fromMatrix_ret:ToObjectSpace(Circle.CFrame);
                end);
                u28 = u57;

                return u57;
            end;
        end;
    end;

    return u57;
end;

local function emptySlots(p70, p71) -- Line: 434
    if not (p70.Plate and p70.Cells) then
        return nil;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "Slots";

    for _, v in ipairs(p70.Cells) do
        local v72 = p70.Plate:Clone();
        v72.Anchored = true;
        v72.Color = p71;
        v72.Transparency = 0;
        v72.CFrame = p70.PlateIn.Rotation + (v + p70.PlateFrom);
        v72.Parent = Folder;
    end;

    return Folder;
end;

local function whiteCircle(p73, p74) -- Line: 451
    -- upvalues: Color3_fromRGB_ret4 (copy)
    local v75 = p73.Circle and p73.Circle:Clone();

    if not v75 then
        v75 = Instance.new("Part");
        v75.Shape = Enum.PartType.Cylinder;
        v75.Anchored = true;
        v75.Material = Enum.Material.SmoothPlastic;
        v75.Color = Color3_fromRGB_ret4;
        local Smooth = Enum.SurfaceType.Smooth;
        v75.TopSurface = Enum.SurfaceType.Smooth;
        v75.BottomSurface = Smooth;
        v75.Size = Vector3.new(0.32, 19.05, 19.05);
    end;

    v75.Name = "Circle";
    local CircleIn = p73.CircleIn;

    if p74 then
        CircleIn = CircleIn.Rotation + Vector3.new(CircleIn.X, p74, CircleIn.Z);
    end;

    v75.CFrame = CircleIn;

    return v75;
end;

local function slotColor(p76) -- Line: 473
    -- upvalues: Color3_fromRGB_ret5 (copy)
    local CellColor = p76:FindFirstChild("CellColor");

    return CellColor and (CellColor:IsA("Color3Value") and CellColor.Value) or Color3_fromRGB_ret5;
end;

local function movingSlotColor(p77, p78, p79, p80) -- Line: 479
    local Colors = p77.Colors;
    local v81 = #Colors;
    local v82 = (p79 - p80 * p77.ColorSpeed) % 1 * v81;
    local v83 = math.floor(v82) % v81;
    local v84 = v82 - math.floor(v82);
    local v85 = p78:Lerp(Colors[v83 + 1]:Lerp(Colors[(v83 + 1) % v81 + 1], (p77.Blend <= 0 or 1 - p77.Blend >= v84) and 0 or (v84 - (1 - p77.Blend)) / p77.Blend):Lerp(Color3.new(1, 1, 1), p77.Lighten), (math.clamp(p77.Rainbow, 0, 1)));
    local v86 = 1 - p77.Pulse * (math.sin(6.283185307179586 * (p79 - p80 * p77.PulseSpeed)) * 0.5 + 0.5);

    return Color3.new(v85.R * v86, v85.G * v86, v85.B * v86);
end;

local function paintSlots(p87, p88) -- Line: 501
    -- upvalues: movingSlotColor (copy)
    if not p87.Slots then
        return;
    end;

    local v89 = p87.Maker and p87.Maker.SlotColor;

    if type(v89) ~= "function" then
        v89 = nil;
    end;

    for _, v in ipairs(p87.Slots) do
        local v90 = nil;
        local v91;

        if v89 then
            local v92;
            v92, v91 = pcall(v89, v.At, p88);

            if v92 then
                if typeof(v91) ~= "Color3" then
                    v91 = v90;
                end;
            else
                v91 = v90;
            end;
        else
            v91 = v90;
        end;

        if not v91 and p87.SlotWave then
            v91 = movingSlotColor(p87.SlotWave, p87.SlotBase, v.Share, p88);
        end;

        v.Part.Color = v91 or p87.SlotBase;
    end;
end;

local function buildFitted(p93, p94) -- Line: 525
    -- upvalues: ReplicatedStorage (copy), emptySlots (copy), Color3_fromRGB_ret5 (copy), u3 (copy), paintSlots (copy), corners (copy), whiteCircle (copy)
    local v95 = require(ReplicatedStorage:FindFirstChild(p93.BuiltToFit));
    local CFrame_new_ret = CFrame.new();
    local v96 = v95.Build(CFrame_new_ret, 5);
    v96.Name = "Hive";
    local v97 = {
        Front = v96,
        Maker = v95
    };

    if v95.DrawTrim and v95.PaintTrim then
        local v98 = v95.DrawTrim(CFrame_new_ret, 5);

        if v98 then
            v95.PaintTrim(v98, os.clock());
            v98.Folder.Parent = v96;
            v97.Trim = v98;
            local v99 = {};

            for _, v in ipairs(v98.Spots) do
                if v.Bright and #v.Bright > 0 then
                    table.insert(v99, v);
                end;
            end;

            table.sort(v99, function(p100, p101) -- Line: 551
                return (tonumber(p100.Share) or 0) < (tonumber(p101.Share) or 0);
            end);
            local math_floor_ret = math.floor(#v99 * 0.3);
            local math_max_ret = math.max(5, math_floor_ret);

            if math_max_ret <= #v99 then
                v97.NameSpots = {};

                for i = 0, 4 do
                    local NameSpots = v97.NameSpots;
                    local v102 = v99[math.floor(i * (math_max_ret - 1) / 4) + 1];
                    table.insert(NameSpots, v102);
                    local _ = i;
                end;
            end;
        end;
    end;

    local CellColor = v96:FindFirstChild("CellColor");
    local v103 = emptySlots(p94, CellColor and (CellColor:IsA("Color3Value") and CellColor.Value) or Color3_fromRGB_ret5);

    if v103 then
        v103.Parent = v96;
    end;

    local v104 = u3[p93.BuiltToFit];

    if v103 and (v104 or type(v95.SlotColor) == "function") then
        local CellColor2 = v96:FindFirstChild("CellColor");
        local v105 = CellColor2 and (CellColor2:IsA("Color3Value") and CellColor2.Value) or Color3_fromRGB_ret5;
        v97.Slots = {};
        v97.SlotWave = v104;
        v97.SlotBase = v105;

        for _, child in ipairs(v103:GetChildren()) do
            if child:IsA("BasePart") then
                local Position = child.Position;
                local Slots = v97.Slots;
                local v106 = {
                    Part = child,
                    At = Position,
                    Share = v104 and ((Position.X / v104.ColumnStep + Position.Y / v104.RowStep) / math.max(v104.WaveLength, 1) or 0) or 0
                };
                table.insert(Slots, v106);
            end;
        end;

        paintSlots(v97, os.clock());
    end;

    local Pad = v96:FindFirstChild("Pad");

    if Pad then
        local v107 = (-1 / 0);

        for _, descendant in ipairs(Pad:GetDescendants()) do
            if descendant:IsA("BasePart") then
                for _, v in ipairs((corners(descendant))) do
                    v107 = math.max(v107, v.Y);
                end;
            end;
        end;

        if v107 > (-1 / 0) then
            whiteCircle(p94, v107 + 0.2 - 0.16).Parent = v96;
        end;
    end;

    return v97;
end;

local function buildPlain(p108, p109) -- Line: 606
    -- upvalues: move (copy), corners (copy), emptySlots (copy), Color3_fromRGB_ret5 (copy), whiteCircle (copy)
    local v110 = p108.Model:Clone();
    v110.Name = "Hive";

    for _, descendant in ipairs(v110:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
        end;
    end;

    local v111 = {
        Front = v110
    };
    local v112 = v110.PrimaryPart or v110:FindFirstChild("OriginPart");

    if v112 then
        move(v110, (p109.Canvas - Vector3.new(0, 0.2, 0)) * v112.CFrame:Inverse());
    end;

    local v113 = 5.5 * p109.RowStep + p109.CircleIn.Position.Y;
    local Topper = v110:FindFirstChild("Topper");
    local v114 = Topper and Topper:IsA("Model") and Topper.PrimaryPart;

    if v114 then
        move(Topper, CFrame.new(v114.Position.X, v113 + v114.Size.Y * 0.5, v114.Position.Z) * v114.CFrame.Rotation * v114.CFrame:Inverse());
    end;

    local BackPlate = v110:FindFirstChild("BackPlate");

    if BackPlate and BackPlate:IsA("BasePart") then
        local v115 = v113 - (BackPlate.Position.Y - BackPlate.Size.Y * 0.5);
        local v116 = v115 - BackPlate.Size.Y;
        BackPlate.Size = Vector3.new(BackPlate.Size.X, v115, BackPlate.Size.Z);
        BackPlate.Position = BackPlate.Position + Vector3.new(0, v116 * 0.5, 0);
    end;

    if Topper then
        local v117 = (1 / 0);
        local v118 = (-1 / 0);
        local v119 = (1 / 0);
        local v120 = nil;
        local v121 = (-1 / 0);

        for _, descendant in ipairs(v110:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                local v122 = descendant;
                local v123 = (1 / 0);
                local v124 = (-1 / 0);
                local v125 = (-1 / 0);

                for _, v in ipairs((corners(descendant))) do
                    v123 = math.min(v123, v.Y);
                    v124 = math.max(v124, v.Y);
                    v125 = math.max(v125, v.Z);
                end;

                if v122:IsDescendantOf(Topper) then
                    v117 = math.min(v117, v123);
                    v118 = math.max(v118, v125);
                elseif v123 < v119 then
                    v121 = v124;
                    v120 = v122;
                    v119 = v123;
                end;
            end;
        end;

        if v120 and v117 < v119 - 1 then
            local Model = Instance.new("Model");
            Model.Name = "Wall";
            Topper.Parent = Model;
            v111.Wall = Model;
            v111.CutHeight = (v119 + v121) / 2;
            v111.CutForward = v118;
        end;
    end;

    local CellColor = v110:FindFirstChild("CellColor");
    local v126 = emptySlots(p109, CellColor and (CellColor:IsA("Color3Value") and CellColor.Value) or Color3_fromRGB_ret5);

    if v126 then
        v126.Parent = v110;
    end;

    whiteCircle(p109).Parent = v110;

    return v111;
end;

local function measure(p127, u128) -- Line: 681
    -- upvalues: corners (copy)
    local u129 = (1 / 0);
    local u130 = (-1 / 0);
    local u131 = (1 / 0);
    local u132 = (-1 / 0);

    local function take(p133) -- Line: 689
        -- upvalues: u128 (copy), u129 (ref), u130 (ref), u131 (ref), u132 (ref)
        for _, v in ipairs(u128) do
            local v134 = v:PointToObjectSpace(p133);

            if v134.Z < -0.1 then
                local v135 = v134.X / -v134.Z;
                local v136 = v134.Y / -v134.Z;
                local math_min_ret = math.min(u129, v135);
                local math_max_ret = math.max(u130, v135);
                u129 = math_min_ret;
                u130 = math_max_ret;
                local math_min_ret2 = math.min(u131, v136);
                local math_max_ret2 = math.max(u132, v136);
                u131 = math_min_ret2;
                u132 = math_max_ret2;
            end;
        end;
    end;

    for _, descendant in ipairs(p127.Front:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
            for _, v in ipairs((corners(descendant))) do
                take(v);
            end;
        end;
    end;

    if p127.Wall then
        for _, descendant in ipairs(p127.Wall:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                for _, v in ipairs((corners(descendant))) do
                    local X = v.X;
                    local math_max_ret = math.max(v.Y, p127.CutHeight);
                    take((Vector3.new(X, math_max_ret, v.Z)));
                end;
            end;
        end;
    end;

    if u130 < u129 then
        return {
            X = 0,
            Y = 0,
            Half = 1
        }, 47.49;
    end;

    local v137 = math.max(-u129, u130, -u131, u132) * 1.04;
    local v138 = math.atan(v137) * 2;
    local math_deg_ret = math.deg(v138);
    local math_clamp_ret = math.clamp(math_deg_ret, 47.49, 110);
    local v139 = math.rad(math_clamp_ret) / 2;
    local math_tan_ret = math.tan(v139);

    return {
        X = (u129 + u130) / 2 / math_tan_ret,
        Y = (u131 + u132) / 2 / math_tan_ret,
        Half = math.max(u130 - u129, u132 - u131) / 2 / math_tan_ret
    }, math_clamp_ret;
end;

local function picture(p140, p141) -- Line: 730
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy)
    local ViewportFrame = Instance.new("ViewportFrame");
    ViewportFrame.Name = p140;
    ViewportFrame.BackgroundTransparency = 1;
    ViewportFrame.BorderSizePixel = 0;
    ViewportFrame.AnchorPoint = Vector2.new(0.5, 0.5);
    ViewportFrame.Active = false;
    ViewportFrame.Ambient = Color3_fromRGB_ret2;
    ViewportFrame.LightColor = Color3_fromRGB_ret3;
    ViewportFrame.LightDirection = Vector3.new(0.45, -1, -0.6);
    ViewportFrame.ImageTransparency = 1;
    ViewportFrame.Visible = false;
    ViewportFrame.ZIndex = p141;
    local Camera = Instance.new("Camera");
    Camera.FieldOfView = 47.49;
    Camera.Parent = ViewportFrame;
    ViewportFrame.CurrentCamera = Camera;

    return ViewportFrame, Camera;
end;

local function makeShadow() -- Line: 751
    -- upvalues: Color3_new_ret (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "HiveSkinShowcaseShadow";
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

local function shade(p142) -- Line: 782
    -- upvalues: u13 (ref)
    u13.ImageTransparency = 1 - math.clamp(p142, 0, 1) * 0.51;
end;

local function makeGui() -- Line: 788
    -- upvalues: u5 (ref), u13 (ref), makeShadow (copy), LocalPlayer (copy), u7 (ref), u9 (ref), picture (copy), u10 (ref), u6 (ref), u8 (ref), u11 (ref), Arimo (copy), Color3_fromRGB_ret (copy), u12 (ref), u2 (copy), cameraFrame (copy)
    if u5 then
        return;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "HiveSkinShowcase";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.DisplayOrder = 1000;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    local v143, v144 = makeShadow();
    u13 = v143;
    v144.Parent = LocalPlayer:WaitForChild("PlayerGui");
    local v145, v146 = picture("Wall", 1);
    u7 = v145;
    u9 = v146;
    u10 = Instance.new("UIGradient");
    u10.Name = "GroundCut";
    u10.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.5, 0),
        NumberSequenceKeypoint.new(0.501, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
    u10.Parent = u7;
    u7.Parent = ScreenGui;
    local v147, v148 = picture("Hive", 2);
    u6 = v147;
    u8 = v148;
    u6.Parent = ScreenGui;
    u11 = Instance.new("TextLabel");
    u11.Name = "OwnerName";
    u11.BackgroundTransparency = 1;
    u11.AnchorPoint = Vector2.new(0.5, 0.5);
    u11.Font = Arimo;
    u11.Text = LocalPlayer.Name;
    u11.TextColor3 = Color3_fromRGB_ret;
    u11.TextScaled = true;
    u11.TextTransparency = 1;
    u11.AutoLocalize = false;
    u11.Active = false;
    u11.Visible = false;
    u11.ZIndex = 3;
    u12 = Instance.new("UIGradient");
    u12.Parent = u11;
    u11.Parent = ScreenGui;
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
    u5 = ScreenGui;
    local v149 = u2[1];

    if not u8 then
        return;
    end;

    local v150 = cameraFrame(v149);
    local v151 = CFrame.Angles(0, -math.rad(v149 - 37.2496), 0) * Vector3.new(0.45, -1, -0.6);
    u8.CFrame = v150;
    u9.CFrame = v150;
    u6.LightDirection = v151;
    u7.LightDirection = v151;
end;

local function build(p152) -- Line: 844
    -- upvalues: ReplicatedStorage (copy), makeGui (copy), readWorld (copy), buildFitted (copy), buildPlain (copy), Arimo (copy), Color3_new_ret2 (copy), Color3_fromRGB_ret (copy), u2 (copy), cameraFrame (copy), measure (copy)
    local v153 = require(ReplicatedStorage.HiveSkinTypes).Get(p152);

    if not v153 then
        error("there is no Hive Skin named " .. tostring(p152));
    end;

    makeGui();
    local v154 = readWorld();
    local v155 = nil;

    if v153.BuiltToFit and ReplicatedStorage:FindFirstChild(v153.BuiltToFit) then
        local success, result = pcall(buildFitted, v153, v154);

        if success and result then
            v155 = result;
        else
            warn("Hive Skin showcase: the " .. tostring(p152) .. " hive could not be built to fit, so its plain model is shown: " .. tostring(result));
        end;
    end;

    local v156 = v155 or buildPlain(v153, v154);
    v156.Name = p152;
    v156.Font = v153.Font or Arimo;
    v156.NameColor = v156.NameSpots and Color3_new_ret2 or Color3_fromRGB_ret;
    local v157 = {};

    for _, v in ipairs(u2) do
        local v158 = cameraFrame(v);
        table.insert(v157, v158);
    end;

    local v159, v160 = measure(v156, v157);
    v156.Fit = v159;
    v156.Field = v160;

    return v156;
end;

local function toPicture(p161) -- Line: 884
    -- upvalues: u8 (ref)
    local v162 = u8.CFrame:PointToObjectSpace(p161);
    local v163 = math.rad(u8.FieldOfView) / 2;
    local math_tan_ret = math.tan(v163);

    return Vector2.new(v162.X / -v162.Z / math_tan_ret, -(v162.Y / -v162.Z / math_tan_ret));
end;

local function placeName() -- Line: 892
    -- upvalues: u24 (ref), toPicture (copy), Vector2_zero (ref), u11 (ref)
    local v164 = u24 / 2;
    local v165 = toPicture(Vector3.new(-4.51, 19.36, 0.05)) * v164;
    local v166 = toPicture(Vector3.new(19.49, 19.36, 0.05)) * v164;
    local v167 = toPicture(Vector3.new(7.49, 21.36, 0.05)) * v164;
    local v168 = toPicture(Vector3.new(7.49, 17.36, 0.05)) * v164;
    local v169 = (v165 + v166) / 2 + Vector2_zero;
    u11.Size = UDim2.fromOffset((v166 - v165).Magnitude, (v168 - v167).Magnitude);
    u11.Position = UDim2.fromOffset(v169.X, v169.Y);
    local math_atan2_ret = math.atan2(v166.Y - v165.Y, v166.X - v165.X);
    u11.Rotation = math.deg(math_atan2_ret);
end;

local function placeCut() -- Line: 906
    -- upvalues: u24 (ref), toPicture (copy), u19 (ref), u10 (ref)
    local v170 = u24 / 2;
    local v171 = toPicture((Vector3.new(-12.670000076293945, u19.CutHeight, u19.CutForward))) * v170;
    local v172 = toPicture((Vector3.new(27.329999923706055, u19.CutHeight, u19.CutForward))) * v170;
    local v173 = v172 - v171;
    local v174 = (v171 + v172) / 2;
    local math_atan2_ret = math.atan2(v173.X, -v173.Y);
    u10.Rotation = math.deg(math_atan2_ret);
    u10.Offset = Vector2.new(v174.X / u24, v174.Y / u24);
end;

local function colorName() -- Line: 920
    -- upvalues: u19 (ref), Color3_new_ret2 (copy), u12 (ref)
    local v175 = u19 and u19.NameSpots;

    if not v175 then
        return;
    end;

    local v176 = #v175;
    local v177 = {};

    for i, v in ipairs(v175) do
        local Color = v.Bright[1].Color;
        local math_max_ret = math.max(Color.R, Color.G, Color.B, 0.001);
        v177[i] = ColorSequenceKeypoint.new((i - 1) / (v176 - 1), Color3.new(Color.R / math_max_ret, Color.G / math_max_ret, Color.B / math_max_ret):Lerp(Color3_new_ret2, 0.25));
    end;

    u12.Color = ColorSequence.new(v177);
end;

local function middleOf(p178) -- Line: 935
    -- upvalues: GuiService (copy)
    return p178.AbsolutePosition + p178.AbsoluteSize / 2 + GuiService:GetGuiInset();
end;

local function fromPoint() -- Line: 943
    -- upvalues: u20 (ref), middleOf (copy), u21 (ref), u22 (ref)
    if u20 and u20:IsDescendantOf(game) then
        local success, result = pcall(middleOf, u20);

        if success then
            u21 = result;
            u22 = math.min(u20.AbsoluteSize.X, u20.AbsoluteSize.Y);
        end;
    end;

    return u21, u22;
end;

local function menusEdge() -- Line: 956
    -- upvalues: u29 (ref), GuiService (copy)
    local v179 = u29;

    if not (v179 and (v179:IsA("GuiObject") and v179:IsDescendantOf(game))) then
        return nil;
    end;

    local v180 = 0;

    while v179 do
        if v179:IsA("GuiObject") then
            if not v179.Visible then
                return nil;
            end;

            local AbsoluteSize = v179.AbsoluteSize;
            local math_rad_ret = math.rad(v179.AbsoluteRotation);
            local X = AbsoluteSize.X;
            local math_cos_ret = math.cos(math_rad_ret);
            local v181 = X * math.abs(math_cos_ret);
            local Y = AbsoluteSize.Y;
            local math_sin_ret = math.sin(math_rad_ret);
            local v182 = (v181 + Y * math.abs(math_sin_ret)) / 2;
            v180 = math.max(v180, v179.AbsolutePosition.X + AbsoluteSize.X / 2 + v182);
        elseif v179:IsA("LayerCollector") then
            if not v179.Enabled then
                return nil;
            end;

            break;
        end;

        v179 = v179.Parent;
    end;

    return v180 + GuiService:GetGuiInset().X;
end;

local function restAt(p183, p184) -- Line: 977
    -- upvalues: u18 (ref), u16 (copy), menusEdge (copy)
    local v185 = p183 / 2;

    if not u18 or u18 ~= u16.StickerInspector then
        return v185, 1;
    end;

    local v186 = menusEdge();

    if not v186 then
        return v185, 1;
    end;

    local v187 = v186 + 16;
    local v188 = p184 * 1.1;
    local math_clamp_ret = math.clamp((p183.X - v187) / v188, 0.6, 1);
    local v189 = v188 * math_clamp_ret;
    local math_max_ret = math.max(v185.X, v187 + v189 / 2);
    local math_max_ret2 = math.max(v185.X, p183.X - v189 / 2);
    local math_min_ret = math.min(math_max_ret, math_max_ret2);

    return Vector2.new(math_min_ret, v185.Y), math_clamp_ret;
end;

local function layout() -- Line: 995
    -- upvalues: u5 (ref), u19 (ref), NumberValue (copy), u6 (ref), u7 (ref), u11 (ref), u13 (ref), u26 (ref), u30 (ref), u31 (ref), restAt (copy), u20 (ref), middleOf (copy), u21 (ref), u22 (ref), u24 (ref), Vector2_zero (ref), placeName (copy), placeCut (copy)
    if not (u5 and u19) then
        return;
    end;

    local Value = NumberValue.Value;
    local v190 = Value > 0.001;
    u6.Visible = v190;
    local v191;

    if v190 then
        v191 = u19.Wall ~= nil;
    else
        v191 = v190;
    end;

    u7.Visible = v191;
    u11.Visible = v190;
    u13.Visible = v190 and true;

    if not v190 then
        return;
    end;

    local AbsoluteSize = u5.AbsoluteSize;
    local v192 = math.min(AbsoluteSize.X, AbsoluteSize.Y) * 0.6;

    if u26 ~= 0 or not u30 then
        local v193, v194 = restAt(AbsoluteSize, v192);
        u30 = v193;
        u31 = v194;
    end;

    local v195 = u30;
    local v196 = v192 * u31;

    if u20 and u20:IsDescendantOf(game) then
        local success, result = pcall(middleOf, u20);

        if success then
            u21 = result;
            u22 = math.min(u20.AbsoluteSize.X, u20.AbsoluteSize.Y);
        end;
    end;

    local v197 = u21 or v195;
    u13.Position = UDim2.fromOffset(v195.X, v195.Y);
    u13.Size = UDim2.fromOffset(v196 * 2.12, v196 * 2.12);
    u13.ImageTransparency = 1 - math.clamp(Value, 0, 1) * 0.51;
    local math_max_ret = math.max(u22 * 0.3, 2);
    local Fit = u19.Fit;
    local v198 = (math_max_ret + (v196 - math_max_ret) * Value) / Fit.Half;
    local v199 = v197 + (v195 - v197) * Value + Vector2.new(-Fit.X * v198 / 2, Fit.Y * v198 / 2);
    local math_clamp_ret = math.clamp(Value / 0.2, 0, 1);
    u6.Size = UDim2.fromOffset(v198, v198);
    u6.Position = UDim2.fromOffset(v199.X, v199.Y);
    u6.ImageTransparency = 1 - math_clamp_ret;
    u7.Size = u6.Size;
    u7.Position = u6.Position;
    u7.ImageTransparency = 1 - math_clamp_ret;
    u11.TextTransparency = 1 - math_clamp_ret;
    u24 = v198;
    Vector2_zero = v199;
    placeName();

    if u19.Wall then
        placeCut();
    end;
end;

local function setCurrent(p200) -- Line: 1055
    -- upvalues: u19 (ref), u6 (ref), u7 (ref), u8 (ref), u9 (ref), u11 (ref), u12 (ref), Color3_new_ret2 (copy), colorName (copy)
    if u19 == p200 then
        return;
    end;

    if u19 then
        u19.Front.Parent = nil;

        if u19.Wall then
            u19.Wall.Parent = nil;
        end;
    end;

    u19 = p200;

    if p200 then
        p200.Front.Parent = u6;

        if p200.Wall then
            p200.Wall.Parent = u7;
        end;

        local Field = p200.Field;
        u8.FieldOfView = p200.Field;
        u9.FieldOfView = Field;
        u11.Font = p200.Font;
        u11.TextColor3 = p200.NameColor;
        u12.Color = ColorSequence.new(Color3_new_ret2);
        colorName();
    end;
end;

local function tweenTo(p201, p202, p203) -- Line: 1075
    -- upvalues: u26 (ref), u25 (ref), TweenService (copy), NumberValue (copy)
    if u26 == p201 and (u25 and u25.PlaybackState == Enum.PlaybackState.Playing) then
        return;
    end;

    if u25 then
        u25:Cancel();
    end;

    u26 = p201;
    u25 = TweenService:Create(NumberValue, TweenInfo.new(p202, Enum.EasingStyle.Quad, p203), {
        Value = p201
    });
    u25:Play();
end;

local function prepare(u204) -- Line: 1084
    -- upvalues: u14 (copy), u15 (copy), build (copy), u18 (ref), u32 (ref)
    if u14[u204] ~= nil or u15[u204] then
        return;
    end;

    u15[u204] = true;
    task.spawn(function() -- Line: 1088
        -- upvalues: build (ref), u204 (copy), u15 (ref), u14 (ref), u18 (ref), u32 (ref)
        local success, result = pcall(build, u204);
        u15[u204] = nil;

        if success and result then
            u14[u204] = result;
        else
            u14[u204] = false;
            warn("Hive Skin showcase: the " .. tostring(u204) .. " hive could not be made: " .. tostring(result));
        end;

        if u18 and u18.Skin == u204 then
            u32();
        end;
    end);
end;

u32 = function() -- Line: 1104
    -- upvalues: u16 (copy), u18 (ref), u14 (copy), u15 (copy), build (copy), u32 (ref), u19 (ref), tweenTo (copy), u25 (ref), u26 (ref), NumberValue (copy), setCurrent (copy), u20 (ref), u23 (ref), u2 (copy), u8 (ref), cameraFrame (copy), u9 (ref), u6 (ref), u7 (ref)
    local v205 = nil;

    for _, v in pairs(u16) do
        if not v205 or v.At > v205.At then
            v205 = v;
        end;
    end;

    u18 = v205;
    local v206;

    if v205 then
        v206 = u14[v205.Skin];

        if v206 == nil then
            local Skin = v205.Skin;

            if u14[Skin] == nil then
                if u15[Skin] then
                    return;
                end;

                u15[Skin] = true;
                task.spawn(function() -- Line: 1088
                    -- upvalues: build (ref), Skin (copy), u15 (ref), u14 (ref), u18 (ref), u32 (ref)
                    local success, result = pcall(build, Skin);
                    u15[Skin] = nil;

                    if success and result then
                        u14[Skin] = result;
                    else
                        u14[Skin] = false;
                        warn("Hive Skin showcase: the " .. tostring(Skin) .. " hive could not be made: " .. tostring(result));
                    end;

                    if u18 and u18.Skin == Skin then
                        u32();
                    end;
                end);
            end;

            return;
        end;
    else
        v206 = nil;
    end;

    if not v206 then
        if u19 then
            tweenTo(0, 0.2, Enum.EasingDirection.In);
        end;

        return;
    end;

    if u19 ~= v206 then
        if u25 then
            u25:Cancel();
        end;

        u25 = nil;
        u26 = 0;
        NumberValue.Value = 0;
        setCurrent(v206);
    end;

    u20 = v205.From;

    if NumberValue.Value <= 0.001 then
        u23 = os.clock();
        local v207 = u2[1];

        if u8 then
            local v208 = cameraFrame(v207);
            local v209 = CFrame.Angles(0, -math.rad(v207 - 37.2496), 0) * Vector3.new(0.45, -1, -0.6);
            u8.CFrame = v208;
            u9.CFrame = v208;
            u6.LightDirection = v209;
            u7.LightDirection = v209;
        end;
    end;

    tweenTo(1, 0.4, Enum.EasingDirection.InOut);
end;

local function onShow(p210) -- Line: 1152
    while p210 do
        if p210:IsA("GuiObject") then
            if not p210.Visible then
                return false;
            end;
        elseif p210:IsA("LayerCollector") then
            return p210.Enabled;
        end;

        p210 = p210.Parent;
    end;

    return false;
end;

local function inspected() -- Line: 1167
    -- upvalues: u29 (ref), LocalPlayer (copy), u4 (copy), onShow (copy), ReplicatedStorage (copy)
    if not (u29 and u29.Parent) then
        local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui");

        for _, v in ipairs(u4) do
            if PlayerGui then
                PlayerGui = PlayerGui:FindFirstChild(v);
            end;
        end;

        u29 = PlayerGui;
    end;

    if not (u29 and (u29:IsA("GuiObject") and onShow(u29))) then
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

    if TypeDef then
        TypeDef = TypeDef.HiveSkinType;
    end;

    local v211 = Inspector.InfoBox and Inspector.InfoBox.StickerLabel;

    if TypeDef and (v211 and onShow(v211)) then
        return TypeDef, v211;
    end;

    return nil;
end;

local function watch() -- Line: 1199
    -- upvalues: inspected (copy), u1 (copy), u16 (copy)
    local v212, v213, v214 = pcall(inspected);

    if v212 and v213 then
        u1.Show(v213, v214, "StickerInspector");

        return;
    end;

    if u16.StickerInspector then
        u1.Hide("StickerInspector");
    end;
end;

local function step() -- Line: 1212
    -- upvalues: inspected (copy), u1 (copy), u16 (copy), u19 (ref), NumberValue (copy), u23 (ref), u2 (copy), u8 (ref), cameraFrame (copy), u9 (ref), u6 (ref), u7 (ref), colorName (copy), paintSlots (copy), layout (copy)
    local v215, v216, v217 = pcall(inspected);

    if v215 and v216 then
        u1.Show(v216, v217, "StickerInspector");
    elseif u16.StickerInspector then
        u1.Hide("StickerInspector");
    end;

    if not u19 then
        return;
    end;

    if NumberValue.Value > 0.001 then
        local v218 = (os.clock() - u23) % (#u2 * 1.45);
        local v219 = math.floor(v218 / 1.45) + 1;
        local v220 = u2[v219];
        local v221 = u2[v219 % #u2 + 1];
        local v222 = v218 - (v219 - 1) * 1.45;

        if v222 > 1 then
            local v223 = (v222 - 1) / 0.45;
            local v224;

            if v223 < 0.18 then
                v224 = 1.2195121951219512 * v223 * v223 / 0.36;
            elseif v223 > 0.8200000000000001 then
                local v225 = 1 - v223;
                v224 = 1 - 1.2195121951219512 * v225 * v225 / 0.36;
            else
                v224 = 1.2195121951219512 * (v223 - 0.09);
            end;

            v220 = v220 + (v221 - v220) * v224;
        end;

        if u8 then
            local v226 = cameraFrame(v220);
            local v227 = CFrame.Angles(0, -math.rad(v220 - 37.2496), 0) * Vector3.new(0.45, -1, -0.6);
            u8.CFrame = v226;
            u9.CFrame = v226;
            u6.LightDirection = v227;
            u7.LightDirection = v227;
        end;

        if u19.Trim then
            u19.Maker.PaintTrim(u19.Trim, os.clock());
            colorName();
        end;

        paintSlots(u19, os.clock());
    end;

    layout();
end;

local function start() -- Line: 1232
    -- upvalues: u27 (ref), RunService (copy), step (copy)
    if u27 then
        return;
    end;

    u27 = RunService.RenderStepped:Connect(step);
end;

function u1.Prepare(u228) -- Line: 1238
    -- upvalues: u14 (copy), u15 (copy), build (copy), u18 (ref), u32 (ref)
    if not u228 then
        return;
    end;

    if u14[u228] == nil then
        if u15[u228] then
            return;
        end;

        u15[u228] = true;
        task.spawn(function() -- Line: 1088
            -- upvalues: build (ref), u228 (copy), u15 (ref), u14 (ref), u18 (ref), u32 (ref)
            local success, result = pcall(build, u228);
            u15[u228] = nil;

            if success and result then
                u14[u228] = result;
            else
                u14[u228] = false;
                warn("Hive Skin showcase: the " .. tostring(u228) .. " hive could not be made: " .. tostring(result));
            end;

            if u18 and u18.Skin == u228 then
                u32();
            end;
        end);
    end;
end;

function u1.Show(p229, p230, p231) -- Line: 1245
    -- upvalues: u16 (copy), u17 (ref), u27 (ref), RunService (copy), step (copy), u32 (ref)
    if not p229 then
        return;
    end;

    local v232 = p231 or "Someone";
    local v233 = u16[v232];

    if v233 and (v233.Skin == p229 and v233.From == p230) then
        return;
    end;

    u17 = u17 + 1;
    u16[v232] = {
        Skin = p229,
        From = p230,
        At = u17
    };

    if not u27 then
        u27 = RunService.RenderStepped:Connect(step);
    end;

    u32();
end;

function u1.Hide(p234) -- Line: 1257
    -- upvalues: u16 (copy), u32 (ref)
    local v235 = p234 or "Someone";

    if not u16[v235] then
        return;
    end;

    u16[v235] = nil;
    u32();
end;

function u1.Init() -- Line: 1265
    -- upvalues: u27 (ref), RunService (copy), step (copy)
    if u27 then
        return;
    end;

    u27 = RunService.RenderStepped:Connect(step);
end;

return u1;