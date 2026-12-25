-- Decompiled with Potassium's decompiler.

local v1 = {};
local Players = game:GetService("Players");
local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local u2 = { 3, 5.5 };
local u3 = { Color3.fromRGB(60, 225, 245), Color3.fromRGB(160, 90, 240) };
local u4 = { 4, 7 };
local u5 = { 2.5, 4 };
local u6 = {
    ["Eggs/Turpentine"] = {
        X = 0.505,
        Y = 0.64,
        W = 0.6,
        H = 0.6,
        Round = 0.3
    },
    ["Eggs/PurplePotion"] = {
        X = 0.53,
        Y = 0.725,
        W = 0.5,
        H = 0.41,
        Round = 0.5
    }
};
local u7 = { -7, 7, -3.5, 3.5, 0 };
local u8 = {
    ["Eggs/NightBell"] = "Swing",
    ["Eggs/RuneShards"] = "Glitch",
    ["Eggs/RedBalloon"] = "Float",
    ["Eggs/Gumdrops"] = "Undulate",
    ["Eggs/Slot-Swapper"] = "Spin",
    ["Beequip/Reindeer Antlers"] = "Pop",
    ["Eggs/FestivePlanter"] = "Pop",
    ["Eggs/Turpentine"] = "Glimmer",
    ["Eggs/PurplePotion"] = "Glimmer",
    ["Eggs/SuperSmoothie"] = "Glimmer",
    ["Eggs/Present"] = "Rock",
    ["Eggs/BloomShaker"] = "Rock",
    ["Eggs/StarTreat"] = "Rock",
    ["Sticker/Flying Festive Bee"] = "BeeSway",
    ["Eggs/Silver"] = "EggHop",
    ["Eggs/Gold"] = "EggHop",
    ["Eggs/Diamond"] = "EggHop",
    ["Eggs/Mythic"] = "EggHop",
    ["Eggs/GiftedSilver"] = "EggHop",
    ["Eggs/GiftedGold"] = "EggHop",
    ["Eggs/GiftedDiamond"] = "EggHop",
    ["Eggs/GiftedMythic"] = "EggHop"
};
local u9 = {
    ["Eggs/NightBell"] = {
        X = 0.07,
        Y = -0.3
    }
};
local u10 = {
    Rock = true,
    BeeSway = true,
    EggHop = true,
    Pulse = true,
    Swing = true,
    Glitch = true,
    Float = true,
    Undulate = true,
    Spin = true,
    Pop = true,
    Glimmer = true,
    Shimmy = true,
    Still = true
};

local function ease(p11, p12, p13) -- Line: 312
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p11, 0, 1), p12, p13);
end;

local function numberOf(p14) -- Line: 317
    local v15 = 0;

    for i = 1, #p14 do
        v15 = (v15 * 31 + string.byte(p14, i)) % 100003;
        local _ = i;
    end;

    return v15;
end;

local function chance(p16, p17, p18) -- Line: 327
    local v19 = math.sin(p16 * 12.9898 + p17 * 78.233 + p18 * 37.719) * 43758.5453;

    return v19 - math.floor(v19);
end;

local function keyOf(p20, p21) -- Line: 333
    return tostring(p20) .. "/" .. tostring(p21);
end;

local function kindOf(p22, p23) -- Line: 337
    -- upvalues: u8 (copy), u10 (copy)
    local v24 = p23 and (u8[p22] or "Still") or "Shimmy";

    return not u10[v24] and "Still" or v24;
end;

local function pivotOf(p25, p26, u27, u28) -- Line: 346
    -- upvalues: u9 (copy), ReplicatedStorage (copy)
    local v29 = u9[p25];

    if v29 then
        return v29.X or 0, v29.Y or 0;
    end;

    if p26 ~= "Spin" and (p26 ~= "Swing" and (p26 ~= "Rock" and p26 ~= "BeeSway")) then
        return 0, 0;
    end;

    local u30 = 0;
    local u31 = 0;
    pcall(function() -- Line: 358
        -- upvalues: ReplicatedStorage (ref), u27 (copy), u28 (copy), u30 (ref), u31 (ref)
        local Measure = require(ReplicatedStorage.ItemClump).Placement({
            Size = 1,
            Category = u27,
            Type = u28
        }).Measure;

        if Measure and not Measure.Guessed then
            u30 = (Measure.Left + Measure.Right) / 2 - 0.5;
            u31 = (Measure.Top + Measure.Bottom) / 2 - 0.5;
        end;
    end);

    return u30, u31;
end;

local u32 = true;
local u33 = (-1 / 0);

local function glitchOk(p34) -- Line: 375
    -- upvalues: u33 (ref), ReplicatedStorage (copy), u32 (ref)
    if p34 - u33 > 1 then
        u33 = p34;
        local success, result = pcall(function() -- Line: 379
            -- upvalues: ReplicatedStorage (ref)
            return require(ReplicatedStorage.GlitchFX).IsEnabled();
        end);
        u32 = not success or result ~= false;
    end;

    return u32;
end;

local function lookAt(p35) -- Line: 387
    if not p35:IsDescendantOf(game) then
        return false;
    end;

    if not p35.Visible then
        return false;
    end;

    local AbsolutePosition = p35.AbsolutePosition;
    local AbsoluteSize = p35.AbsoluteSize;

    if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
        return false;
    end;

    local function outside(p36, p37) -- Line: 398
        -- upvalues: AbsolutePosition (copy), AbsoluteSize (copy)
        return (AbsolutePosition.X > p36.X + p37.X or (AbsolutePosition.X + AbsoluteSize.X < p36.X or AbsolutePosition.Y > p36.Y + p37.Y)) and true or AbsolutePosition.Y + AbsoluteSize.Y < p36.Y;
    end;

    local Parent = p35.Parent;

    while Parent do
        if Parent:IsA("GuiObject") then
            if not Parent.Visible then
                return false;
            end;

            if Parent.ClipsDescendants then
                local AbsolutePosition2 = Parent.AbsolutePosition;
                local AbsoluteSize2 = Parent.AbsoluteSize;

                if (AbsolutePosition.X > AbsolutePosition2.X + AbsoluteSize2.X or (AbsolutePosition.X + AbsoluteSize.X < AbsolutePosition2.X or AbsolutePosition.Y > AbsolutePosition2.Y + AbsoluteSize2.Y)) and true or AbsolutePosition.Y + AbsoluteSize.Y < AbsolutePosition2.Y then
                    return false;
                end;
            end;
        elseif Parent:IsA("LayerCollector") then
            if Parent:IsA("ScreenGui") and not Parent.Enabled then
                return false;
            end;

            local AbsolutePosition2 = Parent.AbsolutePosition;
            local AbsoluteSize2 = Parent.AbsoluteSize;

            return AbsolutePosition.X <= AbsolutePosition2.X + AbsoluteSize2.X and (AbsolutePosition.X + AbsoluteSize.X >= AbsolutePosition2.X and AbsolutePosition.Y <= AbsolutePosition2.Y + AbsoluteSize2.Y) and AbsolutePosition.Y + AbsoluteSize.Y >= AbsolutePosition2.Y;
        end;

        Parent = Parent.Parent;
    end;

    return false;
