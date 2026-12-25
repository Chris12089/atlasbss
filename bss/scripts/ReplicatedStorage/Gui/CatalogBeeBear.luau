-- Decompiled with Potassium's decompiler.

local v1 = {};
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local u2 = { Color3.new(0.976471, 1, 0.901961), Color3.new(1, 0.917647, 0.666667), Color3.new(1, 1, 1) };
local u3 = 1;

local function px(p4) -- Line: 170
    -- upvalues: u3 (ref)
    return math.floor(p4 * u3 + 0.5);
end;

local function rand(p5, p6) -- Line: 174
    return p5 + (p6 - p5) * math.random();
end;

local function ease(p7, p8, p9) -- Line: 178
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p7, 0, 1), p8, p9);
end;

local u10 = nil;
local u11 = nil;
local u12 = nil;
local u13 = nil;
local u14 = nil;
local u15 = nil;
local u16 = nil;
local u17 = 0;
local u18 = 0;
local Vector2_new_ret = Vector2.new();
local Vector2_new_ret2 = Vector2.new();
local u19 = 0;
local u20 = 1;
local u21 = 1;
local u22 = 0;
local u23 = nil;
local u24 = nil;
local u25 = 0;
local u26 = {};
local u27 = {};
local u28 = {};
local u29 = 0;
local u30 = nil;
local u31 = 0;
local u32 = nil;

local function getOrigin() -- Line: 221
    -- upvalues: u12 (ref)
    return u12.AbsolutePosition;
end;

local function getPointer() -- Line: 227
    -- upvalues: UserInputService (copy), GuiService (copy), u12 (ref), u32 (ref)
    if UserInputService.MouseEnabled then
        local GuiInset = GuiService:GetGuiInset();

        return UserInputService:GetMouseLocation() - GuiInset - u12.AbsolutePosition;
    end;

    if u32 then
        return u32 - u12.AbsolutePosition;
    end;

    return nil;
end;

local function getRestSpot() -- Line: 243
    -- upvalues: u11 (ref), u12 (ref), u3 (ref), u23 (ref)
    local Content = u11:FindFirstChild("Content");

    if not Content then
        return u11.AbsolutePosition - u12.AbsolutePosition + Vector2.new(math.floor(24 * u3 + 0.5), (math.floor(106 * u3 + 0.5)));
    end;

    local AbsolutePosition = Content.AbsolutePosition;
    local DescriptionRow = Content:FindFirstChild("DescriptionRow");

    if DescriptionRow then
        DescriptionRow = DescriptionRow:FindFirstChild("TitleBar");
    end;

    local v33;

    if DescriptionRow then
        local AbsolutePosition2 = DescriptionRow.AbsolutePosition;
        local AbsoluteSize = DescriptionRow.AbsoluteSize;
        v33 = Vector2.new(AbsolutePosition2.X + math.floor(18 * u3 + 0.5), AbsolutePosition2.Y + AbsoluteSize.Y * 0.5 - math.floor(4 * u3 + 0.5));
        u23 = v33 - AbsolutePosition;
    else
        v33 = AbsolutePosition + (u23 or Vector2.new(math.floor(24 * u3 + 0.5), (math.floor(26 * u3 + 0.5))));
    end;

    local Y = AbsolutePosition.Y;

    return Vector2.new(v33.X, (math.clamp(v33.Y, Y, Y + Content.AbsoluteSize.Y))) - u12.AbsolutePosition;
end;

local function pushOut(p34, p35) -- Line: 275
    -- upvalues: u19 (ref), u3 (ref), u12 (ref)
    if not (p35 and (p35:IsA("GuiObject") and p35.Visible)) then
        return p34;
    end;

    local v36 = u19 * 0.5 + math.floor(8 * u3 + 0.5);
    local v37 = p35.AbsolutePosition - u12.AbsolutePosition;
    local AbsoluteSize = p35.AbsoluteSize;

    if p34.X <= v37.X - v36 or (p34.X >= v37.X + AbsoluteSize.X + v36 or (p34.Y <= v37.Y - v36 or p34.Y >= v37.Y + AbsoluteSize.Y + v36)) then
        return p34;
    end;

    if v37.X + AbsoluteSize.X * 0.5 > u12.AbsoluteSize.X * 0.5 then
        return Vector2.new(v37.X - v36, p34.Y);
    end;

    return Vector2.new(v37.X + AbsoluteSize.X + v36, p34.Y);
