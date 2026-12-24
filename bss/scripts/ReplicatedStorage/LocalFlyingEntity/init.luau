-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local u2 = false;
local u3 = {};
local u4 = 0;
local u5 = 0;
local u6 = nil;
local u7 = false;
local u8 = 0.01098901098901099;
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local u9 = {};

function u1.ClientInit() -- Line: 45
    -- upvalues: u2 (ref), u7 (ref), u8 (ref), u6 (ref), u3 (copy), u1 (copy)
    if u2 then
        return;
    end;

    u2 = true;
    u7 = true;
    u8 = 0.011111111111111112;
    local ServerTime = workspace:WaitForChild("ServerTime");

    u6 = function() -- Line: 56
        -- upvalues: ServerTime (copy)
        return ServerTime.Value;
    end;

    local Events = require(game.ReplicatedStorage.Events);
    Events.ClientListen("FlyingEntityMove", function(p10, p11, p12) -- Line: 62
        -- upvalues: u3 (ref)
        local v13 = u3[p10];

        if not v13 then
            return;
        end;

        v13:MoveTo(p11, p12);
    end);
    Events.ClientListen("FlyingEntityMoveToPart", function(p14, p15, p16, p17, p18, p19, p20, p21) -- Line: 69
        -- upvalues: u3 (ref)
        local v22 = u3[p14];

        if not v22 then
            return;
        end;

        v22:MoveToPart(p15, p16, p18, p17, p19, p20, p21);
    end);
    Events.ClientListen("FlyingEntityCreate", function(p23, p24, p25, p26) -- Line: 76
        -- upvalues: u1 (ref)
        u1.new(p23, p24, p25, p26);
    end);
    Events.ClientListen("FlyingEntityDestroy", function(p27) -- Line: 81
        -- upvalues: u3 (ref)
        local v28 = u3[p27];

        if not v28 then
            return;
        end;

        v28:Destroy();
    end);
    Events.ClientListen("FlyingEntitySetFacingDir", function(p29, p30) -- Line: 88
        -- upvalues: u3 (ref)
        local v31 = u3[p29];

        if not v31 then
            return;
        end;

        v31:SetFacingDir(p30);
    end);
    Events.ClientListen("FlyingEntitySetFacingPart", function(p32, p33) -- Line: 94
        -- upvalues: u3 (ref)
        local v34 = u3[p32];

        if not v34 then
            return;
        end;

        v34:SetFacingPart(p33);
    end);
    Events.ClientListen("FlyingEntitySetMovespeed", function(p35, p36, p37) -- Line: 100
        -- upvalues: u3 (ref)
        local v38 = u3[p35];

        if not v38 then
            return;
        end;

        v38:SetMovespeed(p36, false, p37);
    end);
    Events.ClientListen("FlyingEntityPlaySound", function(p39, p40, p41, p42) -- Line: 107
        -- upvalues: u3 (ref)
        local v43 = u3[p39];

        if not v43 then
            return;
        end;

        v43:PlaySound(p40, p41, p42);
    end);
    local RunService = game:GetService("RunService");
    RunService.RenderStepped:Connect(function(p44) -- Line: 132
        -- upvalues: u1 (ref)
        u1.UpdateEntities(p44);
    end);
    local u45 = 0;
    RunService.Stepped:Connect(function(p46, p47) -- Line: 139
        -- upvalues: u45 (ref), u1 (ref)
        u45 = u45 + p47;

        if u45 > 0.03333333333333333 then
            u45 = 0;
            u1.ResolveCollisionsOfType("Mechsquito", true);
        end;
    end);
end;

function u1.ServerInit() -- Line: 150
    -- upvalues: u2 (ref), u7 (ref), u8 (ref), u6 (ref), u1 (copy)
    if u2 then
        return;
    end;

    u2 = true;
    u7 = false;
    u8 = 0.008333333333333333;

    u6 = function() -- Line: 159
        return time();
    end;

    game:GetService("RunService").Stepped:Connect(function(p48, p49) -- Line: 164
        -- upvalues: u1 (ref)
        u1.UpdateEntities(p49);
    end);
end;

