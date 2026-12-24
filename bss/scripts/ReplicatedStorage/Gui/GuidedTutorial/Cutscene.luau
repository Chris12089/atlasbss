-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = { 0, 30, -30, 60, -60, 100, -100, 180 };
local u3 = { 0, 16, 34 };
local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local u4 = nil;

local function blockedAt(p5, p6, p7) -- Line: 60
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local v8 = {};

    for _, v in ipairs(p7) do
        table.insert(v8, v);
    end;

    for i = 1, 10 do
        RaycastParams_new_ret.FilterDescendantsInstances = v8;
        local v9 = workspace:Raycast(p5, p6 - p5, RaycastParams_new_ret);

        if not v9 then
            return 0;
        end;

        local Instance = v9.Instance;

        if not (Instance:IsA("BasePart") and (not Instance:IsA("Terrain") and Instance.Transparency >= 0.9)) then
            return (p6 - v9.Position).Magnitude;
        end;

        table.insert(v8, Instance);
        local _ = i;
    end;

    return 0;
end;

function u1.Viewpoint(p10, p11, p12, p13, p14, p15) -- Line: 86
    -- upvalues: u3 (copy), u2 (copy), blockedAt (copy)
    local v16 = p12 or 0;
    local v17 = p14 or Vector3.new(p11.X - p10.X, 0, p11.Z - p10.Z);
    local Vector3_new_ret = Vector3.new(v17.X, 0, v17.Z);
    local v18 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 1);
    local v19 = (p15 and (p15.Distance or 38) or 38) + v16;
    local v20 = (p15 and (p15.Height or 26) or 26) + v16 * 0.4;
    local v21 = 14 + v16;

    if p15 then
        v21 = math.min(v21, v19 / 2);
    end;

    local v22 = nil;

    for _, v in ipairs(u3) do
        local v23 = v;

        for _, v2 in ipairs(u2) do
            local v24 = p10 + CFrame.Angles(0, math.rad(v2), 0):VectorToWorldSpace(v18) * v19 + Vector3.new(0, v20 + v23, 0);

            if blockedAt(v24, p10, p13 or {}) <= v21 then
                return v24;
            end;

            v22 = v22 or v24;
        end;
    end;

    return v22;
end;

local function ease(p25) -- Line: 113
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p25, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
end;

local function finish(p26) -- Line: 117
    -- upvalues: u4 (ref)
    if u4 ~= p26 then
        return;
    end;

    u4 = nil;

    if p26.Frozen then
        p26.Frozen = false;
        pcall(function() -- Line: 122
            require(game.ReplicatedStorage.CameraTools).EnablePlayerMovement();
        end);
    end;

    if p26.OnDone then
        task.spawn(p26.OnDone);
    end;
end;

function u1.Play(p27, p28, p29, p30, p31) -- Line: 134
    -- upvalues: u4 (ref), Players (copy), u1 (copy), ease (copy), finish (copy)
    if u4 then
        return false;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character;
    end;

    local v32;

    if LocalPlayer then
        v32 = LocalPlayer.PrimaryPart;
    else
        v32 = LocalPlayer;
    end;

    if not v32 then
        return false;
    end;

    local success, result = pcall(require, game.ReplicatedStorage.CameraTools);

    if not (success and (type(result) == "table" and result.Cutscenes)) then
        return false;
    end;

    local success2, result2 = pcall(result.GetActiveCFrame);

    if not success2 or typeof(result2) ~= "CFrame" then
        return false;
    end;

    local v33 = u1.Viewpoint(p27, v32.Position, p28, { LocalPlayer }, p30, p31);
    local CFrame_new_ret = CFrame.new(v33, p27);
    local u34 = {
        OnDone = p29
    };
    local success3, result3 = pcall(function() -- Line: 153
        -- upvalues: result (copy), result2 (copy), CFrame_new_ret (copy)
        return result.Cutscenes.ZoomDisplay(result2, CFrame_new_ret, 1.2, 2);
    end);

    if not success3 or type(result3) ~= "table" then
        return false;
    end;

    function result3.Update(p35, p36) -- Line: 160
        -- upvalues: result2 (copy), CFrame_new_ret (copy), ease (ref)
        if p36 < 1.2 then
            return result2:Lerp(CFrame_new_ret, ease(p36 / 1.2));
        end;

        return CFrame_new_ret;
    end;

    result3:DoOnComplete(function() -- Line: 166
        -- upvalues: finish (ref), u34 (copy)
        finish(u34);
    end);
    u34.Cut = result3;
    u4 = u34;
    u34.Frozen = pcall(result.DisablePlayerMovement);
    task.delay(3.7, function() -- Line: 178
        -- upvalues: finish (ref), u34 (copy)
        finish(u34);
    end);

    return true;
end;

function u1.Stop() -- Line: 188
    -- upvalues: u4 (ref), finish (copy)
    local u37 = u4;

    if not u37 then
        return;
    end;

    pcall(function() -- Line: 191
        -- upvalues: u37 (copy)
        u37.Cut:Destroy();
    end);
    finish(u37);
end;

function u1.Playing() -- Line: 198
    -- upvalues: u4 (ref)
    return u4 ~= nil;
end;

return u1;