end;

local function turnIn(p38, p39, p40) -- Line: 426
    local v41 = p39 + p38.Phase * p40;

    return v41 % p40, math.floor(v41 / p40);
end;

local function periodOf(p42, p43) -- Line: 433
    return p43[1] + (p43[2] - p43[1]) * p42.Phase2;
end;

local u49 = {
    Still = function() -- Line: 440, Name: Still
        return 0, 1, 1, 0, 0, false;
    end,

    Pulse = function(p44, p45) -- Line: 444, Name: Pulse
        local v46 = math.sin(6.283185307179586 * (p45 / 2.4 + p44.Phase)) * 0.025 + 1;

        return 0, v46, v46, 0, 0, false;
    end,

    Swing = function(p47, p48) -- Line: 449, Name: Swing
        return math.sin(6.283185307179586 * (p48 / 2.2 + p47.Phase)) * 6, 1, 1, 0, 0, false;
    end
};

local function hideGhosts(p50) -- Line: 453
    if p50.GhostsOn then
        p50.GhostsOn = false;
        p50.GhostStep = nil;

        for _, v in ipairs(p50.Ghosts) do
            v.Visible = false;
        end;
    end;
end;

function u49.Glitch(p51, p52, p53) -- Line: 463
    -- upvalues: u2 (copy)
    if not p53.GlitchOk then
        if p51.GhostsOn then
            p51.GhostsOn = false;
            p51.GhostStep = nil;

            for _, v in ipairs(p51.Ghosts) do
                v.Visible = false;
            end;
        end;

        return 0, 1, 1, 0, 0, false;
    end;

    local v54 = u2;
    local v55 = v54[1] + (v54[2] - v54[1]) * p51.Phase2;
    local v56 = p52 + p51.Phase * v55;
    local math_floor_ret = math.floor(v56 / v55);
    local math_floor_ret2 = math.floor(v56 % v55 / 0.06);

    if math_floor_ret2 < 7 then
        local v57 = math.sin(math_floor_ret * 12.9898 + math_floor_ret2 * 78.233 + 37.719) * 43758.5453;

        if v57 - math.floor(v57) >= 0.3 then
            local v58 = math.sin(math_floor_ret * 12.9898 + math_floor_ret2 * 78.233 + 75.438) * 43758.5453;
            local v59 = ((v58 - math.floor(v58)) * 2 - 1) * 0.07;
            local v60 = math.sin(math_floor_ret * 12.9898 + math_floor_ret2 * 78.233 + 113.15700000000001) * 43758.5453;
            local v61 = ((v60 - math.floor(v60)) * 2 - 1) * 0.025;
            local v62 = math.sin(math_floor_ret * 12.9898 + math_floor_ret2 * 78.233 + 150.876) * 43758.5453;
            local v63 = 1 + ((v62 - math.floor(v62)) * 2 - 1) * 0.14;
            local v64 = math.sin(math_floor_ret * 12.9898 + math_floor_ret2 * 78.233 + 188.595) * 43758.5453;
            local v65 = 1 + ((v64 - math.floor(v64)) * 2 - 1) * 0.06;
            local v66 = math_floor_ret * 100 + math_floor_ret2;

            if #p51.Ghosts > 0 and p51.GhostStep ~= v66 then
                p51.GhostStep = v66;
                p51.GhostsOn = true;

                for i, v in ipairs(p51.Ghosts) do
                    local UDim2_fromScale = UDim2.fromScale;
                    local v67 = math.sin(math_floor_ret * 12.9898 + math_floor_ret2 * 78.233 + (5 + i) * 37.719) * 43758.5453;
                    local v68 = 0.5 + (i % 2 == 1 and 1 or -1) * 0.09 * (0.4 + 0.6 * (v67 - math.floor(v67)));
                    local v69 = math.sin(math_floor_ret * 12.9898 + math_floor_ret2 * 78.233 + (8 + i) * 37.719) * 43758.5453;
                    v.Position = UDim2_fromScale(v68, 0.5 + ((v69 - math.floor(v69)) * 2 - 1) * 0.03);
                    v.Visible = true;
                end;
            end;

            return 0, v63, v65, v59, v61, false;
        end;
    end;

    if p51.GhostsOn then
        p51.GhostsOn = false;
        p51.GhostStep = nil;

        for _, v in ipairs(p51.Ghosts) do
            v.Visible = false;
        end;
    end;

    return 0, 1, 1, 0, 0, false;
end;

local function swing(p70, p71, p72) -- Line: 499
    -- upvalues: TweenService (copy)
    local v73 = (p70 + p71 * p72 * 2) % (p72 * 2);

    if v73 < p72 then
        local Quad = Enum.EasingStyle.Quad;
        local InOut = Enum.EasingDirection.InOut;

        return -1 + 2 * TweenService:GetValue(math.clamp(v73 / p72, 0, 1), Quad, InOut);
    end;

    local Quad = Enum.EasingStyle.Quad;
    local InOut = Enum.EasingDirection.InOut;

    return 1 - 2 * TweenService:GetValue(math.clamp((v73 - p72) / p72, 0, 1), Quad, InOut);
end;

