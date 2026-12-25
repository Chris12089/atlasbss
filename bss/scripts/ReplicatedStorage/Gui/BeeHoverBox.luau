-- Decompiled with Potassium's decompiler.

local u1 = {};
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local TextService = game:GetService("TextService");
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local Translate = require(game.ReplicatedStorage.Translate);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local BeeStats = require(game.ReplicatedStorage.BeeStats);
local Color3_fromRGB_ret = Color3.fromRGB(18, 17, 10);
local Color3_fromRGB_ret2 = Color3.fromRGB(11, 10, 6);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 232, 93);
local Color3_fromRGB_ret4 = Color3.fromRGB(97, 88, 51);
local Color3_fromRGB_ret5 = Color3.fromRGB(27, 42, 53);
local Color3_fromRGB_ret6 = Color3.fromRGB(67, 255, 87);
local Color3_fromRGB_ret7 = Color3.fromRGB(39, 99, 57);
local Color3_fromRGB_ret8 = Color3.fromRGB(67, 255, 87);
local Color3_fromRGB_ret9 = Color3.fromRGB(177, 138, 106);
local Color3_fromRGB_ret10 = Color3.fromRGB(70, 64, 55);
local Color3_fromRGB_ret11 = Color3.fromRGB(255, 244, 222);
local Color3_fromRGB_ret12 = Color3.fromRGB(52, 62, 72);
local Color3_fromRGB_ret13 = Color3.fromRGB(230, 235, 238);
local Highway = Enum.Font.Highway;
local Code = Enum.Font.Code;
local RobotoMono = Enum.Font.RobotoMono;
local SourceSans = Enum.Font.SourceSans;
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = false;
local u7 = false;
local u8 = nil;
local u9 = nil;
local u10 = {};
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;

local function px(p11) -- Line: 170
    -- upvalues: ScreenInfo (copy)
    local v12 = p11 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret = math.floor(v12);

    return math.max(1, math_floor_ret);
end;

local function textPx(p13) -- Line: 175
    -- upvalues: ScreenInfo (copy)
    local v14 = p13 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret = math.floor(v14);

    return math.max(9, math_floor_ret);
end;

local function measure(p15, p16, p17) -- Line: 180
    -- upvalues: TextService (copy)
    local X = TextService:GetTextSize(p15, p16, p17, Vector2.new(100000, 100000)).X;

    return math.ceil(X);
end;

local function warnOnce(p18) -- Line: 185
    -- upvalues: u10 (copy)
    if u10[p18] then
        return;
    end;

    u10[p18] = true;
    warn(p18);
end;

local function getGui() -- Line: 192
    -- upvalues: u2 (ref), Players (copy)
    if u2 and u2.Parent then
        return u2;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    if not LocalPlayer then
        return nil;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "BeeHoverBox";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;
    pcall(function() -- Line: 204
        -- upvalues: ScreenGui (copy)
        ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
    end);
    ScreenGui.DisplayOrder = 5;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Parent = LocalPlayer;
    u2 = ScreenGui;

    return ScreenGui;
end;

local function readBee(p19, p20) -- Line: 221
    -- upvalues: ClientStatCache (copy), BeeStats (copy), Translate (copy), Color3_fromRGB_ret13 (copy)
    local v21 = ClientStatCache:Get({ "Honeycomb", "x" .. p19, "y" .. p20 });

    if type(v21) ~= "table" or not v21.Type then
        return nil;
    end;

    local v22 = {};
    local v23;

    if v21.Traits then
        v23 = BeeStats.HasTrait(v21, "Gifted");
    else
        v23 = false;
    end;

    local string_format = string.format;
    local v24 = tostring(v21.Type);
    local v25 = tonumber(v21.Lvl) or 1;
    v22.Name = Translate(string_format(v23 and "⭐ %s Bee (Lvl %d)" or "%s Bee (Lvl %d)", v24, (math.floor(v25))));

    if v21.Mutas then
        local BeeMutations = require(game.ReplicatedStorage.BeeStats.BeeMutations);

        for i, v in pairs(v21.Mutas) do
            local v26 = BeeMutations.Description(i, v);

            if v26 then
                v22.Mutation = Translate(v26);
            end;

            break;
        end;
    end;

    local Beequip = BeeStats.GetBeequip(v21);

    if Beequip then
        local TypeDef = Beequip:GetTypeDef();
        v22.Beequip = Translate(Beequip:GetDisplayName());
        v22.BeequipIcon = TypeDef and TypeDef.Icon or "";
    end;

    local v27 = require(game.ReplicatedStorage.BeeTypes):Get(v21.Type);
    v22.Color = v27 and v27.ColorType3 or Color3_fromRGB_ret13;
    v22.Key = table.concat({
        v22.Name,
        v22.Mutation or "",
        v22.Beequip or "",
        v22.BeequipIcon or ""
    }, "|");

    return v22;
end;