local u50 = {
    Mechsquito = require(game.ReplicatedStorage.LocalAnimation.LocalMechsquitos).Add,
    Cogmower = require(game.ReplicatedStorage.LocalAnimation.LocalCogmowers).Add,
    Cogturret = require(game.ReplicatedStorage.LocalAnimation.LocalCogturrets).Add,
    MegaMechsquito = require(game.ReplicatedStorage.LocalAnimation.LocalMegaMechsquitos).Add,
    KickedCoconut = require(game.ReplicatedStorage.LocalAnimation.KickedCoconut).Add,
    Bee = require(game.ReplicatedStorage.LocalAnimation.LocalBees).Add
};

function u1.new(p51, p52, p53, p54) -- Line: 187
    -- upvalues: u3 (copy), u5 (ref), u1 (copy), u6 (ref), Color3_fromRGB_ret (copy), u7 (ref), u4 (ref), u9 (copy), u50 (copy)
    if u3[p51] then
        return u3[p51];
    end;

    u5 = u5 + 1;
    local v55 = p51 or u5;
    local v56 = {
        Alive = true,
        Moving = false,
        PosLast = nil,
        PosNext = nil,
        LookDir = Vector3.new(1, 0, 0),
        MoveDir = Vector3.new(1, 0, 0),
        MovementMessenger = nil,
        PosTimeLast = 0,
        PosTimeNext = 0,
        MoveDur = 0,
        MoveDurGoal = 0,
        InvMoveDur = 0,
        Movespeed = 40,
        UsingMovespeed = nil,
        DestPart = nil,
        DestOffset = nil,
        DestDist = nil,
        DestPosLast = Vector3.new(inf, inf, inf),
        MatchGroundY = nil,
        UseDamping = nil,
        ID = v55,
        Facing = p53 or Vector3.new(1, 0, 0),
        Part = script.FlyingEntity:Clone(),
        Pos = p52 or Vector3.new()
    };
    local v57;

    if p54 then
        v56.Movespeed = p54.Movespeed or v56.Movespeed;
        v57 = p54.TypeName;

        if v57 == "Bee" then
            v56.UseDamping = true;
        end;
    else
        v57 = nil;
    end;

    if v56.Movespeed > 1e-6 then
        v56.InvMovespeed = 1 / v56.Movespeed;
    else
        v56.InvMovespeed = 99999999999;
    end;

    setmetatable(v56, u1);
    v56.PosTimeLast = u6();
    v56.PosTimeNext = v56.PosTimeLast;
    v56.PosLast = v56.Pos;
    v56.PosNext = v56.Pos;
    v56.Part.Position = v56.Pos;
    local _ = v55 * 234234239891;

    if u7 then
        v56.Part.Transparency = 1;

        if v57 == "Bee" then
            v56.Part.Parent = game.ReplicatedStorage.FlyingEntityParts;
        else
            v56.Part.Parent = workspace.FlyingEntities;
        end;
    else
        v56.Part.Transparency = 1;
        v56.Part.Parent = game.ServerStorage.FlyingEntityParts;
    end;

    u3[v55] = v56;
    u4 = u4 + 1;

    if v57 then
        v56.TypeName = v57;
        local v58 = u9[v57];

        if not v58 then
            v58 = {};
            u9[v57] = v58;
        end;

        v58[v56] = true;
    end;

    local v59 = u7 and v57 and u50[v57];

    if v59 then
        v59(v56, p54);
    end;

    return v56;
end;

function u1.GetPos(p60) -- Line: 324
    return p60.Pos;
end;

function u1.ClearMoveToPartRefs(p61) -- Line: 329
    if p61.DestPart then
        p61.DestPart = nil;
        p61.DestOffset = nil;
        p61.DestDist = nil;
        p61.DestPosLast = Vector3.new(inf, inf, inf);
        p61.PlayerMatchGroundY = nil;
        p61.ServerPosLast = nil;
        p61.ServerDir = nil;
        p61.IgnoreDamping = nil;
        p61.MatchGroundY = nil;

        if p61.IsDamping then
            p61.IsDamping = nil;
            p61.PosDampingStart = nil;
            p61.UndampedTravelPercent = nil;
            p61.InvUndampedTravelPercent = nil;
            p61.InvDampedTravelPercent = nil;
        end;
    end;