function u49.Rock(p74, p75) -- Line: 509
    return math.sin(3.141592653589793 * (p75 / 1.5 + p74.Phase * 2)) * 6, 1, 1, 0, 0, false;
end;

function u49.BeeSway(p76, p77) -- Line: 513
    -- upvalues: swing (copy)
    return 3 * swing(p77, p76.Phase, 1), 1, 1, 0, 0, false;
end;

function u49.EggHop(p78, p79) -- Line: 517
    -- upvalues: TweenService (copy), u7 (copy)
    local v80 = p79 % 5 - p78.Order * 0.12;

    if v80 < 0 or v80 >= 0.47 then
        return 0, 1, 1, 0, 0, false;
    end;

    local v81;

    if v80 < 0.12 then
        local Quad = Enum.EasingStyle.Quad;
        local Out = Enum.EasingDirection.Out;
        v81 = TweenService:GetValue(math.clamp(v80 / 0.12, 0, 1), Quad, Out);
    else
        local Bounce = Enum.EasingStyle.Bounce;
        local Out = Enum.EasingDirection.Out;
        v81 = 1 - TweenService:GetValue(math.clamp((v80 - 0.12) / 0.35, 0, 1), Bounce, Out);
    end;

    local v82 = 0;
    local v83 = 0;

    for _, v in ipairs(u7) do
        if v80 < 0.06 then
            local Sine = Enum.EasingStyle.Sine;
            local InOut = Enum.EasingDirection.InOut;
            v83 = v82 + (v - v82) * TweenService:GetValue(math.clamp(v80 / 0.06, 0, 1), Sine, InOut);
            break;
        end;

        v80 = v80 - 0.06;
        v82 = v;
    end;

    return v83, 1, 1, 0, -0.083 * v81, false;
end;

function u49.Float(p84, p85) -- Line: 547
    local v86 = math.sin(6.283185307179586 * (p85 / 3.2 + p84.Phase)) * 0.03;

    return math.sin(6.283185307179586 * (p85 / 5.44 + p84.Phase2)) * 1.5, 1, 1, 0, v86, false;
end;

function u49.Undulate(p87, p88) -- Line: 553
    return 0, 1, math.sin(6.283185307179586 * (p88 / 1.6 + p87.Phase)) * 0.025 + 1, 0, 0, true;
end;

function u49.Spin(p89, p90) -- Line: 557
    -- upvalues: u4 (copy), TweenService (copy)
    local v91 = u4;
    local v92 = v91[1] + (v91[2] - v91[1]) * p89.Phase2;
    local v93 = p90 + p89.Phase * v92;
    local v94 = v93 % v92;
    math.floor(v93 / v92);

    if v94 >= 0.45 then
        return 0, 1, 1, 0, 0, false;
    end;

    local Quart = Enum.EasingStyle.Quart;
    local Out = Enum.EasingDirection.Out;

    return 360 * TweenService:GetValue(math.clamp(v94 / 0.45, 0, 1), Quart, Out), 1, 1, 0, 0, false;
end;

function u49.Pop(p95, p96) -- Line: 563
    -- upvalues: u5 (copy), TweenService (copy)
    local v97 = u5;
    local v98 = v97[1] + (v97[2] - v97[1]) * p95.Phase2;
    local v99 = p96 + p95.Phase * v98;
    local v100 = v99 % v98;
    math.floor(v99 / v98);

    if v100 >= 1.2 then
        return 0, 1, 1, 0, 0, true;
    end;

    local Elastic = Enum.EasingStyle.Elastic;
    local Out = Enum.EasingDirection.Out;

    return 0, 1, 1 - 0.1 * (1 - TweenService:GetValue(math.clamp(v100 / 1.2, 0, 1), Elastic, Out)), 0, 0, true;
end;

function u49.Glimmer(p101, p102) -- Line: 570
    local Glimmer = p101.Glimmer;

    if Glimmer then
        local v103 = p102 + p101.Phase * 2.8;
        local v104 = v103 % 2.8;
        math.floor(v103 / 2.8);

        if v104 < 0.45 then
            Glimmer.Gradient.Offset = Vector2.new(-1 + 2 * (v104 / 0.45), 0);

            if not p101.GlimmerOn then
                p101.GlimmerOn = true;
                Glimmer.Canvas.Visible = true;
            end;
        elseif p101.GlimmerOn then
            p101.GlimmerOn = false;
            Glimmer.Canvas.Visible = false;
        end;
    end;

    return 0, 1, 1, 0, 0, false;
end;

function u49.Shimmy(p105, p106, p107) -- Line: 589
    local v108 = (p106 + p107.Phase * 4.5) % 4.5 - p105.Order * 0.14;

    if v108 < 0 or v108 >= 0.4 then
        return 0, 1, 1, 0, 0, false;
    end;

    local v109 = v108 / 0.4;
    local math_sin_ret = math.sin(3.141592653589793 * v109);
    local v110 = 18.84955592153876 * v109;

    return math.sin(v110) * 6 * math_sin_ret, 1, 1, math.sin(v110 + 1.5707963267948966) * 0.03 * math_sin_ret * math.sin(3.141592653589793 * v109), 0, false;
end;