local function makePanel(p28) -- Line: 270
    -- upvalues: ScreenInfo (copy), Highway (copy), TextService (copy), Code (copy), RobotoMono (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret6 (copy), SourceSans (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy)
    local v29 = 2 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret = math.floor(v29);
    local math_max_ret = math.max(1, math_floor_ret);
    local v30 = 21 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret2 = math.floor(v30);
    local math_max_ret2 = math.max(9, math_floor_ret2);
    local v31 = 18 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret3 = math.floor(v31);
    local math_max_ret3 = math.max(9, math_floor_ret3);
    local v32 = 15 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret4 = math.floor(v32);
    local math_max_ret4 = math.max(9, math_floor_ret4);
    local v33 = 6 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret5 = math.floor(v33);
    local math_max_ret5 = math.max(1, math_floor_ret5);
    local v34 = 5 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret6 = math.floor(v34);
    local math_max_ret6 = math.max(1, math_floor_ret6);
    local v35 = 28 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret7 = math.floor(v35);
    local math_max_ret7 = math.max(1, math_floor_ret7);
    local v36 = 28 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret8 = math.floor(v36);
    local math_max_ret8 = math.max(1, math_floor_ret8);
    local v37 = 4 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret9 = math.floor(v37);
    local v38 = math.max(1, math_floor_ret9) + math_max_ret8;
    local v39 = 7 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret10 = math.floor(v39);
    local v40 = v38 + math.max(1, math_floor_ret10);
    local v41 = 150 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret11 = math.floor(v41);
    local math_max_ret9 = math.max(1, math_floor_ret11);
    local X = TextService:GetTextSize(p28.Name, math_max_ret2, Highway, Vector2.new(100000, 100000)).X;
    local math_ceil_ret = math.ceil(X);
    local v42 = 10 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret12 = math.floor(v42);
    local v43 = math_ceil_ret + math.max(1, math_floor_ret12) * 2;
    local math_max_ret10 = math.max(math_max_ret9, v43);

    if p28.Mutation then
        local X2 = TextService:GetTextSize(p28.Mutation, math_max_ret3, Code, Vector2.new(100000, 100000)).X;
        local v44 = math_max_ret7 + math.ceil(X2);
        local v45 = 9 * ScreenInfo.GetTileScale() + 0.5;
        local math_floor_ret13 = math.floor(v45);
        local v46 = v44 + math.max(1, math_floor_ret13) * 2 + math_max_ret5 * 2;
        math_max_ret10 = math.max(math_max_ret10, v46);
    end;

    if p28.Beequip then
        local X2 = TextService:GetTextSize(p28.Beequip, math_max_ret4, RobotoMono, Vector2.new(100000, 100000)).X;
        local v47 = v40 + math.ceil(X2);
        local v48 = 9 * ScreenInfo.GetTileScale() + 0.5;
        local math_floor_ret13 = math.floor(v48);
        local v49 = v47 + math.max(1, math_floor_ret13) + math_max_ret5 * 2;
        math_max_ret10 = math.max(math_max_ret10, v49);
    end;

    local v50 = math_max_ret10 + math_max_ret10 % 2;
    local Frame = Instance.new("Frame");
    Frame.Name = "BeeHoverBox";
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.BorderColor3 = Color3_fromRGB_ret2;
    Frame.BorderSizePixel = math_max_ret;
    local UIScale = Instance.new("UIScale");
    UIScale.Name = "Scale";
    UIScale.Parent = Frame;
    local v51 = 28 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret13 = math.floor(v51);
    local math_max_ret11 = math.max(1, math_floor_ret13);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Name";
    TextLabel.AutoLocalize = false;
    TextLabel.BackgroundColor3 = Color3_fromRGB_ret3;
    TextLabel.BorderColor3 = Color3_fromRGB_ret4;
    TextLabel.BorderSizePixel = math_max_ret;
    TextLabel.Size = UDim2.new(1, 0, 0, math_max_ret11);
    TextLabel.Font = Highway;
    TextLabel.TextSize = math_max_ret2;
    TextLabel.TextColor3 = Color3_fromRGB_ret5;
    TextLabel.Text = p28.Name;
    TextLabel.ZIndex = 2;
    TextLabel.Parent = Frame;
    local v52 = math_max_ret11 + math_max_ret + math_max_ret5;
    local v53 = 0;

    if p28.Mutation then
        local v54 = 24 * ScreenInfo.GetTileScale() + 0.5;
        local math_floor_ret14 = math.floor(v54);
        local math_max_ret12 = math.max(1, math_floor_ret14);
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Mutation";
        Frame2.BackgroundColor3 = Color3_fromRGB_ret7;
        Frame2.BorderSizePixel = 0;
        Frame2.Position = UDim2.new(0, math_max_ret5, 0, v52);
        Frame2.Size = UDim2.new(1, -math_max_ret5 * 2, 0, math_max_ret12);
        Frame2.Parent = Frame;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Sign";
        TextLabel2.AutoLocalize = false;
        TextLabel2.BackgroundColor3 = Color3_fromRGB_ret6;
        TextLabel2.BorderSizePixel = 0;
        TextLabel2.Size = UDim2.new(0, math_max_ret7, 1, 0);
        TextLabel2.Font = SourceSans;
        local v55 = 15 * ScreenInfo.GetTileScale() + 0.5;
        local math_floor_ret15 = math.floor(v55);
        TextLabel2.TextSize = math.max(9, math_floor_ret15);
        TextLabel2.TextColor3 = Color3.new(0, 0, 0);
        TextLabel2.Text = "☢️";
        TextLabel2.Parent = Frame2;
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Text";
        TextLabel3.AutoLocalize = false;
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.Position = UDim2.new(0, math_max_ret7, 0, 0);
        TextLabel3.Size = UDim2.new(1, -math_max_ret7, 1, 0);
        TextLabel3.Font = Code;
        TextLabel3.TextSize = math_max_ret3;
        TextLabel3.TextColor3 = Color3_fromRGB_ret8;
        TextLabel3.Text = p28.Mutation;
        TextLabel3.Parent = Frame2;
        v52 = v52 + math_max_ret12 + math_max_ret6;
        v53 = v53 + 1;
    end;

    if p28.Beequip then
        local v56 = 34 * ScreenInfo.GetTileScale() + 0.5;
        local math_floor_ret14 = math.floor(v56);
        local math_max_ret12 = math.max(1, math_floor_ret14);
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Beequip";
        Frame2.BackgroundColor3 = Color3.new(1, 1, 1);
        Frame2.BorderSizePixel = 0;
        Frame2.Position = UDim2.new(0, math_max_ret5, 0, v52);
        Frame2.Size = UDim2.new(1, -math_max_ret5 * 2, 0, math_max_ret12);
        Frame2.Parent = Frame;
        local UICorner = Instance.new("UICorner");
        local UDim_new = UDim.new;
        local v57 = 8 * ScreenInfo.GetTileScale() + 0.5;
        local math_floor_ret15 = math.floor(v57);
        UICorner.CornerRadius = UDim_new(0, (math.max(1, math_floor_ret15)));
        UICorner.Parent = Frame2;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Color = ColorSequence.new(Color3_fromRGB_ret9, Color3_fromRGB_ret10);
        UIGradient.Rotation = 90;
        UIGradient.Parent = Frame2;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Icon";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.AnchorPoint = Vector2.new(0, 0.5);
        local UDim2_new = UDim2.new;
        local v58 = 4 * ScreenInfo.GetTileScale() + 0.5;
        local math_floor_ret16 = math.floor(v58);
        ImageLabel.Position = UDim2_new(0, math.max(1, math_floor_ret16), 0.5, 0);
        ImageLabel.Size = UDim2.fromOffset(math_max_ret8, math_max_ret8);
        ImageLabel.ScaleType = Enum.ScaleType.Fit;
        ImageLabel.Image = p28.BeequipIcon;
        ImageLabel.Parent = Frame2;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Text";
        TextLabel2.AutoLocalize = false;
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.Position = UDim2.new(0, v40, 0, 0);
        local UDim2_new2 = UDim2.new;
        local v59 = 9 * ScreenInfo.GetTileScale() + 0.5;
        local math_floor_ret17 = math.floor(v59);
        TextLabel2.Size = UDim2_new2(1, -v40 - math.max(1, math_floor_ret17), 1, 0);
        TextLabel2.Font = RobotoMono;
        TextLabel2.TextSize = math_max_ret4;
        TextLabel2.TextColor3 = Color3_fromRGB_ret11;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.Text = p28.Beequip;
        TextLabel2.Parent = Frame2;
        v52 = v52 + math_max_ret12 + math_max_ret6;
        v53 = v53 + 1;
    end;

    if v53 > 0 then
        math_max_ret11 = v52 - math_max_ret6 + math_max_ret5;
    end;

    local v60 = math_max_ret11 + math_max_ret11 % 2;
    Frame.Size = UDim2.fromOffset(v50, v60);

    return {
        Obj = Frame,
        Width = v50 + math_max_ret * 2,
        Height = v60 + math_max_ret * 2
    };
end;

local function project(p61) -- Line: 434
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v62 = {};

    for _, v in ipairs(p61) do
        local v63 = workspace_CurrentCamera:WorldToViewportPoint(v);

        if v63.Z > 0 then
            table.insert(v62, Vector2.new(v63.X, v63.Y));
        end;
    end;

    return v62;
end;

local function isCovered(u64) -- Line: 453
    -- upvalues: getGui (copy), GuiService (copy), ScreenInfo (copy)
    local v65 = getGui();
    local u66;

    if v65 then
        u66 = v65.Parent;
    else
        u66 = v65;
    end;

    if not u66 then
        return false;
    end;

    local GuiInset = GuiService:GetGuiInset();
    local success, result = pcall(function() -- Line: 464
        -- upvalues: u66 (copy), u64 (copy), GuiInset (copy)
        return u66:GetGuiObjectsAtPosition(u64.X - GuiInset.X, u64.Y - GuiInset.Y);
    end);

    if not success then
        return false;
    end;

    for _, v in ipairs(result) do
        if v.Visible and not v:IsDescendantOf(v65) then
            local AbsoluteSize = v.AbsoluteSize;
            local X = AbsoluteSize.X;
            local v67 = 150 * ScreenInfo.GetTileScale() + 0.5;
            local math_floor_ret = math.floor(v67);

            if math.max(1, math_floor_ret) <= X then
                local Y = AbsoluteSize.Y;
                local v68 = 150 * ScreenInfo.GetTileScale() + 0.5;
                local math_floor_ret2 = math.floor(v68);

                if math.max(1, math_floor_ret2) <= Y then
                    local v69 = v.BackgroundTransparency < 0.5;

                    if not v69 and (v:IsA("ImageLabel") or v:IsA("ImageButton")) then
                        if v.Image == "" then
                            v69 = false;
                        else
                            v69 = v.ImageTransparency < 0.5;
                        end;
                    end;

                    if v69 then
                        return true;
                    end;
                end;
            end;
        end;
    end;

    return false;
end;

local u70 = nil;

local function getCombos() -- Line: 490
    -- upvalues: u70 (ref)
    if u70 == nil then
        local success, result = pcall(function() -- Line: 493
            return require(game.ReplicatedStorage.HiveComboBorders);
        end);
        u70 = success and result and result or false;
    end;

    return u70 or nil;
end;

local function getComboPlace() -- Line: 504
    -- upvalues: u70 (ref)
    if u70 == nil then
        local success, result = pcall(function() -- Line: 493
            return require(game.ReplicatedStorage.HiveComboBorders);
        end);
        u70 = success and result and result or false;
    end;

    local v71 = u70 or nil;

    if not (v71 and v71.GetBoxPlace) then
        return nil;
    end;

    local success, result = pcall(v71.GetBoxPlace);

    if success then
        return result;
    end;

    return nil;
end;

local function setCompanion(p72) -- Line: 520
    -- upvalues: u70 (ref)
    if u70 == nil then
        local success, result = pcall(function() -- Line: 493
            return require(game.ReplicatedStorage.HiveComboBorders);
        end);
        u70 = success and result and result or false;
    end;

    local v73 = u70 or nil;

    if v73 and v73.SetBoxCompanion then
        pcall(v73.SetBoxCompanion, p72);
    end;
end;

local function boxIsClear(p74, p75, p76) -- Line: 533
    -- upvalues: u70 (ref)
    if u70 == nil then
        local success, result = pcall(function() -- Line: 493
            return require(game.ReplicatedStorage.HiveComboBorders);
        end);
        u70 = success and result and result or false;
    end;

    local v77 = u70 or nil;

    if not (v77 and v77.BoxIsClear) then
        return true;
    end;

    local success, result = pcall(v77.BoxIsClear, p74, p75, p76);

    return not success or result ~= false;
end;

local function lineIsClear(p78, p79) -- Line: 548
    -- upvalues: u70 (ref)
    if u70 == nil then
        local success, result = pcall(function() -- Line: 493
            return require(game.ReplicatedStorage.HiveComboBorders);
        end);
        u70 = success and result and result or false;
    end;

    local v80 = u70 or nil;

    if not (v80 and v80.LineIsClear) then
        return true;
    end;

    local success, result = pcall(v80.LineIsClear, p78, p79);

    return not success or result ~= false;
end;

local function isComboComing(u81) -- Line: 562
    -- upvalues: u70 (ref)
    local success, result = pcall(function() -- Line: 566
        -- upvalues: u70 (ref), u81 (copy)
        if u70 == nil then
            local success, result = pcall(function() -- Line: 493
                return require(game.ReplicatedStorage.HiveComboBorders);
            end);
            u70 = success and result and result or false;
        end;

        local v82 = u70 or nil;

        if not (v82 and v82.GetComboAt) then
            return false;
        end;

        local _, v83 = v82.GetComboAt(u81.X, u81.Y);

        if v83 and v83.Name then
            return require(game.ReplicatedStorage.HiveCombos).Get(v83.Name) ~= nil;
        end;

        return false;
    end);

    if success then
        success = result == true;
    end;

    return success;
end;

local function findPlace() -- Line: 579
    -- upvalues: u3 (ref), u70 (ref), ScreenInfo (copy), project (copy), isCovered (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (workspace_CurrentCamera and u3) then
        return nil;
    end;

    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local v84 = workspace_CurrentCamera:WorldToViewportPoint(u3.SlotPoint);

    if v84.Z <= 0 then
        return nil;
    end;

    local Vector2_new_ret = Vector2.new(v84.X, v84.Y);

    if u70 == nil then
        local success, result = pcall(function() -- Line: 493
            return require(game.ReplicatedStorage.HiveComboBorders);
        end);
        u70 = success and result and result or false;
    end;

    local v85 = u70 or nil;
    local v86;

    if v85 and v85.GetBoxPlace then
        local v87;
        v87, v86 = pcall(v85.GetBoxPlace);

        if not v87 then
            v86 = nil;
        end;
    else
        v86 = nil;
    end;

    if v86 and v86.Beside then
        return v86.Beside, nil, v86.Side, nil;
    end;

    local Width = u3.Width;
    local Height = u3.Height;
    local v88 = 18 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret = math.floor(v88);
    local math_max_ret = math.max(1, math_floor_ret);
    local v89 = 8 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret2 = math.floor(v89);
    local math_max_ret2 = math.max(1, math_floor_ret2);
    local v90 = project(u3.Edges);

    if #v90 == 0 then
        return nil;
    end;

    local u91 = (1 / 0);
    local u92 = (-1 / 0);

    for _, v in ipairs(v90) do
        u91 = math.min(u91, v.X);
        u92 = math.max(u92, v.X);
    end;

    local function xFor(p93) -- Line: 618
        -- upvalues: u91 (ref), math_max_ret (copy), Width (copy), u92 (ref)
        if p93 < 0 then
            return u91 - math_max_ret - Width / 2;
        end;

        return u92 + math_max_ret + Width / 2;
    end;

    local function onScreenX(p94) -- Line: 625
        -- upvalues: math_max_ret2 (copy), Width (copy), ViewportSize (copy)
        local math_max_ret3 = math.max(math_max_ret2 + Width / 2, ViewportSize.X - math_max_ret2 - Width / 2);

        return math.clamp(p94, math_max_ret2 + Width / 2, math_max_ret3);
    end;

    local function fits(p95) -- Line: 629
        -- upvalues: u91 (ref), math_max_ret (copy), Width (copy), u92 (ref), math_max_ret2 (copy), ViewportSize (copy)
        local v96;

        if p95 < 0 then
            v96 = u91 - math_max_ret - Width / 2;
        else
            v96 = u92 + math_max_ret + Width / 2;
        end;

        local v97;

        if math_max_ret2 <= v96 - Width / 2 then
            v97 = v96 + Width / 2 <= ViewportSize.X - math_max_ret2;
        else
            v97 = false;
        end;

        return v97;
    end;

    local v98 = ViewportSize.Y * 0.1 + Height / 2;
    local Y = Vector2_new_ret.Y;
    local math_max_ret3 = math.max(v98, ViewportSize.Y - math_max_ret2 - Height / 2);
    local math_clamp_ret = math.clamp(Y, v98, math_max_ret3);
    local v99 = 8 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret3 = math.floor(v99);
    local math_max_ret4 = math.max(1, math_floor_ret3);
    local math_min_ret = math.min(math_max_ret4, Height / 2);

    local function placeOn(p100) -- Line: 639
        -- upvalues: u91 (ref), math_max_ret (copy), Width (copy), u92 (ref), math_max_ret2 (copy), ViewportSize (copy), math_clamp_ret (copy), Height (copy), u70 (ref), Vector2_new_ret (copy), math_min_ret (copy)
        local Vector2_new = Vector2.new;
        local v101;

        if p100 < 0 then
            v101 = u91 - math_max_ret - Width / 2;
        else
            v101 = u92 + math_max_ret + Width / 2;
        end;

        local math_max_ret5 = math.max(math_max_ret2 + Width / 2, ViewportSize.X - math_max_ret2 - Width / 2);
        local v102 = Vector2_new(math.clamp(v101, math_max_ret2 + Width / 2, math_max_ret5), math_clamp_ret);
        local v103 = Width;
        local v104 = Height;

        if u70 == nil then
            local success, result = pcall(function() -- Line: 493
                return require(game.ReplicatedStorage.HiveComboBorders);
            end);
            u70 = success and result and result or false;
        end;

        local v105 = u70 or nil;
        local v106;

        if v105 and v105.BoxIsClear then
            local success, result = pcall(v105.BoxIsClear, v102, v103, v104);
            v106 = not success or result ~= false;
        else
            v106 = true;
        end;

        if not v106 then
            return nil;
        end;

        local Vector2_new_ret2 = Vector2.new(v102.X - p100 * Width / 2, (math.clamp(Vector2_new_ret.Y, math_clamp_ret - Height / 2 + math_min_ret, math_clamp_ret + Height / 2 - math_min_ret)));
        local v107 = Vector2_new_ret;

        if u70 == nil then
            local success, result = pcall(function() -- Line: 493
                return require(game.ReplicatedStorage.HiveComboBorders);
            end);
            u70 = success and result and result or false;
        end;

        local v108 = u70 or nil;
        local v109;

        if v108 and v108.LineIsClear then
            local success, result = pcall(v108.LineIsClear, Vector2_new_ret2, v107);
            v109 = not success or result ~= false;
        else
            v109 = true;
        end;

        if v109 then
            return v102, Vector2_new_ret2;
        end;

        return nil;
    end;

    local Side = u3.Side;

    if not Side then
        Side = Vector2_new_ret.X <= (u91 + u92) / 2 and -1 or 1;
        local v110;

        if -Side < 0 then
            v110 = u91 - math_max_ret - Width / 2;
        else
            v110 = u92 + math_max_ret + Width / 2;
        end;

        local v111;

        if math_max_ret2 <= v110 - Width / 2 then
            v111 = v110 + Width / 2 <= ViewportSize.X - math_max_ret2;
        else
            v111 = false;
        end;

        if v111 then
            local v112;

            if Side < 0 then
                v112 = u91 - math_max_ret - Width / 2;
            else
                v112 = u92 + math_max_ret + Width / 2;
            end;

            if isCovered(Vector2.new(v112, math_clamp_ret)) then
                local v113;

                if -Side < 0 then
                    v113 = u91 - math_max_ret - Width / 2;
                else
                    v113 = u92 + math_max_ret + Width / 2;
                end;

                if not isCovered(Vector2.new(v113, math_clamp_ret)) then
                    Side = -Side;
                end;
            end;
        end;
    end;

    local v114;

    if Side < 0 then
        v114 = u91 - math_max_ret - Width / 2;
    else
        v114 = u92 + math_max_ret + Width / 2;
    end;

    local v115;

    if math_max_ret2 <= v114 - Width / 2 then
        v115 = v114 + Width / 2 <= ViewportSize.X - math_max_ret2;
    else
        v115 = false;
    end;

    if not v115 then
        local v116;

        if -Side < 0 then
            v116 = u91 - math_max_ret - Width / 2;
        else
            v116 = u92 + math_max_ret + Width / 2;
        end;

        local v117;

        if math_max_ret2 <= v116 - Width / 2 then
            v117 = v116 + Width / 2 <= ViewportSize.X - math_max_ret2;
        else
            v117 = false;
        end;

        if v117 then
            Side = -Side;
        else
            Side = u91 - math_max_ret2 >= ViewportSize.X - math_max_ret2 - u92 and -1 or 1;
        end;
    end;

    local v118, v119 = placeOn(Side);

    if not v118 then
        local v120;

        if -Side < 0 then
            v120 = u91 - math_max_ret - Width / 2;
        else
            v120 = u92 + math_max_ret + Width / 2;
        end;

        local v121;

        if math_max_ret2 <= v120 - Width / 2 then
            v121 = v120 + Width / 2 <= ViewportSize.X - math_max_ret2;
        else
            v121 = false;
        end;

        if v121 then
            v118, v119 = placeOn(-Side);

            if v118 then
                Side = -Side;
            end;
        end;
    end;

    u3.Side = Side;

    if v118 then
        return v118, Vector2_new_ret, Side, v119;
    end;

    return nil;
end;

local function placeLine(p122, p123) -- Line: 693
    -- upvalues: u3 (ref), ScreenInfo (copy)
    local v124 = p123 - p122;
    local Magnitude = v124.Magnitude;
    local Line = u3.Line;
    local UDim2_fromOffset = UDim2.fromOffset;
    local v125 = 3 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret = math.floor(v125);
    Line.Size = UDim2_fromOffset(Magnitude, (math.max(1, math_floor_ret)));
    u3.Line.Position = UDim2.fromOffset((p122.X + p123.X) / 2, (p122.Y + p123.Y) / 2);
    local Line2 = u3.Line;
    local math_atan2_ret = math.atan2(v124.Y, v124.X);
    Line2.Rotation = math.deg(math_atan2_ret);
    u3.Line.Visible = Magnitude > 1;

    if u3.Dot then
        u3.Dot.Position = UDim2.fromOffset(p123.X, p123.Y);
        u3.Dot.Visible = true;
    end;
end;

local function stepPlace() -- Line: 713
    -- upvalues: u3 (ref), findPlace (copy), u4 (ref), placeLine (copy)
    if not u3 then
        return;
    end;

    local v126, v127, _, v128 = findPlace();

    if not v126 then
        u3.Panel.Visible = false;
        u3.Line.Visible = false;

        if u3.Dot then
            u3.Dot.Visible = false;
        end;

        return;
    end;

    local v129;

    if u4 and u4.Time > 0 then
        local v130 = (os.clock() - u4.Start) / u4.Time;
        v129 = math.clamp(v130, 0, 1);
    else
        v129 = 1;
    end;

    local v131 = 1 - (1 - v129) * (1 - v129);
    u3.Panel.Visible = true;

    if v129 < 1 then
        u3.Panel.Scale.Scale = v131 * 0.9 + 0.1;
        local v132 = u4.From:Lerp(v126, v131);
        u3.Panel.Position = UDim2.fromOffset(v132.X, v132.Y);
        u3.Line.Visible = false;

        if u3.Dot then
            u3.Dot.Visible = false;
        end;
    else
        u4 = nil;
        u3.Panel.Scale.Scale = 1;
        u3.Panel.Position = UDim2.fromOffset(math.floor(v126.X + 0.5), (math.floor(v126.Y + 0.5)));

        if v127 and v128 then
            placeLine(v128, v127);

            return;
        end;

        u3.Line.Visible = false;

        if u3.Dot then
            u3.Dot.Visible = false;
        end;
    end;
end;

local u133 = nil;
local u134 = false;

local function sameColor(p135, p136) -- Line: 775
    local v137;

    if math.floor(p135.R * 255 + 0.5) == math.floor(p136.R * 255 + 0.5) and math.floor(p135.G * 255 + 0.5) == math.floor(p136.G * 255 + 0.5) then
        v137 = math.floor(p135.B * 255 + 0.5) == math.floor(p136.B * 255 + 0.5);
    else
        v137 = false;
    end;

    return v137;
end;

local function restColor(p138) -- Line: 783
    return require(game.ReplicatedStorage.HCCellTypes):GetColor(p138);
end;

local function endPulse() -- Line: 790
    -- upvalues: u133 (ref), sameColor (copy), restColor (copy)
    local v139 = u133;
    u133 = nil;

    if not (v139 and v139.Last) then
        return;
    end;

    local Plate = v139.Plate;

    if not (Plate.Parent and (Plate.Material ~= Enum.Material.Neon and sameColor(Plate.Color, v139.Last))) then
        return;
    end;

    local success, result = pcall(restColor, v139.CellType.Value);
    Plate.Color = success and result and result or v139.Rest;
end;

local function stepPulse() -- Line: 808
    -- upvalues: u134 (ref), u3 (ref), UserInputService (copy), endPulse (copy), u133 (ref), sameColor (copy)
    if u134 then
        return;
    end;

    if not (u3 and (u3.Cell and (u3.Panel.Visible and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)))) then
        endPulse();

        return;
    end;

    if u133 and u133.Cell ~= u3.Cell then
        endPulse();
    end;

    if not u133 then
        local Backplate = u3.Cell:FindFirstChild("Backplate");
        local CellType = u3.Cell:FindFirstChild("CellType");

        if not (Backplate and (Backplate:IsA("BasePart") and CellType)) then
            return;
        end;

        u133 = {
            Cell = u3.Cell,
            Plate = Backplate,
            CellType = CellType
        };
    end;

    local Plate = u133.Plate;
    local Value = u133.CellType.Value;
    local Color = require(game.ReplicatedStorage.HCCellTypes):GetColor(Value);
    local v140 = Plate.Material == Enum.Material.Neon;

    if u133.Last then
        if v140 or not (sameColor(Plate.Color, u133.Last) or sameColor(Plate.Color, Color)) then
            u133.Last = nil;

            return;
        end;
    else
        if v140 or not sameColor(Plate.Color, Color) then
            return;
        end;

        u133.Start = os.clock();
    end;

    local v141 = (os.clock() - u133.Start) / 1 * 2 * 3.141592653589793;
    local v142 = (1 - math.cos(v141)) * 0.5;
    local Color3_new_ret = Color3.new(1, 1, 1);
    local v143;

    if 1 - math.min(Color.R, Color.G, Color.B) < 0.25 then
        Color3_new_ret = Color3.new(0, 0, 0);
        v143 = 0.1;
    else
        v143 = 0.25;
    end;

    Plate.Color = Color:Lerp(Color3_new_ret, v143 * v142);
    u133.Last = Plate.Color;
    u133.Rest = Color;
end;

function u1.Hide() -- Line: 868
    -- upvalues: u4 (ref), endPulse (copy), u5 (ref), u3 (ref), u70 (ref)
    u4 = nil;
    pcall(endPulse);

    if u5 then
        u5:Disconnect();
        u5 = nil;
    end;

    if u3 then
        if u70 == nil then
            local success, result = pcall(function() -- Line: 493
                return require(game.ReplicatedStorage.HiveComboBorders);
            end);
            u70 = success and result and result or false;
        end;

        local v144 = u70 or nil;

        if v144 and v144.SetBoxCompanion then
            pcall(v144.SetBoxCompanion, nil);
        end;

        u3.Panel:Destroy();
        u3.Line:Destroy();

        if u3.Dot then
            u3.Dot:Destroy();
        end;

        u3 = nil;
    end;
end;

local function show(p145, p146, p147, p148, p149) -- Line: 892
    -- upvalues: getGui (copy), u1 (copy), makePanel (copy), Color3_fromRGB_ret12 (copy), ScreenInfo (copy), u3 (ref), u70 (ref), u4 (ref), u5 (ref), RunService (copy), stepPlace (copy), u10 (copy), stepPulse (copy), u134 (ref), endPulse (copy)
    local v150 = getGui();

    if not v150 then
        return;
    end;

    u1.Hide();
    local v151 = makePanel(p148);
    v151.Obj.ZIndex = 3;
    v151.Obj.Visible = false;
    v151.Obj.Parent = v150;

    local function addEdge(p152) -- Line: 907
        -- upvalues: Color3_fromRGB_ret12 (ref), ScreenInfo (ref)
        local UIStroke = Instance.new("UIStroke");
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Color = Color3_fromRGB_ret12;
        local v153 = 1 * ScreenInfo.GetTileScale() + 0.5;
        local math_floor_ret = math.floor(v153);
        UIStroke.Thickness = math.max(1, math_floor_ret);
        UIStroke.Parent = p152;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Line";
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.BackgroundColor3 = p148.Color;
    Frame.BorderSizePixel = 0;
    Frame.Visible = false;
    Frame.ZIndex = 1;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Color = Color3_fromRGB_ret12;
    local v154 = 1 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret = math.floor(v154);
    UIStroke.Thickness = math.max(1, math_floor_ret);
    UIStroke.Parent = Frame;
    Frame.Parent = v150;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Dot";
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.BackgroundColor3 = p148.Color;
    Frame2.BorderSizePixel = 0;
    local UDim2_fromOffset = UDim2.fromOffset;
    local v155 = 9 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret2 = math.floor(v155);
    local math_max_ret = math.max(1, math_floor_ret2);
    local v156 = 9 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret3 = math.floor(v156);
    Frame2.Size = UDim2_fromOffset(math_max_ret, (math.max(1, math_floor_ret3)));
    Frame2.Visible = false;
    Frame2.ZIndex = 2;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.5, 0);
    UICorner.Parent = Frame2;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke2.Color = Color3_fromRGB_ret12;
    local v157 = 1 * ScreenInfo.GetTileScale() + 0.5;
    local math_floor_ret4 = math.floor(v157);
    UIStroke2.Thickness = math.max(1, math_floor_ret4);
    UIStroke2.Parent = Frame2;
    Frame2.Parent = v150;
    local Parent = p145.Parent;
    local v158;

    if Parent then
        v158 = Parent:FindFirstChild("C1,1");
    else
        v158 = Parent;
    end;

    local v159 = v158 and v158:IsA("PVInstance") and v158:GetPivot() or p145:GetPivot();
    local v160 = 3.74;
    local v161 = 1.185;
    local v162;

    if Parent then
        v162 = Parent:FindFirstChild("C2,1");
    else
        v162 = Parent;
    end;

    local v163;

    if v162 and v162:IsA("PVInstance") then
        v163 = v159:PointToObjectSpace(v162:GetPivot().Position).X;

        if v163 <= 0.5 then
            v163 = v160;
        end;
    else
        v163 = v160;
    end;

    if v158 and (v158:IsA("Model") and v158.PrimaryPart) then
        v161 = v158.PrimaryPart.Size.Z / 2;
    end;

    local v164 = v159.RightVector * (v163 * 0.6666666666666666);
    local v165 = {};

    if Parent then
        for _, child in ipairs(Parent:GetChildren()) do
            if child:IsA("PVInstance") then
                local Position = child:GetPivot().Position;
                table.insert(v165, Position - v164);
                table.insert(v165, Position + v164);
            end;
        end;
    end;

    u3 = {
        Side = nil,
        Id = p146 .. "," .. p147,
        Key = p148.Key,
        Panel = v151.Obj,
        Width = v151.Width,
        Height = v151.Height,
        Line = Frame,
        Dot = Frame2,
        SlotPoint = (p145:GetPivot() * CFrame.new(0, 0, v161)).Position,
        Edges = v165,
        Cell = p145
    };
    local v166 = {
        Width = v151.Width,
        Height = v151.Height
    };

    if u70 == nil then
        local success, result = pcall(function() -- Line: 493
            return require(game.ReplicatedStorage.HiveComboBorders);
        end);
        u70 = success and result and result or false;
    end;

    local v167 = u70 or nil;

    if v167 and v167.SetBoxCompanion then
        pcall(v167.SetBoxCompanion, v166);
    end;

    u4 = nil;

    if p149 then
        local u168 = 0.15;
        pcall(function() -- Line: 997
            -- upvalues: u168 (ref)
            u168 = require(game.ReplicatedStorage.HiveComboTuning).Get("BoxGrowTime");
        end);

        if type(u168) == "number" and u168 > 0 then
            u4 = {
                Start = os.clock(),
                From = p149,
                Time = u168
            };
        end;
    end;

    u5 = RunService.RenderStepped:Connect(function() -- Line: 1005
        -- upvalues: stepPlace (ref), u10 (ref), u1 (ref), stepPulse (ref), u134 (ref), endPulse (ref)
        local success, result = pcall(stepPlace);

        if success then
            local success2, result2 = pcall(stepPulse);

            if not success2 then
                u134 = true;
                local v169 = "BeeHoverBox could not pulse the slot: " .. tostring(result2);

                if not u10[v169] then
                    u10[v169] = true;
                    warn(v169);
                end;

                pcall(endPulse);
            end;

            return;
        end;

        local v170 = "BeeHoverBox could not place the box: " .. tostring(result);

        if not u10[v170] then
            u10[v170] = true;
            warn(v170);
        end;

        u1.Hide();
    end);
    stepPlace();
