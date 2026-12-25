-- Decompiled with Potassium's decompiler.

local v1 = {};
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Players = game:GetService("Players");
local u2 = { 5, -3, 0 };
local u3 = { 0.07, 0.09, 0.09 };
local u4 = {
    ["Eggs/Snowflake"] = true,
    ["Beequip/Paper Angel"] = true
};
local u5 = {
    ["Eggs/Choose-A-Mythic"] = true,
    ["Eggs/Star"] = true
};
local u6 = {
    ["Eggs/Turpentine"] = true,
    ["Eggs/Choose-A-Mythic"] = true,
    ["Eggs/SuperSmoothie"] = true
};
local u7 = { 3.5, 7 };
local u8 = { 0.5, 3 };
local u9 = {
    ["Eggs/RuneShards"] = true
};
local u10 = { 3, 5.5 };
local u11 = { Color3.fromRGB(60, 225, 245), Color3.fromRGB(160, 90, 240) };

local function beequipLevel(u12) -- Line: 319
    -- upvalues: ReplicatedStorage (copy)
    local u13 = nil;
    pcall(function() -- Line: 322
        -- upvalues: ReplicatedStorage (ref), u12 (copy), u13 (ref)
        local v14 = require(ReplicatedStorage.Beequips.BeequipTypes).Get(u12);
        local v15;

        if v14 then
            v15 = v14.Requirements;
        else
            v15 = v14;
        end;

        if type(v15) == "table" then
            if type(v15.Lvl) == "number" then
                u13 = v15.Lvl;
            else
                for _, v in pairs(v15) do
                    if type(v) == "table" and type(v.Lvl) == "number" then
                        u13 = v.Lvl;
                    end;
                end;
            end;
        end;

        if not (u13 or (not v14 or type(v14.Lvl) ~= "number")) then
            u13 = v14.Lvl;
        end;
    end);

    return u13;
end;

local u16 = {
    GiftedLionBee = "Lion",
    GiftedFrostyBee = "Frosty",
    GiftedDiamondBee = "Diamond"
};
local u17 = {
    GiftedLionBee = { {
            Wide = 0.5,
            High = 0.54,
            X = 0.1,
            Y = 0.08
        }, {
            Wide = 0.33,
            High = 0.15,
            X = -0.31,
            Y = 0.08
        }, {
            Wide = 0.12,
            High = 0.11,
            X = 0.4,
            Y = -0.04
        } },
    GiftedFrostyBee = { {
            Wide = 0.49,
            High = 0.39,
            X = 0.06,
            Y = 0.06
        }, {
            Wide = 0.27,
            High = 0.2,
            X = 0.1,
            Y = -0.2
        }, {
            Wide = 0.28,
            High = 0.16,
            X = -0.31,
            Y = 0.07
        }, {
            Wide = 0.22,
            High = 0.1,
            X = 0.37,
            Y = -0.05
        } }
};
u17.Default = u17.GiftedLionBee;
local u18 = {
    Twitch = { 3, 6 },
    Pop = { 4, 9 },
    Spin = { 6, 10 }
};
local u19 = {
    Twitch = true,
    Sway = true,
    Wave = true,
    Pop = true,
    Undulate = true,
    Spin = true,
    Rock = true,
    Pulse = true,
    BeeSway = true,
    Glitch = true
};

local function beePictureOf(p20) -- Line: 385
    -- upvalues: u16 (copy), ReplicatedStorage (copy)
    local v21 = u16[tostring(p20)];

    if type(v21) ~= "string" or v21 == "" then
        return nil;
    end;

    local BeeTypes = ReplicatedStorage:FindFirstChild("BeeTypes");

    if BeeTypes then
        BeeTypes = BeeTypes:FindFirstChild("GiftedThumbnails");
    end;

    if BeeTypes then
        BeeTypes = BeeTypes:FindFirstChild(v21);
    end;

    if BeeTypes and (BeeTypes:IsA("Decal") and BeeTypes.Texture ~= "") then
        return BeeTypes.Texture;
    end;

    return nil;
end;

local function kindOf(p22, p23) -- Line: 398
    -- upvalues: u9 (copy), u4 (copy), u5 (copy), ReplicatedStorage (copy), beePictureOf (copy), u19 (copy)
    local v24 = "Pop";
    local v25 = tostring(p22.Category) .. "/" .. tostring(p22.Type);

    if u9[v25] then
        v24 = "Glitch";
    elseif u4[v25] then
        v24 = "Rock";
    elseif u5[v25] then
        v24 = "Pulse";
    elseif p22.Category == "Sticker" then
        local v26 = tostring(p22.Type);
        v24 = string.sub(v26, -8) == " Voucher" and "Sway" or v24;
    elseif p22.Category == "Eggs" then
        local EggTypes = require(ReplicatedStorage.EggTypes);
        local v27 = tostring(p22.Type);
        local v28 = EggTypes.Exists(v27) and EggTypes.Get(v27);

        if v28 then
            if v28.TrueEgg then
                v24 = beePictureOf(v27) and "BeeSway" or "Twitch";
            else
                v24 = v28.SlotSwapper and "Spin" or (string.find(v27, "Wax", 1, true) and "Undulate" or (v27 == "Ticket" and (p23["Eggs/" .. v27] or 0) >= 2 and "Wave" or v24));
            end;
        end;
    end;

    return not u19[v24] and "Still" or v24;
end;

local Random_new_ret = Random.new();

local function between(p29) -- Line: 449
    -- upvalues: Random_new_ret (copy)
    return Random_new_ret:NextNumber(p29[1], p29[2]);
end;

local function ease(p30, p31, p32) -- Line: 453
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p30, 0, 1), p31, p32);
end;

local function numberOf(p33) -- Line: 458
    local v34 = 0;

    for i = 1, #p33 do
        v34 = (v34 * 31 + string.byte(p33, i)) % 100003;
        local _ = i;
    end;

    return v34;
end;

local function lookAt(p35) -- Line: 468
    if not p35:IsDescendantOf(game) then
        return false, false;
    end;

    if not p35.Visible then
        return false, false;
    end;

    local AbsolutePosition = p35.AbsolutePosition;
    local AbsoluteSize = p35.AbsoluteSize;

    if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
        return false, false;
    end;

    local function outside(p36, p37) -- Line: 483
        -- upvalues: AbsolutePosition (ref), AbsoluteSize (ref)
        return (AbsolutePosition.X > p36.X + p37.X or (AbsolutePosition.X + AbsoluteSize.X < p36.X or AbsolutePosition.Y > p36.Y + p37.Y)) and true or AbsolutePosition.Y + AbsoluteSize.Y < p36.Y;
    end;

    local Parent = p35.Parent;
    local v38 = true;

    while Parent do
        if Parent:IsA("GuiObject") then
            if not Parent.Visible then
                return false, false;
            end;

            if Parent.ClipsDescendants then
                local AbsolutePosition2 = Parent.AbsolutePosition;
                local AbsoluteSize2 = Parent.AbsoluteSize;

                if (AbsolutePosition.X > AbsolutePosition2.X + AbsoluteSize2.X or (AbsolutePosition.X + AbsoluteSize.X < AbsolutePosition2.X or AbsolutePosition.Y > AbsolutePosition2.Y + AbsoluteSize2.Y)) and true or AbsolutePosition.Y + AbsoluteSize.Y < AbsolutePosition2.Y then
                    if not Parent:IsA("ScrollingFrame") then
                        return false, false;
                    end;

                    v38 = false;
                    AbsolutePosition = Parent.AbsolutePosition;
                    AbsoluteSize = Parent.AbsoluteSize;
                end;
            end;
        elseif Parent:IsA("LayerCollector") then
            if Parent:IsA("ScreenGui") and not Parent.Enabled then
                return false, false;
            end;

            local AbsolutePosition2 = Parent.AbsolutePosition;
            local AbsoluteSize2 = Parent.AbsoluteSize;

            if (AbsolutePosition.X > AbsolutePosition2.X + AbsoluteSize2.X or (AbsolutePosition.X + AbsoluteSize.X < AbsolutePosition2.X or AbsolutePosition.Y > AbsolutePosition2.Y + AbsoluteSize2.Y)) and true or AbsolutePosition.Y + AbsoluteSize.Y < AbsolutePosition2.Y then
                return false, false;
            end;

            return v38, true;
        end;

        Parent = Parent.Parent;
    end;

    return false, false;
end;

local function runOf(p39, p40) -- Line: 518
    -- upvalues: Random_new_ret (copy)
    if not p39.Start then
        if p40 < p39.Next then
            return nil;
        end;

        p39.Start = p40;
        p39.Sign = Random_new_ret:NextNumber() < 0.5 and -1 or 1;
    end;

    return p40 - p39.Start;
end;

local function endRun(p41, p42) -- Line: 529
    -- upvalues: u18 (copy), Random_new_ret (copy)
    p41.Start = nil;
    local v43 = u18[p41.Kind];
    p41.Next = p42 + Random_new_ret:NextNumber(v43[1], v43[2]);
end;

