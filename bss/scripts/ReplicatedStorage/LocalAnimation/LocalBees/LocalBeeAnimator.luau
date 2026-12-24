-- Decompiled with Potassium's decompiler.

local u1 = {};

local function rockAngle(p2, p3) -- Line: 14
    local v4 = 11;

    if p3 ~= nil then
        v4 = v4 * p3;
    end;

    local math_floor_ret = math.floor(p2 * 9.090909090909092);

    return math.pow((p2 - math_floor_ret * 0.11) * 9.090909090909092, 0.5) * v4 * (1 - math_floor_ret % 2 * 2);
end;

local u18 = {
    Default = function(p5) -- Line: 49
        local Time = p5.Time;
        local math_floor_ret = math.floor(Time * 9.090909090909092);
        local v6 = math.pow((Time - math_floor_ret * 0.11) * 9.090909090909092, 0.5) * 11 * (1 - math_floor_ret % 2 * 2);
        p5.Rotation = Vector3.new(0, 0, v6);
    end,

    Frozen = function(p7) -- Line: 56
        p7.Rotation = nil;
    end,

    Gather = function(p8) -- Line: 63
        local Time = p8.Time;
        local math_floor_ret = math.floor(Time * 9.090909090909092);
        local v9 = math.pow((Time - math_floor_ret * 0.11) * 9.090909090909092, 0.5) * (11 * 2) * (1 - math_floor_ret % 2 * 2);
        p8.Rotation = Vector3.new(-50, 0, v9);
    end,

    Sleep = function(p10) -- Line: 68
        p10.Rotation = Vector3.new(90, 0, 0);
    end,

    Flip = function(p11) -- Line: 74
        p11.Rotation = Vector3.new(p11.Time * 1.5 * 360 * (p11.Speed or 1), 0, 0);
    end,

    Hover = function(p12) -- Line: 80
    end,

    FireLasers = function(p13) -- Line: 84
        local v14 = p13.Time * 2;
        local math_floor_ret = math.floor(v14 * 9.090909090909092);
        local v15 = math.pow((v14 - math_floor_ret * 0.11) * 9.090909090909092, 0.5) * (11 * 3) * (1 - math_floor_ret % 2 * 2);
        p13.Rotation = Vector3.new(0, 0, v15);
    end,

    FireRockets = function(p16) -- Line: 90
        p16.Rotation = Vector3.new(30, 0, 0);
    end,

    Spin = function(p17) -- Line: 101
        local Time = p17.Time;
        p17.Rotation = Vector3.new(0, Time * (1 + Time) * 240, 0);
    end
};
local u21 = {
    FireLasers = function(p19, p20) -- Line: 125
        local Body = p19.Body;

        if not Body then
            return;
        end;

        local LaserRight = Body:FindFirstChild("LaserRight");

        if not LaserRight then
            return;
        end;

        LaserRight.Base.Material = Enum.Material.Neon;
        LaserRight.Lip.Material = Enum.Material.Neon;
        LaserRight.Lip.Color = Color3.fromRGB(255, 255, 255);
        local LaserLeft = Body:FindFirstChild("LaserLeft");

        if not LaserLeft then
            return;
        end;

        LaserLeft.Base.Material = Enum.Material.Neon;
        LaserLeft.Lip.Material = Enum.Material.Neon;
        LaserLeft.Lip.Color = Color3.fromRGB(255, 255, 255);
    end
};
local u24 = {
    FireLasers = function(p22, p23) -- Line: 150
        local Body = p22.Body;

        if not Body then
            return;
        end;

        local LaserRight = Body:FindFirstChild("LaserRight");

        if LaserRight then
            LaserRight.Base.Material = Enum.Material.SmoothPlastic;
            LaserRight.Lip.Material = Enum.Material.SmoothPlastic;
            LaserRight.Lip.Color = Color3.fromRGB(209, 4, 38);
        end;

        local LaserLeft = Body:FindFirstChild("LaserLeft");

        if LaserLeft then
            LaserLeft.Base.Material = Enum.Material.SmoothPlastic;
            LaserLeft.Lip.Material = Enum.Material.SmoothPlastic;
            LaserLeft.Lip.Color = Color3.fromRGB(0, 26, 179);
        end;
    end
};

function u1.Init() -- Line: 179
    -- upvalues: u1 (copy)
    local script_Parent = require(script.Parent);
    require(game.ReplicatedStorage.Events).ClientListen("BeeAnimPlay", function(p25, p26, p27) -- Line: 184
        -- upvalues: script_Parent (copy), u1 (ref)
        local ByFEID = script_Parent.GetByFEID(p25);

        if not ByFEID then
            return;
        end;

        u1.Play(ByFEID, p26, p27);
    end);
end;

function u1.Play(p28, p29, p30) -- Line: 195
    -- upvalues: u24 (copy), u21 (copy)
    local AnimState = p28.AnimState;

    if not AnimState then
        return;
    end;

    if AnimState.Anim ~= p29 then
        if u24[AnimState.Anim] then
            u24[AnimState.Anim](p28, p29);
        end;

        AnimState.Anim = p29;
        AnimState.Time = 0;

        if type(p30) == "number" and p30 > 0 then
            AnimState.Speed = p30;
        else
            AnimState.Speed = nil;
        end;

        if u21[p29] then
            u21[p29](p28, p29);
        end;
    end;
end;

Vector3.new();

function u1.Update(p31, p32) -- Line: 237
    -- upvalues: u18 (copy)
    p31.AnimRot = nil;
    local AnimState = p31.AnimState;

    if not AnimState then
        return;
    end;

    local _ = p31.DisableCounter and p31.DisableCounter > 0;
    AnimState.Rotation = nil;

    if not AnimState.Time then
        AnimState.Time = 0;
    end;

    AnimState.Time = AnimState.Time + p32;
    local v33 = u18[AnimState.Anim];

    if v33 then
        v33(AnimState);
    end;

    local _ = p31.Facing;
    local Rotation = AnimState.Rotation;

    if not Rotation then
        return;
    end;

    p31.AnimRot = CFrame.Angles(math.rad(Rotation.X), math.rad(Rotation.Y), (math.rad(Rotation.Z)));
end;

return u1;