end;

function u1.SetPos(p62, p63, p64) -- Line: 355
    p62.Moving = false;
    p62.Pos = p63 or p62.Pos;
    p62.PosLast = p63;
    p62.PosNext = p63;
    p62.PosTimeNext = p64;
    p62.PosTimeLast = p64;
    p62.MoveDur = 0;
    p62.MoveDurGoal = 0;
    p62.InvMoveDurGoal = 0;

    if p62.Part then
        p62.Part.Position = p62.Pos;
    end;

    p62.UsingMovespeed = nil;
    p62:ClearMoveToPartRefs();
end;

function u1.AdjustPos(p65, p66, p67) -- Line: 376
    -- upvalues: u6 (ref)
    local PosNext = p65.PosNext;
    local Moving = p65.Moving;
    local MovementMessenger = p65.MovementMessenger;
    p65:SetPos(p66, u6());

    if not Moving then
        return;
    end;

    p65:MoveTo(PosNext, nil, MovementMessenger, nil, p67);
end;

function u1.MoveTo(p68: any, p69: vector, p70: any, p71: any, p72: any) -- Line: 397
    -- upvalues: u6 (ref)
    p68:ClearMoveToPartRefs();

    if p69 ~= nil then
        if p70 or not p68.Movespeed then
            p68.UsingMovespeed = nil;
        else
            local Magnitude = (p69 - p68.Pos).Magnitude;
            local Movespeed = p68.Movespeed;

            if p71 and p71.MovespeedMultiplier then
                Movespeed = Movespeed * p71.MovespeedMultiplier;
            end;

            p70 = u6() + (Magnitude ~= Magnitude and 0 or Magnitude) / Movespeed;
            p68.UsingMovespeed = true;
        end;

        if p68.MovementMessenger and p68.MovementMessenger ~= p71 then
            p68.MovementMessenger.State = "Canceled";
        end;

        p68.MovementMessenger = nil;
        local v73 = u6();

        if p70 <= v73 then
            p68:SetPos(p69, v73);

            return {
                State = "Arrived"
            };
        end;

        p68.Moving = true;
        p68.PosLast = p68.Pos;
        p68.PosTimeLast = v73;
        p68.PosNext = p69;
        p68.PosTimeNext = p70;

        if not p69:FuzzyEq(p68.PosLast) then
            local Unit = (p69 - p68.PosLast).Unit;
            p68.LookDir = Unit;
            p68.MoveDir = Unit;
        end;

        p68.MoveDur = 0;
        p68.MoveDurGoal = p68.PosTimeNext - p68.PosTimeLast;

        if p68.MoveDurGoal <= 0.00001 then
            p68.MoveDurGoal = 0.00001;
        end;

        p68.InvMoveDurGoal = 1 / p68.MoveDurGoal;
        p68.MovementMessenger = p71 or {
            State = "Moving"
        };

        return p68.MovementMessenger;
    end;
end;

function u1.MoveToPart(p74, p75, p76, p77, p78, p79, p80, p81, p82, p83) -- Line: 482
    -- upvalues: u6 (ref)
    if p74.MovementMessenger and p74.MovementMessenger ~= p82 then
        p74.MovementMessenger.State = "Canceled";
    end;

    if p74.IsDamping then
        p74.IsDamping = nil;
        p74.PosDampingStart = nil;
        p74.UndampedTravelPercent = nil;
        p74.InvUndampedTravelPercent = nil;
        p74.InvDampedTravelPercent = nil;
    end;

    p74.IgnoreDamping = p79;
    local v84 = u6();
    p74.PosLast = p74.Pos;
    p74.PosNext = nil;
    p74.PosTimeLast = v84;
    p74.DestPart = p75;
    p74.DestOffset = p76;

    if p78 then
        p74.DestDist = p78;
        p74.DestDist2 = p78 * p78;
    else
        p74.DestDist = 1;
        p74.DestDist2 = 1;
    end;

    p74.MatchGroundY = p77;
    p74.ServerPosLast = p81 or p74.Pos;
    p74.DestPosLast = Vector3.new(inf, inf, inf);
    p74.MoveDur = 0;
    p74.Moving = true;
    p74.MovementMessenger = p82 or {
        State = "Moving"
    };

    return p74.MovementMessenger;
