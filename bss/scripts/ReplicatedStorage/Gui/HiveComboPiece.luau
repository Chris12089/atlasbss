-- Decompiled with Potassium's decompiler.

local v1 = {};
local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
local HiveCombos = require(game.ReplicatedStorage.HiveCombos);
local BeeMutations = require(game.ReplicatedStorage.BeeStats.BeeMutations);
local Color3_fromRGB_ret = Color3.fromRGB(255, 176, 0);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 213, 9);
local Color3_fromRGB_ret3 = Color3.fromRGB(135, 114, 28);
local Color3_fromRGB_ret4 = Color3.fromRGB(25, 25, 25);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret6 = Color3.fromRGB(62, 64, 70);
local Color3_fromRGB_ret7 = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret8 = Color3.fromRGB(20, 20, 23);
local Color3_fromRGB_ret9 = Color3.fromRGB(243, 73, 45);
local Color3_fromRGB_ret10 = Color3.fromRGB(59, 142, 209);
local Color3_fromRGB_ret11 = Color3.fromRGB(255, 213, 9);
local Color3_fromRGB_ret12 = Color3.fromRGB(25, 25, 25);
local Color3_fromRGB_ret13 = Color3.fromRGB(255, 255, 255);
local u2 = { 90, 210, 330 };
local Color3_fromRGB_ret14 = Color3.fromRGB(58, 62, 68);
local Color3_fromRGB_ret15 = Color3.fromRGB(36, 39, 44);
local u3 = { {
        Angle = 30,
        Column = 1,
        Up = -1
    }, {
        Angle = 90,
        Column = 0,
        Up = -2
    }, {
        Angle = 150,
        Column = -1,
        Up = -1
    }, {
        Angle = 210,
        Column = -1,
        Up = 1
    }, {
        Angle = 270,
        Column = 0,
        Up = 2
    }, {
        Angle = 330,
        Column = 1,
        Up = 1
    } };

local function round(p4) -- Line: 152
    return math.floor(p4 + 0.5);
end;

local function setPlace(p5, p6, p7, p8, p9, p10) -- Line: 156
    p5.AnchorPoint = Vector2.new(0.5, 0.5);
    p5.Position = UDim2.fromScale(p7 / p6.Width, p8 / p6.Height);
    p5.Size = UDim2.fromScale(p9 / p6.Width, p10 / p6.Height);
end;

local function addHex(p11, p12, p13, p14, p15, p16) -- Line: 169
    -- upvalues: setPlace (copy)
    for i = 1, 3 do
        local Frame = Instance.new("Frame");
        Frame.Name = "Hex";
        Frame.BackgroundColor3 = p15;
        Frame.BorderSizePixel = 0;
        setPlace(Frame, p11, p12, p13, p14 / 2, p14 * 0.8660254037844386);
        Frame.Rotation = i * 60;
        Frame.ZIndex = p16;
        Frame.Parent = p11.Obj;
        local _ = i;
    end;
end;

local function addBorderBar(p17, p18, p19, p20, p21, p22, p23, p24) -- Line: 187
    -- upvalues: setPlace (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Border";
    Frame.BackgroundColor3 = p23;
    Frame.BorderSizePixel = 0;
    setPlace(Frame, p17, p18, p19, p20 + p21, p21);
    Frame.ZIndex = p24;
    local v25 = p22 % 360;
    Frame.Rotation = v25 == 0 and 180 or v25;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.5, 0);
    UICorner.Parent = Frame;
    Frame.Parent = p17.Obj;
end;

local function addRound(p26, p27, p28, p29, p30, p31) -- Line: 213
    -- upvalues: setPlace (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Round";
    Frame.BackgroundColor3 = p30;
    Frame.BorderSizePixel = 0;
    setPlace(Frame, p26, p27, p28, p29, p29);
    Frame.ZIndex = p31;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.5, 0);
    UICorner.Parent = Frame;
    Frame.Parent = p26.Obj;
end;

