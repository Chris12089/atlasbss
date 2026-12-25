-- Decompiled with Potassium's decompiler.

local u1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(151, 203, 238);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local u2 = {};
u1.LastStats = nil;

local function px(p3) -- Line: 176
    -- upvalues: ScreenInfo (copy)
    local v4 = p3 * ScreenInfo.GetTileScale() + 0.5;

    return math.floor(v4);
end;

local function wanted(p5) -- Line: 180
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

local function leftEdge(p7, p8, p9) -- Line: 194
    local Position = p7.Position;

    return p8 + Position.X.Scale * p9 + Position.X.Offset - p7.AnchorPoint.X * p7.AbsoluteSize.X;
end;

local function rightMenusOf(p10) -- Line: 201
    local RightMenus = p10:FindFirstChild("RightMenus");
    local v11;

    if RightMenus then
        v11 = RightMenus:FindFirstChild("Children");
    else
        v11 = RightMenus;
    end;

    if v11 and (RightMenus:IsA("GuiObject") and v11:IsA("GuiObject")) then
        return RightMenus, v11;
    end;

    return nil, nil;
end;

local function rightMenuEdge(p12, p13, p14) -- Line: 214
    local RightMenus = p12:FindFirstChild("RightMenus");
    local v15;

    if RightMenus then
        v15 = RightMenus:FindFirstChild("Children");
    else
        v15 = RightMenus;
    end;

    if not (v15 and (RightMenus:IsA("GuiObject") and v15:IsA("GuiObject"))) then
        v15 = nil;
        RightMenus = nil;
    end;

    if not (v15 and (RightMenus.Visible and v15.Visible)) then
        return nil;
    end;

    local v16 = p12.AbsolutePosition.X + p12.AbsoluteSize.X;
    local X = v15.AbsolutePosition.X;
    local X2 = v15.AbsoluteSize.X;
    local v17 = nil;
    local v18 = nil;

    for _, child in ipairs(v15:GetChildren()) do
        if child:IsA("GuiObject") and child.Visible then
            local AbsolutePosition = child.AbsolutePosition;
            local AbsoluteSize = child.AbsoluteSize;
            local Position = child.Position;
            local v19 = X + Position.X.Scale * X2 + Position.X.Offset - child.AnchorPoint.X * child.AbsoluteSize.X;

            if v19 < v16 and (AbsolutePosition.Y < p14 and p13 < AbsolutePosition.Y + AbsoluteSize.Y) then
                v17 = math.min(v17 or v19, v19);

                for _, child2 in ipairs(child:GetChildren()) do
                    if child2:IsA("GuiButton") and child2.Visible then
                        local AbsolutePosition2 = child2.AbsolutePosition;
                        local Position2 = child2.Position;
                        local v20 = v19 + Position2.X.Scale * AbsoluteSize.X + Position2.X.Offset - child2.AnchorPoint.X * child2.AbsoluteSize.X;

                        if v20 < v19 and (AbsolutePosition2.Y < p14 and p13 < AbsolutePosition2.Y + child2.AbsoluteSize.Y) then
                            v18 = math.min(v18 or v20, v20);
                        end;
                    end;
                end;
            end;
        end;
    end;

    return v17, v18;
end;