end;

function u1.Destroy(p85) -- Line: 539
    -- upvalues: u3 (copy), u4 (ref), u9 (copy)
    if not p85.Alive then
        return;
    end;

    u3[p85.ID] = nil;
    u4 = u4 - 1;
    p85.Alive = nil;
    p85.Pos = nil;
    p85.Facing = nil;

    if p85.Part then
        p85.Part:Destroy();
        p85.Part = nil;
    end;

    if p85.TypeName then
        u9[p85.TypeName][p85] = nil;
    end;
end;

function u1.IsActive(p86) -- Line: 563
    return p86.Alive;
end;

function u1.CancelMovement(p87, p88) -- Line: 567
    p87:SetPos(p88 or p87.Pos);

    if p87.MovementMessenger then
        p87.MovementMessenger.State = "Canceled";
        p87.MovementMessenger = nil;
    end;
end;

function u1.GetCFrame(p89) -- Line: 575
    if p89.Facing then
        return CFrame.new(p89.Pos);
    end;

    return CFrame.new(p89.Pos);
end;

function u1.SetFacingDir(p90, p91) -- Line: 583
    p90.Facing = p91;
end;

function u1.SetFacingPart(p92, p93) -- Line: 587
    p92.FacingPart = p93;
end;

function u1.UpdateMovementInterpolation(p94, p95, p96) -- Line: 592
    if not p94.Moving then
        return;
    end;

    if p94.MovementMessenger and p94.MovementMessenger.State == "Canceled" then
        p94:CancelMovement();

        return;
    end;

    if p94.DestPart and p94:UpdateMoveToPartDest(p95) then
        p94.Part.Position = p94.Pos;

        return;
    end;

    p94.MoveDur = p94.MoveDur + p95;

    if p94.MoveDur >= p94.MoveDurGoal then
        if p94.MovementMessenger then
            p94.MovementMessenger.State = "Arrived";
        end;

        p94:SetPos(p94.PosNext, p94.PosTimeNext);

        return;
    end;

    local math_clamp_ret = math.clamp(p94.MoveDur * p94.InvMoveDurGoal, 0, 1);

    if p94.IsDamping then
        local PosLast = p94.PosLast;
        local v97;

        if math_clamp_ret < p94.UndampedTravelPercent then
            v97 = PosLast:Lerp(p94.PosDampingStart, math_clamp_ret * p94.InvUndampedTravelPercent);
        else
            local v98 = 1 - (math_clamp_ret - p94.UndampedTravelPercent) * p94.InvDampedTravelPercent;
            local math_clamp_ret2 = math.clamp(1 - v98 * v98, 0, 1);
            v97 = p94.PosDampingStart:Lerp(p94.PosNext, math_clamp_ret2);
        end;

        p94.Pos = v97;
    else
        p94.Pos = p94.PosLast:Lerp(p94.PosNext or p94.PosLast, math_clamp_ret);
    end;

    p94.Part.Position = p94.Pos;
end;

function u1.SetMovespeed(p99, p100, p101, p102) -- Line: 664
    if p100 == p99.Movespeed then
        return false;
    end;

    p99.Movespeed = p100;

    if p100 > 1e-6 then
        p99.InvMovespeed = 1 / p100;
    else
        p99.InvMovespeed = 99999999999;
    end;

    if p99.UsingMovespeed then
        p99:MoveTo(p99.PosNext or p99.Pos, nil, p99.MovementMessenger, p101);
    end;

    if p99.DestPart then
        p99.DestPosLast = Vector3.new(inf, inf, inf);
        p99.ServerPosLast = p102;
        p99.PosNext = nil;
    end;

    return true;
end;

