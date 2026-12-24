-- Decompiled with Potassium's decompiler.

local u1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(151, 203, 238);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local u2 = {};
u1.LastStats = nil;

local function px(p3) -- Line: 139
    -- upvalues: ScreenInfo (copy)
    local v4 = p3 * ScreenInfo.GetTileScale() + 0.5;

    return math.floor(v4);
end;

local function wanted(p5) -- Line: 143
    if p5.Transparency >= 0.95 then
        return false;
    end;

    return not p5:IsDescendantOf(workspace.FlowerZones);
end;

local u6 = {
    Decal = true,
    Texture = true,
    SpecialMesh = true,
    BlockMesh = true,
    CylinderMesh = true,
    SurfaceAppearance = true
};

function u1.Push(p7) -- Line: 156
    -- upvalues: ScreenInfo (copy), u2 (copy), Color3_fromRGB_ret (copy), u6 (copy), u1 (copy)
    if type(p7) ~= "table" then
        return;
    end;

    local u8 = type(p7.Title) ~= "string" and "" or string.sub(p7.Title, 1, 200);
    local u9 = p7.RawTitle == true;
    local u10 = type(p7.Seconds) ~= "number" and 6 or math.clamp(p7.Seconds, 2, 15);
    local u11;

    if type(p7.Field) == "string" then
        u11 = workspace.FlowerZones:FindFirstChild(p7.Field);
    else
        u11 = nil;
    end;

    if not (u11 and u11:IsA("BasePart")) then
        return;
    end;

    local u12;

    if typeof(p7.Color) == "Color3" then
        u12 = p7.Color;
    else
        u12 = nil;
    end;

    if type(p7.Follow) == "string" then
        local _ = p7.Follow;
    end;

    local u13 = p7.NoTitle == true;
    local u14;

    if type(p7.Category) == "string" then
        u14 = p7.Category;
    else
        u14 = nil;
    end;

    local u15;

    if typeof(p7.Subject) == "Instance" and (p7.Subject:IsA("BasePart") or p7.Subject:IsA("Model")) then
        u15 = p7.Subject;
    else
        u15 = nil;
    end;

    local ScreenGui = ScreenInfo.GetScreenGui();

    if ScreenGui then
        ScreenGui = ScreenGui:FindFirstChild("ChallengeInfo");
    end;

    if ScreenGui then
        ScreenGui = ScreenGui:FindFirstChild("SBChallengeInfo");
    end;

    if not (ScreenGui and ScreenGui:FindFirstChild("TitleBar")) then
        return;
    end;

    local u16 = {
        Cancelled = false,
        Popup = nil
    };
    local u17 = false;

    if u14 then
        local u18 = u2[u14];
        u2[u14] = u16;

        if u18 then
            u18.Cancelled = true;
            u17 = true;

            if u18.Popup then
                pcall(function() -- Line: 191
                    -- upvalues: u18 (copy)
                    require(game.ReplicatedStorage.Gui.PopupStack).Remove(u18.Popup);
                end);
            end;
        end;
    end;

    task.spawn(function() -- Line: 198
        -- upvalues: ScreenInfo (ref), u9 (copy), u8 (copy), u13 (copy), ScreenGui (copy), u12 (copy), Color3_fromRGB_ret (ref), u11 (copy), u6 (ref), u15 (ref), u10 (copy), u14 (copy), u2 (ref), u16 (copy), u1 (ref), u17 (ref)
        local os_clock_ret = os.clock();
        local v19 = 20 * ScreenInfo.GetTileScale() + 0.5;
        local math_floor_ret = math.floor(v19);
        local Translate = require(game.ReplicatedStorage.Translate);
        local u20;

        if u9 then
            u20 = u8;
        else
            u20 = Translate(u8);
        end;

        local u21;

        if u13 then
            u21 = 0;
        else
            local v22 = 24 * ScreenInfo.GetTileScale() + 0.5;
            local math_floor_ret2 = math.floor(v22);
            u21 = math.max(math_floor_ret2, math_floor_ret);
            pcall(function() -- Line: 214
                -- upvalues: ScreenInfo (ref), u20 (copy), ScreenGui (ref), u21 (ref)
                local v23 = 220 * ScreenInfo.GetTileScale() + 0.5;
                local math_floor_ret3 = math.floor(v23);
                local v24 = 10 * ScreenInfo.GetTileScale() + 0.5;
                local v25 = math_floor_ret3 - math.floor(v24) * 2;
                local TextService = game:GetService("TextService");
                local v26 = 14 * ScreenInfo.GetTileScale() + 0.5;
                local TextSize = TextService:GetTextSize(u20, math.floor(v26), ScreenGui.TitleBar.Font, Vector2.new(v25, 1000));
                local math_ceil_ret = math.ceil(TextSize.Y);
                local v27 = 4 * ScreenInfo.GetTileScale() + 0.5;
                local v28 = math_ceil_ret + math.floor(v27) * 2;
                u21 = math.max(u21, v28);
            end);
        end;

        local v29 = 6 * ScreenInfo.GetTileScale() + 0.5;
        local math_floor_ret2 = math.floor(v29);
        local v30 = u12 or ScreenGui.TitleBar.BackgroundColor3;
        local v31;

        if u12 then
            v31 = u12:Lerp(Color3.new(0, 0, 0), 0.2);
        else
            v31 = ScreenGui.BackgroundColor3;
        end;

        local Frame = Instance.new("Frame");
        Frame.Name = "ViewCamPopUp";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        local UDim2_new = UDim2.new;
        local v32 = 220 * ScreenInfo.GetTileScale() + 0.5;
        local math_floor_ret3 = math.floor(v32);
        local v33 = 12 * ScreenInfo.GetTileScale() + 0.5;
        local v34 = math_floor_ret3 + math.floor(v33);
        local v35 = 140 * ScreenInfo.GetTileScale() + 0.5;
        Frame.Size = UDim2_new(0, v34, 0, u21 + math_floor_ret2 + math.floor(v35) + math_floor_ret2);
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Body";
        Frame2.BackgroundColor3 = v31;
        Frame2.BackgroundTransparency = ScreenGui.BackgroundTransparency;
        Frame2.BorderSizePixel = 0;
        local UDim2_new2 = UDim2.new;
        local v36 = 220 * ScreenInfo.GetTileScale() + 0.5;
        Frame2.Size = UDim2_new2(0, math.floor(v36), 1, 0);
        Frame2.ZIndex = 1;
        Frame2.Parent = Frame;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, math_floor_ret);
        UICorner.Parent = Frame2;

        if not u13 then
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "TitleClip";
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.ClipsDescendants = true;
            Frame3.Size = UDim2.new(1, 0, 0, u21);
            Frame3.ZIndex = 2;
            Frame3.Parent = Frame2;
            local Frame4 = Instance.new("Frame");
            Frame4.Name = "TitleShape";
            Frame4.BackgroundColor3 = v30;
            Frame4.BorderSizePixel = 0;
            Frame4.Size = UDim2.new(1, 0, 0, math.max(math_floor_ret * 2, u21) + 2);
            Frame4.ZIndex = 2;
            Frame4.Parent = Frame3;
            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(0, math_floor_ret);
            UICorner2.Parent = Frame4;
            local v37 = ScreenGui.TitleBar:Clone();
            v37.Position = UDim2.new(0, 0, 0, 0);
            v37.Size = UDim2.new(1, 0, 0, u21);
            v37.BackgroundTransparency = 1;
            v37.AutoButtonColor = false;
            v37.Active = false;
            v37.AutoLocalize = false;
            v37.ZIndex = 3;
            v37.Text = u20;
            v37.TextWrapped = true;
            local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
            local TextSize = v37.TextSize;
            local v38 = 14 * ScreenInfo.GetTileScale() + 0.5;
            local math_floor_ret4 = math.floor(v38);
            local math_min_ret = math.min(TextSize, math_floor_ret4);
            UITextSizeConstraint.MaxTextSize = math.max(math_min_ret, 1);
            UITextSizeConstraint.Parent = v37;
            local UIPadding = Instance.new("UIPadding");
            local UDim_new = UDim.new;
            local v39 = 10 * ScreenInfo.GetTileScale() + 0.5;
            UIPadding.PaddingLeft = UDim_new(0, (math.floor(v39)));
            local UDim_new2 = UDim.new;
            local v40 = 10 * ScreenInfo.GetTileScale() + 0.5;
            UIPadding.PaddingRight = UDim_new2(0, (math.floor(v40)));
            UIPadding.Parent = v37;
            v37.TextScaled = true;
            v37.Parent = Frame2;
        end;

        local ViewportFrame = Instance.new("ViewportFrame");
        ViewportFrame.Name = "View";
        ViewportFrame.BackgroundColor3 = Color3_fromRGB_ret;
        ViewportFrame.BorderSizePixel = 0;
        ViewportFrame.Position = UDim2.new(0, math_floor_ret2, 0, u21 + math_floor_ret2);
        local UDim2_new3 = UDim2.new;
        local v41 = 140 * ScreenInfo.GetTileScale() + 0.5;
        ViewportFrame.Size = UDim2_new3(1, -math_floor_ret2 * 2, 0, (math.floor(v41)));
        ViewportFrame.ZIndex = 3;
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, (math.max(math_floor_ret - math_floor_ret2, 0)));
        UICorner2.Parent = ViewportFrame;
        local Lighting = game:GetService("Lighting");
        ViewportFrame.Ambient = Color3.fromRGB(150, 150, 150);
        ViewportFrame.LightColor = Color3.fromRGB(255, 255, 255);
        pcall(function() -- Line: 307
            -- upvalues: ViewportFrame (copy), Lighting (copy)
            ViewportFrame.LightDirection = -Lighting:GetSunDirection();
        end);
        ViewportFrame.Parent = Frame2;
        local Size = u11.Size;
        local Vector3_new_ret = Vector3.new(Size.X + 24, 56, Size.Z + 24);
        local u42 = u11.CFrame * CFrame.new(0, 22, 0);
        local Model = Instance.new("Model");
        Model.Name = "World";
        Model.Parent = ViewportFrame;
        local u43 = {};
        local u44 = 0;
        local u45 = {};
        local u46 = 0;
        local u47 = {};
        local u48 = {};

        local function groupFor(p49) -- Line: 332
            -- upvalues: Model (copy), u48 (copy), ViewportFrame (copy)
            local u50 = p49:FindFirstAncestorWhichIsA("Model");

            while u50 and (u50 ~= workspace and not u50:FindFirstChildWhichIsA("Humanoid")) do
                u50 = u50:FindFirstAncestorWhichIsA("Model");
            end;

            if not u50 or u50 == workspace then
                return Model;
            end;

            local u51 = u48[u50];

            if not u51 then
                u51 = Instance.new("Model");
                u51.Name = u50.Name;
                pcall(function() -- Line: 343
                    -- upvalues: u50 (ref), u51 (ref)
                    for _, child in ipairs(u50:GetChildren()) do
                        if child:IsA("Clothing") or child:IsA("ShirtGraphic") then
                            child:Clone().Parent = u51;
                        end;
                    end;

                    Instance.new("Humanoid").Parent = u51;
                end);
                u51.Parent = ViewportFrame;
                u48[u50] = u51;
            end;

            return u51;
        end;

        local function track(u52, p53, p54) -- Line: 359
            -- upvalues: u43 (copy), u44 (ref), u6 (ref), groupFor (copy), u45 (copy), u47 (copy)
            if u43[u52] then
                return;
            end;

            if not p54 then
                if u44 >= 3000 then
                    return;
                end;

                local v55;

                if u52.Transparency >= 0.95 then
                    v55 = false;
                else
                    v55 = not u52:IsDescendantOf(workspace.FlowerZones);
                end;

                if not v55 then
                    return;
                end;
            end;

            local success, result = pcall(function() -- Line: 365
                -- upvalues: u52 (copy)
                return u52:Clone();
            end);

            if not (success and result) then
                return;
            end;

            local Descendants = u52:GetDescendants();
            local Descendants2 = result:GetDescendants();
            local v56 = nil;

            for i, v in ipairs(Descendants2) do
                if u6[v.ClassName] then
                    local v57 = Descendants[i];

                    if v57 and (v57.ClassName == v.ClassName and (v:IsA("Decal") or v:IsA("SpecialMesh"))) then
                        v56 = v56 or {};
                        table.insert(v56, { v57, v });
                    end;
                else
                    v:Destroy();
                end;
            end;

            result.Anchored = true;
            local v58 = {
                Part = u52,
                Copy = result,
                Extras = v56,
                Moved = os.clock()
            };
            local Size2 = u52.Size;
            local Color = u52.Color;
            v58.CFrame = u52.CFrame;
            v58.Size = Size2;
            v58.Color = Color;
            v58.Transparency = 1 - (1 - u52.Transparency) * (1 - u52.LocalTransparencyModifier);
            result.Transparency = v58.Transparency;
            result.Parent = groupFor(u52);
            u43[u52] = v58;
            u44 = u44 + 1;
            table.insert(u45, v58);

            if p53 or not u52.Anchored then
                u47[v58] = true;
            end;
        end;

        local function forget(p59) -- Line: 398
            -- upvalues: u47 (copy), u43 (copy), u44 (ref)
            p59.Gone = true;
            u47[p59] = nil;
            u43[p59.Part] = nil;
            u44 = u44 - 1;
            p59.Copy:Destroy();
        end;

        local function bringUpToDate(p60, p61) -- Line: 407
            -- upvalues: u47 (copy), u43 (copy), u44 (ref)
            local Part = p60.Part;
            local Copy = p60.Copy;

            if not Part.Parent then
                p60.Gone = true;
                u47[p60] = nil;
                u43[p60.Part] = nil;
                u44 = u44 - 1;
                p60.Copy:Destroy();

                return;
            end;

            local CFrame2 = Part.CFrame;

            if CFrame2 ~= p60.CFrame then
                p60.CFrame = CFrame2;
                Copy.CFrame = CFrame2;
                p60.Moved = p61;
            end;

            local Size2 = Part.Size;

            if Size2 ~= p60.Size then
                p60.Size = Size2;
                Copy.Size = Size2;
                p60.Moved = p61;
            end;

            local v62 = 1 - Part.LocalTransparencyModifier;
            local v63 = 1 - (1 - Part.Transparency) * v62;

            if v63 ~= p60.Transparency then
                p60.Transparency = v63;
                Copy.Transparency = v63;
                p60.Moved = p61;
            end;

            local Color = Part.Color;

            if Color ~= p60.Color then
                p60.Color = Color;
                Copy.Color = Color;
                p60.Moved = p61;
            end;

            if p60.Extras then
                for _, v in ipairs(p60.Extras) do
                    local v64 = v[1];
                    local v65 = v[2];

                    if v65:IsA("Decal") then
                        local v66 = 1 - (1 - v64.Transparency) * v62;

                        if v65.Transparency ~= v66 then
                            v65.Transparency = v66;
                        end;
                    else
                        local Scale = v64.Scale;

                        if v65.Scale ~= Scale then
                            v65.Scale = Scale;
                        end;
                    end;
                end;
            end;
        end;

        local function keepInStep(p67) -- Line: 455
            -- upvalues: u47 (copy), bringUpToDate (copy), u45 (copy), u46 (ref), u43 (copy), u44 (ref)
            for i in pairs(u47) do
                bringUpToDate(i, p67);

                if not (i.Gone or (p67 - i.Moved <= 2 or not i.Part.Anchored)) then
                    u47[i] = nil;
                end;
            end;

            for i = 1, math.min(300, #u45) do
                u46 = u46 + 1;

                if u46 > #u45 then
                    u46 = 1;
                end;

                local v68 = u45[u46];

                if not v68 then
                    break;
                end;

                local v69;

                if v68.Gone then
                    u45[u46] = u45[#u45];
                    u45[#u45] = nil;
                    u46 = u46 - 1;
                    v69 = i;
                elseif v68.Part:IsDescendantOf(workspace) then
                    if u47[v68] then
                        v69 = i;
                    else
                        bringUpToDate(v68, p67);

                        if v68.Gone or v68.Moved ~= p67 then
                            v69 = i;
                        else
                            u47[v68] = true;
                            v69 = i;
                        end;
                    end;
                else
                    v68.Gone = true;
                    u47[v68] = nil;
                    u43[v68.Part] = nil;
                    u44 = u44 - 1;
                    v68.Copy:Destroy();
                    v69 = i;
                end;
            end;
        end;

        local function scan(p70) -- Line: 484
            -- upvalues: u42 (copy), Vector3_new_ret (copy), u43 (copy), u44 (ref), track (copy)
            local v71 = 0;

            for _, v in ipairs(workspace:GetPartBoundsInBox(u42, Vector3_new_ret)) do
                if not u43[v] and u44 < 3000 then
                    local v72;

                    if v.Transparency >= 0.95 then
                        v72 = false;
                    else
                        v72 = not v:IsDescendantOf(workspace.FlowerZones);
                    end;

                    if v72 then
                        track(v, true);
                        v71 = v71 + 1;

                        if p70 <= v71 then
                            break;
                        end;
                    end;
                end;
            end;
        end;

        for i, v in ipairs(workspace:GetPartBoundsInBox(u42, Vector3_new_ret)) do
            if u44 >= 3000 then
                break;
            end;

            track(v, false);

            if i % 250 == 0 then
                task.wait();
            end;
        end;

        local Camera = Instance.new("Camera");
        Camera.FieldOfView = 50;
        Camera.Parent = ViewportFrame;
        ViewportFrame.CurrentCamera = Camera;
        local Position = u11.Position;
        local v73 = 220 * ScreenInfo.GetTileScale() + 0.5;
        local v74 = math.floor(v73) - math_floor_ret2 * 2;
        local v75 = 140 * ScreenInfo.GetTileScale() + 0.5;
        local v76 = 0.4663076581549986 * (v74 / math.floor(v75));
        local math_atan_ret = math.atan(v76);

        local function distanceFor(p77, p78) -- Line: 522
            -- upvalues: math_atan_ret (copy)
            local v79 = (p77 / 2 + 12) / math.tan(math_atan_ret);

            return math.max(v79, 1.7320508075688767 * (p78 / 2 + 12) / 0.8452365234813985);
        end;

        local LookVector = u11.CFrame.LookVector;
        local RightVector = u11.CFrame.RightVector;
        local Unit = Vector3.new(LookVector.X, 0, LookVector.Z).Unit;
        local Unit2 = Vector3.new(RightVector.X, 0, RightVector.Z).Unit;
        local u80;

        if Size.X >= Size.Z then
            u80 = {};
            local v81 = {
                Dir = Unit
            };
            local Z = Size.Z;
            local v82 = (Size.X / 2 + 12) / math.tan(math_atan_ret);
            v81.Distance = math.max(v82, 1.7320508075688767 * (Z / 2 + 12) / 0.8452365234813985);
            local v83 = {
                Dir = -Unit
            };
            local Z2 = Size.Z;
            local v84 = (Size.X / 2 + 12) / math.tan(math_atan_ret);
            v83.Distance = math.max(v84, 1.7320508075688767 * (Z2 / 2 + 12) / 0.8452365234813985);
            local v85 = {
                Dir = Unit2
            };
            local X = Size.X;
            local v86 = (Size.Z / 2 + 12) / math.tan(math_atan_ret);
            v85.Distance = math.max(v86, 1.7320508075688767 * (X / 2 + 12) / 0.8452365234813985);
            local v87 = {
                Dir = -Unit2
            };
            local X2 = Size.X;
            local v88 = (Size.Z / 2 + 12) / math.tan(math_atan_ret);
            v87.Distance = math.max(v88, 1.7320508075688767 * (X2 / 2 + 12) / 0.8452365234813985);
            u80[1], u80[2], u80[3], u80[4] = v81, v83, v85, v87;
        else
            u80 = {};
            local v89 = {
                Dir = Unit2
            };
            local X = Size.X;
            local v90 = (Size.Z / 2 + 12) / math.tan(math_atan_ret);
            v89.Distance = math.max(v90, 1.7320508075688767 * (X / 2 + 12) / 0.8452365234813985);
            local v91 = {
                Dir = -Unit2
            };
            local X2 = Size.X;
            local v92 = (Size.Z / 2 + 12) / math.tan(math_atan_ret);
            v91.Distance = math.max(v92, 1.7320508075688767 * (X2 / 2 + 12) / 0.8452365234813985);
            local v93 = {
                Dir = Unit
            };
            local Z = Size.Z;
            local v94 = (Size.X / 2 + 12) / math.tan(math_atan_ret);
            v93.Distance = math.max(v94, 1.7320508075688767 * (Z / 2 + 12) / 0.8452365234813985);
            local v95 = {
                Dir = -Unit
            };
            local Z2 = Size.Z;
            local v96 = (Size.X / 2 + 12) / math.tan(math_atan_ret);
            v95.Distance = math.max(v96, 1.7320508075688767 * (Z2 / 2 + 12) / 0.8452365234813985);
            u80[1], u80[2], u80[3], u80[4] = v89, v91, v93, v95;
        end;

        local function standAt(p97, p98) -- Line: 546
            -- upvalues: Position (copy)
            return Position + (p98 or p97.Dir) * (p97.Distance * 0.8191520442889918) + Vector3.new(0, p97.Distance * 0.573576436351046, 0);
        end;

        local function spotsSeenFrom(p99) -- Line: 555
            -- upvalues: Position (copy), u11 (ref), Size (copy)
            local v100 = Position + (nil or p99.Dir) * (p99.Distance * 0.8191520442889918) + Vector3.new(0, p99.Distance * 0.573576436351046, 0);
            local v101 = { workspace.FlowerZones };
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            RaycastParams_new_ret.FilterDescendantsInstances = v101;
            local v102 = 0;

            for i = -1, 1 do
                local v103 = i;

                for i2 = -1, 1 do
                    local Position2 = (u11.CFrame * CFrame.new(v103 * Size.X * 0.35, 3, i2 * Size.Z * 0.35)).Position;
                    local _ = i2;
                    local v104 = false;

                    for i3 = 1, 6 do
                        local v105 = workspace:Raycast(v100, (Position2 - v100) * 0.9, RaycastParams_new_ret);

                        if not v105 then
                            break;
                        end;

                        if v105.Instance.Transparency < 0.95 then
                            v104 = true;
                            break;
                        end;

                        table.insert(v101, v105.Instance);
                        RaycastParams_new_ret.FilterDescendantsInstances = v101;
                        local _ = i3;
                    end;

                    if not v104 then
                        v102 = v102 + 1;
                    end;
                end;
            end;

            return v102;
        end;

        local u106 = u80[1];
        pcall(function() -- Line: 585
            -- upvalues: u80 (ref), spotsSeenFrom (copy), u106 (ref)
            local v107 = -1;

            for _, v in ipairs(u80) do
                local v108 = spotsSeenFrom(v);

                if v107 < v108 then
                    u106 = v;
                    v107 = v108;
                end;
            end;
        end);

        local function placeCamera(p109) -- Line: 596
            -- upvalues: u106 (ref), Camera (copy), Position (copy)
            local v110 = CFrame.Angles(0, math.rad(p109), 0):VectorToWorldSpace(u106.Dir);
            local v111 = u106;
            Camera.CFrame = CFrame.lookAt(Position + (v110 or v111.Dir) * (v111.Distance * 0.8191520442889918) + Vector3.new(0, v111.Distance * 0.573576436351046, 0), Position);
        end;

        local v112 = CFrame.Angles(0, -0.06981317007977318, 0):VectorToWorldSpace(u106.Dir);
        local v113 = u106;
        Camera.CFrame = CFrame.lookAt(Position + (v112 or v113.Dir) * (v113.Distance * 0.8191520442889918) + Vector3.new(0, v113.Distance * 0.573576436351046, 0), Position);
        local u114 = false;
        local u115 = nil;
        local u116 = nil;
        local TweenService = game:GetService("TweenService");

        local function subjectPosition() -- Line: 611
            -- upvalues: u15 (ref), u42 (copy), Vector3_new_ret (copy)
            if not u15.Parent then
                return nil;
            end;

            local v117;

            if u15:IsA("Model") then
                v117 = u15:GetPivot().Position;
            else
                v117 = u15.Position;
            end;

            local v118 = u42:PointToObjectSpace(v117);

            if math.abs(v118.X) > Vector3_new_ret.X / 2 + 60 then
                return nil;
            end;

            if math.abs(v118.Y) > Vector3_new_ret.Y / 2 + 60 then
                return nil;
            end;

            if math.abs(v118.Z) > Vector3_new_ret.Z / 2 + 60 then
                return nil;
            end;

            return v117;
        end;

        local u119 = 12;

        local function showSubject() -- Line: 622
            -- upvalues: u114 (ref), u15 (ref), u119 (ref), track (copy)
            u114 = true;
            pcall(function() -- Line: 624
                -- upvalues: u15 (ref), u119 (ref)
                local v120;

                if u15:IsA("Model") then
                    v120 = u15:GetExtentsSize().Magnitude;
                else
                    v120 = u15.Size.Magnitude;
                end;

                u119 = math.max(12, v120 * 2);
            end);
            local u121 = 0;

            local function add(p122) -- Line: 629
                -- upvalues: u121 (ref), track (ref)
                if u121 >= 60 then
                    return;
                end;

                u121 = u121 + 1;
                track(p122, true, true);
            end;

            if u15:IsA("BasePart") then
                local v123 = u15;

                if u121 < 60 then
                    u121 = u121 + 1;
                    track(v123, true, true);
                end;
            end;

            for _, descendant in ipairs(u15:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    if u121 < 60 then
                        u121 = u121 + 1;
                        track(descendant, true, true);
                    end;
                end;
            end;
        end;

        local function aimAtSubject(p124, p125) -- Line: 641
            -- upvalues: subjectPosition (copy), u114 (ref), showSubject (copy), u115 (ref), Position (copy), u116 (ref), TweenService (copy), Camera (copy), u119 (ref)
            local v126 = subjectPosition();

            if v126 then
                if not u114 then
                    showSubject();
                end;

                if u115 then
                    u115 = u115:Lerp(v126, 1 - math.exp(-p125 * 8));
                else
                    u115 = v126;
                end;
            end;

            if not u115 then
                return;
            end;

            local X = u115.X;
            local math_max_ret = math.max(u115.Y, Position.Y + 3);
            local Vector3_new_ret2 = Vector3.new(X, math_max_ret, u115.Z);

            if p124 < 1.2 then
                return;
            end;

            u116 = u116 or os.clock();
            local v127 = (os.clock() - u116) / 2;
            local Value = TweenService:GetValue(math.clamp(v127, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.InOut);
            local Position2 = Camera.CFrame.Position;
            local v128 = Position2 - Vector3_new_ret2;
            local Vector3_new_ret3 = Vector3.new(v128.X, 0, v128.Z);
            local v129 = Vector3_new_ret2 + (Vector3_new_ret3.Magnitude <= 0.01 and Vector3.new(0, 0, 1) or Vector3_new_ret3.Unit) * (u119 * 0.9063077870366499) + Vector3.new(0, u119 * 0.42261826174069944, 0);
            Camera.CFrame = CFrame.lookAt(Position2:Lerp(v129, Value), Position:Lerp(Vector3_new_ret2, Value));
        end;

        local u130 = false;
        local u131 = nil;
        local u132 = 0;
        local u138 = game:GetService("RunService").RenderStepped:Connect(function(p133) -- Line: 677
            -- upvalues: u130 (ref), Frame (copy), u131 (ref), u10 (ref), u106 (ref), Camera (copy), Position (copy), u15 (ref), aimAtSubject (copy), u132 (ref), scan (copy), keepInStep (copy)
            if u130 then
                return;
            end;

            if not Frame.Parent then
                return;
            end;

            local os_clock_ret2 = os.clock();
            u131 = u131 or os_clock_ret2;
            local v134 = os_clock_ret2 - u131;
            local v135 = math.clamp(v134 / (u10 + 0.5), 0, 1) * 8 + -4;
            local v136 = CFrame.Angles(0, math.rad(v135), 0):VectorToWorldSpace(u106.Dir);
            local v137 = u106;
            Camera.CFrame = CFrame.lookAt(Position + (v136 or v137.Dir) * (v137.Distance * 0.8191520442889918) + Vector3.new(0, v137.Distance * 0.573576436351046, 0), Position);

            if u15 then
                pcall(aimAtSubject, v134, p133);
            end;

            if os_clock_ret2 - u132 >= 0.25 then
                u132 = os_clock_ret2;
                pcall(scan, 150);
            end;

            pcall(keepInStep, os_clock_ret2);
        end);
        Frame.Destroying:Connect(function() -- Line: 701
            -- upvalues: u130 (ref), u138 (ref), u14 (ref), u2 (ref), u16 (ref)
            u130 = true;

            if u138 then
                u138:Disconnect();
            end;

            if u14 and u2[u14] == u16 then
                u2[u14] = nil;
            end;
        end);
        u1.LastStats = {
            Parts = u44,
            CopySeconds = os.clock() - os_clock_ret
        };
        local PopupStack = require(game.ReplicatedStorage.Gui.PopupStack);

        if u16.Cancelled then
            Frame:Destroy();

            return;
        end;

        u16.Popup = Frame;
        PopupStack.Push(Frame, u10, false, true, u17);
    end);
end;

return u1;