end;

local function constrain(p38) -- Line: 297
    -- upvalues: pushOut (copy), u11 (ref), u12 (ref), u19 (ref), u3 (ref)
    local v39 = pushOut(pushOut(p38, u11:FindFirstChild("Content")), u11:FindFirstChild("BeesmasShopTab"));
    local AbsoluteSize = u12.AbsoluteSize;
    local v40 = u19 * 0.5 + math.floor(6 * u3 + 0.5);
    local Vector2_new = Vector2.new;
    local X = v39.X;
    local math_max_ret = math.max(v40, AbsoluteSize.X - v40);
    local math_clamp_ret = math.clamp(X, v40, math_max_ret);
    local Y = v39.Y;
    local math_max_ret2 = math.max(v40, AbsoluteSize.Y - v40);

    return Vector2_new(math_clamp_ret, (math.clamp(Y, v40, math_max_ret2)));
end;

local function getFlyGoal(p41) -- Line: 316
    -- upvalues: u22 (ref), u3 (ref), constrain (copy)
    local v42 = math.noise(os.clock() / 7, u22) * 4 * 3.141592653589793;
    local math_floor_ret = math.floor(70 * u3 + 0.5);
    local v43 = nil;
    local v44 = nil;

    for i = 0, 7 do
        local v45 = v42 + i * 3.141592653589793 / 4;
        local v46 = constrain(p41 + Vector2.new(math.cos(v45), (math.sin(v45))) * math.floor(95 * u3 + 0.5));
        local v47 = v46 - p41;

        if v47.Magnitude < math_floor_ret then
            v46 = constrain(p41 + (v47.Magnitude > 0.5 and v47.Unit or Vector2.new(-1, 0)) * math_floor_ret);
        end;

        local Magnitude = (v46 - p41).Magnitude;

        if math_floor_ret - 1 <= Magnitude then
            return v46;
        end;

        local v48;

        if v43 and v43 >= Magnitude then
            v48 = i;
        else
            v44 = v46;
            v43 = Magnitude;
            v48 = i;
        end;
    end;

    return v44;
end;

local function getHeartImage() -- Line: 352
    local Buffs = game.ReplicatedStorage:FindFirstChild("Buffs");

    if Buffs then
        Buffs = Buffs:FindFirstChild("Baby Love Icon");
    end;

    return not (Buffs and (Buffs:IsA("Decal") and Buffs.Texture ~= "")) and "rbxassetid://1472256444" or Buffs.Texture;
end;

local function letInputThrough(u49) -- Line: 370
    u49.Active = false;
    u49.Selectable = false;
    pcall(function() -- Line: 374
        -- upvalues: u49 (copy)
        u49.InputSink = Enum.InputSink.None;
    end);
end;

local function takeLabel(p50, p51, p52, p53) -- Line: 381
    -- upvalues: u12 (ref)
    local table_remove_ret = table.remove(p50);

    if not table_remove_ret then
        table_remove_ret = Instance.new("ImageLabel");
        table_remove_ret.Name = p51;
        table_remove_ret.BackgroundTransparency = 1;
        table_remove_ret.BorderSizePixel = 0;
        table_remove_ret.AnchorPoint = Vector2.new(0.5, 0.5);
        table_remove_ret.Image = p52;
        table_remove_ret.Active = false;
        table_remove_ret.Selectable = false;
        pcall(function() -- Line: 374
            -- upvalues: table_remove_ret (copy)
            table_remove_ret.InputSink = Enum.InputSink.None;
        end);
        table_remove_ret.ZIndex = p53;
        table_remove_ret.Parent = u12;
    end;

    return table_remove_ret;
end;