local function addMutationSign(p32, p33, p34, p35, p36) -- Line: 232
    -- upvalues: addRound (copy), Color3_fromRGB_ret12 (copy), u2 (copy), setPlace (copy)
    local v37 = p35 / 2;
    addRound(p32, p33, p34, p35, Color3_fromRGB_ret12, 10);
    addRound(p32, p33, p34, v37 * 0.2 * 2, p36, 11);
    local v38 = v37 * 0.32;
    local v39 = v37 * 0.86;
    local v40 = 2 * v39 * 0.10510423526567647;

    for _, v in ipairs(u2) do
        local v41 = v;

        for i = 1, 5 do
            local v42 = v41 - 30 + (i - 0.5) * 12;
            local math_rad_ret = math.rad(v42);
            local v43 = (v38 + v39) / 2;
            local Frame = Instance.new("Frame");
            Frame.Name = "Blade";
            Frame.BackgroundColor3 = p36;
            Frame.BorderSizePixel = 0;
            setPlace(Frame, p32, p33 + math.cos(math_rad_ret) * v43, p34 + math.sin(math_rad_ret) * v43, v39 - v38, v40);
            Frame.Rotation = v42;
            Frame.ZIndex = 11;
            Frame.Parent = p32.Obj;
            local _ = i;
        end;
    end;
end;

local function getFaceColor(p44) -- Line: 268
    -- upvalues: Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret8 (copy)
    if p44.PrecoloredFace then
        return Color3.new(1, 1, 1);
    end;

    if p44.ColorType == "Red" then
        return Color3_fromRGB_ret9;
    end;

    if p44.ColorType == "Blue" then
        return Color3_fromRGB_ret10;
    end;

    return Color3_fromRGB_ret8;
end;

local function mutationGroupColor(p45) -- Line: 280
    -- upvalues: BeeMutations (copy)
    local v46 = nil;
    local v47 = nil;

    for i, v in pairs(BeeMutations.GetMutationTypes()) do
        if v.Group == p45 and (v.Color and (not v46 or i < v46)) then
            v47 = v.Color;
            v46 = i;
        end;
    end;

    return v47;
end;