local u54 = {
    Still = function() -- Line: 536, Name: Still
        return 0, 1, 1, 0, false;
    end,

    Twitch = function(p44, p45) -- Line: 540, Name: Twitch
        -- upvalues: Random_new_ret (copy), u2 (copy), u3 (copy), TweenService (copy), u18 (copy)
        local v46, v47, v48, v49, v50, v51, v52, v53;

        if not p44.Start then
            if p45 < p44.Next then
                v46 = nil;

                if not v46 then
                    return 0, 1, 1, 0, false;
                end;

                v47 = 0;

                for i, v in ipairs(u2) do
                    v48 = u3[i] or 0.08;

                    if v46 < v48 then
                        v49 = v46 / v48;
                        v50 = Enum.EasingStyle.Sine;
                        v51 = Enum.EasingDirection.InOut;
                        v52 = TweenService:GetValue(math.clamp(v49, 0, 1), v50, v51);

                        return p44.Sign * (v47 + (v - v47) * v52), 1, 1, 0, false;
                    end;

                    v46 = v46 - v48;
                    v47 = v;
                end;

                p44.Start = nil;
                v53 = u18[p44.Kind];
                p44.Next = p45 + Random_new_ret:NextNumber(v53[1], v53[2]);

                return 0, 1, 1, 0, false;
            end;

            p44.Start = p45;
            p44.Sign = Random_new_ret:NextNumber() < 0.5 and -1 or 1;
        end;

        v46 = p45 - p44.Start;

        if not v46 then
            return 0, 1, 1, 0, false;
        end;

        v47 = 0;

        for i, v in ipairs(u2) do
            v48 = u3[i] or 0.08;

            if v46 < v48 then
                v49 = v46 / v48;
                v50 = Enum.EasingStyle.Sine;
                v51 = Enum.EasingDirection.InOut;
                v52 = TweenService:GetValue(math.clamp(v49, 0, 1), v50, v51);

                return p44.Sign * (v47 + (v - v47) * v52), 1, 1, 0, false;
            end;

            v46 = v46 - v48;
            v47 = v;
        end;

        p44.Start = nil;
        v53 = u18[p44.Kind];
        p44.Next = p45 + Random_new_ret:NextNumber(v53[1], v53[2]);

        return 0, 1, 1, 0, false;
    end
};

local function swing(p55, p56, p57) -- Line: 557
    -- upvalues: TweenService (copy)
    local v58 = (p55 + p56 * p57 * 2) % (p57 * 2);

    if v58 < p57 then
        local Quad = Enum.EasingStyle.Quad;
        local InOut = Enum.EasingDirection.InOut;

        return -1 + 2 * TweenService:GetValue(math.clamp(v58 / p57, 0, 1), Quad, InOut);
    end;

    local Quad = Enum.EasingStyle.Quad;
    local InOut = Enum.EasingDirection.InOut;

    return 1 - 2 * TweenService:GetValue(math.clamp((v58 - p57) / p57, 0, 1), Quad, InOut);
end;

function u54.Sway(p59, p60) -- Line: 567
    -- upvalues: swing (copy)
    return 8 * swing(p60, p59.Phase, 1), 1, 1, 0, false;
end;

function u54.BeeSway(p61, p62) -- Line: 572
    -- upvalues: swing (copy)
    return 3 * swing(p62, p61.Phase, 1), 1, 1, 0, false;
end;

function u54.Pulse(p63, p64) -- Line: 577
    local v65 = 1 - (1 - math.cos(3.141592653589793 * (p64 / 2.48 + p63.Phase * 2))) * 0.05;

    return 0, v65, v65, 0, false;
end;

function u54.Wave(p66, p67) -- Line: 583
    if not p66.Start then
        return 0, 1, 1, 0, false;
    end;

    local v68 = p67 - p66.Start;

    if v68 < 0 then
        return 0, 1, 1, 0, false;
    end;

    local v69 = v68 / 0.6;

    if v69 >= 1 then
        p66.Start = nil;

        return 0, 1, 1, 0, false;
    end;

    local v70 = math.max(p66.W, p66.H) * 0.06;

    if v69 < 0.6 then
        return 0, 1, 1, v70 * math.sin(3.141592653589793 * v69 / 0.6) ^ 2, false;
    end;

    return 0, 1, 1, -v70 * 0.35 * math.sin(3.141592653589793 * (v69 - 0.6) / 0.4) ^ 2, false;
end;

function u54.Pop(p71, p72) -- Line: 600
    -- upvalues: Random_new_ret (copy), u18 (copy), TweenService (copy)
    local v73, v74, v75, v76, v77;

    if not p71.Start then
        if p72 < p71.Next then
            v73 = nil;

            if not v73 then
                return 0, 1, 1, 0, true;
            end;

            if v73 >= 0.8 then
                p71.Start = nil;
                v74 = u18[p71.Kind];
                p71.Next = p72 + Random_new_ret:NextNumber(v74[1], v74[2]);

                return 0, 1, 1, 0, true;
            end;

            v75 = v73 / 0.8;
            v76 = Enum.EasingStyle.Elastic;
            v77 = Enum.EasingDirection.Out;

            return 0, 1, 1 - 0.05 * (1 - TweenService:GetValue(math.clamp(v75, 0, 1), v76, v77)), 0, true;
        end;

        p71.Start = p72;
        p71.Sign = Random_new_ret:NextNumber() < 0.5 and -1 or 1;
    end;

    v73 = p72 - p71.Start;

    if not v73 then
        return 0, 1, 1, 0, true;
    end;

    if v73 >= 0.8 then
        p71.Start = nil;
        v74 = u18[p71.Kind];
        p71.Next = p72 + Random_new_ret:NextNumber(v74[1], v74[2]);

        return 0, 1, 1, 0, true;
    end;

    v75 = v73 / 0.8;
    v76 = Enum.EasingStyle.Elastic;
    v77 = Enum.EasingDirection.Out;

    return 0, 1, 1 - 0.05 * (1 - TweenService:GetValue(math.clamp(v75, 0, 1), v76, v77)), 0, true;
end;

function u54.Undulate(p78, p79) -- Line: 611
    return 0, 1, math.sin(6.283185307179586 * (p79 / 1.6 + p78.Phase)) * 0.025 + 1, 0, true;
end;

function u54.Rock(p80, p81) -- Line: 615
    return math.sin(3.141592653589793 * (p81 / 1.5 + p80.Phase * 2)) * 6, 1, 1, 0, false;
end;

function u54.Spin(p82, p83) -- Line: 620
    -- upvalues: Random_new_ret (copy), u18 (copy), TweenService (copy)
    local v84, v85, v86, v87, v88;

    if not p82.Start then
        if p83 < p82.Next then
            v84 = nil;

            if not v84 then
                return 0, 1, 1, 0, false;
            end;

            if v84 >= 0.45 then
                p82.Start = nil;
                v85 = u18[p82.Kind];
                p82.Next = p83 + Random_new_ret:NextNumber(v85[1], v85[2]);

                return 0, 1, 1, 0, false;
            end;

            v86 = v84 / 0.45;
            v87 = Enum.EasingStyle.Quart;
            v88 = Enum.EasingDirection.Out;

            return 360 * TweenService:GetValue(math.clamp(v86, 0, 1), v87, v88), 1, 1, 0, false;
        end;

        p82.Start = p83;
        p82.Sign = Random_new_ret:NextNumber() < 0.5 and -1 or 1;
    end;

    v84 = p83 - p82.Start;

    if not v84 then
        return 0, 1, 1, 0, false;
    end;

    if v84 >= 0.45 then
        p82.Start = nil;
        v85 = u18[p82.Kind];
        p82.Next = p83 + Random_new_ret:NextNumber(v85[1], v85[2]);

        return 0, 1, 1, 0, false;
    end;

    v86 = v84 / 0.45;
    v87 = Enum.EasingStyle.Quart;
    v88 = Enum.EasingDirection.Out;

    return 360 * TweenService:GetValue(math.clamp(v86, 0, 1), v87, v88), 1, 1, 0, false;
end;

local function chance(p89, p90, p91) -- Line: 630
    local v92 = math.sin(p89 * 12.9898 + p90 * 78.233 + p91 * 37.719) * 43758.5453;

    return v92 - math.floor(v92);
end;

local u93 = true;
local u94 = (-1 / 0);

local function glitchOk(p95) -- Line: 638
    -- upvalues: u94 (ref), ReplicatedStorage (copy), u93 (ref)
    if p95 - u94 > 1 then
        u94 = p95;
        local success, result = pcall(function() -- Line: 642
            -- upvalues: ReplicatedStorage (ref)
            return require(ReplicatedStorage.GlitchFX).IsEnabled();
        end);
        u93 = not success or result ~= false;
    end;

    return u93;
end;

local function hideGhosts(p96) -- Line: 650
    if p96.GhostsOn then
        p96.GhostsOn = false;
        p96.GhostStep = nil;

        for _, v in ipairs(p96.Ghosts) do
            v.Visible = false;
        end;
    end;
end;