local function emitGlitter() -- Line: 398
    -- upvalues: u26 (ref), takeLabel (copy), u27 (ref), u3 (ref), Vector2_new_ret (ref), u19 (ref), u2 (copy), Vector2_new_ret2 (ref)
    if #u26 >= 30 then
        return;
    end;

    local v54 = takeLabel(u27, "Glitter", "http://www.roblox.com/asset/?id=271354416", 1);
    local v55 = (22 + 18 * math.random()) * u3 + 0.5;
    local math_floor_ret = math.floor(v55);
    local v56 = Vector2_new_ret + Vector2.new((-0.3 + 0.6 * math.random()) * u19, (0 + 0.35 * math.random()) * u19);
    v54.Size = UDim2.new(0, math_floor_ret, 0, math_floor_ret);
    v54.Position = UDim2.new(0, v56.X, 0, v56.Y);
    v54.Rotation = 0 + 360 * math.random();
    v54.ImageColor3 = u2[math.random(1, #u2)];
    v54.ImageTransparency = 0;
    v54.Visible = true;
    local v57 = {
        Age = 0,
        FadeFrom = 0.45,
        Label = v54,
        Pool = u27,
        Pos = v56
    };
    local Vector2_new = Vector2.new;
    local v58 = (-16 + 32 * math.random()) * u3 + 0.5;
    local math_floor_ret2 = math.floor(v58);
    local v59 = (8 + 22 * math.random()) * u3 + 0.5;
    v57.Vel = Vector2_new_ret2 * 0.15 + Vector2_new(math_floor_ret2, (math.floor(v59)));
    v57.Life = 0.8 + 0.5999999999999999 * math.random();
    v57.Spin = -120 + 240 * math.random();
    v57.Fall = math.floor(90 * u3 + 0.5);
    table.insert(u26, v57);
end;

local function emitHeart() -- Line: 430
    -- upvalues: takeLabel (copy), u28 (ref), u3 (ref), Vector2_new_ret (ref), u19 (ref), u26 (ref)
    local Buffs = game.ReplicatedStorage:FindFirstChild("Buffs");

    if Buffs then
        Buffs = Buffs:FindFirstChild("Baby Love Icon");
    end;

    local v60 = takeLabel(u28, "Heart", not (Buffs and (Buffs:IsA("Decal") and Buffs.Texture ~= "")) and "rbxassetid://1472256444" or Buffs.Texture, 3);
    local v61 = (16 + 10 * math.random()) * u3 + 0.5;
    local math_floor_ret = math.floor(v61);
    local v62 = Vector2_new_ret + Vector2.new((-0.3 + 0.6 * math.random()) * u19, (-0.35 + 0.39999999999999997 * math.random()) * u19);
    v60.Size = UDim2.new(0, 0, 0, 0);
    v60.Position = UDim2.new(0, v62.X, 0, v62.Y);
    v60.Rotation = -14 + 28 * math.random();
    v60.ImageTransparency = 0;
    v60.Visible = true;
    local v63 = {
        Age = 0,
        Spin = 0,
        Fall = 0,
        Slow = 1.1,
        FadeFrom = 0.55,
        Pop = 0.2,
        Label = v60,
        Pool = u28,
        Pos = v62
    };
    local Vector2_new = Vector2.new;
    local v64 = (-32 + 64 * math.random()) * u3 + 0.5;
    local math_floor_ret2 = math.floor(v64);
    local v65 = (50 + 40 * math.random()) * u3 + 0.5;
    v63.Vel = Vector2_new(math_floor_ret2, -math.floor(v65));
    v63.Life = 1 + 0.5 * math.random();
    v63.Size = math_floor_ret;
    table.insert(u26, v63);
end;

local function stepGlitter(p66) -- Line: 461
    -- upvalues: u16 (ref), Vector2_new_ret2 (ref), u3 (ref), u29 (ref), emitGlitter (copy), u26 (ref), TweenService (copy)
    if u16 == "Rest" or u16 == "Fly" then
        local v67 = Vector2_new_ret2.Magnitude / math.floor(350 * u3 + 0.5);
        u29 = u29 + (math.clamp(v67, 0, 1) * 13 + 3) * p66;

        while u29 >= 1 do
            u29 = u29 - 1;
            emitGlitter();
        end;
    end;

    for i = #u26, 1, -1 do
        local v68 = u26[i];
        v68.Age = v68.Age + p66;
        local v69;

        if v68.Age >= v68.Life then
            v68.Label.Visible = false;
            table.insert(v68.Pool, v68.Label);
            u26[i] = u26[#u26];
            u26[#u26] = nil;
            v69 = i;
        else
            v68.Vel = v68.Vel + Vector2.new(0, v68.Fall * p66);

            if v68.Slow then
                v68.Vel = v68.Vel * math.max(0, 1 - v68.Slow * p66);
            end;

            v68.Pos = v68.Pos + v68.Vel * p66;
            local Label = v68.Label;
            Label.Position = UDim2.new(0, v68.Pos.X, 0, v68.Pos.Y);

            if v68.Spin ~= 0 then
                Label.Rotation = Label.Rotation + v68.Spin * p66;
            end;

            if v68.Pop then
                local Back = Enum.EasingStyle.Back;
                local Out = Enum.EasingDirection.Out;
                local v70 = v68.Size * TweenService:GetValue(math.clamp(v68.Age / v68.Pop, 0, 1), Back, Out);
                Label.Size = UDim2.new(0, v70, 0, v70);
            end;

            local v71 = v68.Age / v68.Life;

            if v68.FadeFrom < v71 then
                Label.ImageTransparency = (v71 - v68.FadeFrom) / (1 - v68.FadeFrom);
                v69 = i;
            else
                v69 = i;
            end;
        end;
    end;
end;

local function getBearImage() -- Line: 512
    local Buffs = game.ReplicatedStorage:FindFirstChild("Buffs");

    if Buffs then
        Buffs = Buffs:FindFirstChild("Festive Blessing Icon");
    end;

    return not (Buffs and (Buffs:IsA("Decal") and Buffs.Texture ~= "")) and "rbxassetid://2652424740" or Buffs.Texture;
end;

local function getBearSize() -- Line: 523
    -- upvalues: u3 (ref), u11 (ref)
    local math_floor_ret = math.floor(84 * u3 + 0.5);
    local Content = u11:FindFirstChild("Content");

    if Content then
        Content = Content:FindFirstChild("Row");
    end;

    if Content then
        Content = Content:FindFirstChild("Icon");
    end;

    if Content and Content:IsA("GuiObject") then
        local AbsoluteSize = Content.AbsoluteSize;

        if math.max(AbsoluteSize.X, AbsoluteSize.Y) > 8 then
            math_floor_ret = math.max(AbsoluteSize.X, AbsoluteSize.Y);
        end;
    end;

    return math.floor(math_floor_ret * 0.8 + 0.5);
end;

local function makeBear() -- Line: 538
    -- upvalues: u12 (ref), u13 (ref), u14 (ref), u26 (ref), u27 (ref), u28 (ref), u10 (ref)
    if u12 and (u12.Parent and (u13 and (u13.Parent and (u14 and u14.Parent)))) then
        return;
    end;

    if u12 then
        u12:Destroy();
    end;

    u26 = {};
    u27 = {};
    u28 = {};
    u12 = Instance.new("Frame");
    u12.Name = "CatalogBeeBearLayer";
    u12.BackgroundTransparency = 1;
    u12.BorderSizePixel = 0;
    u12.Size = UDim2.new(1, 0, 1, 0);
    local u72 = u12;
    u72.Active = false;
    u72.Selectable = false;
    pcall(function() -- Line: 374
        -- upvalues: u72 (copy)
        u72.InputSink = Enum.InputSink.None;
    end);
    u12.ZIndex = 5;
    u13 = Instance.new("Frame");
    u13.Name = "BeeBear";
    u13.BackgroundTransparency = 1;
    u13.BorderSizePixel = 0;
    u13.AnchorPoint = Vector2.new(0.5, 0.5);
    local u73 = u13;
    u73.Active = false;
    u73.Selectable = false;
    pcall(function() -- Line: 374
        -- upvalues: u73 (copy)
        u73.InputSink = Enum.InputSink.None;
    end);
    u13.ZIndex = 2;
    u13.Parent = u12;
    u14 = Instance.new("ImageLabel");
    u14.Name = "Picture";
    u14.BackgroundTransparency = 1;
    u14.BorderSizePixel = 0;
    u14.AnchorPoint = Vector2.new(0.5, 1);
    u14.Position = UDim2.new(0.5, 0, 1, 0);
    u14.Size = UDim2.new(1, 0, 1, 0);
    local Buffs = game.ReplicatedStorage:FindFirstChild("Buffs");

    if Buffs then
        Buffs = Buffs:FindFirstChild("Festive Blessing Icon");
    end;

    u14.Image = not (Buffs and (Buffs:IsA("Decal") and Buffs.Texture ~= "")) and "rbxassetid://2652424740" or Buffs.Texture;
    local u74 = u14;
    u74.Active = false;
    u74.Selectable = false;
    pcall(function() -- Line: 374
        -- upvalues: u74 (copy)
        u74.InputSink = Enum.InputSink.None;
    end);
    u14.Parent = u13;
    u12.Parent = u10;
end;

local function stopStepping() -- Line: 581
    -- upvalues: u15 (ref), u16 (ref), u13 (ref), u26 (ref), u30 (ref)
    if u15 then
        u15:Disconnect();
        u15 = nil;
    end;

    u16 = nil;

    if u13 then
        u13.Visible = false;
    end;

    for _, v in ipairs(u26) do
        v.Label.Visible = false;
        table.insert(v.Pool, v.Label);
    end;

    u26 = {};
    u30 = nil;
end;

local function step(p75) -- Line: 597
    -- upvalues: u12 (ref), u11 (ref), stopStepping (copy), u17 (ref), u16 (ref), Vector2_new_ret (ref), getRestSpot (copy), Vector2_new_ret2 (ref), UserInputService (copy), GuiService (copy), u32 (ref), u30 (ref), getFlyGoal (copy), u3 (ref), u18 (ref), u20 (ref), TweenService (copy), u24 (ref), u25 (ref), u31 (ref), emitHeart (copy), u19 (ref), u13 (ref), u14 (ref), u21 (ref), stepGlitter (copy), u26 (ref)
    if not (u12 and (u12.Parent and (u11 and u11.Parent))) then
        stopStepping();

        return;
    end;

    local math_min_ret = math.min(p75, 0.1);
    u17 = u17 + math_min_ret;

    if u16 == "Rest" then
        Vector2_new_ret = getRestSpot();
        Vector2_new_ret2 = Vector2.new();

        if u17 >= 2.5 then
            u16 = "Fly";
            u17 = 0;
        end;
    elseif u16 == "Fly" then
        local v76;

        if UserInputService.MouseEnabled then
            local GuiInset = GuiService:GetGuiInset();
            v76 = UserInputService:GetMouseLocation() - GuiInset - u12.AbsolutePosition;
        elseif u32 then
            v76 = u32 - u12.AbsolutePosition;
        else
            v76 = nil;
        end;

        if not v76 then
            local v77 = u11.AbsolutePosition - u12.AbsolutePosition;
            v76 = Vector2.new(v77.X, v77.Y + u11.AbsoluteSize.Y * 0.5);
        end;

        if u30 then
            Vector2_new_ret2 = Vector2_new_ret2 * math.max(0, 1 - 12 * math_min_ret);
            Vector2_new_ret = Vector2_new_ret + Vector2_new_ret2 * math_min_ret;
        else
            local v78 = getFlyGoal(v76);
            local v79 = 14;
            local v80 = 6.5;

            if (Vector2_new_ret - v76).Magnitude < math.floor(70 * u3 + 0.5) then
                v79 = v79 * 3;
                v80 = v80 * 1.7320508075688772;
            end;

            Vector2_new_ret2 = Vector2_new_ret2 + ((v78 - Vector2_new_ret) * v79 - Vector2_new_ret2 * v80) * math_min_ret;
            local math_floor_ret = math.floor(900 * u3 + 0.5);

            if math_floor_ret < Vector2_new_ret2.Magnitude then
                Vector2_new_ret2 = Vector2_new_ret2.Unit * math_floor_ret;
            end;

            Vector2_new_ret = Vector2_new_ret + Vector2_new_ret2 * math_min_ret;
        end;
    elseif u16 == "Leave" then
        Vector2_new_ret2 = Vector2_new_ret2 * math.max(0, 1 - 6 * math_min_ret);
        Vector2_new_ret = Vector2_new_ret + Vector2_new_ret2 * math_min_ret;
    end;

    if u16 == "Rest" or u16 == "Fly" then
        u18 = u18 + math_min_ret;
        local Elastic = Enum.EasingStyle.Elastic;
        local Out = Enum.EasingDirection.Out;
        u20 = 0.05 + 0.95 * TweenService:GetValue(math.clamp(u18 / 1.5, 0, 1), Elastic, Out);
        local Back = Enum.EasingStyle.Back;
        local Out2 = Enum.EasingDirection.Out;
        local v81 = (1 - TweenService:GetValue(math.clamp(u18 / 0.5, 0, 1), Back, Out2)) * math.floor(26 * u3 + 0.5);
        local v82 = u18 / 1 % 2;

        if v82 > 1 then
            v82 = 2 - v82;
        end;

        local Quad = Enum.EasingStyle.Quad;
        local InOut = Enum.EasingDirection.InOut;
        local v83 = -8 + 16 * TweenService:GetValue(math.clamp(v82, 0, 1), Quad, InOut);
        local v84 = Vector2_new_ret2.X * 0.025 / math.max(u3, 0.01);
        local math_clamp_ret = math.clamp(v84, -12, 12);
        local v85 = math.sin(u18 * 2 * 3.141592653589793 / 1.7) * math.floor(5 * u3 + 0.5);
        local v86 = math.sin(u18 * 2 * 3.141592653589793 / 2.9) * math.floor(3 * u3 + 0.5);
        local v87 = 1;

        if u24 then
            local v88 = (u18 - u24.Start) / u24.Dur;

            if v88 >= 1 then
                u24 = nil;
                u25 = u18 + (4 + 5 * math.random());
            else
                local Elastic2 = Enum.EasingStyle.Elastic;
                local Out3 = Enum.EasingDirection.Out;
                v87 = 1 - u24.Depth * (1 - TweenService:GetValue(math.clamp(v88, 0, 1), Elastic2, Out3));
            end;
        elseif u25 <= u18 and not u30 then
            u24 = {
                Start = u18,
                Dur = 1 + 1 * math.random(),
                Depth = 0.1 + 0.1 * math.random()
            };
            v87 = 1 - u24.Depth;
        end;

        local v89 = 1;

        if u30 then
            local v90 = u18 - u30;

            if v90 >= 1.6 then
                u30 = nil;
            else
                local Back2 = Enum.EasingStyle.Back;
                local Out3 = Enum.EasingDirection.Out;
                local Value = TweenService:GetValue(math.clamp(v90 / 0.35, 0, 1), Back2, Out3);
                local Quad2 = Enum.EasingStyle.Quad;
                local InOut2 = Enum.EasingDirection.InOut;
                local v91 = 1 - TweenService:GetValue(math.clamp((v90 - 1.3) / 0.3, 0, 1), Quad2, InOut2);
                v89 = 1 + 0.25 * Value * v91;
                local v92 = math.floor(v90 / 0.9 * 7) + 1;
                local math_min_ret2 = math.min(7, v92);

                while u31 < math_min_ret2 do
                    u31 = u31 + 1;
                    emitHeart();
                end;
            end;
        end;

        local v93 = u19 * u20 * v89;
        u13.Size = UDim2.new(0, v93, 0, v93);
        u13.Position = UDim2.new(0, Vector2_new_ret.X + v86, 0, Vector2_new_ret.Y + v85 - v81);
        u13.Rotation = v83 + math_clamp_ret;
        u14.Size = UDim2.new(1, 0, v87, 0);
    elseif u16 == "Leave" then
        local Quad = Enum.EasingStyle.Quad;
        local Out = Enum.EasingDirection.Out;
        local v94 = u19 * u21 * (1 - TweenService:GetValue(math.clamp(u17 / 0.15, 0, 1), Quad, Out));
        u13.Size = UDim2.new(0, v94, 0, v94);
        u13.Position = UDim2.new(0, Vector2_new_ret.X, 0, Vector2_new_ret.Y);

        if u17 >= 0.15 then
            u13.Visible = false;
            u16 = "Gone";
        end;
    end;

    stepGlitter(math_min_ret);

    if u16 == "Gone" and #u26 == 0 then
        stopStepping();
    end;
end;

local function arrive() -- Line: 744
    -- upvalues: makeBear (copy), u19 (ref), getBearSize (copy), u16 (ref), u17 (ref), u18 (ref), Vector2_new_ret2 (ref), Vector2_new_ret (ref), getRestSpot (copy), u20 (ref), u24 (ref), u25 (ref), u30 (ref), u22 (ref), u14 (ref), u13 (ref), u3 (ref), u15 (ref), RunService (copy), step (copy)
    makeBear();
    u19 = getBearSize();
    u16 = "Rest";
    u17 = 0;
    u18 = 0;
    Vector2_new_ret2 = Vector2.new();
    Vector2_new_ret = getRestSpot();
    u20 = 0.05;
    u24 = nil;
    u25 = 4 + 5 * math.random();
    u30 = nil;
    u22 = math.random() * 100;
    u14.Size = UDim2.new(1, 0, 1, 0);
    u13.Size = UDim2.new(0, u19 * u20, 0, u19 * u20);
    u13.Position = UDim2.new(0, Vector2_new_ret.X, 0, Vector2_new_ret.Y - math.floor(26 * u3 + 0.5));
    u13.Rotation = -8;
    u13.Visible = true;

    if not u15 then
        u15 = RunService.RenderStepped:Connect(step);
    end;
end;

local function leave() -- Line: 775
    -- upvalues: u16 (ref), u17 (ref), u21 (ref), u20 (ref), u30 (ref)
    u16 = "Leave";
    u17 = 0;
    u21 = u20;
    u30 = nil;
end;

function v1.Cheer() -- Line: 785
    -- upvalues: u16 (ref), u30 (ref), u18 (ref), u31 (ref), u24 (ref), u25 (ref)
    if u16 == "Rest" or u16 == "Fly" then
        u30 = u18;
        u31 = 0;

        if u24 then
            u24 = nil;
            u25 = u18 + 1.6 + (4 + 5 * math.random());
        end;
    end;
end;

local function menuIsOpen() -- Line: 802
    -- upvalues: u11 (ref), u10 (ref)
    if not (u11 and u11.Parent) then
        return false;
    end;

    if u11.Position.X.Scale > -0.5 then
        return false;
    end;

    if not u10.Enabled then
        return false;
    end;

    local v95 = u11;

    while v95 and v95 ~= u10 do
        if v95:IsA("GuiObject") and not v95.Visible then
            return false;
        end;

        v95 = v95.Parent;
    end;

    return v95 == u10;
end;

local function check() -- Line: 820
    -- upvalues: menuIsOpen (copy), u16 (ref), arrive (copy), u17 (ref), u21 (ref), u20 (ref), u30 (ref)
    local v96 = menuIsOpen();
    local v97 = u16 == "Rest" and true or u16 == "Fly";

    if v96 and not v97 then
        arrive();

        return;
    end;

    if not v96 and v97 then
        u16 = "Leave";
        u17 = 0;
        u21 = u20;
        u30 = nil;
    end;
end;

function v1.Init() -- Line: 831
    -- upvalues: Players (copy), u10 (ref), u11 (ref), u3 (ref), ScreenInfo (copy), check (copy), u32 (ref), UserInputService (copy), menuIsOpen (copy), u16 (ref), arrive (copy), u17 (ref), u21 (ref), u20 (ref), u30 (ref)
    local IsBeesmas = game.ReplicatedFirst:FindFirstChild("IsBeesmas");

    if not (IsBeesmas and IsBeesmas.Value) then
        return;
    end;

    u10 = Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui", 600);

    if not u10 then
        return;
    end;

    local RightMenus = u10:WaitForChild("RightMenus", 300);

    if RightMenus then
        RightMenus = RightMenus:WaitForChild("Children", 60);
    end;

    if RightMenus then
        RightMenus = RightMenus:WaitForChild("BeesmasShop", 60);
    end;

    u11 = RightMenus;

    if not u11 then
        return;
    end;

    u3 = ScreenInfo.GetTileScale() or 1;
    u11:GetPropertyChangedSignal("Position"):Connect(check);
    u10:GetPropertyChangedSignal("Enabled"):Connect(check);
    local v98 = u11;

    while v98 and v98 ~= u10 do
        if v98:IsA("GuiObject") then
            v98:GetPropertyChangedSignal("Visible"):Connect(check);
        end;

        v98 = v98.Parent;
    end;

    local function touched(p99) -- Line: 863
        -- upvalues: u32 (ref)
        u32 = Vector2.new(p99.Position.X, p99.Position.Y);
    end;

    UserInputService.TouchStarted:Connect(touched);
    UserInputService.TouchMoved:Connect(touched);
    local v100 = menuIsOpen();
    local v101 = u16 == "Rest" and true or u16 == "Fly";

    if v100 and not v101 then
        arrive();

        return;
    end;

    if not v100 and v101 then
        u16 = "Leave";
        u17 = 0;
        u21 = u20;
        u30 = nil;
    end;
end;

return v1;