function v1.Make(p48, p49) -- Line: 304
    -- upvalues: HiveCombos (copy), BeeTypes (copy), mutationGroupColor (copy), Color3_fromRGB_ret13 (copy), Color3_fromRGB_ret6 (copy), addHex (copy), Color3_fromRGB_ret14 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret11 (copy), addMutationSign (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret15 (copy), u3 (copy), addBorderBar (copy)
    local v50 = (1 / 0);
    local u51 = (-1 / 0);
    local v52 = {};
    local v53 = {};
    local u54 = (1 / 0);
    local v55 = (-1 / 0);
    local v56 = p49 or {};

    for _, v in ipairs(p48.Slots) do
        local v57 = v[1];
        local SlotHeight = HiveCombos.GetSlotHeight(v[1], v[2]);
        table.insert(v52, {
            Column = v57,
            Up = SlotHeight,
            BeeType = v[3],
            Gifted = v.Gifted == true
        });
        v53[v57 .. "," .. SlotHeight] = true;
        u54 = math.min(u54, v57);
        v55 = math.max(v55, v57);
        v50 = math.min(v50, SlotHeight);
        u51 = math.max(u51, SlotHeight);
    end;

    local v58 = (v55 - u54) * 0.75 + 1;
    local v59 = ((u51 - v50) / 2 + 1) * 0.8660254037844386;
    local v60 = v56.MaxCell or 34;

    if v56.MaxWidth then
        v60 = math.min(v60, v56.MaxWidth / v58);
    end;

    if v56.MaxHeight then
        v60 = math.min(v60, v56.MaxHeight / v59);
    end;

    local math_floor_ret = math.floor(v60);
    local math_max_ret = math.max(8, math_floor_ret);

    while true do
        local math_floor_ret2 = math.floor(math_max_ret / 2 * 0.26 + 0.5);
        local math_max_ret2 = math.max(3, math_floor_ret2);
        local v61 = math.ceil(math_max_ret2 / 2) + 1;
        local v62 = math.ceil(v58 * math_max_ret) + v61 * 2;
        local v63 = math.ceil(v59 * math_max_ret) + v61 * 2;
        local v64;

        if v56.MaxWidth and v62 > v56.MaxWidth then
            v64 = false;
        else
            v64 = not v56.MaxHeight or v63 <= v56.MaxHeight;
        end;

        if v64 or math_max_ret <= 8 then
            local u65 = math_max_ret * 0.8660254037844386;
            local u66 = (v62 - v58 * math_max_ret) / 2;
            local u67 = (v63 - v59 * math_max_ret) / 2;

            local function getMiddle(p68) -- Line: 370
                -- upvalues: u66 (copy), math_max_ret (ref), u54 (ref), u67 (copy), u65 (copy), u51 (ref)
                return u66 + math_max_ret / 2 + (p68.Column - u54) * math_max_ret * 0.75, u67 + u65 / 2 + (u51 - p68.Up) * u65 / 2;
            end;

            local CanvasGroup = Instance.new("CanvasGroup");
            CanvasGroup.Name = "HiveComboPiece";
            CanvasGroup.BackgroundTransparency = 1;
            CanvasGroup.BorderSizePixel = 0;
            CanvasGroup.Size = UDim2.new(0, v62, 0, v63);
            local v69 = {
                Obj = CanvasGroup,
                Width = v62,
                Height = v63
            };
            local v70 = v56.Shadow == true;
            local RarityColors = BeeTypes.GetRarityColors();
            local v71 = p48.Mutation and (mutationGroupColor(p48.Mutation) or Color3_fromRGB_ret13);
            local v72;

            if type(v56.Dim) == "table" then
                v72 = v56.Dim or nil;
            else
                v72 = nil;
            end;

            for i, v in ipairs(v52) do
                local v73 = u66 + math_max_ret / 2 + (v.Column - u54) * math_max_ret * 0.75;
                local v74 = u67 + u65 / 2 + (u51 - v.Up) * u65 / 2;
                local u75;

                if v72 == nil then
                    u75 = false;
                else
                    u75 = v72[i] == true;
                end;

                local v76 = v56.Mark == i;

                local function shade(p77) -- Line: 398
                    -- upvalues: u75 (copy), Color3_fromRGB_ret6 (ref)
                    if u75 then
                        return p77:Lerp(Color3_fromRGB_ret6, 0.72);
                    end;

                    return p77;
                end;

                if v70 then
                    addHex(v69, v73, v74, math_max_ret + 1, Color3_fromRGB_ret14, 1);
                else
                    local v78 = Color3_fromRGB_ret;

                    if u75 then
                        v78 = v78:Lerp(Color3_fromRGB_ret6, 0.72);
                    end;

                    addHex(v69, v73, v74, math_max_ret + 1, v78, 1);
                    local v79 = BeeTypes:Get(v.BeeType);
                    local v80 = 0.84;
                    local v81;

                    if v76 then
                        addHex(v69, v73, v74, math_max_ret * v80, Color3_fromRGB_ret7, 2);
                        addHex(v69, v73, v74, math_max_ret * (v80 - 0.17), Color3_fromRGB_ret4, 3);
                        v81 = (v80 - 0.17 - 0.06) / v80;
                        v80 = v80 - 0.17 - 0.06;
                    else
                        v81 = 1;
                    end;

                    if v.Gifted then
                        local v82 = Color3_fromRGB_ret2;

                        if u75 then
                            v82 = v82:Lerp(Color3_fromRGB_ret6, 0.72);
                        end;

                        addHex(v69, v73, v74, math_max_ret * v80, v82, 4);
                        v80 = v80 - v81 * 0.15999999999999992;
                    end;

                    local v83 = v79 and RarityColors[v79.Rarity] or Color3_fromRGB_ret3;

                    if u75 then
                        v83 = v83:Lerp(Color3_fromRGB_ret6, 0.72);
                    end;

                    addHex(v69, v73, v74, math_max_ret * v80, v83, 5);
                    local math_floor_ret3 = math.floor(v73 + 0.5);
                    local math_floor_ret4 = math.floor(v74 + 0.5);

                    if v79 and v79.FaceOutline then
                        local math_floor_ret5 = math.floor(u65 * 0.74 * v81 + 0.5);
                        local ImageLabel = Instance.new("ImageLabel");
                        ImageLabel.Name = "Face";
                        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                        ImageLabel.BackgroundTransparency = 1;
                        ImageLabel.BorderSizePixel = 0;
                        ImageLabel.Image = v79.FaceOutline;
                        local v84;

                        if v79.PrecoloredFace then
                            v84 = Color3.new(1, 1, 1);
                        elseif v79.ColorType == "Red" then
                            v84 = Color3_fromRGB_ret9;
                        elseif v79.ColorType == "Blue" then
                            v84 = Color3_fromRGB_ret10;
                        else
                            v84 = Color3_fromRGB_ret8;
                        end;

                        ImageLabel.ImageColor3 = v84;

                        if u75 then
                            ImageLabel.ImageColor3 = ImageLabel.ImageColor3:Lerp(Color3_fromRGB_ret8, 0.5);
                        end;

                        ImageLabel.Position = UDim2.new(0, math_floor_ret3, 0, math_floor_ret4);
                        ImageLabel.Size = UDim2.new(0, math_floor_ret5, 0, math_floor_ret5);
                        ImageLabel.ZIndex = 6;
                        ImageLabel.Parent = CanvasGroup;
                    end;

                    if v.Gifted then
                        local math_floor_ret5 = math.floor(u65 * 0.46 + 0.5);
                        local ImageLabel = Instance.new("ImageLabel");
                        ImageLabel.Name = "GiftedStar";
                        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                        ImageLabel.BackgroundTransparency = 1;
                        ImageLabel.BorderSizePixel = 0;
                        ImageLabel.Image = "rbxassetid://48256957";
                        local v85 = Color3_fromRGB_ret11;

                        if u75 then
                            v85 = v85:Lerp(Color3_fromRGB_ret6, 0.72);
                        end;

                        ImageLabel.ImageColor3 = v85;
                        ImageLabel.Position = UDim2.new(0, math_floor_ret3 + math.floor(math_max_ret * 0.23 + 0.5), 0, math_floor_ret4 - math.floor(u65 * 0.27 + 0.5));
                        ImageLabel.Size = UDim2.new(0, math_floor_ret5, 0, math_floor_ret5);
                        ImageLabel.ZIndex = 9;
                        ImageLabel.Parent = CanvasGroup;
                    end;

                    if v71 then
                        addMutationSign(v69, math_floor_ret3 - math.floor(math_max_ret * 0.23 + 0.5), math_floor_ret4 + math.floor(u65 * 0.27 + 0.5), math.floor(u65 * 0.46 + 0.5), shade(v71));
                    end;
                end;
            end;

            local v86 = p48.Color or Color3_fromRGB_ret5;
            local v87 = Color3_fromRGB_ret4;

            if v70 then
                v86 = Color3_fromRGB_ret15;
                v87 = Color3_fromRGB_ret15;
            end;

            for _, v in ipairs(v52) do
                local v88 = u66 + math_max_ret / 2 + (v.Column - u54) * math_max_ret * 0.75;
                local v89 = u67 + u65 / 2 + (u51 - v.Up) * u65 / 2;
                local v90 = v;

                for _, v2 in ipairs(u3) do
                    if not v53[v90.Column + v2.Column .. "," .. v90.Up + v2.Up] then
                        local math_rad_ret = math.rad(v2.Angle);
                        local v91 = v88 + math.cos(math_rad_ret) * u65 / 2;
                        local v92 = v89 + math.sin(math_rad_ret) * u65 / 2;
                        addBorderBar(v69, v91, v92, math_max_ret / 2, math_max_ret2 + 2, v2.Angle + 90, v87, 7);
                        addBorderBar(v69, v91, v92, math_max_ret / 2, math_max_ret2, v2.Angle + 90, v86, 8);
                    end;
                end;
            end;

            if v70 then
                CanvasGroup.GroupTransparency = 0.35;
            end;

            return {
                Obj = CanvasGroup,
                Width = v62,
                Height = v63
            };
        end;

        math_max_ret = math_max_ret - 1;
    end;
end;

return v1;