function u54.Glitch(p97, p98) -- Line: 660
    -- upvalues: u94 (ref), ReplicatedStorage (copy), u93 (ref), u10 (copy)
    if p97.Ghosts then
        if p98 - u94 > 1 then
            u94 = p98;
            local success, result = pcall(function() -- Line: 642
                -- upvalues: ReplicatedStorage (ref)
                return require(ReplicatedStorage.GlitchFX).IsEnabled();
            end);
            u93 = not success or result ~= false;
        end;

        if u93 then
            local v99 = u10[1] + (u10[2] - u10[1]) * (p97.Phase * 7.31 % 1);
            local v100 = p98 + p97.Phase * v99;
            local math_floor_ret = math.floor(v100 / v99);
            local math_floor_ret2 = math.floor(v100 % v99 / 0.06);

            if math_floor_ret2 < 7 then
                local v101 = math.sin(math_floor_ret * 12.9898 + math_floor_ret2 * 78.233 + 37.719) * 43758.5453;

                if v101 - math.floor(v101) >= 0.3 then
                    local v102 = math.sin(math_floor_ret * 12.9898 + math_floor_ret2 * 78.233 + 75.438) * 43758.5453;
                    local v103 = ((v102 - math.floor(v102)) * 2 - 1) * 0.07;
                    local v104 = math.sin(math_floor_ret * 12.9898 + math_floor_ret2 * 78.233 + 113.15700000000001) * 43758.5453;
                    local v105 = ((v104 - math.floor(v104)) * 2 - 1) * 0.025;
                    local v106 = math.sin(math_floor_ret * 12.9898 + math_floor_ret2 * 78.233 + 150.876) * 43758.5453;
                    local v107 = 1 + ((v106 - math.floor(v106)) * 2 - 1) * 0.14;
                    local v108 = math.sin(math_floor_ret * 12.9898 + math_floor_ret2 * 78.233 + 188.595) * 43758.5453;
                    local v109 = 1 + ((v108 - math.floor(v108)) * 2 - 1) * 0.06;
                    local v110 = math_floor_ret * 100 + math_floor_ret2;

                    if #p97.Ghosts > 0 and p97.GhostStep ~= v110 then
                        p97.GhostStep = v110;
                        p97.GhostsOn = true;

                        for i, v in ipairs(p97.Ghosts) do
                            local UDim2_fromScale = UDim2.fromScale;
                            local v111 = math.sin(math_floor_ret * 12.9898 + math_floor_ret2 * 78.233 + (5 + i) * 37.719) * 43758.5453;
                            local v112 = 0.5 + (i % 2 == 1 and 1 or -1) * 0.09 * (0.4 + 0.6 * (v111 - math.floor(v111)));
                            local v113 = math.sin(math_floor_ret * 12.9898 + math_floor_ret2 * 78.233 + (8 + i) * 37.719) * 43758.5453;
                            v.Position = UDim2_fromScale(v112, 0.5 + ((v113 - math.floor(v113)) * 2 - 1) * 0.03);
                            v.Visible = true;
                        end;
                    end;

                    return 0, v107, v109, v105 * p97.H, false, v103 * p97.W;
                end;
            end;

            if p97.GhostsOn then
                p97.GhostsOn = false;
                p97.GhostStep = nil;

                for _, v in ipairs(p97.Ghosts) do
                    v.Visible = false;
                end;
            end;

            return 0, 1, 1, 0, false;
        end;
    end;

    if p97.Ghosts and p97.GhostsOn then
        p97.GhostsOn = false;
        p97.GhostStep = nil;

        for _, v in ipairs(p97.Ghosts) do
            v.Visible = false;
        end;
    end;

    return 0, 1, 1, 0, false;
end;

local function place(p114, p115, p116, p117, p118, p119, p120) -- Line: 702
    local Scale = p114.Scale;
    local v121 = p120 or 0;

    if p115 == p114.Turned and (p116 == p114.Wide and (p117 == p114.High and (p118 == p114.Down and (v121 == (p114.Across or 0) and Scale == p114.Scaled)))) then
        return;
    end;

    p114.Across = v121;
    p114.Turned = p115;
    p114.Wide = p116;
    p114.High = p117;
    p114.Down = p118;
    p114.Scaled = Scale;
    local v122 = p114.Turn + p115;
    local v123 = p114.X + v121;
    local v124 = p114.Y + p118;

    if p119 and p117 ~= 1 then
        local v125 = (1 - p117) * p114.H * Scale / 2;
        local math_rad_ret = math.rad(v122);
        v123 = v123 - math.sin(math_rad_ret) * v125;
        v124 = v124 + math.cos(math_rad_ret) * v125;
    end;

    p114.NowX = v123;
    p114.NowY = v124;
    p114.NowTurn = v122;
    local v126 = p114.H * p117 * Scale;
    p114.NowW = p114.W * p116 * Scale;
    p114.NowH = v126;
    local UDim2_fromScale_ret = UDim2.fromScale(v123, v124);
    local UDim2_fromScale_ret2 = UDim2.fromScale(p114.NowW, p114.NowH);

    for _, v in ipairs(p114.Groups) do
        v.Rotation = v122;
        v.Position = UDim2_fromScale_ret;
        v.Size = UDim2_fromScale_ret2;
    end;
end;

local function groupItems(p127, p128, p129, u130) -- Line: 746
    -- upvalues: kindOf (copy), u11 (copy)
    local v131 = {};

    for _, v in ipairs(p129.Pictures) do
        local v132 = tostring(v.Category) .. "/" .. tostring(v.Type);
        v131[v132] = (v131[v132] or 0) + 1;
    end;

    local v133 = {};
    local v134 = {};
    local v135 = {};

    for i, v in ipairs(p129.Pictures) do
        local v136 = p128.Objects and p128.Objects[i];
        local v137 = i;
        local v138 = v;
        local v139 = nil;

        for _, v2 in ipairs(v136 or {}) do
            if v2.X == 0 and (v2.Y == 0 and v2.Label.Name ~= "Stroke") then
                v139 = v2.Label;
            end;
        end;

        if v139 and (v139.Size.X.Offset > 0 and v139.Size.Y.Offset > 0) then
            local Offset = v139.Size.X.Offset;
            local Offset2 = v139.Size.Y.Offset;
            local Offset3 = v139.Position.X.Offset;
            local Offset4 = v139.Position.Y.Offset;
            local Rotation = v139.Rotation;
            local math_rad_ret = math.rad(Rotation);
            local math_cos_ret = math.cos(math_rad_ret);
            local math_sin_ret = math.sin(math_rad_ret);

            local function newGroup(p140) -- Line: 782
                -- upvalues: Offset3 (copy), u130 (copy), Offset4 (copy), Offset (copy), Offset2 (copy), Rotation (copy)
                local Frame = Instance.new("Frame");
                Frame.Name = p140;
                Frame.BackgroundTransparency = 1;
                Frame.BorderSizePixel = 0;
                Frame.AnchorPoint = Vector2.new(0.5, 0.5);
                Frame.Position = UDim2.fromScale(Offset3 / u130, Offset4 / u130);
                Frame.Size = UDim2.fromScale(Offset / u130, Offset2 / u130);
                Frame.Rotation = Rotation;

                return Frame;
            end;

            local v141 = newGroup(v139.Name);
            local v142 = nil;

            for _, v2 in ipairs(v136) do
                local Label = v2.Label;
                local v143;

                if Label == v139 then
                    v143 = v141;
                else
                    v143 = v142 or newGroup("Stroke");
                    v142 = v143;
                end;

                local v144 = v2.X * math_cos_ret + v2.Y * math_sin_ret;
                local v145 = v2.Y * math_cos_ret - v2.X * math_sin_ret;

                if v138.BeePicture and Label:IsA("ImageLabel") then
                    Label.ScaleType = Enum.ScaleType.Fit;
                end;

                Label.Rotation = 0;
                Label.Position = UDim2.fromScale(0.5 + v144 / Offset, 0.5 + v145 / Offset2);
                Label.Size = UDim2.fromScale(1, 1);
                Label.Parent = v143;
            end;

            local v146 = {
                Level = 0,
                Phase = 0,
                Next = 0,
                Start = nil,
                Sign = 1,
                Turned = 0,
                Wide = 1,
                High = 1,
                Down = 0,
                Scale = 1,
                Scaled = 1,
                Measure = nil,
                Index = v137,
                Category = v138.Category,
                Type = v138.Type,
                Key = tostring(v138.Category) .. "/" .. tostring(v138.Type),
                BeePicture = v138.BeePicture == true,
                Kind = kindOf(v138, v131),
                Picture = v139,
                Groups = v142 and ({ v142, v141 } or { v141 }) or { v141 },
                Strokes = v142,
                Pictures = v141,
                X = Offset3 / u130,
                Y = Offset4 / u130,
                W = Offset / u130,
                H = Offset2 / u130,
                Turn = Rotation,
                NowX = Offset3 / u130,
                NowY = Offset4 / u130,
                NowTurn = Rotation,
                NowW = Offset / u130,
                NowH = Offset2 / u130
            };

            if v146.Kind == "Glitch" and v139:IsA("ImageLabel") then
                v146.Ghosts = {};
                v139.ZIndex = 2;

                for i2, v2 in ipairs(u11) do
                    local v147 = v139:Clone();
                    v147.Name = "Ghost" .. i2;
                    v147.ImageColor3 = v2;
                    v147.ImageTransparency = 0.45;
                    v147.ZIndex = 1;
                    v147.Visible = false;
                    v147.Parent = v141;
                    table.insert(v146.Ghosts, v147);
                end;
            end;

            table.insert(v133, v146);

            if v142 then
                table.insert(v135, v142);
            end;

            table.insert(v134, v141);
        end;
    end;

    for _, child in ipairs(p127:GetChildren()) do
        child:Destroy();
    end;

    for _, v in ipairs(v135) do
        v.Parent = p127;
    end;

    for _, v in ipairs(v134) do
        v.Parent = p127;
    end;

    return v133;