end;

local function slotUnderMouse(p171) -- Line: 1026
    -- upvalues: Players (copy), RaycastParams_new_ret (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return nil;
    end;

    local v172 = {};
    local Bees = workspace:FindFirstChild("Bees");

    if Bees then
        table.insert(v172, Bees);
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer and LocalPlayer.Character then
        table.insert(v172, LocalPlayer.Character);
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v172;
    local v173 = workspace_CurrentCamera:ViewportPointToRay(p171.X, p171.Y);
    local v174 = workspace:Raycast(v173.Origin, v173.Direction * 150, RaycastParams_new_ret);
    local PartToCellModel = require(game.ReplicatedStorage.HoneycombTools).PartToCellModel;

    if v174 then
        v174 = v174.Instance;
    end;

    return PartToCellModel(v174);
end;

local function look() -- Line: 1058
    -- upvalues: UserInputService (copy), u7 (ref), u70 (ref), slotUnderMouse (copy), readBee (copy), u8 (ref), u9 (ref), u1 (copy), u3 (ref), show (copy)
    local v175 = nil;
    local v176 = nil;
    local v177 = nil;
    local v178 = nil;
    local MouseLocation = UserInputService:GetMouseLocation();

    if UserInputService.MouseEnabled and not (u7 or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)) then
        if u70 == nil then
            local success, result = pcall(function() -- Line: 493
                return require(game.ReplicatedStorage.HiveComboBorders);
            end);
            u70 = success and result or false;
        end;

        local v179 = u70 or nil;
        local v180;

        if v179 and v179.BoxIsClear then
            local success, result = pcall(v179.BoxIsClear, MouseLocation, 0, 0);
            v180 = not success or result ~= false;
        else
            v180 = true;
        end;

        if v180 then
            v175 = slotUnderMouse(MouseLocation);
            local v181;

            if v175 then
                v181 = v175:FindFirstChild("CellX");
            else
                v181 = v175;
            end;

            local v182;

            if v175 then
                v182 = v175:FindFirstChild("CellY");
            else
                v182 = v175;
            end;

            if v181 and v182 then
                v176 = v181.Value;
                v177 = v182.Value;
                local u183 = nil;
                local u184 = nil;
                pcall(function() -- Line: 1084
                    -- upvalues: u183 (ref), u184 (ref)
                    local ActiveSlot, v185 = require(game.ReplicatedStorage.Gui.BeeInspector).GetActiveSlot();
                    u183 = ActiveSlot;
                    u184 = v185;
                end);

                if u183 ~= v176 or u184 ~= v177 then
                    v178 = readBee(v176, v177);
                end;
            end;
        end;
    end;

    if not v178 then
        u8 = nil;
        u9 = nil;
        u1.Hide();

        return;
    end;

    local v186 = v176 .. "," .. v177;

    if u8 ~= v186 then
        u8 = v186;
        u9 = nil;

        if not u3 then
            return;
        end;
    end;

    if u3 and (u3.Id == v186 and u3.Key == v178.Key) then
        return;
    end;

    if u3 then
        show(v175, v176, v177, v178, nil);

        return;
    end;

    local success, result = pcall(function() -- Line: 566
        -- upvalues: u70 (ref), MouseLocation (copy)
        if u70 == nil then
            local success, result = pcall(function() -- Line: 493
                return require(game.ReplicatedStorage.HiveComboBorders);
            end);
            u70 = success and result and result or false;
        end;

        local v187 = u70 or nil;

        if not (v187 and v187.GetComboAt) then
            return false;
        end;

        local _, v188 = v187.GetComboAt(MouseLocation.X, MouseLocation.Y);

        if v188 and v188.Name then
            return require(game.ReplicatedStorage.HiveCombos).Get(v188.Name) ~= nil;
        end;

        return false;
    end);

    if success and result == true then
        if u70 == nil then
            local success2, result2 = pcall(function() -- Line: 493
                return require(game.ReplicatedStorage.HiveComboBorders);
            end);
            u70 = success2 and result2 or false;
        end;

        local v189 = u70 or nil;
        local v190;

        if v189 and v189.GetBoxPlace then
            local v191;
            v191, v190 = pcall(v189.GetBoxPlace);

            if not v191 then
                v190 = nil;
            end;
        else
            v190 = nil;
        end;

        if not v190 then
            u9 = u9 or os.clock();

            if os.clock() - u9 < 0.3 then
                return;
            end;
        end;
    end;

    show(v175, v176, v177, v178, MouseLocation);
end;

function u1.Init() -- Line: 1132
    -- upvalues: u6 (ref), RunService (copy), look (copy), u10 (copy), u1 (copy), UserInputService (copy), u7 (ref)
    if u6 then
        return;
    end;

    u6 = true;
    local u192 = 0;
    RunService.Heartbeat:Connect(function(p193) -- Line: 1141
        -- upvalues: u192 (ref), look (ref), u10 (ref), u1 (ref)
        u192 = u192 + p193;

        if u192 < 0.1 then
            return;
        end;

        u192 = 0;
        local success, result = pcall(look);

        if not success then
            local v194 = "BeeHoverBox could not look under the mouse: " .. tostring(result);

            if not u10[v194] then
                u10[v194] = true;
                warn(v194);
            end;

            pcall(u1.Hide);
        end;
    end);
    UserInputService.InputChanged:Connect(function(p195, p196) -- Line: 1155
        -- upvalues: u7 (ref)
        if p195.UserInputType == Enum.UserInputType.MouseMovement then
            u7 = p196;
        end;
    end);
end;

return u1;