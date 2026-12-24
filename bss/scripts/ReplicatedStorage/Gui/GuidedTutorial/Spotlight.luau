-- Decompiled with Potassium's decompiler.

local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 255, 255);
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = nil;
local u10 = 1;
local u11 = {
    X = 0,
    Y = 0,
    W = 0,
    H = 0
};
local u12 = nil;
local u13 = nil;
local u14 = true;
local u15 = true;
local u16 = true;
local u17 = nil;
local u18 = 1;
local u19 = 0;
local u20 = 0;
local u21 = 0;

local function make(p22, p23, p24) -- Line: 62
    local Instance_new_ret = Instance.new(p22);

    for i, v in pairs(p23) do
        Instance_new_ret[i] = v;
    end;

    Instance_new_ret.Parent = p24;

    return Instance_new_ret;
end;

function v1.Init(p25, p26, p27) -- Line: 72
    -- upvalues: u10 (ref), u2 (ref), u3 (ref), u4 (ref), u5 (ref), u6 (ref), u7 (ref), u8 (ref), Color3_fromRGB_ret (copy), u9 (ref), Color3_fromRGB_ret2 (copy)
    u10 = p27 or 1;
    local v28 = {
        Name = "GuidedTutorialSpotlight",
        BackgroundTransparency = 1,
        Visible = false,
        Size = UDim2.new(1, 0, 1, 0),
        ZIndex = p26
    };
    local Frame = Instance.new("Frame");

    for i, v in pairs(v28) do
        Frame[i] = v;
    end;

    Frame.Parent = p25;
    u2 = Frame;

    local function dark(p29) -- Line: 84
        -- upvalues: u2 (ref)
        local v30 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Name = p29,
            BackgroundColor3 = Color3.new(0, 0, 0)
        };
        local Frame2 = Instance.new("Frame");

        for i, v in pairs(v30) do
            Frame2[i] = v;
        end;

        Frame2.Parent = u2;

        return Frame2;
    end;

    local v31 = {
        Name = "Top",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.new(0, 0, 0)
    };
    local Frame2 = Instance.new("Frame");

    for i, v in pairs(v31) do
        Frame2[i] = v;
    end;

    Frame2.Parent = u2;
    local v32 = {
        Name = "Bottom",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.new(0, 0, 0)
    };
    local Frame3 = Instance.new("Frame");

    for i, v in pairs(v32) do
        Frame3[i] = v;
    end;

    Frame3.Parent = u2;
    local v33 = {
        Name = "Left",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.new(0, 0, 0)
    };
    local Frame4 = Instance.new("Frame");

    for i, v in pairs(v33) do
        Frame4[i] = v;
    end;

    Frame4.Parent = u2;
    local v34 = {
        Name = "Right",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.new(0, 0, 0)
    };
    local Frame5 = Instance.new("Frame");

    for i, v in pairs(v34) do
        Frame5[i] = v;
    end;

    Frame5.Parent = u2;
    u3 = Frame2;
    u4 = Frame3;
    u5 = Frame4;
    u6 = Frame5;
    local Frame6 = Instance.new("Frame");

    for i, v in pairs({
        Name = "Ring",
        BackgroundTransparency = 1,
        ZIndex = 2
    }) do
        Frame6[i] = v;
    end;

    Frame6.Parent = u2;
    u7 = Frame6;
    local v35 = {
        CornerRadius = UDim.new(0, 8)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in pairs(v35) do
        UICorner[i] = v;
    end;

    UICorner.Parent = u7;
    local v36 = {
        Transparency = 1,
        Color = Color3_fromRGB_ret,
        Thickness = math.max(1, u10 * 3)
    };
    local UIStroke = Instance.new("UIStroke");

    for i, v in pairs(v36) do
        UIStroke[i] = v;
    end;

    UIStroke.Parent = u7;
    u8 = UIStroke;
    local v37 = {
        Name = "Arrow",
        Image = "rbxassetid://1520173766",
        ImageTransparency = 1,
        BackgroundTransparency = 1,
        ZIndex = 3,
        ImageColor3 = Color3_fromRGB_ret2,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromOffset(u10 * 46, u10 * 46)
    };
    local ImageLabel = Instance.new("ImageLabel");

    for i, v in pairs(v37) do
        ImageLabel[i] = v;
    end;

    ImageLabel.Parent = u2;
    u9 = ImageLabel;
end;

function v1.Point(p38, p39, p40, p41, p42, p43) -- Line: 126
    -- upvalues: u2 (ref), u10 (ref), u12 (ref), u19 (ref), u18 (ref), u11 (copy), u13 (ref), u14 (ref), u15 (ref), u16 (ref), u17 (ref)
    if not u2 then
        return;
    end;

    local v44 = (p43 and (p43.Padding or 8) or 8) * u10;

    if u12 == nil and (u19 <= 0 and u18 >= 1) then
        local AbsoluteSize = u2.AbsoluteSize;
        local X = AbsoluteSize.X;
        local Y = AbsoluteSize.Y;
        u11.X = 0;
        u11.Y = 0;
        u11.W = X;
        u11.H = Y;
    end;

    u12 = {
        X = p39 - v44,
        Y = p40 - v44,
        W = p41 + v44 * 2,
        H = p42 + v44 * 2
    };
    u13 = p38;
    local v45;

    if p43 then
        v45 = p43.Dim == false;
    else
        v45 = p43;
    end;

    u14 = not v45;
    local v46;

    if p43 then
        v46 = p43.Arrow == false;
    else
        v46 = p43;
    end;

    u15 = not v46;
    local v47;

    if p43 then
        v47 = p43.Ring == false;
    else
        v47 = p43;
    end;

    u16 = not v47;
    u17 = p43 and p43.Side or nil;
end;

function v1.Clear() -- Line: 148
    -- upvalues: u12 (ref), u13 (ref)
    u12 = nil;
    u13 = nil;
end;

local function arrowUnder(p48, p49) -- Line: 155
    -- upvalues: u2 (ref), u10 (ref)
    return p48 + p49 / 2 < u2.AbsoluteSize.Y * 0.4 and true or p48 - u10 * 8 - u10 * 46 < 0;
end;

function v1.Claim() -- Line: 164
    -- upvalues: u2 (ref), u12 (ref), u15 (ref), u10 (ref), u17 (ref)
    if not (u2 and u12) then
        return nil;
    end;

    local X = u12.X;
    local Y = u12.Y;
    local W = u12.W;
    local H = u12.H;

    if u15 then
        local v50 = u10 * 62;

        if u17 == "Right" then
            return X, Y, W + v50, H;
        end;

        if Y + H / 2 < u2.AbsoluteSize.Y * 0.4 and true or Y - u10 * 8 - u10 * 46 < 0 then
            return X, Y, W, H + v50;
        end;

        Y = Y - v50;
        H = H + v50;
    end;

    return X, Y, W, H;
end;

function v1.Pointing() -- Line: 183
    -- upvalues: u13 (ref)
    return u13;
end;

local function toward(p51, p52, p53) -- Line: 188
    if p51 < p52 then
        return math.min(p52, p51 + p53);
    end;

    return math.max(p52, p51 - p53);
end;

function v1.Step(p54) -- Line: 196
    -- upvalues: u2 (ref), u21 (ref), u18 (ref), u12 (ref), u14 (ref), u19 (ref), u20 (ref), u16 (ref), u11 (copy), u3 (ref), u4 (ref), u5 (ref), u6 (ref), u7 (ref), u8 (ref), u15 (ref), u9 (ref), u10 (ref), u17 (ref)
    if not u2 then
        return;
    end;

    u21 = u21 + p54;
    local v55 = u18;
    local v56 = u12 and u14 and 0.55 or 1;
    local v57 = p54 / 0.25 * 0.44999999999999996;
    local v58;

    if v55 < v56 then
        v58 = math.min(v56, v55 + v57);
    else
        v58 = math.max(v56, v55 - v57);
    end;

    u18 = v58;
    local v59 = u19;
    local v60 = u12 and 1 or 0;
    local v61 = p54 / 0.25;
    local v62;

    if v59 < v60 then
        v62 = math.min(v60, v59 + v61);
    else
        v62 = math.max(v60, v59 - v61);
    end;

    u19 = v62;
    local v63 = u20;
    local v64 = u12 and u16 and 1 or 0;
    local v65 = p54 / 0.25;
    local v66;

    if v63 < v64 then
        v66 = math.min(v64, v63 + v65);
    else
        v66 = math.max(v64, v63 - v65);
    end;

    u20 = v66;

    if u12 == nil and (u19 <= 0 and u18 >= 1) then
        u2.Visible = false;

        return;
    end;

    u2.Visible = true;

    if u12 then
        local v67 = 1 - math.exp(-9 * p54);
        local v68 = u11;
        v68.X = v68.X + (u12.X - u11.X) * v67;
        local v69 = u11;
        v69.Y = v69.Y + (u12.Y - u11.Y) * v67;
        local v70 = u11;
        v70.W = v70.W + (u12.W - u11.W) * v67;
        local v71 = u11;
        v71.H = v71.H + (u12.H - u11.H) * v67;
    end;

    local AbsoluteSize = u2.AbsoluteSize;
    local math_floor_ret = math.floor(u11.X + 0.5);
    local math_floor_ret2 = math.floor(u11.Y + 0.5);
    local math_floor_ret3 = math.floor(u11.W + 0.5);
    local math_max_ret = math.max(0, math_floor_ret3);
    local math_floor_ret4 = math.floor(u11.H + 0.5);
    local math_max_ret2 = math.max(0, math_floor_ret4);
    u3.Position = UDim2.fromOffset(-300, -300);
    u3.Size = UDim2.fromOffset(AbsoluteSize.X + 600, (math.max(0, math_floor_ret2 + 300)));
    u4.Position = UDim2.fromOffset(-300, math_floor_ret2 + math_max_ret2);
    u4.Size = UDim2.fromOffset(AbsoluteSize.X + 600, math.max(0, AbsoluteSize.Y - (math_floor_ret2 + math_max_ret2)) + 300);
    u5.Position = UDim2.fromOffset(-300, math_floor_ret2);
    u5.Size = UDim2.fromOffset(math.max(0, math_floor_ret + 300), math_max_ret2);
    u6.Position = UDim2.fromOffset(math_floor_ret + math_max_ret, math_floor_ret2);
    u6.Size = UDim2.fromOffset(math.max(0, AbsoluteSize.X - (math_floor_ret + math_max_ret)) + 300, math_max_ret2);
    u3.BackgroundTransparency = u18;
    u4.BackgroundTransparency = u18;
    u5.BackgroundTransparency = u18;
    u6.BackgroundTransparency = u18;
    u7.Position = UDim2.fromOffset(math_floor_ret, math_floor_ret2);
    u7.Size = UDim2.fromOffset(math_max_ret, math_max_ret2);
    u8.Transparency = 1 - u20 * (1 - (1 - (math.cos(u21 / 1.2 * 3.141592653589793 * 2) * 0.5 + 0.5)) * 0.55);
    local v72;

    if AbsoluteSize.X * 0.8 < math_max_ret then
        v72 = AbsoluteSize.Y * 0.8 < math_max_ret2;
    else
        v72 = false;
    end;

    if not u15 or v72 then
        u9.ImageTransparency = 1;

        return;
    end;

    local v73 = (0.5 - math.cos(u21 / 0.8 * 3.141592653589793 * 2) * 0.5) * 8 * u10;
    local v74 = u10 * 8 + u10 * 46 / 2 + v73;
    local v75 = math_floor_ret + math_max_ret / 2;

    if u17 == "Right" then
        u9.Position = UDim2.fromOffset(math_floor_ret + math_max_ret + v74, math_floor_ret2 + math_max_ret2 / 2);
        u9.Rotation = 180;
    elseif math_floor_ret2 + math_max_ret2 / 2 < u2.AbsoluteSize.Y * 0.4 and true or math_floor_ret2 - u10 * 8 - u10 * 46 < 0 then
        u9.Position = UDim2.fromOffset(v75, math_floor_ret2 + math_max_ret2 + v74);
        u9.Rotation = -90;
    else
        u9.Position = UDim2.fromOffset(v75, math_floor_ret2 - v74);
        u9.Rotation = 90;
    end;

    u9.ImageTransparency = 1 - u19;
end;

return v1;