end;

local function reachIn(p148, p149) -- Line: 888
    local v150 = #p148.Reach;
    local math_floor_ret = math.floor(p149 % 360 / (360 / v150));

    return math.min(p148.Reach[math_floor_ret % v150 + 1], p148.Reach[(math_floor_ret + 1) % v150 + 1]);
end;

local function shineArea(p151) -- Line: 897
    if not p151 or (p151.Guessed or (type(p151.Reach) ~= "table" or (#p151.Reach < 8 or not (p151.Width and (p151.Height and (p151.Width > 0 and p151.Height > 0)))))) then
        return 0.5, 0.5, 0.7, 0.7;
    end;

    local v152 = #p151.Reach;
    local math_floor_ret = math.floor(0 / (360 / v152));
    local math_min_ret = math.min(p151.Reach[math_floor_ret % v152 + 1], p151.Reach[(math_floor_ret + 1) % v152 + 1]);
    local v153 = #p151.Reach;
    local math_floor_ret2 = math.floor(90 / (360 / v153));
    local math_min_ret2 = math.min(p151.Reach[math_floor_ret2 % v153 + 1], p151.Reach[(math_floor_ret2 + 1) % v153 + 1]);
    local v154 = #p151.Reach;
    local math_floor_ret3 = math.floor(180 / (360 / v154));
    local math_min_ret3 = math.min(p151.Reach[math_floor_ret3 % v154 + 1], p151.Reach[(math_floor_ret3 + 1) % v154 + 1]);
    local v155 = #p151.Reach;
    local math_floor_ret4 = math.floor(270 / (360 / v155));
    local math_min_ret4 = math.min(p151.Reach[math_floor_ret4 % v155 + 1], p151.Reach[(math_floor_ret4 + 1) % v155 + 1]);
    local v156 = (math_min_ret - math_min_ret3) / 2;
    local v157 = (math_min_ret2 - math_min_ret4) / 2;
    local v158 = (math_min_ret + math_min_ret3) / 2;
    local v159 = (math_min_ret2 + math_min_ret4) / 2;
    local v160 = 0.92;

    while v160 > 0.4 do
        local v161 = v158 * v160;
        local v162 = v159 * v160;
        local math_min_ret5 = math.min(v161, v162);
        local v163 = true;

        for i = 0, 47 do
            local math_rad_ret = math.rad(i * 7.5);
            local math_cos_ret = math.cos(math_rad_ret);
            local math_sin_ret = math.sin(math_rad_ret);
            local v164 = v156 + (math_cos_ret >= 0 and 1 or -1) * (v161 - math_min_ret5) + math_cos_ret * math_min_ret5;
            local v165 = v157 + (math_sin_ret >= 0 and 1 or -1) * (v162 - math_min_ret5) + math_sin_ret * math_min_ret5;
            local math_sqrt_ret = math.sqrt(v164 * v164 + v165 * v165);
            local math_atan2_ret = math.atan2(v165, v164);
            local math_deg_ret = math.deg(math_atan2_ret);
            local v166 = #p151.Reach;
            local math_floor_ret5 = math.floor(math_deg_ret % 360 / (360 / v166));

            if math.min(p151.Reach[math_floor_ret5 % v166 + 1], p151.Reach[(math_floor_ret5 + 1) % v166 + 1]) < math_sqrt_ret then
                v163 = false;
                break;
            end;

            local _ = i;
        end;

        if v163 then
            break;
        end;

        v160 = v160 - 0.04;
    end;

    return 0.5 + v156 / p151.Width, 0.5 + v157 / p151.Height, v158 * v160 * 2 / p151.Width, v159 * v160 * 2 / p151.Height;
end;

local function makeShine(p167) -- Line: 934
    -- upvalues: shineArea (copy)
    local v168, v169, v170, v171 = shineArea(p167.Measure);
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "Shine";
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.BorderSizePixel = 0;
    CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5);
    CanvasGroup.Position = UDim2.fromScale(v168, v169);
    CanvasGroup.Size = UDim2.fromScale(v170, v171);
    CanvasGroup.ZIndex = p167.Picture.ZIndex;
    CanvasGroup.Visible = false;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.5, 0);
    UICorner.Parent = CanvasGroup;
    local Frame = Instance.new("Frame");
    Frame.Name = "Stripe";
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = CanvasGroup;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 20;
    UIGradient.Offset = Vector2.new(-1, 0);
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.32999999999999996, 1),
        NumberSequenceKeypoint.new(0.5, 0.2),
        NumberSequenceKeypoint.new(0.67, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
    UIGradient.Parent = Frame;
    CanvasGroup.Parent = p167.Pictures;
    p167.Shine = {
        Start = nil,
        Next = (1 / 0),
        Area = CanvasGroup,
        Gradient = UIGradient
    };
end;

local function stepShine(p172, p173) -- Line: 984
    -- upvalues: u7 (copy), Random_new_ret (copy)
    local Shine = p172.Shine;

    if not Shine.Start then
        if p173 < Shine.Next then
            return;
        end;

        Shine.Start = p173;
        Shine.Gradient.Offset = Vector2.new(-1, 0);
        Shine.Area.Visible = true;
    end;

    local v174 = (p173 - Shine.Start) / 0.45;

    if v174 < 1 then
        Shine.Gradient.Offset = Vector2.new(-1 + 2 * v174, 0);

        return;
    end;

    Shine.Start = nil;
    local v175 = u7;
    Shine.Next = p173 + Random_new_ret:NextNumber(v175[1], v175[2]);
    Shine.Area.Visible = false;
end;

local function startTextShine(p176, p177) -- Line: 1003
    local TextShine = p176.TextShine;

    if not TextShine or TextShine.Start then
        return;
    end;

    if not TextShine.Label.Parent then
        p176.TextShine = nil;

        return;
    end;

    TextShine.Start = p177;
    TextShine.Glint.Text = TextShine.Label.Text;

    for _, v in ipairs(TextShine.Gradients) do
        v.Offset = Vector2.new(-1, 0);
    end;

    TextShine.Glint.Visible = true;
end;

local function stepTextShine(p178, p179, p180) -- Line: 1019
    -- upvalues: startTextShine (copy), u7 (copy), Random_new_ret (copy)
    local TextShine = p178.TextShine;

    if not TextShine.Start then
        if p180 and TextShine.Next <= p179 then
            startTextShine(p178, p179);
        end;

        if not TextShine.Start then
            return;
        end;
    end;

    local v181 = (p179 - TextShine.Start) / 0.45;

    if v181 < 1 then
        local Vector2_new_ret = Vector2.new(-1 + 2 * v181, 0);

        for _, v in ipairs(TextShine.Gradients) do
            v.Offset = Vector2_new_ret;
        end;

        return;
    end;

    TextShine.Start = nil;
    local v182 = u7;
    TextShine.Next = p179 + Random_new_ret:NextNumber(v182[1], v182[2]);
    TextShine.Glint.Visible = false;
end;

local u183 = {};
local u184 = {};
local u185 = 0;

local function listOf(p186) -- Line: 1051
    return p186:FindFirstAncestorWhichIsA("ScrollingFrame") or p186:FindFirstAncestorWhichIsA("LayerCollector");
end;

local function listOnShow(p187) -- Line: 1056
    -- upvalues: lookAt (copy)
    if not p187:IsDescendantOf(game) then
        return false;
    end;

    if p187:IsA("LayerCollector") then
        return not p187:IsA("ScreenGui") or p187.Enabled;
    end;

    local _, v188 = lookAt(p187);

    return v188;
end;

local function openingOf(p189, p190) -- Line: 1066
    -- upvalues: u183 (copy)
    local v191 = u183[p189];

    if not v191 or v191.Closed then
        v191 = {
            Closed = false,
            At = p190
        };
        u183[p189] = v191;
    end;

    return v191;
end;

local function watchLists() -- Line: 1077
    -- upvalues: u183 (copy), lookAt (copy)
    local v192 = false;

    for i, v in pairs(u183) do
        if i:IsDescendantOf(game) then
            if not v.Closed then
                local v193;

                if i:IsDescendantOf(game) then
                    if i:IsA("LayerCollector") then
                        v193 = not i:IsA("ScreenGui") or i.Enabled;
                    else
                        local v194;
                        v194, v193 = lookAt(i);
                    end;
                else
                    v193 = false;
                end;

                if v193 then
                    v192 = true;
                else
                    v.Closed = true;
                end;
            end;
        else
            u183[i] = nil;
        end;
    end;

    return v192;
end;

local function popSize(p195, p196) -- Line: 1095
    -- upvalues: u183 (copy), u184 (copy), TweenService (copy)
    if not p195.Running then
        return 1;
    end;

    local Opening = p195.Opening;

    if not Opening then
        local Holder = p195.Holder;
        local v197 = Holder:FindFirstAncestorWhichIsA("ScrollingFrame") or Holder:FindFirstAncestorWhichIsA("LayerCollector");

        if v197 then
            v197 = u183[v197];
        end;

        if v197 and not v197.Closed then
            Opening = v197.At;
        end;
    end;

    local v198 = u184[p195.Tag];

    if not (Opening and (v198 and v198.At == Opening)) then
        return 0.75;
    end;

    local v199 = (p196 - v198.Start) / 2.5;

    if v199 >= 1 then
        return 1;
    end;

    if v199 <= 0 then
        return 0.75;
    end;

    local Elastic = Enum.EasingStyle.Elastic;
    local Out = Enum.EasingDirection.Out;

    return 0.75 + 0.25 * TweenService:GetValue(math.clamp(v199, 0, 1), Elastic, Out);
end;

local function leftEdgeOf(p200, p201) -- Line: 1122
    local v202 = (1 / 0);

    for _, v in ipairs(p201.Pictures) do
        local success, result = pcall(p200.Placement, v);

        if success and result then
            local Measure = result.Measure;
            local v203 = Measure.Width / 2;

            if type(Measure.Reach) == "table" and #Measure.Reach >= 4 then
                local v204 = #Measure.Reach;
                local math_floor_ret = math.floor((180 - result.Rotation) % 360 / (360 / v204));
                v203 = math.max(Measure.Reach[math_floor_ret % v204 + 1], Measure.Reach[(math_floor_ret + 1) % v204 + 1]);
            end;

            local v205 = result.X - v203 * (result.W / math.max(Measure.Width, 1));
            v202 = math.min(v202, v205);
        end;
    end;

    return v202 == (1 / 0) and 0 or v202;
end;

local function build(p206) -- Line: 1149
    -- upvalues: ReplicatedStorage (copy), beePictureOf (copy), leftEdgeOf (copy), groupItems (copy), u6 (copy), makeShine (copy), popSize (copy)
    local ItemClump = require(ReplicatedStorage.ItemClump);
    local Holder = p206.Holder;
    local v207 = ItemClump.TextOf(p206.Tag);
    p206.Trying = v207;
    local v208;

    if v207 then
        v208 = ItemClump.Decode(v207);
    else
        v208 = v207;
    end;

    local v209 = {};
    local v210 = 1;
    local v211;

    if v208 then
        local EggBeeFace = require(ReplicatedStorage.Gui.EggBeeFace);

        for _, v in ipairs(v208.Pictures) do
            if v.Category == "Eggs" then
                local v212 = beePictureOf(v.Type);

                if v212 then
                    v.Image = v212;
                    v.Size = (tonumber(v.Size) or 0.3) * 1.9;
                    v.BeePicture = true;
                elseif EggBeeFace then
                    local Picture = EggBeeFace.GetPicture(v.Type);

                    if Picture then
                        v.Image = Picture;
                    end;
                end;
            end;
        end;

        local v213 = 0.5;
        local v214 = 0.5;
        local v215 = 0;

        if p206.Fill then
            local v216 = {
                Stroke = v208.Stroke,
                Pictures = {}
            };

            for i, v in ipairs(v208.Pictures) do
                v216.Pictures[i] = table.clone(v);

                if v.BeePicture and i > 1 then
                    v216.Pictures[i].Size = v.Size * 0.75;
                end;
            end;

            ItemClump.Fit(v216);
            local v217 = v208.Pictures[1];
            local v218 = v216.Pictures[1];

            if v217 and (v218 and (v217.Size > 0 and v218.Size > 0)) then
                v210 = math.clamp(v218.Size / v217.Size, 0.5, 2);
                v213 = v217.X - (v218.X - 0.5) / v210;
                v214 = v217.Y - (v218.Y - 0.5) / v210;
            end;

            if p206.Align == "Left" then
                local v219 = (v208.Stroke or ItemClump.GetSettings().StrokeWidth) / 100;
                local v220 = leftEdgeOf(ItemClump, v216) - v219;
                v215 = math.max(0, v220);
            end;
        end;

        if v210 ~= 1 then
            v208.Stroke = (v208.Stroke or ItemClump.GetSettings().StrokeWidth) / v210;
        end;

        local Size = Holder.Size;
        local v221 = 150;

        if Size.X.Scale == 0 and (Size.Y.Scale == 0 and math.min(Size.X.Offset, Size.Y.Offset) >= 8) then
            v221 = math.min(Size.X.Offset, Size.Y.Offset);
        elseif math.min(Holder.AbsoluteSize.X, Holder.AbsoluteSize.Y) >= 8 then
            v221 = math.min(Holder.AbsoluteSize.X, Holder.AbsoluteSize.Y);
        end;

        local math_floor_ret = math.floor(v221 * v210 + 0.5);
        local v222;
        v211, v222 = ItemClump.Draw(v208, {
            Stroke = "Copies",
            Track = true,
            Size = math_floor_ret
        });

        if v211 then
            v209 = groupItems(v211, v222, v208, math_floor_ret);

            if EggBeeFace then
                for _, v in ipairs(v209) do
                    if v.Category == "Eggs" and not v.BeePicture then
                        EggBeeFace.Attach(v.Picture, v.Type);
                    end;
                end;
            end;

            local Running = p206.Running;

            for _, v in ipairs(v209) do
                local success, result = pcall(ItemClump.Placement, v208.Pictures[v.Index]);

                if success and result then
                    v.Measure = result.Measure;
                end;
            end;

            if Running then
                for _, v in ipairs(v209) do
                    if u6[v.Key] and not v.BeePicture then
                        makeShine(v);
                    end;
                end;
            end;

            local Tag = p206.Tag;
            local v223 = 0;

            for i = 1, #Tag do
                v223 = (v223 * 31 + string.byte(Tag, i)) % 100003;
                local _ = i;
            end;

            for _, v in ipairs(v209) do
                v.Phase = (v223 + v.Index * 37) % 100 / 100;
            end;

            v211.AnchorPoint = Vector2.new(v213, v214);
            v211.Position = UDim2.fromScale(0.5 - v215, 0.5);
            v211.Size = UDim2.fromScale(v210, v210);
        end;
    else
        v211 = nil;
    end;

    if p206.Stopped then
        if v211 then
            v211:Destroy();
        end;

        return;
    end;

    if p206.Frame then
        p206.Frame:Destroy();
    end;

    p206.Text = v207;
    p206.Frame = v211;
    p206.Items = v209;
    p206.Grow = v210;
    p206.Scheduled = false;
    p206.PopWaiting = false;
    p206.Sized = nil;
    p206.Swayed = nil;
    p206.Fan = {};

    for _, v in ipairs(v209) do
        if v.Kind == "Wave" then
            table.insert(p206.Fan, v);
        end;
    end;

    if not v211 then
        Holder.Image = p206.Plain;

        return;
    end;

    local v224 = popSize(p206, os.clock());
    v211.Size = UDim2.fromScale(v210 * v224, v210 * v224);
    v211.Parent = Holder;
    Holder.Image = "";
end;

local function rebuild(u225) -- Line: 1319
    -- upvalues: build (copy)
    if u225.Building then
        return;
    end;

    u225.Building = true;
    task.spawn(function() -- Line: 1322
        -- upvalues: build (ref), u225 (copy)
        local success, result = pcall(build, u225);
        u225.Building = false;

        if not success then
            u225.Text = false;
            u225.Failed = u225.Trying;
            warn("[AnimatedBundleIcon] The bundle \"" .. tostring(u225.Tag) .. "\" could not be drawn, so its icon shows its plain picture: " .. tostring(result));
            pcall(function() -- Line: 1329
                -- upvalues: u225 (ref)
                if u225.Frame then
                    u225.Frame:Destroy();
                end;

                u225.Frame = nil;
                u225.Items = {};
                u225.Fan = {};
                u225.Holder.Image = u225.Plain;
            end);
        end;
    end);
end;

local u226 = {};
local u227 = nil;

local function iconAbove(p228) -- Line: 1346
    -- upvalues: u226 (copy)
    local List = p228.List;
    local AbsolutePosition = p228.Holder.AbsolutePosition;
    local v229 = nil;
    local v230 = nil;

    for _, v in ipairs(u226) do
        if v ~= p228 and (not v.Stopped and (v.Open and (v.Frame or v.Building))) and v.List == List then
            local AbsolutePosition2 = v.Holder.AbsolutePosition;
            local v231;

            if AbsolutePosition2.Y < AbsolutePosition.Y - 0.5 then
                v231 = true;
            elseif math.abs(AbsolutePosition2.Y - AbsolutePosition.Y) <= 0.5 then
                v231 = AbsolutePosition2.X < AbsolutePosition.X - 0.5;
            else
                v231 = false;
            end;

            if v231 then
                local v232 = not v229;

                if not v232 then
                    if AbsolutePosition2.Y > v229.Y + 0.5 then
                        v232 = true;
                    elseif math.abs(AbsolutePosition2.Y - v229.Y) <= 0.5 then
                        v232 = AbsolutePosition2.X > v229.X;
                    else
                        v232 = false;
                    end;
                end;

                if v232 then
                    v230 = v;
                    v229 = AbsolutePosition2;
                end;
            end;
        end;
    end;

    return v230;
end;

local function startPopIn(p233, p234) -- Line: 1373
    -- upvalues: u184 (copy), iconAbove (copy)
    if not (p233.Open and (p233.Opening and p233.List)) then
        p233.PopWaiting = false;

        return;
    end;

    local v235 = u184[p233.Tag];

    if v235 and v235.At == p233.Opening then
        p233.PopWaiting = false;

        return;
    end;

    p233.PopWaiting = true;

    if not p233.Frame then
        return;
    end;

    local v236 = iconAbove(p233);

    if v236 then
        local v237 = u184[v236.Tag];

        if not v237 or v237.At ~= p233.Opening then
            return;
        end;

        local v238 = v237.Start + 0.1;

        if p234 < v238 then
            return;
        end;

        if p234 - v238 <= 0.05 then
            p234 = v238;
        end;
    end;

    u184[p233.Tag] = {
        At = p233.Opening,
        Start = p234
    };
    p233.PopWaiting = false;
end;

local u239 = nil;

local function hoverAllowed() -- Line: 1415
    -- upvalues: u239 (ref), ReplicatedStorage (copy)
    if u239 == nil then
        u239 = true;
        pcall(function() -- Line: 1420
            -- upvalues: ReplicatedStorage (ref), u239 (ref)
            if require(ReplicatedStorage.ScreenInfo).CheckIfMobile() then
                u239 = false;
            end;
        end);
    end;

    return u239;
end;

local u240 = {};

local function hoverTextOf(u241, p242) -- Line: 1431
    -- upvalues: u240 (copy), ReplicatedStorage (copy)
    local u243 = type(p242) == "number" and p242 > 1 and (math.floor(p242) or 1) or 1;
    local v244 = u241.Key .. "#" .. u243;
    local u245 = u240[v244];

    if u245 == nil then
        u245 = false;
        pcall(function() -- Line: 1445
            -- upvalues: ReplicatedStorage (ref), u241 (copy), u243 (ref), u245 (ref)
            local ItemPackages = require(ReplicatedStorage.ItemPackages);
            local v246 = {
                Category = u241.Category,
                Type = u241.Type,
                Amount = u243
            };
            local u247 = ItemPackages.Run("Title", v246);
            local u248 = ItemPackages.Run("Description", v246);

            local function inLanguage(u249) -- Line: 1450
                -- upvalues: ReplicatedStorage (ref)
                local success, result = pcall(function() -- Line: 1451
                    -- upvalues: ReplicatedStorage (ref), u249 (copy)
                    return require(ReplicatedStorage.Translate)(u249);
                end);

                if success and (type(result) == "string" and result ~= "") then
                    return result;
                end;

                return u249;
            end;

            if type(u247) == "string" and u247 ~= "" then
                local success, result = pcall(function() -- Line: 1451
                    -- upvalues: ReplicatedStorage (ref), u247 (copy)
                    return require(ReplicatedStorage.Translate)(u247);
                end);

                if success and (type(result) == "string" and result ~= "") then
                    u247 = result;
                end;

                u245 = u247;

                if u241.Category == "Beequip" then
                    local Type = u241.Type;
                    local u250 = nil;
                    pcall(function() -- Line: 322
                        -- upvalues: ReplicatedStorage (ref), Type (copy), u250 (ref)
                        local v251 = require(ReplicatedStorage.Beequips.BeequipTypes).Get(Type);
                        local v252;

                        if v251 then
                            v252 = v251.Requirements;
                        else
                            v252 = v251;
                        end;

                        if type(v252) == "table" then
                            if type(v252.Lvl) == "number" then
                                u250 = v252.Lvl;
                            else
                                for _, v in pairs(v252) do
                                    if type(v) == "table" and type(v.Lvl) == "number" then
                                        u250 = v.Lvl;
                                    end;
                                end;
                            end;
                        end;

                        if not (u250 or (not v251 or type(v251.Lvl) ~= "number")) then
                            u250 = v251.Lvl;
                        end;
                    end);
                    local v253 = u250;
                    u245 = u245 .. (v253 and " (Lvl " .. v253 .. " Beequip)" or " (Beequip)");
                end;

                if type(u248) == "string" and u248 ~= "" then
                    local success2, result2 = pcall(function() -- Line: 1451
                        -- upvalues: ReplicatedStorage (ref), u248 (copy)
                        return require(ReplicatedStorage.Translate)(u248);
                    end);

                    if success2 and (type(result2) == "string" and result2 ~= "") then
                        u248 = result2;
                    end;

                    u245 = u245 .. "\n" .. u248;
                end;
            end;
        end);
        u240[v244] = u245;
    end;

    return u245 or nil;
end;

local function inkAt(p254, p255, p256, p257) -- Line: 1475
    -- upvalues: u17 (copy)
    local v258 = p254.NowW * p257;
    local v259 = p254.NowH * p257;

    if v258 < 1 or v259 < 1 then
        return false;
    end;

    local v260 = (p255 - p254.NowX) * p257;
    local v261 = (p256 - p254.NowY) * p257;
    local math_rad_ret = math.rad(p254.NowTurn);
    local math_cos_ret = math.cos(math_rad_ret);
    local math_sin_ret = math.sin(math_rad_ret);
    local v262 = v260 * math_cos_ret + v261 * math_sin_ret;
    local v263 = v261 * math_cos_ret - v260 * math_sin_ret;
    local v264 = 0.012 * p257;

    if math.abs(v262) > v258 / 2 + v264 or math.abs(v263) > v259 / 2 + v264 then
        return false;
    end;

    if p254.BeePicture then
        for _, v in ipairs(u17[tostring(p254.Type)] or u17.Default) do
            local v265 = v263 - v.Y * v259;

            if math.abs(v262 - v.X * v258) <= v.Wide * v258 / 2 + v264 and math.abs(v265) <= v.High * v259 / 2 + v264 then
                return true;
            end;
        end;

        return false;
    end;

    local Measure = p254.Measure;

    if not Measure or (Measure.Guessed or (type(Measure.Reach) ~= "table" or (#Measure.Reach < 4 or not (Measure.Width and Measure.Height)))) then
        return (v262 * 2 / v258) ^ 2 + (v263 * 2 / v259) ^ 2 <= 1;
    end;

    local v266 = v262 / v258 * Measure.Width;
    local v267 = v263 / v259 * Measure.Height;
    local v268 = #Measure.Reach;
    local math_atan2_ret = math.atan2(v267, v266);
    local v269 = math.deg(math_atan2_ret) % 360 / (360 / v268);
    local math_floor_ret = math.floor(v269);
    local math_max_ret = math.max(Measure.Reach[math_floor_ret % v268 + 1], Measure.Reach[(math_floor_ret + 1) % v268 + 1]);

    return math.sqrt(v266 * v266 + v267 * v267) <= math_max_ret + v264 / v258 * Measure.Width;
end;

local function mouseCanSee(p270, p271, p272) -- Line: 1518
    local Parent = p270.Parent;
    local v273 = nil;

    while Parent do
        if Parent:IsA("GuiObject") then
            if Parent.ClipsDescendants then
                local AbsolutePosition = Parent.AbsolutePosition;
                local AbsoluteSize = Parent.AbsoluteSize;

                if p271 < AbsolutePosition.X or (AbsolutePosition.X + AbsoluteSize.X < p271 or (p272 < AbsolutePosition.Y or AbsolutePosition.Y + AbsoluteSize.Y < p272)) then
                    return false;
                end;
            end;
        elseif Parent:IsA("LayerCollector") then
            v273 = Parent.Parent;
            break;
        end;

        Parent = Parent.Parent;
    end;

    if v273 and v273:IsA("BasePlayerGui") then
        for _, v in ipairs(v273:GetGuiObjectsAtPosition(p271, p272)) do
            if v == p270 or v:IsDescendantOf(p270) then
                return true;
            end;

            if v:GetAttribute("BlocksHover") == true and not p270:IsDescendantOf(v) then
                return false;
            end;
        end;
    end;

    return true;
end;

local function itemUnderMouse(p274) -- Line: 1557
    -- upvalues: u239 (ref), ReplicatedStorage (copy), Players (copy), inkAt (copy), mouseCanSee (copy)
    if u239 == nil then
        u239 = true;
        pcall(function() -- Line: 1420
            -- upvalues: ReplicatedStorage (ref), u239 (ref)
            if require(ReplicatedStorage.ScreenInfo).CheckIfMobile() then
                u239 = false;
            end;
        end);
    end;

    if not u239 then
        return nil;
    end;

    local Frame = p274.Frame;
    local LocalPlayer = Players.LocalPlayer;

    if not (Frame and LocalPlayer) then
        return nil;
    end;

    local Mouse = LocalPlayer:GetMouse();
    local X = Mouse.X;
    local Y = Mouse.Y;
    local AbsolutePosition = Frame.AbsolutePosition;
    local AbsoluteSize = Frame.AbsoluteSize;

    if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
        return nil;
    end;

    local v275 = p274.Swayed or 0;
    local v276, v277;

    if v275 == 0 then
        v276 = Y;
        v277 = X;
    else
        local v278 = AbsolutePosition.X + AbsoluteSize.X / 2;
        local v279 = AbsolutePosition.Y + AbsoluteSize.Y / 2;
        local math_rad_ret = math.rad(v275);
        local math_cos_ret = math.cos(math_rad_ret);
        local math_sin_ret = math.sin(math_rad_ret);
        local v280 = X - v278;
        local v281 = Y - v279;
        v277 = v278 + v280 * math_cos_ret + v281 * math_sin_ret;
        v276 = v279 + v281 * math_cos_ret - v280 * math_sin_ret;
    end;

    if v277 < AbsolutePosition.X or (AbsolutePosition.X + AbsoluteSize.X < v277 or (v276 < AbsolutePosition.Y or AbsolutePosition.Y + AbsoluteSize.Y < v276)) then
        return nil;
    end;

    local v282 = (v277 - AbsolutePosition.X) / AbsoluteSize.X;
    local v283 = (v276 - AbsolutePosition.Y) / AbsoluteSize.Y;

    if p274.HoverKey then
        for i = #p274.Items, 1, -1 do
            local v284 = p274.Items[i];

            if v284.Key == p274.HoverKey and inkAt(v284, v282, v283, AbsoluteSize.X) then
                if mouseCanSee(p274.Holder, X, Y) then
                    return v284, X, Y;
                end;

                return nil;
            end;

            local _ = i;
        end;
    end;

    for i = #p274.Items, 1, -1 do
        local v285 = p274.Items[i];

        if inkAt(v285, v282, v283, AbsoluteSize.X) then
            if mouseCanSee(p274.Holder, X, Y) then
                return v285, X, Y;
            end;

            return nil;
        end;

        local _ = i;
    end;

    return nil;
end;

local function schedule(p286, p287, p288) -- Line: 1617
    -- upvalues: u18 (copy), Random_new_ret (copy), u8 (copy)
    for _, v in ipairs(p286.Items) do
        v.Start = nil;
        local v289 = u18[v.Kind];

        if v289 then
            v.Next = p287 + p288 + Random_new_ret:NextNumber(0, v289[2]);
        end;

        if v.Shine then
            v.Shine.Start = nil;
            v.Shine.Area.Visible = false;
            local v290 = u8;
            v.Shine.Next = p287 + p288 + Random_new_ret:NextNumber(v290[1], v290[2]);
        end;
    end;

    if p286.TextShine then
        p286.TextShine.Start = nil;
        p286.TextShine.Glint.Visible = false;
        local v291 = u8;
        p286.TextShine.Next = p287 + p288 + Random_new_ret:NextNumber(v291[1], v291[2]);
    end;

    p286.WaveAt = p287 + p288 + Random_new_ret:NextNumber(0.2, 1) * 5;
    p286.Scheduled = true;
end;

local function lookIcon(u292, p293) -- Line: 1640
    -- upvalues: lookAt (copy), u183 (copy), ReplicatedStorage (copy), build (copy)
    local Holder = u292.Holder;

    if Holder:IsDescendantOf(game) then
        u292.LastInGame = p293;
    elseif p293 - u292.LastInGame > 60 then
        u292.Stop();

        return;
    end;

    local v294, v295 = lookAt(Holder);

    if v294 and not u292.Shown then
        u292.Scheduled = false;
    end;

    if v295 then
        local v296 = Holder:FindFirstAncestorWhichIsA("ScrollingFrame") or Holder:FindFirstAncestorWhichIsA("LayerCollector");
        u292.List = v296;
        local v297;

        if v296 then
            local v298 = u183[v296];

            if not v298 or v298.Closed then
                v298 = {
                    Closed = false,
                    At = p293
                };
                u183[v296] = v298;
            end;

            v297 = v298.At or nil;
        else
            v297 = nil;
        end;

        u292.Opening = v297;
    elseif u292.Open and u292.Frame then
        u292.Sized = nil;
        u292.Frame.Size = UDim2.fromScale(u292.Grow * 0.75, u292.Grow * 0.75);
    end;

    u292.Shown = v294;
    u292.Open = v295;

    if not u292.Building and (u292.NextSavedLook or 0) <= p293 then
        u292.NextSavedLook = p293 + 0.25;
        local v299 = require(ReplicatedStorage.ItemClump).TextOf(u292.Tag);

        if u292.Text ~= false and v299 ~= u292.Text then
            if u292.Building then
                return;
            end;

            u292.Building = true;
            task.spawn(function() -- Line: 1322
                -- upvalues: build (ref), u292 (copy)
                local success, result = pcall(build, u292);
                u292.Building = false;

                if not success then
                    u292.Text = false;
                    u292.Failed = u292.Trying;
                    warn("[AnimatedBundleIcon] The bundle \"" .. tostring(u292.Tag) .. "\" could not be drawn, so its icon shows its plain picture: " .. tostring(result));
                    pcall(function() -- Line: 1329
                        -- upvalues: u292 (ref)
                        if u292.Frame then
                            u292.Frame:Destroy();
                        end;

                        u292.Frame = nil;
                        u292.Items = {};
                        u292.Fan = {};
                        u292.Holder.Image = u292.Plain;
                    end);
                end;
            end);

            return;
        end;

        if u292.Text == false and v299 ~= u292.Failed then
            if u292.Building then
                return;
            end;

            u292.Building = true;
            task.spawn(function() -- Line: 1322
                -- upvalues: build (ref), u292 (copy)
                local success, result = pcall(build, u292);
                u292.Building = false;

                if not success then
                    u292.Text = false;
                    u292.Failed = u292.Trying;
                    warn("[AnimatedBundleIcon] The bundle \"" .. tostring(u292.Tag) .. "\" could not be drawn, so its icon shows its plain picture: " .. tostring(result));
                    pcall(function() -- Line: 1329
                        -- upvalues: u292 (ref)
                        if u292.Frame then
                            u292.Frame:Destroy();
                        end;

                        u292.Frame = nil;
                        u292.Items = {};
                        u292.Fan = {};
                        u292.Holder.Image = u292.Plain;
                    end);
                end;
            end);
        end;
    end;
end;

local function moveIcon(u300, p301) -- Line: 1690
    -- upvalues: startPopIn (copy), popSize (copy), u184 (copy), schedule (copy), itemUnderMouse (copy), hoverTextOf (copy), ReplicatedStorage (copy), place (copy), u54 (copy), stepShine (copy), startTextShine (copy), stepTextShine (copy)
    startPopIn(u300, p301);
    local Holder = u300.Holder;
    local Frame = u300.Frame;

    if not (u300.Shown and Frame) then
        u300.HoverKey = nil;
        u300.HoverText = nil;

        return;
    end;

    local v302 = u300.Grow * popSize(u300, p301);

    if v302 ~= u300.Sized then
        u300.Sized = v302;
        Frame.Size = UDim2.fromScale(v302, v302);
    end;

    local v303 = 0;

    if v303 ~= u300.Swayed then
        u300.Swayed = v303;
        Frame.Rotation = v303;
    end;

    if not u300.Scheduled then
        local v304 = u184[u300.Tag];
        schedule(u300, p301, (not v304 or v304.At ~= u300.Opening) and 0.75 or math.max(0, v304.Start + 0.75 - p301));
    end;

    if #u300.Fan > 0 and u300.WaveAt <= p301 then
        u300.WaveAt = p301 + 5;

        for i, v in ipairs(u300.Fan) do
            v.Start = p301 + (i - 1) * 0.12;
        end;
    end;

    local v305, u306, u307 = itemUnderMouse(u300);
    local v308;

    if v305 then
        v308 = v305.Key or nil;
    else
        v308 = nil;
    end;

    if v308 ~= u300.HoverKey then
        u300.HoverKey = v308;
        local v309;

        if v305 then
            v309 = hoverTextOf(v305, u300.Amounts and u300.Amounts[v305.Key]) or nil;
        else
            v309 = nil;
        end;

        u300.HoverText = v309;

        if u300.HoverText then
            pcall(function() -- Line: 1757
                -- upvalues: ReplicatedStorage (ref), u306 (copy), u307 (copy), Holder (copy), u300 (copy)
                require(ReplicatedStorage.Gui.MouseoverBox).Show(u306, u307, Holder, u300.HoverMessage);
            end);
        end;
    end;

    local v310 = 0.1200000000000001 * (p301 - (u300.LastStep or p301)) / math.max(u300.HoverTime, 0.001);
    u300.LastStep = p301;

    for _, v in ipairs(u300.Items) do
        local v311 = v308 and v.Key == v308 and 1.12 or 1;

        if v.Scale < v311 then
            v.Scale = math.min(v311, v.Scale + v310);
        elseif v311 < v.Scale then
            v.Scale = math.max(v311, v.Scale - v310);
        end;

        local v312 = v311 > 1 and 2 or (v.Scale > 1 and 1 or 0);

        if v312 ~= v.Level then
            v.Level = v312;

            if v.Strokes then
                v.Strokes.ZIndex = 1 + v312 * 2;
            end;

            v.Pictures.ZIndex = v312 == 0 and 1 or 2 + v312 * 2;
        end;

        place(v, u54[v.Kind](v, p301));

        if v.Shine then
            local Start = v.Shine.Start;
            stepShine(v, p301);
            u300.HasShines = true;

            if not Start and v.Shine.Start then
                u300.ShineBegan = true;
            end;
        end;
    end;

    if u300.TextShine then
        if u300.ShineBegan then
            startTextShine(u300, p301);
        end;

        if u300.TextShine then
            stepTextShine(u300, p301, not u300.HasShines);
        end;
    end;

    u300.ShineBegan = nil;
    u300.HasShines = nil;
end;

local function guarded(p313, p314, p315) -- Line: 1816
    local success, result = pcall(p313, p314, p315);

    if not success then
        p314.Stopped = true;
        warn("[AnimatedBundleIcon] The bundle \"" .. tostring(p314.Tag) .. "\" stopped moving: " .. tostring(result));
    end;
end;

local function step() -- Line: 1825
    -- upvalues: u226 (copy), watchLists (copy), lookIcon (copy), moveIcon (copy), u185 (ref), u227 (ref), u183 (copy)
    local os_clock_ret = os.clock();

    for i = #u226, 1, -1 do
        local v316;

        if u226[i].Stopped then
            table.remove(u226, i);
            v316 = i;
        else
            v316 = i;
        end;
    end;

    local v317 = watchLists();

    for _, v in ipairs(u226) do
        local success, result = pcall(lookIcon, v, os_clock_ret);

        if not success then
            v.Stopped = true;
            warn("[AnimatedBundleIcon] The bundle \"" .. tostring(v.Tag) .. "\" stopped moving: " .. tostring(result));
        end;
    end;

    for _, v in ipairs(u226) do
        if not v.Stopped then
            local success, result = pcall(moveIcon, v, os_clock_ret);

            if not success then
                v.Stopped = true;
                warn("[AnimatedBundleIcon] The bundle \"" .. tostring(v.Tag) .. "\" stopped moving: " .. tostring(result));
            end;
        end;
    end;

    if #u226 > 0 then
        u185 = os_clock_ret;

        return;
    end;

    if u227 and (not v317 or os_clock_ret - u185 > 60) then
        if v317 then
            table.clear(u183);
        end;

        u227:Disconnect();
        u227 = nil;
    end;
end;

function v1.Show(u318, p319, p320) -- Line: 1867
    -- upvalues: RunService (copy), build (copy), u226 (copy), u185 (ref), u227 (ref), step (copy)
    local v321 = p320 or {};
    local u322 = {
        Holder = u318,
        Tag = p319,
        Fill = v321.Fill == true,
        Align = v321.Align
    };
    local v323;

    if type(v321.Amounts) == "table" then
        v323 = v321.Amounts or nil;
    else
        v323 = nil;
    end;

    u322.Amounts = v323;
    u322.HoverTime = type(v321.HoverTime) == "number" and v321.HoverTime > 0 and (v321.HoverTime or 0.15) or 0.15;
    u322.Plain = u318.Image;
    u322.Text = nil;
    u322.Trying = nil;
    u322.Failed = nil;
    u322.Frame = nil;
    u322.Items = {};
    u322.Fan = {};
    u322.Grow = 1;
    u322.Shown = false;
    u322.Open = false;
    u322.List = nil;
    u322.Opening = nil;
    u322.Scheduled = false;
    u322.PopWaiting = false;
    u322.Sized = nil;
    u322.Swayed = nil;
    local v324 = tostring(p319);
    local v325 = 0;

    for i = 1, #v324 do
        v325 = (v325 * 31 + string.byte(v324, i)) % 100003;
        local _ = i;
    end;

    u322.Phase = v325 % 100 / 100;
    local v326 = tostring(p319) .. " sway";
    local v327 = 0;

    for i = 1, #v326 do
        v327 = (v327 * 31 + string.byte(v326, i)) % 100003;
        local _ = i;
    end;

    u322.SwayPhase = v327 % 100 / 100;
    u322.HoverKey = nil;
    u322.HoverText = nil;
    u322.HoverMessage = nil;
    u322.LastStep = nil;
    u322.WaveAt = 0;
    u322.LastInGame = os.clock();
    u322.Building = false;
    u322.Stopped = false;
    u322.Running = false;
    local u328 = nil;

    function u322.HoverMessage() -- Line: 1923
        -- upvalues: u322 (copy)
        if u322.Stopped then
            return nil;
        end;

        return u322.HoverText;
    end;

    function u322.Stop() -- Line: 1928
        -- upvalues: u322 (copy), u328 (ref), u318 (copy)
        if u322.Stopped then
            return;
        end;

        u322.Stopped = true;
        u322.HoverKey = nil;
        u322.HoverText = nil;

        if u328 then
            u328:Disconnect();
        end;

        pcall(function() -- Line: 1933
            -- upvalues: u322 (ref), u318 (ref)
            if u322.Frame then
                u322.Frame:Destroy();
            end;

            u322.Frame = nil;
            u318.Image = u322.Plain;
        end);
    end;

    u328 = u318.Destroying:Connect(function() -- Line: 1940
        -- upvalues: u322 (copy)
        u322.Stopped = true;
    end);
    local v329 = RunService:IsClient() and RunService:IsRunning();
    u322.Running = v329;

    if not u322.Building then
        u322.Building = true;
        task.spawn(function() -- Line: 1322
            -- upvalues: build (ref), u322 (copy)
            local success, result = pcall(build, u322);
            u322.Building = false;

            if not success then
                u322.Text = false;
                u322.Failed = u322.Trying;
                warn("[AnimatedBundleIcon] The bundle \"" .. tostring(u322.Tag) .. "\" could not be drawn, so its icon shows its plain picture: " .. tostring(result));
                pcall(function() -- Line: 1329
                    -- upvalues: u322 (ref)
                    if u322.Frame then
                        u322.Frame:Destroy();
                    end;

                    u322.Frame = nil;
                    u322.Items = {};
                    u322.Fan = {};
                    u322.Holder.Image = u322.Plain;
                end);
            end;
        end);
    end;

    if u322.Running then
        table.insert(u226, u322);
        u185 = os.clock();

        if not u227 then
            u227 = RunService.RenderStepped:Connect(step);
        end;
    end;

    return u322.Stop;
end;

function v1.ShineText(p330, p331) -- Line: 1960
    -- upvalues: u226 (copy), u8 (copy), Random_new_ret (copy)
    local v332 = nil;

    for _, v in ipairs(u226) do
        if v.Holder == p330 and not v.Stopped then
            v332 = v;
        end;
    end;

    if not v332 then
        return;
    end;

    local v333 = p331:Clone();
    v333.Name = "Shine";

    local function newBand(p334, p335) -- Line: 1982
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = 20;
        UIGradient.Offset = Vector2.new(-1, 0);
        UIGradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.35, 1),
            NumberSequenceKeypoint.new(0.5, p335),
            NumberSequenceKeypoint.new(0.65, 1),
            NumberSequenceKeypoint.new(1, 1)
        });
        UIGradient.Parent = p334;

        return UIGradient;
    end;

    local v336 = {};

    for _, child in ipairs(v333:GetChildren()) do
        if child:IsA("UIStroke") then
            child:ClearAllChildren();
            child.Color = Color3.new(1, 1, 1);
            local v337 = newBand(child, 0.45);
            table.insert(v336, v337);
        elseif not child:IsA("UITextSizeConstraint") then
            child:Destroy();
        end;
    end;

    v333.AnchorPoint = Vector2.new(0, 0);
    v333.Position = UDim2.fromScale(0, 0);
    v333.Size = UDim2.fromScale(1, 1);
    v333.Rotation = 0;
    v333.BackgroundTransparency = 1;
    v333.TextColor3 = Color3.new(1, 1, 1);
    v333.TextStrokeTransparency = 1;
    v333.Active = false;
    v333.Visible = false;
    local v338 = newBand(v333, 0);
    table.insert(v336, v338);
    v333.Parent = p331;
    local v339 = {
        Start = nil,
        Label = p331,
        Glint = v333,
        Gradients = v336
    };
    local v340 = u8;
    v339.Next = os.clock() + Random_new_ret:NextNumber(v340[1], v340[2]);
    v332.TextShine = v339;
end;

function v1.KindsOf(p341) -- Line: 2026
    -- upvalues: ReplicatedStorage (copy), kindOf (copy)
    local ItemClump = require(ReplicatedStorage.ItemClump);
    local v342 = ItemClump.TextOf(p341);

    if v342 then
        v342 = ItemClump.Decode(v342);
    end;

    if not v342 then
        return nil;
    end;

    local v343 = {};

    for _, v in ipairs(v342.Pictures) do
        local v344 = tostring(v.Category) .. "/" .. tostring(v.Type);
        v343[v344] = (v343[v344] or 0) + 1;
    end;

    local v345 = {};

    for _, v in ipairs(v342.Pictures) do
        local v346 = {
            Type = v.Type,
            Kind = kindOf(v, v343)
        };
        table.insert(v345, v346);
    end;

    return v345;
end;

return v1;