local function place(p111, p112, p113, p114, p115, p116, p117) -- Line: 599
    if p112 == p111.Turned and (p113 == p111.Wide and (p114 == p111.High and (p115 == p111.Right and p116 == p111.Down))) then
        return;
    end;

    p111.Turned = p112;
    p111.Wide = p113;
    p111.High = p114;
    p111.Right = p115;
    p111.Down = p116;
    local v118 = p111.Turn + p112;
    local v119 = p111.X + p115 * p111.W;
    local v120 = p111.Y + p116 * p111.H;

    if p112 ~= 0 and (p111.PivotX ~= 0 or p111.PivotY ~= 0) then
        local v121 = p111.PivotX * p111.W;
        local v122 = p111.PivotY * p111.H;
        local math_rad_ret = math.rad(p111.Turn);
        local math_rad_ret2 = math.rad(v118);
        local math_cos_ret = math.cos(math_rad_ret);
        local math_sin_ret = math.sin(math_rad_ret);
        local math_cos_ret2 = math.cos(math_rad_ret2);
        local math_sin_ret2 = math.sin(math_rad_ret2);
        v119 = v119 + (v121 * math_cos_ret - v122 * math_sin_ret - (v121 * math_cos_ret2 - v122 * math_sin_ret2));
        v120 = v120 + (v121 * math_sin_ret + v122 * math_cos_ret - (v121 * math_sin_ret2 + v122 * math_cos_ret2));
    end;

    if p117 and p114 ~= 1 then
        local v123 = (1 - p114) * p111.H / 2;
        local math_rad_ret = math.rad(v118);
        v119 = v119 - math.sin(math_rad_ret) * v123;
        v120 = v120 + math.cos(math_rad_ret) * v123;
    end;

    local v124, v125;

    if p111.InPixels then
        v124 = p111.BasePosition + UDim2.fromOffset(v119, v120);
        v125 = UDim2.fromOffset(p111.W * p113, p111.H * p114);
    else
        v124 = UDim2.fromScale(v119, v120);
        v125 = UDim2.fromScale(p111.W * p113, p111.H * p114);
    end;

    for _, v in ipairs(p111.Groups) do
        v.Rotation = v118;
        v.Position = v124;
        v.Size = v125;
    end;
end;

local function reachIn(p126, p127) -- Line: 649
    local v128 = #p126.Reach;
    local math_floor_ret = math.floor(p127 % 360 / (360 / v128));

    return math.min(p126.Reach[math_floor_ret % v128 + 1], p126.Reach[(math_floor_ret + 1) % v128 + 1]);
end;