function u1.UpdateMoveToPartDest(p103) -- Line: 698
    -- upvalues: u6 (ref)
    local Position = p103.DestPart.Position;

    if p103.DestOffset then
        Position = Position + p103.DestOffset;
    end;

    if p103.MatchGroundY then
        local GroundY = p103.DestPart:FindFirstChild("GroundY");

        if GroundY then
            Position = Vector3.new(Position.X, GroundY.Value + (not p103.DestOffset and 0 or p103.DestOffset.Y), Position.Z);
        end;
    end;

    if not Position:FuzzyEq(p103.DestPosLast, 0.25) then
        local v104;

        if p103.PosNext then
            local math_clamp_ret = math.clamp(p103.MoveDur * p103.InvMoveDurGoal, 0, 1);

            if p103.IsDamping then
                if math_clamp_ret < p103.UndampedTravelPercent then
                    v104 = p103.ServerPosLast:Lerp(p103.PosDampingStart, math_clamp_ret * p103.InvUndampedTravelPercent);
                else
                    local v105 = 1 - (math_clamp_ret - p103.UndampedTravelPercent) * p103.InvDampedTravelPercent;
                    local math_clamp_ret2 = math.clamp(1 - v105 * v105, 0, 1);
                    v104 = p103.PosDampingStart:Lerp(p103.PosNext, math_clamp_ret2);
                end;
            else
                v104 = p103.ServerPosLast:Lerp(p103.PosNext, math_clamp_ret);
            end;
        else
            v104 = p103.ServerPosLast or p103.Pos;
        end;

        p103.DestPosLast = Position;
        local v106 = Position - v104;
        local v107 = v106:Dot(v106);

        if v107 <= p103.DestDist2 then
            if p103.MovementMessenger then
                p103.MovementMessenger.State = "Arrived";
            end;

            p103.Pos = v104;

            if p103.Part then
                p103.Part.Position = p103.Pos;
            end;

            p103.PosLast = p103.Pos;
            p103.ServerPosLast = p103.Pos;
            p103.MoveDur = 0;
            p103.MoveDurGoal = 0.00001;
            p103.InvMoveDurGoal = 100000;

            return true;
        end;

        local math_sqrt_ret = math.sqrt(v107);
        p103.ServerDir = v106 * (1 / math_sqrt_ret);
        local v108 = Position - p103.ServerDir * p103.DestDist;
        p103.ServerPosLast = v104;
        local v109 = math_sqrt_ret - p103.DestDist;
        local v110 = p103.UseDamping and not p103.IgnoreDamping;

        if v110 then
            if p103.Movespeed > 8.5 then
                v110 = p103.DestDist <= 10;
            else
                v110 = false;
            end;
        end;

        local v111;

        if v110 then
            local v112 = 10 - p103.DestDist;
            local v113 = (v109 - v112) * p103.InvMovespeed;
            v111 = v113 + v112 / ((p103.Movespeed - (p103.Movespeed - 8.5) * (v112 * 0.1) + p103.Movespeed) * 0.5);
            p103.IsDamping = true;
            p103.PosDampingStart = v108 - p103.ServerDir * v112;
            p103.UndampedTravelPercent = v113 / v111;

            if p103.UndampedTravelPercent > 1e-6 then
                p103.InvUndampedTravelPercent = 1 / p103.UndampedTravelPercent;
            else
                p103.InvUndampedTravelPercent = 1000000;
            end;

            local v114 = 1 - p103.UndampedTravelPercent;

            if v114 > 1e-6 then
                p103.InvDampedTravelPercent = 1 / v114;
            else
                p103.InvDampedTravelPercent = 1000000;
            end;
        else
            v111 = v109 * p103.InvMovespeed;
        end;

        p103.PosTimeLast = u6();
        p103.PosTimeNext = p103.PosTimeLast + v111;
        p103.MoveDurGoal = v111;

        if p103.MoveDurGoal < 0.00001 then
            p103.PosLast = p103.Pos;
            p103.PosNext = p103.Pos;
            p103.MoveDur = 1;
            p103.InvMoveDurGoal = 1;
        else
            p103.InvMoveDurGoal = 1 / p103.MoveDurGoal;
            local v115 = v108 - p103.Pos;
            local v116 = v115:Dot(v115);

            if v116 <= 0.00001 then
                p103.MoveDir = p103.ServerDir;
                p103.Facing = p103.ServerDir;
            else
                p103.MoveDir = v115 / math.sqrt(v116);
                p103.Facing = p103.MoveDir;
            end;

            p103.PosLast = p103.Pos;
            p103.MoveDur = 0;
            p103.PosNext = v108;
        end;
    end;

    return false;