function u1.Push(p21) -- Line: 245
    -- upvalues: ScreenInfo (copy), u2 (copy), Color3_fromRGB_ret (copy), u6 (copy), rightMenuEdge (copy), u1 (copy)
    if type(p21) ~= "table" then
        return;
    end;

    local u22 = type(p21.Title) ~= "string" and "" or string.sub(p21.Title, 1, 200);
    local u23 = p21.RawTitle == true;
    local u24 = type(p21.Seconds) ~= "number" and 4.8 or math.clamp(p21.Seconds, 2, 15);
    local u25 = type(p21.HoldSeconds) ~= "number" and 1.2 or math.clamp(p21.HoldSeconds, 0, 10);
    local u26 = type(p21.MoveSeconds) ~= "number" and 2 or math.clamp(p21.MoveSeconds, 0.1, 10);
    local u27;

    if type(p21.Field) == "string" then
        u27 = workspace.FlowerZones:FindFirstChild(p21.Field);
    else
        u27 = nil;
    end;

    if not (u27 and u27:IsA("BasePart")) then
        return;
    end;

    local u28;

    if typeof(p21.Color) == "Color3" then
        u28 = p21.Color;
    else
        u28 = nil;
    end;

    if type(p21.Follow) == "string" then
        local _ = p21.Follow;
    end;

    local u29 = p21.NoTitle == true;
    local u30;

    if type(p21.Category) == "string" then
        u30 = p21.Category;
    else
        u30 = nil;
    end;

    local u31;

    if typeof(p21.Subject) == "Instance" and (p21.Subject:IsA("BasePart") or p21.Subject:IsA("Model")) then
        u31 = p21.Subject;
    else
        u31 = nil;
    end;

    local ScreenGui = ScreenInfo.GetScreenGui();
    local u32;

    if ScreenGui then
        u32 = ScreenGui:FindFirstChild("ChallengeInfo");
    else
        u32 = ScreenGui;
    end;

    if u32 then
        u32 = u32:FindFirstChild("SBChallengeInfo");
    end;

    if not (u32 and u32:FindFirstChild("TitleBar")) then
        return;
    end;

    local u33 = {
        Cancelled = false,
        Popup = nil
    };
    local u34 = false;

    if u30 then
        local u35 = u2[u30];
        u2[u30] = u33;

        if u35 then
            u35.Cancelled = true;
            u34 = true;

            if u35.Popup then
                pcall(function() -- Line: 283
                    -- upvalues: u35 (copy)
                    require(game.ReplicatedStorage.Gui.PopupStack).Remove(u35.Popup);
                end);
            end;
        end;
    end;

    task.spawn(function() -- Line: 290
        -- upvalues: ScreenInfo (ref), u23 (copy), u22 (copy), u29 (copy), u32 (copy), u28 (copy), Color3_fromRGB_ret (ref), u27 (copy), u6 (ref), u33 (copy), u31 (ref), u25 (copy), u26 (copy), rightMenuEdge (ref), ScreenGui (copy), u24 (copy), u30 (copy), u2 (ref), u1 (ref), u34 (ref)
        local os_clock_ret = os.clock();
        local u36 = {
            Parts = 0,
            Moving = 0,
            CopySeconds = 0,
            Frames = 0,
            StepSeconds = 0,
            WorstStep = 0
        };
        local v37 = 20 * ScreenInfo.GetTileScale() + 0.5;
        local math_floor_ret = math.floor(v37);
        local Translate = require(game.ReplicatedStorage.Translate);
        local u38;

        if u23 then
            u38 = u22;
        else
            u38 = Translate(u22);
        end;

        local u39;

        if u29 then
            u39 = 0;
        else
            local v40 = 24 * ScreenInfo.GetTileScale() + 0.5;
            local math_floor_ret2 = math.floor(v40);
            u39 = math.max(math_floor_ret2, math_floor_ret);
            pcall(function() -- Line: 307
                -- upvalues: ScreenInfo (ref), u38 (copy), u32 (ref), u39 (ref)
                local v41 = 220 * ScreenInfo.GetTileScale() + 0.5;
                local math_floor_ret3 = math.floor(v41);
                local v42 = 10 * ScreenInfo.GetTileScale() + 0.5;
                local v43 = math_floor_ret3 - math.floor(v42) * 2;
                local TextService = game:GetService("TextService");
                local v44 = 14 * ScreenInfo.GetTileScale() + 0.5;
                local TextSize = TextService:GetTextSize(u38, math.floor(v44), u32.TitleBar.Font, Vector2.new(v43, 1000));
                local math_ceil_ret = math.ceil(TextSize.Y);
                local v45 = 4 * ScreenInfo.GetTileScale() + 0.5;
                local v46 = math_ceil_ret + math.floor(v45) * 2;
                u39 = math.max(u39, v46);
            end);
        end;

        local v47 = 6 * ScreenInfo.GetTileScale() + 0.5;
        local math_floor_ret2 = math.floor(v47);
        local v48 = u28 or u32.TitleBar.BackgroundColor3;
        local v49;

        if u28 then
            v49 = u28:Lerp(Color3.new(0, 0, 0), 0.2);
        else
            v49 = u32.BackgroundColor3;
        end;

        local Frame = Instance.new("Frame");
        Frame.Name = "ViewCamPopUp";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        local UDim2_new = UDim2.new;
        local v50 = 220 * ScreenInfo.GetTileScale() + 0.5;
        local math_floor_ret3 = math.floor(v50);
        local v51 = 12 * ScreenInfo.GetTileScale() + 0.5;
        local v52 = math_floor_ret3 + math.floor(v51);
        local v53 = 140 * ScreenInfo.GetTileScale() + 0.5;
        Frame.Size = UDim2_new(0, v52, 0, u39 + math_floor_ret2 + math.floor(v53) + math_floor_ret2);
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Body";
        Frame2.BackgroundColor3 = v49;
        Frame2.BackgroundTransparency = u32.BackgroundTransparency;
        Frame2.BorderSizePixel = 0;
        local UDim2_new2 = UDim2.new;
        local v54 = 220 * ScreenInfo.GetTileScale() + 0.5;
        Frame2.Size = UDim2_new2(0, math.floor(v54), 1, 0);
        Frame2.ZIndex = 1;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Clip";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Size = UDim2.new(1, 0, 1, 0);
        Frame3.Parent = Frame;
        Frame2.Parent = Frame3;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, math_floor_ret);
        UICorner.Parent = Frame2;

        if not u29 then
            local Frame4 = Instance.new("Frame");
            Frame4.Name = "TitleClip";
            Frame4.BackgroundTransparency = 1;
            Frame4.BorderSizePixel = 0;
            Frame4.ClipsDescendants = true;
            Frame4.Size = UDim2.new(1, 0, 0, u39);
            Frame4.ZIndex = 2;
            Frame4.Parent = Frame2;
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "TitleShape";
            Frame5.BackgroundColor3 = v48;
            Frame5.BorderSizePixel = 0;
            Frame5.Size = UDim2.new(1, 0, 0, math.max(math_floor_ret * 2, u39) + 2);
            Frame5.ZIndex = 2;
            Frame5.Parent = Frame4;
            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(0, math_floor_ret);
            UICorner2.Parent = Frame5;
            local v55 = u32.TitleBar:Clone();
            v55.Position = UDim2.new(0, 0, 0, 0);
            v55.Size = UDim2.new(1, 0, 0, u39);
            v55.BackgroundTransparency = 1;
            v55.AutoButtonColor = false;
            v55.Active = false;
            v55.AutoLocalize = false;
            v55.ZIndex = 3;
            v55.Text = u38;
            v55.TextWrapped = true;
            local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
            local TextSize = v55.TextSize;
            local v56 = 14 * ScreenInfo.GetTileScale() + 0.5;
            local math_floor_ret4 = math.floor(v56);
            local math_min_ret = math.min(TextSize, math_floor_ret4);
            UITextSizeConstraint.MaxTextSize = math.max(math_min_ret, 1);
            UITextSizeConstraint.Parent = v55;
            local UIPadding = Instance.new("UIPadding");
            local UDim_new = UDim.new;
            local v57 = 10 * ScreenInfo.GetTileScale() + 0.5;
            UIPadding.PaddingLeft = UDim_new(0, (math.floor(v57)));
            local UDim_new2 = UDim.new;
            local v58 = 10 * ScreenInfo.GetTileScale() + 0.5;
            UIPadding.PaddingRight = UDim_new2(0, (math.floor(v58)));
            UIPadding.Parent = v55;
            v55.TextScaled = true;
            v55.Parent = Frame2;
        end;

        local ViewportFrame = Instance.new("ViewportFrame");
        ViewportFrame.Name = "View";
        ViewportFrame.BackgroundColor3 = Color3_fromRGB_ret;
        ViewportFrame.BorderSizePixel = 0;
        ViewportFrame.Position = UDim2.new(0, math_floor_ret2, 0, u39 + math_floor_ret2);
        local UDim2_new3 = UDim2.new;
        local v59 = 140 * ScreenInfo.GetTileScale() + 0.5;
        ViewportFrame.Size = UDim2_new3(1, -math_floor_ret2 * 2, 0, (math.floor(v59)));
        ViewportFrame.ZIndex = 3;
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, (math.max(math_floor_ret - math_floor_ret2, 0)));
        UICorner2.Parent = ViewportFrame;
        local Lighting = game:GetService("Lighting");
        ViewportFrame.Ambient = Color3.fromRGB(150, 150, 150);
        ViewportFrame.LightColor = Color3.fromRGB(255, 255, 255);
        pcall(function() -- Line: 409
            -- upvalues: ViewportFrame (copy), Lighting (copy)
            ViewportFrame.LightDirection = -Lighting:GetSunDirection();
        end);
        ViewportFrame.Parent = Frame2;
        local Size = u27.Size;
        local Vector3_new_ret = Vector3.new(Size.X + 24, 56, Size.Z + 24);
        local u60 = u27.CFrame * CFrame.new(0, 22, 0);
        local WorldModel = Instance.new("WorldModel");
        WorldModel.Name = "World";
        WorldModel.Parent = ViewportFrame;
        local CFrame_new_ret = CFrame.new(0, 0.001, 0);
        local u61 = {};
        local u62 = 0;
        local u63 = {};
        local u64 = 0;
        local u65 = 0;
        local u66 = 4;
        local u67 = {};
        local u68 = 0;
        local u69 = {};
        local u70 = {};
        local u71 = {};
        local u72 = {};
        local u73 = {};
        local u74 = 0;
        local u75 = {};
        local Flowers = workspace:FindFirstChild("Flowers");

        local function groupFor(p76) -- Line: 466
            -- upvalues: WorldModel (copy), u75 (copy)
            local u77 = p76:FindFirstAncestorWhichIsA("Model");

            while u77 and (u77 ~= workspace and not u77:FindFirstChildWhichIsA("Humanoid")) do
                u77 = u77:FindFirstAncestorWhichIsA("Model");
            end;

            if not u77 or u77 == workspace then
                return WorldModel;
            end;

            local u78 = u75[u77];

            if not u78 then
                u78 = Instance.new("Model");
                u78.Name = u77.Name;
                pcall(function() -- Line: 477
                    -- upvalues: u77 (ref), u78 (ref)
                    for _, child in ipairs(u77:GetChildren()) do
                        if child:IsA("Clothing") or child:IsA("ShirtGraphic") then
                            child:Clone().Parent = u78;
                        end;
                    end;

                    local Humanoid = Instance.new("Humanoid");
                    Humanoid.EvaluateStateMachine = false;
                    Humanoid.RequiresNeck = false;
                    Humanoid.Parent = u78;
                end);
                u78.Parent = WorldModel;
                u75[u77] = u78;
            end;

            return u78;
        end;

        local function send(p79, p80, p81) -- Line: 496
            -- upvalues: u74 (ref), u72 (copy), u73 (copy)
            u74 = u74 + 1;
            u72[u74] = p79.Copy;
            u73[u74] = p80;
            p79.Sent = p81;
        end;

        local function handOver() -- Line: 503
            -- upvalues: u74 (ref), u72 (copy), u73 (copy)
            if u74 == 0 then
                return;
            end;

            for i = #u72, u74 + 1, -1 do
                u72[i] = nil;
                u73[i] = nil;
                local _ = i;
            end;

            u74 = 0;
            workspace:BulkMoveTo(u72, u73, Enum.BulkMoveMode.FireCFrameChanged);
        end;

        local function nudge(p82, p83) -- Line: 514
            -- upvalues: CFrame_new_ret (copy), u74 (ref), u72 (copy), u73 (copy)
            p82.Up = not p82.Up;
            local v84;

            if p82.Up then
                v84 = p82.CFrame * CFrame_new_ret;
            else
                v84 = p82.CFrame;
            end;

            u74 = u74 + 1;
            u72[u74] = p82.Copy;
            u73[u74] = v84;
            p82.Sent = p83;
        end;

        local function place(p85, p86) -- Line: 521
            -- upvalues: u74 (ref), u72 (copy), u73 (copy), CFrame_new_ret (copy)
            local CFrame2 = p85.Part.CFrame;

            if CFrame2 == p85.CFrame then
                if p86 - p85.Sent > 0.1 then
                    p85.Up = not p85.Up;
                    local v87;

                    if p85.Up then
                        v87 = p85.CFrame * CFrame_new_ret;
                    else
                        v87 = p85.CFrame;
                    end;

                    u74 = u74 + 1;
                    u72[u74] = p85.Copy;
                    u73[u74] = v87;
                    p85.Sent = p86;
                end;

                return false;
            end;

            p85.CFrame = CFrame2;
            p85.Moved = p86;
            p85.Up = false;
            u74 = u74 + 1;
            u72[u74] = p85.Copy;
            u73[u74] = CFrame2;
            p85.Sent = p86;

            return true;
        end;

        local function startMoving(p88) -- Line: 538
            -- upvalues: u67 (copy)
            if p88.MovingAt or (p88.Gone or (p88.Close or p88.Flower)) then
                return;
            end;

            table.insert(u67, p88);
            p88.MovingAt = #u67;
        end;

        local function stopMoving(p89) -- Line: 544
            -- upvalues: u67 (copy)
            local MovingAt = p89.MovingAt;

            if not MovingAt then
                return;
            end;

            local v90 = u67[#u67];
            u67[MovingAt] = v90;
            v90.MovingAt = MovingAt;
            u67[#u67] = nil;
            p89.MovingAt = nil;
        end;

        local function track(p91, p92, p93) -- Line: 557
            -- upvalues: u61 (copy), u67 (copy), u69 (copy), u62 (ref), u6 (ref), Flowers (copy), groupFor (copy), u63 (copy), CFrame_new_ret (copy), u74 (ref), u72 (copy), u73 (copy)
            local v94 = u61[p91];

            if v94 then
                if p93 and not v94.Close then
                    local MovingAt = v94.MovingAt;

                    if MovingAt then
                        local v95 = u67[#u67];
                        u67[MovingAt] = v95;
                        v95.MovingAt = MovingAt;
                        u67[#u67] = nil;
                        v94.MovingAt = nil;
                    end;

                    v94.Close = true;
                    table.insert(u69, v94);
                end;

                return;
            end;

            if not p93 then
                if u62 >= 3000 then
                    return;
                end;

                local v96;

                if p91.Transparency >= 0.95 then
                    v96 = false;
                else
                    v96 = not p91:IsDescendantOf(workspace.FlowerZones);
                end;

                if not v96 then
                    return;
                end;
            end;

            if not p91.Archivable then
                return;
            end;

            local success, result = pcall(Instance.fromExisting, p91);

            if not (success and result) then
                return;
            end;

            local v97 = nil;

            for _, child in ipairs(p91:GetChildren()) do
                if u6[child.ClassName] then
                    local v98 = child:Clone();

                    if v98 then
                        v98.Parent = result;

                        if child:IsA("Decal") then
                            v97 = v97 or {};
                            table.insert(v97, {
                                child,
                                v98,
                                child.Transparency,
                                true
                            });
                        elseif child:IsA("SpecialMesh") then
                            v97 = v97 or {};
                            table.insert(v97, {
                                child,
                                v98,
                                child.Scale,
                                false
                            });
                        end;
                    end;
                end;
            end;

            result.Anchored = true;
            local os_clock_ret2 = os.clock();
            local v99 = {
                Sent = 0,
                Part = p91,
                Copy = result,
                Extras = v97,
                Moved = os_clock_ret2
            };
            local Size2 = p91.Size;
            local Color = p91.Color;
            v99.CFrame = p91.CFrame;
            v99.Size = Size2;
            v99.Color = Color;
            v99.Transparency = 1 - (1 - p91.Transparency) * (1 - p91.LocalTransparencyModifier);
            result.Transparency = v99.Transparency;
            local v100;

            if Flowers == nil then
                v100 = false;
            else
                v100 = p91.Parent == Flowers;
            end;

            v99.Flower = v100;
            v99.Loose = not p91.Anchored;
            result.Parent = groupFor(p91);
            u61[p91] = v99;
            u62 = u62 + 1;
            table.insert(u63, v99);

            if p93 then
                v99.Close = true;
                table.insert(u69, v99);
            elseif (p92 or v99.Loose) and not (v99.MovingAt or (v99.Gone or (v99.Close or v99.Flower))) then
                table.insert(u67, v99);
                v99.MovingAt = #u67;
            end;

            if (p92 or p93) and not v99.Flower then
                v99.Up = not v99.Up;
                local v101;

                if v99.Up then
                    v101 = v99.CFrame * CFrame_new_ret;
                else
                    v101 = v99.CFrame;
                end;

                u74 = u74 + 1;
                u72[u74] = v99.Copy;
                u73[u74] = v101;
                v99.Sent = os_clock_ret2;
            end;
        end;

        local function forget(p102) -- Line: 619
            -- upvalues: u67 (copy), u61 (copy), u62 (ref), u74 (ref), u72 (copy), u73 (copy), u71 (copy)
            p102.Gone = true;
            local MovingAt = p102.MovingAt;

            if MovingAt then
                local v103 = u67[#u67];
                u67[MovingAt] = v103;
                v103.MovingAt = MovingAt;
                u67[#u67] = nil;
                p102.MovingAt = nil;
            end;

            u61[p102.Part] = nil;
            u62 = u62 - 1;

            if p102.Flower then
                p102.Copy:Destroy();

                return;
            end;

            local v104 = p102.CFrame + Vector3.new(0, -10000, 0);
            local os_clock_ret2 = os.clock();
            u74 = u74 + 1;
            u72[u74] = p102.Copy;
            u73[u74] = v104;
            p102.Sent = os_clock_ret2;
            table.insert(u71, p102.Copy);
        end;

        local function lookOver(p105) -- Line: 635
            local Part = p105.Part;
            local v106 = false;

            if p105.Flower then
                local CFrame2 = Part.CFrame;

                if CFrame2 ~= p105.CFrame then
                    p105.CFrame = CFrame2;
                    v106 = true;
                end;
            end;

            local Size2 = Part.Size;

            if Size2 ~= p105.Size then
                p105.Size = Size2;
                v106 = true;
            end;

            local v107 = 1 - Part.LocalTransparencyModifier;
            local v108 = 1 - (1 - Part.Transparency) * v107;

            if v108 ~= p105.Transparency then
                p105.Transparency = v108;
                v106 = true;
            end;

            local Color = Part.Color;

            if Color ~= p105.Color then
                p105.Color = Color;
                v106 = true;
            end;

            local Extras = p105.Extras;

            if Extras then
                for _, v in ipairs(Extras) do
                    local v109;

                    if v[4] then
                        v109 = v[1].Transparency;
                    else
                        v109 = v[1].Scale;
                    end;

                    if v109 ~= v[3] then
                        v[3] = v109;
                        v106 = true;
                    end;
                end;

                if v107 ~= (p105.Seen or 1) then
                    p105.Seen = v107;
                    v106 = true;
                end;
            end;

            return v106;
        end;

        local function show(p110) -- Line: 680
            local Copy = p110.Copy;

            if p110.Flower then
                Copy.CFrame = p110.CFrame;
            end;

            Copy.Size = p110.Size;
            Copy.Transparency = p110.Transparency;
            Copy.Color = p110.Color;
            local Extras = p110.Extras;

            if Extras then
                local v111 = p110.Seen or 1;

                for _, v in ipairs(Extras) do
                    if v[4] then
                        v[2].Transparency = 1 - (1 - v[3]) * v111;
                    else
                        v[2].Scale = v[3];
                    end;
                end;
            end;
        end;

        local function endRound() -- Line: 704
            -- upvalues: u74 (ref), u72 (copy), u73 (copy), u70 (copy), show (copy), u71 (copy)
            if u74 ~= 0 then
                for i = #u72, u74 + 1, -1 do
                    u72[i] = nil;
                    u73[i] = nil;
                    local _ = i;
                end;

                u74 = 0;
                workspace:BulkMoveTo(u72, u73, Enum.BulkMoveMode.FireCFrameChanged);
            end;

            for _, v in ipairs(u70) do
                v.Late = nil;

                if not v.Gone then
                    show(v);
                end;
            end;

            table.clear(u70);

            for _, v in ipairs(u71) do
                v:Destroy();
            end;

            table.clear(u71);
        end;

        local function keepInStep(p112, p113) -- Line: 720
            -- upvalues: u69 (copy), forget (copy), u74 (ref), u72 (copy), u73 (copy), CFrame_new_ret (copy), lookOver (copy), show (copy), u67 (copy), u68 (ref), u63 (copy), u66 (ref), u65 (ref), u64 (ref), endRound (copy), u70 (copy)
            for i = #u69, 1, -1 do
                local v114 = u69[i];

                if not v114.Gone then
                    if v114.Part:IsDescendantOf(workspace) then
                        local CFrame2 = v114.Part.CFrame;

                        if CFrame2 == v114.CFrame then
                            if p112 - v114.Sent > 0.1 then
                                v114.Up = not v114.Up;
                                local v115;

                                if v114.Up then
                                    v115 = v114.CFrame * CFrame_new_ret;
                                else
                                    v115 = v114.CFrame;
                                end;

                                u74 = u74 + 1;
                                u72[u74] = v114.Copy;
                                u73[u74] = v115;
                                v114.Sent = p112;
                            end;
                        else
                            v114.CFrame = CFrame2;
                            v114.Moved = p112;
                            v114.Up = false;
                            u74 = u74 + 1;
                            u72[u74] = v114.Copy;
                            u73[u74] = CFrame2;
                            v114.Sent = p112;
                        end;

                        if lookOver(v114) then
                            show(v114);
                        end;
                    else
                        forget(v114);
                    end;
                end;

                local v116;

                if v114.Gone then
                    u69[i] = u69[#u69];
                    u69[#u69] = nil;
                    v116 = i;
                else
                    v116 = i;
                end;
            end;

            local v117 = #u67;

            if v117 > 0 then
                local v118 = os.clock() + 0.001;

                for i = 1, v117 do
                    u68 = u68 + 1;

                    if u68 > #u67 then
                        u68 = 1;
                    end;

                    local v119 = u67[u68];

                    if not v119 then
                        break;
                    end;

                    local CFrame2 = v119.Part.CFrame;
                    local v120;

                    if CFrame2 == v119.CFrame then
                        if p112 - v119.Sent > 0.1 then
                            v119.Up = not v119.Up;
                            local v121;

                            if v119.Up then
                                v121 = v119.CFrame * CFrame_new_ret;
                            else
                                v121 = v119.CFrame;
                            end;

                            u74 = u74 + 1;
                            u72[u74] = v119.Copy;
                            u73[u74] = v121;
                            v119.Sent = p112;
                            v120 = false;
                        else
                            v120 = false;
                        end;
                    else
                        v119.CFrame = CFrame2;
                        v119.Moved = p112;
                        v119.Up = false;
                        u74 = u74 + 1;
                        u72[u74] = v119.Copy;
                        u73[u74] = CFrame2;
                        v119.Sent = p112;
                        v120 = true;
                    end;

                    if not v120 then
                        if v119.Part.Parent == nil then
                            forget(v119);
                            u68 = u68 - 1;
                        elseif not v119.Loose and p112 - v119.Moved > 2 then
                            local MovingAt = v119.MovingAt;

                            if MovingAt then
                                local v122 = u67[#u67];
                                u67[MovingAt] = v122;
                                v122.MovingAt = MovingAt;
                                u67[#u67] = nil;
                                v119.MovingAt = nil;
                            end;

                            u68 = u68 - 1;
                        end;
                    end;

                    if i % 50 == 0 and v118 < os.clock() then
                        break;
                    end;

                    local _ = i;
                end;
            end;

            local v123 = #u63;

            if u66 > 0 then
                u66 = u66 - 1;

                for _, v in ipairs(u63) do
                    if not (v.Flower or (v.Gone or v.Sent == p112)) then
                        v.Up = not v.Up;
                        local v124;

                        if v.Up then
                            v124 = v.CFrame * CFrame_new_ret;
                        else
                            v124 = v.CFrame;
                        end;

                        u74 = u74 + 1;
                        u72[u74] = v.Copy;
                        u73[u74] = v124;
                        v.Sent = p112;
                    end;
                end;
            elseif v123 > 0 then
                local v125 = v123 * math.min(p113, 0.1) / 0.1;
                local math_ceil_ret = math.ceil(v125);
                local math_max_ret = math.max(1, math_ceil_ret);

                for i = 1, math.min(math_max_ret, v123) do
                    u65 = u65 + 1;

                    if u65 > #u63 then
                        u65 = 1;
                    end;

                    local v126 = u63[u65];

                    if not v126 then
                        break;
                    end;

                    local v127;

                    if v126.Flower or (v126.Gone or (v126.Close or v126.MovingAt)) then
                        v127 = i;
                    else
                        local CFrame2 = v126.Part.CFrame;
                        local v128;

                        if CFrame2 == v126.CFrame then
                            if p112 - v126.Sent > 0.1 then
                                v126.Up = not v126.Up;
                                local v129;

                                if v126.Up then
                                    v129 = v126.CFrame * CFrame_new_ret;
                                else
                                    v129 = v126.CFrame;
                                end;

                                u74 = u74 + 1;
                                u72[u74] = v126.Copy;
                                u73[u74] = v129;
                                v126.Sent = p112;
                                v128 = false;
                            else
                                v128 = false;
                            end;
                        else
                            v126.CFrame = CFrame2;
                            v126.Moved = p112;
                            v126.Up = false;
                            u74 = u74 + 1;
                            u72[u74] = v126.Copy;
                            u73[u74] = CFrame2;
                            v126.Sent = p112;
                            v128 = true;
                        end;

                        if v128 then
                            if v126.MovingAt or (v126.Gone or v126.Close) then
                                v127 = i;
                            elseif v126.Flower then
                                v127 = i;
                            else
                                table.insert(u67, v126);
                                v126.MovingAt = #u67;
                                v127 = i;
                            end;
                        elseif v126.Sent == p112 then
                            v127 = i;
                        else
                            v126.Up = not v126.Up;
                            local v130;

                            if v126.Up then
                                v130 = v126.CFrame * CFrame_new_ret;
                            else
                                v130 = v126.CFrame;
                            end;

                            u74 = u74 + 1;
                            u72[u74] = v126.Copy;
                            u73[u74] = v130;
                            v126.Sent = p112;
                            v127 = i;
                        end;
                    end;
                end;
            end;

            local v131 = #u63;

            if v131 > 0 then
                local v132 = v131 * math.min(p113, 0.1) / 0.5;
                local math_ceil_ret = math.ceil(v132);
                local math_max_ret = math.max(1, math_ceil_ret);

                for i = 1, math.min(math_max_ret, v131) do
                    u64 = u64 + 1;

                    if u64 > #u63 then
                        u64 = 1;
                        endRound();
                    end;

                    local v133 = u63[u64];

                    if not v133 then
                        break;
                    end;

                    if not (v133.Gone or v133.Part:IsDescendantOf(workspace)) then
                        forget(v133);
                    end;

                    local v134;

                    if v133.Gone then
                        u63[u64] = u63[#u63];
                        u63[#u63] = nil;
                        u64 = u64 - 1;
                        v134 = i;
                    elseif v133.Close or (v133.Late or not lookOver(v133)) then
                        v134 = i;
                    else
                        v133.Late = true;
                        table.insert(u70, v133);
                        v134 = i;
                    end;
                end;
            end;

            if u74 == 0 then
                return;
            end;

            for i = #u72, u74 + 1, -1 do
                u72[i] = nil;
                u73[i] = nil;
                local _ = i;
            end;

            u74 = 0;
            workspace:BulkMoveTo(u72, u73, Enum.BulkMoveMode.FireCFrameChanged);
        end;

        local OverlapParams_new_ret = OverlapParams.new();
        OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        local v135;

        if Flowers then
            v135 = { Flowers, workspace.FlowerZones };
        else
            v135 = { workspace.FlowerZones };
        end;

        OverlapParams_new_ret.FilterDescendantsInstances = v135;

        local function scan(p136) -- Line: 833
            -- upvalues: u60 (copy), Vector3_new_ret (copy), OverlapParams_new_ret (copy), u61 (copy), u62 (ref), track (copy)
            local v137 = 0;

            for _, v in ipairs(workspace:GetPartBoundsInBox(u60, Vector3_new_ret, OverlapParams_new_ret)) do
                if not u61[v] and u62 < 3000 then
                    local v138;

                    if v.Transparency >= 0.95 then
                        v138 = false;
                    else
                        v138 = not v:IsDescendantOf(workspace.FlowerZones);
                    end;

                    if v138 then
                        track(v, true);
                        v137 = v137 + 1;

                        if p136 <= v137 then
                            break;
                        end;
                    end;
                end;
            end;
        end;

        local os_clock_ret2 = os.clock();

        for _, v in ipairs(workspace:GetPartBoundsInBox(u60, Vector3_new_ret)) do
            if u62 >= 3000 or u33.Cancelled then
                break;
            end;

            track(v, false);

            if os.clock() - os_clock_ret2 > 0.003 then
                task.wait();
                os_clock_ret2 = os.clock();
            end;
        end;

        if u33.Cancelled then
            Frame:Destroy();

            return;
        end;

        local Camera = Instance.new("Camera");
        Camera.FieldOfView = 50;
        Camera.Parent = ViewportFrame;
        ViewportFrame.CurrentCamera = Camera;
        local Position = u27.Position;
        local v139 = 220 * ScreenInfo.GetTileScale() + 0.5;
        local v140 = math.floor(v139) - math_floor_ret2 * 2;
        local v141 = 140 * ScreenInfo.GetTileScale() + 0.5;
        local v142 = 0.4663076581549986 * (v140 / math.floor(v141));
        local math_atan_ret = math.atan(v142);

        local function distanceFor(p143, p144) -- Line: 881
            -- upvalues: math_atan_ret (copy)
            local v145 = (p143 / 2 + 12) / math.tan(math_atan_ret);

            return math.max(v145, 1.7320508075688767 * (p144 / 2 + 12) / 0.8452365234813985);
        end;

        local LookVector = u27.CFrame.LookVector;
        local RightVector = u27.CFrame.RightVector;
        local Unit = Vector3.new(LookVector.X, 0, LookVector.Z).Unit;
        local Unit2 = Vector3.new(RightVector.X, 0, RightVector.Z).Unit;
        local u146;

        if Size.X >= Size.Z then
            u146 = {};
            local v147 = {
                Dir = Unit
            };
            local Z = Size.Z;
            local v148 = (Size.X / 2 + 12) / math.tan(math_atan_ret);
            v147.Distance = math.max(v148, 1.7320508075688767 * (Z / 2 + 12) / 0.8452365234813985);
            local v149 = {
                Dir = -Unit
            };
            local Z2 = Size.Z;
            local v150 = (Size.X / 2 + 12) / math.tan(math_atan_ret);
            v149.Distance = math.max(v150, 1.7320508075688767 * (Z2 / 2 + 12) / 0.8452365234813985);
            local v151 = {
                Dir = Unit2
            };
            local X = Size.X;
            local v152 = (Size.Z / 2 + 12) / math.tan(math_atan_ret);
            v151.Distance = math.max(v152, 1.7320508075688767 * (X / 2 + 12) / 0.8452365234813985);
            local v153 = {
                Dir = -Unit2
            };
            local X2 = Size.X;
            local v154 = (Size.Z / 2 + 12) / math.tan(math_atan_ret);
            v153.Distance = math.max(v154, 1.7320508075688767 * (X2 / 2 + 12) / 0.8452365234813985);
            u146[1], u146[2], u146[3], u146[4] = v147, v149, v151, v153;
        else
            u146 = {};
            local v155 = {
                Dir = Unit2
            };
            local X = Size.X;
            local v156 = (Size.Z / 2 + 12) / math.tan(math_atan_ret);
            v155.Distance = math.max(v156, 1.7320508075688767 * (X / 2 + 12) / 0.8452365234813985);
            local v157 = {
                Dir = -Unit2
            };
            local X2 = Size.X;
            local v158 = (Size.Z / 2 + 12) / math.tan(math_atan_ret);
            v157.Distance = math.max(v158, 1.7320508075688767 * (X2 / 2 + 12) / 0.8452365234813985);
            local v159 = {
                Dir = Unit
            };
            local Z = Size.Z;
            local v160 = (Size.X / 2 + 12) / math.tan(math_atan_ret);
            v159.Distance = math.max(v160, 1.7320508075688767 * (Z / 2 + 12) / 0.8452365234813985);
            local v161 = {
                Dir = -Unit
            };
            local Z2 = Size.Z;
            local v162 = (Size.X / 2 + 12) / math.tan(math_atan_ret);
            v161.Distance = math.max(v162, 1.7320508075688767 * (Z2 / 2 + 12) / 0.8452365234813985);
            u146[1], u146[2], u146[3], u146[4] = v155, v157, v159, v161;
        end;

        local function standAt(p163, p164) -- Line: 905
            -- upvalues: Position (copy)
            return Position + (p164 or p163.Dir) * (p163.Distance * 0.8191520442889918) + Vector3.new(0, p163.Distance * 0.573576436351046, 0);
        end;

        local function spotsSeenFrom(p165) -- Line: 914
            -- upvalues: Position (copy), u27 (ref), Size (copy)
            local v166 = Position + (nil or p165.Dir) * (p165.Distance * 0.8191520442889918) + Vector3.new(0, p165.Distance * 0.573576436351046, 0);
            local v167 = { workspace.FlowerZones };
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            RaycastParams_new_ret.FilterDescendantsInstances = v167;
            local v168 = 0;

            for i = -1, 1 do
                local v169 = i;

                for i2 = -1, 1 do
                    local Position2 = (u27.CFrame * CFrame.new(v169 * Size.X * 0.35, 3, i2 * Size.Z * 0.35)).Position;
                    local _ = i2;
                    local v170 = false;

                    for i3 = 1, 6 do
                        local v171 = workspace:Raycast(v166, (Position2 - v166) * 0.9, RaycastParams_new_ret);

                        if not v171 then
                            break;
                        end;

                        if v171.Instance.Transparency < 0.95 then
                            v170 = true;
                            break;
                        end;

                        table.insert(v167, v171.Instance);
                        RaycastParams_new_ret.FilterDescendantsInstances = v167;
                        local _ = i3;
                    end;

                    if not v170 then
                        v168 = v168 + 1;
                    end;
                end;
            end;

            return v168;
        end;

        local u172 = u146[1];
        pcall(function() -- Line: 944
            -- upvalues: u146 (ref), spotsSeenFrom (copy), u172 (ref)
            local v173 = -1;

            for _, v in ipairs(u146) do
                local v174 = spotsSeenFrom(v);

                if v173 < v174 then
                    u172 = v;
                    v173 = v174;
                end;
            end;
        end);

        local function placeCamera(p175) -- Line: 955
            -- upvalues: u172 (ref), Camera (copy), Position (copy)
            local v176 = CFrame.Angles(0, math.rad(p175), 0):VectorToWorldSpace(u172.Dir);
            local v177 = u172;
            Camera.CFrame = CFrame.lookAt(Position + (v176 or v177.Dir) * (v177.Distance * 0.8191520442889918) + Vector3.new(0, v177.Distance * 0.573576436351046, 0), Position);
        end;

        local v178 = CFrame.Angles(0, -0.06981317007977318, 0):VectorToWorldSpace(u172.Dir);
        local v179 = u172;
        Camera.CFrame = CFrame.lookAt(Position + (v178 or v179.Dir) * (v179.Distance * 0.8191520442889918) + Vector3.new(0, v179.Distance * 0.573576436351046, 0), Position);
        local u180 = false;
        local u181 = nil;
        local u182 = nil;
        local TweenService = game:GetService("TweenService");

        local function subjectPosition() -- Line: 970
            -- upvalues: u31 (ref), u60 (copy), Vector3_new_ret (copy)
            if not u31.Parent then
                return nil;
            end;

            local v183;

            if u31:IsA("Model") then
                v183 = u31:GetPivot().Position;
            else
                v183 = u31.Position;
            end;

            local v184 = u60:PointToObjectSpace(v183);

            if math.abs(v184.X) > Vector3_new_ret.X / 2 + 60 then
                return nil;
            end;

            if math.abs(v184.Y) > Vector3_new_ret.Y / 2 + 60 then
                return nil;
            end;

            if math.abs(v184.Z) > Vector3_new_ret.Z / 2 + 60 then
                return nil;
            end;

            return v183;
        end;

        local u185 = 12;

        local function showSubject() -- Line: 981
            -- upvalues: u180 (ref), u31 (ref), u185 (ref), track (copy)
            u180 = true;
            pcall(function() -- Line: 983
                -- upvalues: u31 (ref), u185 (ref)
                local v186;

                if u31:IsA("Model") then
                    v186 = u31:GetExtentsSize().Magnitude;
                else
                    v186 = u31.Size.Magnitude;
                end;

                u185 = math.max(12, v186 * 2);
            end);
            local u187 = 0;

            local function add(p188) -- Line: 988
                -- upvalues: u187 (ref), track (ref)
                if u187 >= 60 then
                    return;
                end;

                u187 = u187 + 1;
                track(p188, true, true);
            end;

            if u31:IsA("BasePart") then
                local v189 = u31;

                if u187 < 60 then
                    u187 = u187 + 1;
                    track(v189, true, true);
                end;
            end;

            for _, descendant in ipairs(u31:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    if u187 < 60 then
                        u187 = u187 + 1;
                        track(descendant, true, true);
                    end;
                end;
            end;
        end;

        local function aimAtSubject(p190, p191) -- Line: 1000
            -- upvalues: subjectPosition (copy), u180 (ref), showSubject (copy), u181 (ref), Position (copy), u25 (ref), u182 (ref), u26 (ref), TweenService (copy), Camera (copy), u185 (ref)
            local v192 = subjectPosition();

            if v192 then
                if not u180 then
                    showSubject();
                end;

                if u181 then
                    u181 = u181:Lerp(v192, 1 - math.exp(-p191 * 8));
                else
                    u181 = v192;
                end;
            end;

            if not u181 then
                return;
            end;

            local X = u181.X;
            local math_max_ret = math.max(u181.Y, Position.Y + 3);
            local Vector3_new_ret2 = Vector3.new(X, math_max_ret, u181.Z);

            if p190 < u25 then
                return;
            end;

            u182 = u182 or os.clock();
            local v193 = (os.clock() - u182) / u26;
            local Value = TweenService:GetValue(math.clamp(v193, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.InOut);
            local Position2 = Camera.CFrame.Position;
            local v194 = Position2 - Vector3_new_ret2;
            local Vector3_new_ret3 = Vector3.new(v194.X, 0, v194.Z);
            local v195 = Vector3_new_ret2 + (Vector3_new_ret3.Magnitude <= 0.01 and Vector3.new(0, 0, 1) or Vector3_new_ret3.Unit) * (u185 * 0.9063077870366499) + Vector3.new(0, u185 * 0.42261826174069944, 0);
            Camera.CFrame = CFrame.lookAt(Position2:Lerp(v195, Value), Position:Lerp(Vector3_new_ret2, Value));
        end;

        local v196 = 220 * ScreenInfo.GetTileScale() + 0.5;
        local math_floor_ret4 = math.floor(v196);
        local u197 = nil;
        local u198 = nil;
        local u199 = 0;

        local function keepClear(p200) -- Line: 1040
            -- upvalues: Frame (copy), rightMenuEdge (ref), u198 (ref), u199 (ref), u197 (ref), math_floor_ret4 (copy), ScreenInfo (ref), Frame3 (copy), Frame2 (copy)
            local Parent = Frame.Parent;

            if not (Parent and Parent:IsA("GuiObject")) then
                return;
            end;

            local v201 = Parent:FindFirstAncestorWhichIsA("LayerCollector");

            if not v201 then
                return;
            end;

            local AbsolutePosition = Frame.AbsolutePosition;
            local AbsoluteSize = Frame.AbsoluteSize;
            local X = Parent.AbsolutePosition.X;
            local X2 = Parent.AbsoluteSize.X;
            local v202 = Frame;
            local Position2 = v202.Position;
            local math_floor_ret5 = math.floor(X + Position2.X.Scale * X2 + Position2.X.Offset - v202.AnchorPoint.X * v202.AbsoluteSize.X + 0.5);
            local math_floor_ret6 = math.floor(X + X2 - AbsoluteSize.X + 0.5);
            local v203, v204 = rightMenuEdge(v201, AbsolutePosition.Y, AbsolutePosition.Y + AbsoluteSize.Y);
            local os_clock_ret3 = os.clock();
            local v205 = 0;

            if v203 and v204 then
                v205 = math.max(0, v203 - v204);
                u198 = os_clock_ret3;
                u199 = v205;
            elseif v203 and (u198 and os_clock_ret3 - u198 < 0.5) then
                v205 = u199;
            end;

            if u197 then
                u197 = u197 + (v205 - u197) * (1 - math.exp(-p200 * 14));

                if math.abs(v205 - u197) < 0.5 then
                    u197 = v205;
                end;
            else
                u197 = v205;
            end;

            local math_floor_ret7 = math.floor((v203 or v201.AbsolutePosition.X + v201.AbsoluteSize.X) - u197);
            local v206 = 12 * ScreenInfo.GetTileScale() + 0.5;
            local v207 = math_floor_ret6 + math_floor_ret4 + math.floor(v206) - math_floor_ret7;
            local math_max_ret = math.max(0, v207);
            local v208 = math_floor_ret6 - v201.AbsolutePosition.X;
            local v209 = 12 * ScreenInfo.GetTileScale() + 0.5;
            local v210 = v208 - math.floor(v209);
            local math_max_ret2 = math.max(0, v210);
            local v211 = math.min(math_max_ret, math_max_ret2) + 0.5;
            local math_floor_ret8 = math.floor(v211);

            if math_floor_ret8 <= 0 or (not math_floor_ret7 or math_floor_ret6 - math_floor_ret8 + math_floor_ret4 > math_floor_ret7) then
                Frame3.ClipsDescendants = false;
                Frame3.Position = UDim2.new(0, -math_floor_ret8, 0, 0);
                Frame3.Size = UDim2.new(1, 0, 1, 0);
                Frame2.Position = UDim2.new(0, 0, 0, 0);

                return;
            end;

            local v212 = math_floor_ret6 - math_floor_ret8 - 2;
            Frame3.ClipsDescendants = true;
            Frame3.Position = UDim2.new(0, v212 - math_floor_ret5, 0, 0);
            Frame3.Size = UDim2.new(0, math.max(0, math_floor_ret7 - v212), 1, 0);
            Frame2.Position = UDim2.new(0, math_floor_ret5 - math_floor_ret6 + 2, 0, 0);
        end;

        local u213 = {};

        local function moved() -- Line: 1106
            -- upvalues: keepClear (copy)
            pcall(keepClear, 0);
        end;

        local PropertyChangedSignal = Frame:GetPropertyChangedSignal("Position");
        table.insert(u213, PropertyChangedSignal:Connect(moved));
        local RightMenus = ScreenGui:FindFirstChild("RightMenus");
        local v214;

        if RightMenus then
            v214 = RightMenus:FindFirstChild("Children");
        else
            v214 = RightMenus;
        end;

        if not (v214 and (RightMenus:IsA("GuiObject") and v214:IsA("GuiObject"))) then
            v214 = nil;
        end;

        if v214 then
            for _, child in ipairs(v214:GetChildren()) do
                if child:IsA("GuiObject") then
                    local PropertyChangedSignal2 = child:GetPropertyChangedSignal("Position");
                    table.insert(u213, PropertyChangedSignal2:Connect(moved));
                end;
            end;
        end;

        local u215 = false;
        local u216 = nil;
        local u217 = 0;
        local u224 = game:GetService("RunService").RenderStepped:Connect(function(p218) -- Line: 1132
            -- upvalues: u215 (ref), Frame (copy), u216 (ref), keepClear (copy), u24 (ref), u172 (ref), Camera (copy), Position (copy), u31 (ref), aimAtSubject (copy), u217 (ref), scan (copy), keepInStep (copy), u36 (copy), u62 (ref), u67 (copy)
            if u215 then
                return;
            end;

            if not Frame.Parent then
                return;
            end;

            local os_clock_ret3 = os.clock();
            u216 = u216 or os_clock_ret3;
            local v219 = os_clock_ret3 - u216;
            pcall(keepClear, p218);
            local v220 = math.clamp(v219 / (u24 + 0.5), 0, 1) * 8 + -4;
            local v221 = CFrame.Angles(0, math.rad(v220), 0):VectorToWorldSpace(u172.Dir);
            local v222 = u172;
            Camera.CFrame = CFrame.lookAt(Position + (v221 or v222.Dir) * (v222.Distance * 0.8191520442889918) + Vector3.new(0, v222.Distance * 0.573576436351046, 0), Position);

            if u31 then
                pcall(aimAtSubject, v219, p218);
            end;

            if os_clock_ret3 - u217 >= 0.25 then
                u217 = os_clock_ret3;
                pcall(scan, 150);
            end;

            pcall(keepInStep, os_clock_ret3, p218);
            u36.Frames = u36.Frames + 1;
            local v223 = os.clock() - os_clock_ret3;
            u36.StepSeconds = u36.StepSeconds + v223;

            if u36.WorstStep < v223 then
                u36.WorstStep = v223;
            end;

            u36.Parts = u62;
            u36.Moving = #u67;
        end);
        Frame.Destroying:Connect(function() -- Line: 1163
            -- upvalues: u215 (ref), u224 (ref), u213 (copy), u30 (ref), u2 (ref), u33 (ref)
            u215 = true;

            if u224 then
                u224:Disconnect();
            end;

            for _, v in ipairs(u213) do
                v:Disconnect();
            end;

            if u30 and u2[u30] == u33 then
                u2[u30] = nil;
            end;
        end);
        local v225 = os.clock() - os_clock_ret;
        u36.Parts = u62;
        u36.Moving = #u67;
        u36.CopySeconds = v225;
        u1.LastStats = u36;
        local PopupStack = require(game.ReplicatedStorage.Gui.PopupStack);

        if u33.Cancelled then
            Frame:Destroy();

            return;
        end;

        u33.Popup = Frame;
        PopupStack.Push(Frame, u24, false, true, u34);
    end);
end;

return u1;