local function glimmerAreaOf(p129, u130, u131) -- Line: 658
    -- upvalues: u6 (copy), ReplicatedStorage (copy)
    if u6[p129] then
        return u6[p129];
    end;

    local u132 = {
        X = 0.5,
        Y = 0.5,
        W = 0.7,
        H = 0.7,
        Round = 0.5
    };
    pcall(function() -- Line: 668
        -- upvalues: ReplicatedStorage (ref), u130 (copy), u131 (copy), u132 (ref)
        local Measure = require(ReplicatedStorage.ItemClump).Placement({
            Size = 1,
            Category = u130,
            Type = u131
        }).Measure;

        if not Measure or (Measure.Guessed or (type(Measure.Reach) ~= "table" or (#Measure.Reach < 8 or not (Measure.Width and (Measure.Height and (Measure.Width > 0 and Measure.Height > 0)))))) then
            return;
        end;

        local v133 = #Measure.Reach;
        local math_floor_ret = math.floor(0 / (360 / v133));
        local math_min_ret = math.min(Measure.Reach[math_floor_ret % v133 + 1], Measure.Reach[(math_floor_ret + 1) % v133 + 1]);
        local v134 = #Measure.Reach;
        local math_floor_ret2 = math.floor(90 / (360 / v134));
        local math_min_ret2 = math.min(Measure.Reach[math_floor_ret2 % v134 + 1], Measure.Reach[(math_floor_ret2 + 1) % v134 + 1]);
        local v135 = #Measure.Reach;
        local math_floor_ret3 = math.floor(180 / (360 / v135));
        local math_min_ret3 = math.min(Measure.Reach[math_floor_ret3 % v135 + 1], Measure.Reach[(math_floor_ret3 + 1) % v135 + 1]);
        local v136 = #Measure.Reach;
        local math_floor_ret4 = math.floor(270 / (360 / v136));
        local math_min_ret4 = math.min(Measure.Reach[math_floor_ret4 % v136 + 1], Measure.Reach[(math_floor_ret4 + 1) % v136 + 1]);
        local v137 = (math_min_ret - math_min_ret3) / 2;
        local v138 = (math_min_ret2 - math_min_ret4) / 2;
        local v139 = (math_min_ret + math_min_ret3) / 2;
        local v140 = (math_min_ret2 + math_min_ret4) / 2;
        local v141 = 0.92;

        while v141 > 0.4 do
            local v142 = v139 * v141;
            local v143 = v140 * v141;
            local math_min_ret5 = math.min(v142, v143);
            local v144 = true;

            for i = 0, 47 do
                local math_rad_ret = math.rad(i * 7.5);
                local math_cos_ret = math.cos(math_rad_ret);
                local math_sin_ret = math.sin(math_rad_ret);
                local v145 = v137 + (math_cos_ret >= 0 and 1 or -1) * (v142 - math_min_ret5) + math_cos_ret * math_min_ret5;
                local v146 = v138 + (math_sin_ret >= 0 and 1 or -1) * (v143 - math_min_ret5) + math_sin_ret * math_min_ret5;
                local math_sqrt_ret = math.sqrt(v145 * v145 + v146 * v146);
                local math_atan2_ret = math.atan2(v146, v145);
                local math_deg_ret = math.deg(math_atan2_ret);
                local v147 = #Measure.Reach;
                local math_floor_ret5 = math.floor(math_deg_ret % 360 / (360 / v147));

                if math.min(Measure.Reach[math_floor_ret5 % v147 + 1], Measure.Reach[(math_floor_ret5 + 1) % v147 + 1]) < math_sqrt_ret then
                    v144 = false;
                    break;
                end;

                local _ = i;
            end;

            if v144 then
                break;
            end;

            v141 = v141 - 0.04;
        end;

        u132 = {
            Round = 0.5,
            X = 0.5 + v137 / Measure.Width,
            Y = 0.5 + v138 / Measure.Height,
            W = v139 * v141 * 2 / Measure.Width,
            H = v140 * v141 * 2 / Measure.Height
        };
    end);

    return u132;
end;

local function makeGlimmer(p148, p149) -- Line: 709
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "Glimmer";
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.BorderSizePixel = 0;
    CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5);
    CanvasGroup.Position = UDim2.fromScale(p149.X, p149.Y);
    CanvasGroup.Size = UDim2.fromScale(p149.W, p149.H);
    CanvasGroup.ZIndex = 3;
    CanvasGroup.Visible = false;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(p149.Round or 0.5, 0);
    UICorner.Parent = CanvasGroup;
    local Frame = Instance.new("Frame");
    Frame.Name = "Stripe";
    Frame.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = CanvasGroup;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 20;
    UIGradient.Offset = Vector2.new(-1, 0);
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.35, 1),
        NumberSequenceKeypoint.new(0.5, 0.35),
        NumberSequenceKeypoint.new(0.65, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
    UIGradient.Parent = Frame;
    CanvasGroup.Parent = p148;
end;

local function glimmerOf(p150) -- Line: 754
    local Glimmer = p150:FindFirstChild("Glimmer");
    local v151;

    if Glimmer then
        v151 = Glimmer:FindFirstChild("Stripe");
    else
        v151 = Glimmer;
    end;

    if v151 then
        v151 = v151:FindFirstChildOfClass("UIGradient");
    end;

    return v151 and {
        Canvas = Glimmer,
        Gradient = v151
    } or nil;
end;

local function newItem(p152, p153, p154, p155, p156, p157) -- Line: 764
    -- upvalues: pivotOf (copy)
    local v158, v159 = pivotOf(p154, p155, p156, p157);

    return {
        Glimmer = nil,
        InPixels = false,
        BasePosition = nil,
        X = 0,
        Y = 0,
        W = 0,
        H = 0,
        Turn = 0,
        Order = 0,
        Turned = 0,
        Wide = 1,
        High = 1,
        Right = 0,
        Down = 0,
        Index = p153,
        Key = p154,
        Kind = p155,
        Groups = {},
        Ghosts = {},
        PivotX = v158,
        PivotY = v159,
        Phase = (p152.Seed + p153 * 37) % 100 / 100,
        Phase2 = (p152.Seed * 7 + p153 * 13) % 100 / 100
    };
end;

local u160 = {};

local function drawBundle(p161, u162) -- Line: 784
    -- upvalues: ReplicatedStorage (copy), u8 (copy), u10 (copy), u3 (copy), makeGlimmer (copy), glimmerAreaOf (copy)
    local ItemClump = require(ReplicatedStorage.ItemClump);
    local EggBeeFace = require(ReplicatedStorage.Gui.EggBeeFace);
    local v163 = ItemClump.Decode(p161);

    if not v163 then
        return nil;
    end;

    if EggBeeFace then
        for _, v in ipairs(v163.Pictures) do
            if v.Category == "Eggs" then
                local Picture = EggBeeFace.GetPicture(v.Type);

                if Picture then
                    v.Image = Picture;
                end;
            end;
        end;
    end;

    local v164, v165 = ItemClump.Draw(v163, {
        Stroke = "Copies",
        Track = true,
        Size = u162
    });

    if not v164 then
        return nil;
    end;

    local v166 = 0;
    local v167 = nil;

    for i, v in ipairs(v163.Pictures) do
        local v168 = tonumber(v.Size) or 0;

        if v166 < v168 then
            v167 = i;
            v166 = v168;
        end;
    end;

    local v169 = {};
    local v170 = {};
    local v171 = {};

    for i, v in ipairs(v163.Pictures) do
        local v172 = v165.Objects and v165.Objects[i];
        local v173 = v;
        local v174 = i;
        local v175 = nil;

        for _, v2 in ipairs(v172 or {}) do
            if v2.X == 0 and (v2.Y == 0 and v2.Label.Name ~= "Stroke") then
                v175 = v2.Label;
            end;
        end;

        if v175 and (v175.Size.X.Offset > 0 and v175.Size.Y.Offset > 0) then
            local Offset = v175.Size.X.Offset;
            local Offset2 = v175.Size.Y.Offset;
            local Offset3 = v175.Position.X.Offset;
            local Offset4 = v175.Position.Y.Offset;
            local Rotation = v175.Rotation;
            local math_rad_ret = math.rad(Rotation);
            local math_cos_ret = math.cos(math_rad_ret);
            local math_sin_ret = math.sin(math_rad_ret);

            local function newGroup(p176) -- Line: 848
                -- upvalues: Offset3 (copy), u162 (copy), Offset4 (copy), Offset (copy), Offset2 (copy), Rotation (copy)
                local Frame = Instance.new("Frame");
                Frame.Name = p176;
                Frame.BackgroundTransparency = 1;
                Frame.BorderSizePixel = 0;
                Frame.AnchorPoint = Vector2.new(0.5, 0.5);
                Frame.Position = UDim2.fromScale(Offset3 / u162, Offset4 / u162);
                Frame.Size = UDim2.fromScale(Offset / u162, Offset2 / u162);
                Frame.Rotation = Rotation;

                return Frame;
            end;

            local v177 = newGroup("P" .. v174);
            local v178 = nil;

            for _, v2 in ipairs(v172) do
                local Label = v2.Label;
                local v179;

                if Label == v175 then
                    v179 = v177;
                else
                    v178 = v178 or newGroup("S" .. v174);
                    v179 = v178;
                end;

                local v180 = v2.X * math_cos_ret + v2.Y * math_sin_ret;
                local v181 = v2.Y * math_cos_ret - v2.X * math_sin_ret;
                Label.Rotation = 0;
                Label.Position = UDim2.fromScale(0.5 + v180 / Offset, 0.5 + v181 / Offset2);
                Label.Size = UDim2.fromScale(1, 1);
                Label.Parent = v179;
            end;

            v175.Name = "Picture";
            v175.ZIndex = 2;
            local Type = v173.Type;
            local v182 = tostring(v173.Category) .. "/" .. tostring(Type);
            local v183 = v174 == v167 and (u8[v182] or "Still") or "Shimmy";
            local v184 = not u10[v183] and "Still" or v183;

            if v184 == "Glitch" then
                for i2, v2 in ipairs(u3) do
                    local v185 = v175:Clone();
                    v185.Name = "Ghost" .. i2;
                    v185.ImageColor3 = v2;
                    v185.ImageTransparency = 0.45;
                    v185.ZIndex = 1;
                    v185.Visible = false;
                    v185.Parent = v177;
                end;
            elseif v184 == "Glimmer" then
                makeGlimmer(v177, (glimmerAreaOf(v182, v173.Category, v173.Type)));
            end;

            if EggBeeFace and (v173.Category == "Eggs" and EggBeeFace.GetBee(v173.Type)) then
                v175:SetAttribute("EggType", v173.Type);
            end;

            table.insert(v169, {
                Order = 0,
                Index = v174,
                Key = v182,
                Kind = v184,
                Category = v173.Category,
                Type = v173.Type,
                Center = v174 == v167,
                X = Offset3 / u162,
                Y = Offset4 / u162,
                W = Offset / u162,
                H = Offset2 / u162,
                Turn = Rotation
            });

            if v178 then
                table.insert(v170, v178);
            end;

            table.insert(v171, v177);
        end;
    end;

    for _, child in ipairs(v164:GetChildren()) do
        child:Destroy();
    end;

    for i, v in ipairs(v170) do
        v.ZIndex = i;
        v.Parent = v164;
    end;

    for i, v in ipairs(v171) do
        v.ZIndex = #v170 + i;
        v.Parent = v164;
    end;

    local v186 = nil;

    for _, v in ipairs(v169) do
        if v.Center then
            v186 = v;
        end;
    end;

    if v186 then
        local v187 = {};

        for _, v in ipairs(v169) do
            if not v.Center then
                local math_atan2_ret = math.atan2(v.Y - v186.Y, v.X - v186.X);
                v.Around = (math.deg(math_atan2_ret) - 180) % 360;
                table.insert(v187, v);
            end;
        end;

        table.sort(v187, function(p188, p189) -- Line: 953
            if p188.Around == p189.Around then
                return p188.Index < p189.Index;
            end;

            return p188.Around < p189.Around;
        end);

        for i, v in ipairs(v187) do
            v.Order = i - 1;
        end;
    end;

    v164.Name = "IconBundle";
    v164.AnchorPoint = Vector2.new(0.5, 0.5);
    v164.Position = UDim2.fromScale(0.5, 0.5);

    return v164, v169;
end;

local function showBundle(p190, p191) -- Line: 970
    -- upvalues: ReplicatedStorage (copy), u160 (copy), drawBundle (copy), newItem (copy), u3 (copy), glimmerOf (copy)
    local Holder = p190.Holder;
    local v192 = require(ReplicatedStorage.ItemClump).TextOf(p191);

    if not v192 then
        v192 = ReplicatedStorage.BundleTypes.BeeBearsCatalog26:FindFirstChild("IconBundles");

        if v192 then
            v192 = require(v192)[p191];
        end;
    end;

    if type(v192) ~= "string" then
        return false;
    end;

    local Size = Holder.Size;

    if Size.X.Scale ~= 0 or Size.Y.Scale ~= 0 then
        return false;
    end;

    local math_floor_ret = math.floor(Size.X.Offset * 1.1 + 0.5);

    if math_floor_ret < 8 then
        return false;
    end;

    local v193 = u160[p191];

    if not (v193 and (v193.Text == v192 and v193.Side == math_floor_ret)) then
        local v194, v195 = drawBundle(v192, math_floor_ret);

        if not v194 then
            return false;
        end;

        if v193 then
            v193.Frame:Destroy();
        end;

        v193 = {
            Text = v192,
            Side = math_floor_ret,
            Frame = v194,
            Items = v195
        };
        u160[p191] = v193;
    end;

    local v196 = v193.Frame:Clone();
    local EggBeeFace = require(ReplicatedStorage.Gui.EggBeeFace);
    local v197 = {};

    for _, v in ipairs(v193.Items) do
        local v198 = v196:FindFirstChild("P" .. v.Index);
        local v199 = v196:FindFirstChild("S" .. v.Index);

        if v198 then
            local Picture = v198:FindFirstChild("Picture");
            local v200;

            if Picture then
                v200 = Picture:GetAttribute("EggType");
            else
                v200 = Picture;
            end;

            if EggBeeFace and v200 then
                EggBeeFace.Attach(Picture, v200);
            end;

            local v201 = newItem(p190, v.Index, v.Key, v.Kind, v.Category, v.Type);
            v201.Groups = v199 and ({ v199, v198 } or { v198 }) or { v198 };
            local Y = v.Y;
            local W = v.W;
            local H = v.H;
            local Turn = v.Turn;
            v201.X = v.X;
            v201.Y = Y;
            v201.W = W;
            v201.H = H;
            v201.Turn = Turn;
            v201.Order = v.Order;
            v201.Center = v.Center;

            for i = 1, #u3 do
                local v202 = v198:FindFirstChild("Ghost" .. i);
                local v203;

                if v202 then
                    table.insert(v201.Ghosts, v202);
                    v203 = i;
                else
                    v203 = i;
                end;
            end;

            v201.Glimmer = glimmerOf(v198);
            table.insert(v197, v201);
        end;
    end;

    v196.Parent = Holder;
    Holder.Image = "";
    p190.Items = v197;

    return true;
end;

local u204 = nil;

local function eggOrderOf(p205) -- Line: 1047
    -- upvalues: u204 (ref), ReplicatedStorage (copy), u8 (copy)
    if not u204 then
        u204 = {};
        pcall(function() -- Line: 1050
            -- upvalues: ReplicatedStorage (ref), u8 (ref), u204 (ref)
            local BundleTypes = require(ReplicatedStorage.BundleTypes);
            local v206 = 0;

            for _, v in ipairs(BundleTypes.XMAS_SORTED_LIST_26) do
                local v207 = BundleTypes.Get(v);

                if v207 then
                    if type(v207.Packs) == "table" then
                        v207 = v207.Packs[1];
                    else
                        v207 = false;
                    end;
                end;

                if v207 then
                    local Type = v207.Type;

                    if u8[tostring(v207.Category) .. "/" .. tostring(Type)] == "EggHop" then
                        u204[v] = v206;
                        v206 = v206 + 1;
                    end;
                end;
            end;
        end);
    end;

    return u204[p205] or 0;
end;

local function showPlain(p208, p209) -- Line: 1066
    -- upvalues: u8 (copy), u10 (copy), newItem (copy), makeGlimmer (copy), glimmerAreaOf (copy), glimmerOf (copy), eggOrderOf (copy)
    local Holder = p208.Holder;
    local Size = Holder.Size;

    if Size.X.Scale ~= 0 or Size.Y.Scale ~= 0 then
        return;
    end;

    local Offset = Size.X.Offset;
    local Offset2 = Size.Y.Offset;

    if math.min(Offset, Offset2) < 8 then
        return;
    end;

    local v210;

    if type(p209.Packs) == "table" then
        v210 = p209.Packs[1];
    else
        v210 = false;
    end;

    local v211;

    if v210 then
        v211 = v210.Category;
    else
        v211 = v210;
    end;

    if v210 then
        v210 = v210.Type;
    end;

    local v212 = tostring(v211) .. "/" .. tostring(v210);
    local v213 = u8[v212] or "Still";
    local v214 = not u10[v213] and "Still" or v213;

    if v214 == "Still" then
        return;
    end;

    local v215 = newItem(p208, 1, v212, v214, v211, v210);

    if v214 == "Glimmer" then
        makeGlimmer(Holder, (glimmerAreaOf(v212, v211, v210)));
        v215.Glimmer = glimmerOf(Holder);
    elseif v214 == "EggHop" then
        v215.Order = eggOrderOf(p208.Name);
    end;

    local AnchorPoint = Holder.AnchorPoint;
    Holder.Position = Holder.Position + UDim2.fromOffset(Offset * (0.5 - AnchorPoint.X), Offset2 * (0.5 - AnchorPoint.Y));
    Holder.AnchorPoint = Vector2.new(0.5, 0.5);
    v215.InPixels = true;
    v215.BasePosition = Holder.Position;
    v215.Groups = { Holder };
    local Rotation = Holder.Rotation;
    v215.W = Offset;
    v215.H = Offset2;
    v215.Turn = Rotation;
    p208.Items = { v215 };
end;

local u216 = {};
local u217 = nil;

local function stepIcon(p218, p219) -- Line: 1113
    -- upvalues: lookAt (copy), u33 (ref), ReplicatedStorage (copy), u32 (ref), place (copy), u49 (copy)
    if p218.NextLook <= p219 then
        p218.NextLook = p219 + 0.25;
        local Holder = p218.Holder;

        if Holder:IsDescendantOf(game) then
            p218.WasInGame = true;
        elseif p218.WasInGame or p219 - p218.Made > 5 then
            return false;
        end;

        p218.Shown = lookAt(Holder);

        if p219 - u33 > 1 then
            u33 = p219;
            local success, result = pcall(function() -- Line: 379
                -- upvalues: ReplicatedStorage (ref)
                return require(ReplicatedStorage.GlitchFX).IsEnabled();
            end);
            u32 = not success or result ~= false;
        end;

        p218.GlitchOk = u32;
    end;

    if p218.Shown then
        for _, v in ipairs(p218.Items) do
            place(v, u49[v.Kind](v, p219, p218));
        end;
    end;

    return true;
end;

local function step() -- Line: 1141
    -- upvalues: u216 (copy), stepIcon (copy), u217 (ref)
    local os_clock_ret = os.clock();

    for i = #u216, 1, -1 do
        local success, result = pcall(stepIcon, u216[i], os_clock_ret);

        if not success then
            warn("[CatalogIcons] An icon of the catalog stopped moving: " .. tostring(result));
            result = false;
        end;

        local v220;

        if result then
            v220 = i;
        else
            table.remove(u216, i);
            v220 = i;
        end;
    end;

    if #u216 == 0 and u217 then
        u217:Disconnect();
        u217 = nil;
    end;
end;

local u221 = {};
local u222 = nil;

local function flyToTab(p223) -- Line: 1170
    -- upvalues: u221 (copy), lookAt (copy), ReplicatedStorage (copy), Players (copy), u222 (ref), GuiService (copy), RunService (copy), TweenService (copy)
    local v224 = 0;
    local v225;

    while true do
        v225 = u221[p223];

        if v225 and lookAt(v225.Holder) then
            break;
        end;

        if v224 > 0.5 then
            return;
        end;

        v224 = v224 + task.wait();
    end;

    local Holder = v225.Holder;
    local Singleton = require(ReplicatedStorage.Gui.EggMenu).GetSingleton();
    local v226;

    if Singleton then
        v226 = Singleton.Tab;
    else
        v226 = Singleton;
    end;

    if v226 then
        v226 = v226:FindFirstChild("Icon") or v226;
    end;

    if not (v226 and lookAt(v226)) then
        return;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    if not LocalPlayer then
        return;
    end;

    if not (u222 and u222.Parent) then
        u222 = Instance.new("ScreenGui");
        u222.Name = "CatalogIconFlight";
        u222.ResetOnSpawn = false;
        u222.IgnoreGuiInset = true;
        u222.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
        u222.DisplayOrder = 11;
        u222.Parent = LocalPlayer;
    end;

    local GuiInset = GuiService:GetGuiInset();

    local function middleOf(p227) -- Line: 1207
        -- upvalues: GuiInset (copy)
        local v228 = p227.AbsolutePosition + p227.AbsoluteSize / 2;
        local v229 = p227:FindFirstAncestorWhichIsA("ScreenGui");

        if not (v229 and v229.IgnoreGuiInset) then
            v228 = v228 + GuiInset;
        end;

        return v228;
    end;

    local v230 = {};

    if Holder:FindFirstChild("IconBundle") then
        for _, v in ipairs(v225.Items) do
            local v231 = v.Groups[#v.Groups];
            local v232;

            if v231 then
                v232 = v231:FindFirstChild("Picture");
            else
                v232 = v231;
            end;

            if v232 then
                table.insert(v230, {
                    Label = v232,
                    Frame = v231,
                    Rank = v.Center and -1 or v.Order
                });
            end;
        end;

        table.sort(v230, function(p233, p234) -- Line: 1228
            return p233.Rank < p234.Rank;
        end);
    elseif Holder.Image ~= "" then
        table.insert(v230, {
            Rank = -1,
            Label = Holder,
            Frame = Holder
        });
    end;

    if #v230 == 0 then
        return;
    end;

    local u235 = {};

    for i, v in ipairs(v230) do
        local v236;

        if v.Label == Holder then
            v236 = Instance.new("ImageLabel");
            v236.Image = Holder.Image;
            v236.ImageRectOffset = Holder.ImageRectOffset;
            v236.ImageRectSize = Holder.ImageRectSize;
            v236.ImageColor3 = Holder.ImageColor3;
            v236.ScaleType = Holder.ScaleType;
        else
            v236 = v.Label:Clone();
        end;

        local Frame = v.Frame;
        local v237 = Frame.AbsolutePosition + Frame.AbsoluteSize / 2;
        local v238 = Frame:FindFirstAncestorWhichIsA("ScreenGui");

        if not (v238 and v238.IgnoreGuiInset) then
            v237 = v237 + GuiInset;
        end;

        local AbsoluteSize = Frame.AbsoluteSize;
        v236.Name = "Copy" .. i;
        v236.BackgroundTransparency = 1;
        v236.BorderSizePixel = 0;
        v236.AnchorPoint = Vector2.new(0.5, 0.5);
        v236.Position = UDim2.fromOffset(v237.X, v237.Y);
        v236.Size = UDim2.fromOffset(AbsoluteSize.X, AbsoluteSize.Y);
        v236.Rotation = Frame.AbsoluteRotation;
        v236.ZIndex = #v230 - i + 1;
        v236.Visible = true;
        v236.Parent = u222;
        u235[i] = {
            Landed = false,
            Copy = v236,
            From = v237,
            Size = AbsoluteSize,
            Turn = Frame.AbsoluteRotation
        };
    end;

    local u239 = u235[1];
    local v240 = v226.AbsolutePosition + v226.AbsoluteSize / 2;
    local v241 = v226:FindFirstAncestorWhichIsA("ScreenGui");

    if not (v241 and v241.IgnoreGuiInset) then
        v240 = v240 + GuiInset;
    end;

    local u242 = v240 - u239.From;
    local Magnitude = u242.Magnitude;

    if Magnitude < 1 then
        for _, v in ipairs(u235) do
            v.Copy:Destroy();
        end;

        return;
    end;

    local u243 = Vector2.new(-u242.Y, u242.X) / Magnitude;
    local u244 = u239.Size.X * 0.3;
    local u245 = u239.Size.X * 0.7 / (2 * Magnitude / 0.4);
    local os_clock_ret = os.clock();
    local u246 = #u235;
    local u247 = nil;
    u247 = RunService.RenderStepped:Connect(function() -- Line: 1289
        -- upvalues: os_clock_ret (copy), u235 (copy), u245 (copy), u246 (ref), Singleton (copy), TweenService (ref), u239 (copy), u242 (copy), u243 (copy), u244 (copy), u247 (ref)
        local v248 = os.clock() - os_clock_ret;

        for i, v in ipairs(u235) do
            if not v.Landed then
                local v249 = (v248 - (i - 1) * u245) / 0.4;

                if v249 >= 1 then
                    v.Landed = true;
                    u246 = u246 - 1;
                    v.Copy:Destroy();
                    pcall(function() -- Line: 1304
                        -- upvalues: Singleton (ref)
                        Singleton.ShakeTab();
                    end);
                elseif v249 > 0 then
                    local Quad = Enum.EasingStyle.Quad;
                    local InOut = Enum.EasingDirection.InOut;
                    local Value = TweenService:GetValue(math.clamp(v249, 0, 1), Quad, InOut);
                    local Quad2 = Enum.EasingStyle.Quad;
                    local Out = Enum.EasingDirection.Out;
                    local v250 = 1 - TweenService:GetValue(math.clamp(Value / 0.3, 0, 1), Quad2, Out);
                    local v251 = u239.From + u242 * Value + u243 * (u244 * math.sin(12.566370614359172 * Value) * math.sin(3.141592653589793 * Value)) + (v.From - u239.From) * v250;
                    local v252 = 1 + -0.4 * Value;
                    local Copy = v.Copy;
                    Copy.Position = UDim2.fromOffset(v251.X, v251.Y);
                    Copy.Size = UDim2.fromOffset(v.Size.X * v252, v.Size.Y * v252);
                    Copy.Rotation = v.Turn * v250;
                end;
            end;
        end;

        if u246 <= 0 then
            u247:Disconnect();
        end;
    end);
end;

function v1.Bought(u253) -- Line: 1336
    -- upvalues: flyToTab (copy)
    task.spawn(function() -- Line: 1343
        -- upvalues: flyToTab (ref), u253 (copy)
        local success, result = pcall(flyToTab, u253);

        if not success then
            warn("[CatalogIcons] The pictures of \"" .. tostring(u253) .. "\" did not go to the Eggs tab: " .. tostring(result));
        end;
    end);
end;

function v1.Show(p254, p255, p256) -- Line: 1354
    -- upvalues: showBundle (copy), showPlain (copy), u221 (copy), u216 (copy), u217 (ref), RunService (copy), step (copy)
    if not (p254 and (p254:IsA("ImageLabel") and type(p255) == "table")) then
        return false;
    end;

    local v257 = tostring(p256 or (p255.DisplayName or ""));
    local v258 = 0;

    for i = 1, #v257 do
        v258 = (v258 * 31 + string.byte(v257, i)) % 100003;
        local _ = i;
    end;

    local v259 = {
        NextLook = 0,
        WasInGame = false,
        Shown = false,
        GlitchOk = true,
        Holder = p254,
        Name = p256,
        Items = {},
        Seed = v258,
        Phase = v258 % 1000 / 1000,
        Made = os.clock()
    };
    local v260 = false;

    if type(p255.IconBundle) == "string" then
        local Image = p254.Image;
        local success, result = pcall(showBundle, v259, p255.IconBundle);

        if success then
            v260 = result == true;
        else
            warn("[CatalogIcons] The bundle \"" .. p255.IconBundle .. "\" could not be drawn, so its offer shows its one picture: " .. tostring(result));
            local IconBundle = p254:FindFirstChild("IconBundle");

            if IconBundle then
                IconBundle:Destroy();
            end;

            p254.Image = Image;
            v259.Items = {};
        end;
    end;

    if not v260 then
        local success, result = pcall(showPlain, v259, p255);

        if not success then
            warn("[CatalogIcons] The picture of \"" .. tostring(p256) .. "\" stands still: " .. tostring(result));
            v259.Items = {};
        end;
    end;

    if p256 then
        u221[p256] = v259;
    end;

    if #v259.Items > 0 then
        table.insert(u216, v259);

        if not u217 then
            u217 = RunService.RenderStepped:Connect(step);
        end;
    end;

    return v260;
end;

return v1;