end;

function u1.PlaySound(p117, p118, p119, p120) -- Line: 974
    local SoundTools = require(game.ReplicatedStorage.SoundTools);
    local Sound = Instance.new("Sound");
    Sound.SoundId = p118;
    Sound.Volume = p119 or 0.5;
    Sound.PlaybackSpeed = p120 or 1;
    SoundTools.Play(Sound, nil, nil, true, p117.Part);
end;

function u1.GetEntities() -- Line: 990
    -- upvalues: u3 (copy)
    return u3;
end;

function u1.GetEntity(p121) -- Line: 995
    -- upvalues: u3 (copy)
    return u3[p121];
end;

local u122 = 0;

function u1.UpdateEntities(p123) -- Line: 1007
    -- upvalues: u122 (ref), u8 (ref), u4 (ref), u6 (ref), u3 (copy)
    u122 = u122 + p123;

    if u122 < u8 then
        return;
    end;

    local u124 = u122;
    u122 = 0;

    if u4 <= 0 then
        return;
    end;

    local u125 = u6();

    for _, v in pairs(u3) do
        local success, result = pcall(function() -- Line: 1026
            -- upvalues: v (copy), u124 (copy), u125 (copy)
            v:UpdateMovementInterpolation(u124, u125);
        end);

        if not success then
            warn("Bee movement crash: " .. tostring(result));
        end;
    end;
end;

local u126 = {};

function u1.ResolveCollisionsOfType(p127, p128) -- Line: 1045
    -- upvalues: u9 (copy), u126 (copy)
    local v129 = u9[p127];

    if not v129 then
        return;
    end;

    local v130 = (u126[p127] or 0) + 1;
    u126[p127] = v130;
    local v131 = {};
    local u132 = {};
    local u133 = {};
    local u134 = 0;

    local function resolveCollision(p135, p136) -- Line: 1069
        -- upvalues: u134 (ref), u132 (copy), u133 (copy)
        u134 = u134 + 1;
        local v137 = p135.Pos - p136.Pos;
        local v138 = v137:Dot(v137);
        local v139 = v138 ~= v138 and 0 or v138;

        if v139 >= 16 then
            return;
        end;

        local math_sqrt_ret = math.sqrt(v139);
        local v140 = math_sqrt_ret <= 0.00001 and 0.00001 or math_sqrt_ret;
        local v141 = 1 / v140;
        local Vector3_new_ret = Vector3.new(v137.X * v141, v137.Y * v141, v137.Z * v141);
        local v142 = (4 - v140 + 0.05) * 0.5;
        local v143 = u132[p135];

        if not v143 then
            v143 = Vector3.new(0, 0, 0);
            u132[p135] = v143;
        end;

        u132[p135] = v143 + v142 * Vector3_new_ret;
        u133[p135] = (u133[p135] or 0) + 1;
        local v144 = u132[p136];

        if not v144 then
            v144 = Vector3.new(0, 0, 0);
            u132[p136] = v144;
        end;

        u132[p136] = v144 - v142 * Vector3_new_ret;
        u133[p136] = (u133[p136] or 0) + 1;
    end;

    local v145 = v130 % 5;

    for i, _ in pairs(v129) do
        if i.ID % 5 == v145 then
            local v146 = i;

            for i2, _ in pairs(v129) do
                if v146 ~= i2 then
                    local v147, v148;

                    if v146.ID > i2.ID then
                        v147 = i2;
                        v148 = v146;
                    else
                        v147 = v146;
                        v148 = i2;
                    end;

                    local v149 = v131[v148];

                    if not v149 then
                        v149 = {};
                        v131[v148] = v149;
                    end;

                    if not v149[v147] then
                        v149[v147] = true;
                        resolveCollision(v148, v147);
                    end;
                end;
            end;
        end;
    end;

    for i, v in pairs(u132) do
        i:AdjustPos(i.Pos + v, p128);
    end;
end;

return u1;