-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {
    CUSTOM = 1,
    LIMBS = 2,
    MOVEMENT = 3,
    CORNERS = 4,
    CIRCLE1 = 5,
    CIRCLE2 = 6,
    LIMBMOVE = 7,
    SMART_CIRCLE = 8,
    CHAR_OUTLINE = 9
};
v1.MODE = u2;
local SMART_CIRCLE = u2.SMART_CIRCLE;
local u3 = {
    Head = true,
    ["Left Arm"] = true,
    ["Right Arm"] = true,
    ["Left Leg"] = true,
    ["Right Leg"] = true,
    LeftLowerArm = true,
    RightLowerArm = true,
    LeftUpperLeg = true,
    RightUpperLeg = true
};
local u4 = { Vector3.new(1, 1, -1), Vector3.new(1, -1, -1), Vector3.new(-1, -1, -1), Vector3.new(-1, 1, -1) };
game:GetService("RunService");
local LocalPlayer = game:GetService("Players").LocalPlayer;
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = nil;
local u10 = nil;
local u11 = nil;
local u12 = nil;
local u13 = nil;
local u14 = {};
local u15 = {};
local u16 = {};
local _ = math.min;
local math_max = math.max;
local math_cos = math.cos;
local math_sin = math.sin;
local Vector3_new = Vector3.new;

local function AssertTypes(p17, ...) -- Line: 103
    local v18 = {};
    local v19 = "";

    for _, v in pairs({ ... }) do
        v18[v] = true;
        v19 = v19 .. (v19 == "" and "" or " or ") .. v;
    end;

    local v20 = type(p17);
    assert(v18[v20], v19 .. " type expected, got: " .. v20);
end;

local function LimbBehavior(p21) -- Line: 118
    -- upvalues: u16 (ref)
    for i, _ in pairs(u16) do
        p21[#p21 + 1] = i.Position;
    end;
end;

local function MoveBehavior(p22) -- Line: 124
    -- upvalues: u7 (ref), Vector3_new (copy)
    for i = 1, 3 do
        local Position = u7.Position;
        local Velocity = u7.Velocity;
        local v23 = Vector3_new(Velocity.X, 0, Velocity.Z).Magnitude / 2;
        p22[#p22 + 1] = Position + (i - 1) * u7.CFrame.lookVector * v23;
        local _ = i;
    end;
end;

local function CornerBehavior(p24) -- Line: 133
    -- upvalues: u7 (ref), u6 (ref), u4 (copy)
    local CFrame2 = u7.CFrame;
    local p = CFrame2.p;
    local v25 = CFrame2 - p;
    local v26 = u6:GetExtentsSize() / 2;
    p24[#p24 + 1] = p;

    for i = 1, #u4 do
        p24[#p24 + 1] = p + v25 * (v26 * u4[i]);
        local _ = i;
    end;
end;

local function CircleBehavior(p27) -- Line: 144
    -- upvalues: u10 (ref), u2 (copy), u7 (ref), u5 (ref), math_cos (copy), math_sin (copy), Vector3_new (copy)
    local v28;

    if u10 == u2.CIRCLE1 then
        v28 = u7.CFrame;
    else
        local CoordinateFrame = u5.CoordinateFrame;
        v28 = CoordinateFrame - CoordinateFrame.p + u7.Position;
    end;

    p27[#p27 + 1] = v28.p;

    for i = 0, 9 do
        local v29 = 0.6283185307179586 * i;
        local v30 = Vector3_new(math_cos(v29), math_sin(v29), 0) * 3;
        p27[#p27 + 1] = v28 * v30;
        local _ = i;
    end;
end;

local function LimbMoveBehavior(p31) -- Line: 160
    -- upvalues: u16 (ref), MoveBehavior (copy)
    for i, _ in pairs(u16) do
        p31[#p31 + 1] = i.Position;
    end;

    MoveBehavior(p31);
end;

local function CharacterOutlineBehavior(p32) -- Line: 165
    -- upvalues: u8 (ref), u9 (ref), u5 (ref), Vector3_new (copy), u7 (ref), math_cos (copy), math_sin (copy), math_max (copy)
    local unit = u8.CFrame.upVector.unit;
    local unit2 = u8.CFrame.rightVector.unit;
    p32[#p32 + 1] = u8.CFrame.p;
    p32[#p32 + 1] = u8.CFrame.p + unit;
    p32[#p32 + 1] = u8.CFrame.p - unit;
    p32[#p32 + 1] = u8.CFrame.p + unit2;
    p32[#p32 + 1] = u8.CFrame.p - unit2;

    if u9 then
        p32[#p32 + 1] = u9.CFrame.p;
    end;

    local CFrame_new_ret = CFrame.new(Vector3.new(0, 0, 0), (Vector3_new(u5.CoordinateFrame.lookVector.X, 0, u5.CoordinateFrame.lookVector.Z)));
    local v33 = u8 and u8.Position or u7.Position;
    local v34 = { u8 };

    if u9 then
        v34[#v34 + 1] = u9;
    end;

    for i = 1, 24 do
        local v35 = 6.283185307179586 * i / 24;
        local v36 = CFrame_new_ret * (Vector3_new(math_cos(v35), math_sin(v35), 0) * 3);
        local v37 = Vector3_new(v36.X, math_max(v36.Y, -2.25), v36.Z);
        local Ray_new_ret = Ray.new(v33 + v37, -3 * v37);
        local v38, v39 = game.Workspace:FindPartOnRayWithWhitelist(Ray_new_ret, v34, false, false);
        local v40;

        if v38 then
            p32[#p32 + 1] = v39 + 0.2 * (v33 - v39).unit;
            v40 = i;
        else
            v40 = i;
        end;
    end;
end;

local function Det3x3(p41, p42, p43, p44, p45, p46, p47, p48, p49) -- Line: 205
    return p41 * (p45 * p49 - p46 * p48) - p42 * (p44 * p49 - p46 * p47) + p43 * (p44 * p48 - p45 * p47);
end;

local function RayIntersection(p50, p51, p52, p53) -- Line: 213
    local v54 = p51:Cross(p53);
    local v55 = p52.x - p50.x;
    local v56 = p52.y - p50.y;
    local v57 = p52.z - p50.z;
    local y = p51.y;
    local v58 = -p53.y;
    local y2 = v54.y;
    local z = p51.z;
    local v59 = -p53.z;
    local z2 = v54.z;
    local v60 = p51.x * (v58 * z2 - y2 * v59) - -p53.x * (y * z2 - y2 * z) + v54.x * (y * v59 - v58 * z);

    if v60 == 0 then
        return Vector3.new(0, 0, 0);
    end;

    local v61 = -p53.y;
    local y3 = v54.y;
    local v62 = -p53.z;
    local z3 = v54.z;
    local y4 = p51.y;
    local y5 = v54.y;
    local z4 = p51.z;
    local z5 = v54.z;
    local v63 = p50 + (v55 * (v61 * z3 - y3 * v62) - -p53.x * (v56 * z3 - y3 * v57) + v54.x * (v56 * v62 - v61 * v57)) / v60 * p51;
    local v64 = p52 + (p51.x * (v56 * z5 - y5 * v57) - v55 * (y4 * z5 - y5 * z4) + v54.x * (y4 * v57 - v56 * z4)) / v60 * p53;

    return (v64 - v63).Magnitude >= 0.25 and Vector3.new(0, 0, 0) or v63 + 0.5 * (v64 - v63);
end;

local function SmartCircleBehavior(p65) -- Line: 239
    -- upvalues: u8 (ref), u9 (ref), u5 (ref), u7 (ref), math_cos (copy), math_sin (copy), Vector3_new (copy), u6 (ref), RayIntersection (copy)
    local unit = u8.CFrame.upVector.unit;
    local unit2 = u8.CFrame.rightVector.unit;
    p65[#p65 + 1] = u8.CFrame.p;
    p65[#p65 + 1] = u8.CFrame.p + unit;
    p65[#p65 + 1] = u8.CFrame.p - unit;
    p65[#p65 + 1] = u8.CFrame.p + unit2;
    p65[#p65 + 1] = u8.CFrame.p - unit2;

    if u9 then
        p65[#p65 + 1] = u9.CFrame.p;
    end;

    local v66 = u5.CFrame - u5.CFrame.p;
    local v67 = Vector3.new(0, 0.5, 0) + (u8 and u8.Position or u7.Position);

    for i = 1, 24 do
        local v68 = 0.2617993877991494 * i - 1.5707963267948966;
        local v69 = v67 + v66 * (Vector3_new(math_cos(v68), math_sin(v68), 0) * 2.5);
        local v70 = v69 - u5.CFrame.p;
        local Ray_new_ret = Ray.new(v67, v69 - v67);
        local v71, v72, v73 = game.Workspace:FindPartOnRayWithIgnoreList(Ray_new_ret, { u6 }, false, false);

        if v71 then
            local v74 = v72 + 0.1 * v73.unit;
            local v75 = v74 - v67;
            local _ = v75.magnitude;
            local unit3 = v75:Cross(v70).unit:Cross(v73).unit;
            local unit4 = (v74 - u5.CFrame.p).unit;

            if v75.unit:Dot(-unit3) < v75.unit:Dot(unit4) then
                v69 = RayIntersection(v74, unit3, v69, v70);

                if v69.Magnitude > 0 then
                    local Ray_new_ret2 = Ray.new(v74, v69 - v74);
                    local v76, v77, v78 = game.Workspace:FindPartOnRayWithIgnoreList(Ray_new_ret2, { u6 }, false, false);

                    if v76 then
                        v69 = v77 + 0.1 * v78.unit;
                    end;
                else
                    v69 = v74;
                end;
            else
                v69 = v74;
            end;

            local Ray_new_ret2 = Ray.new(v67, v69 - v67);
            local v79, v80, _ = game.Workspace:FindPartOnRayWithIgnoreList(Ray_new_ret2, { u6 }, false, false);

            if v79 then
                v69 = v80 - 0.1 * (v69 - v67).unit;
            end;
        end;

        p65[#p65 + 1] = v69;
        local _ = i;
    end;
end;

local function CheckTorsoReference() -- Line: 325
    -- upvalues: u6 (ref), u8 (ref), u9 (ref)
    if u6 then
        u8 = u6:FindFirstChild("Torso");
        u8 = u8 or u6:FindFirstChild("UpperTorso") or u6:FindFirstChild("HumanoidRootPart");
        u9 = u6:FindFirstChild("Head");
    end;
end;

local function OnCharacterAdded(p81) -- Line: 339
    -- upvalues: u12 (ref), u13 (ref), u6 (ref), u16 (ref), u3 (copy), u8 (ref), u9 (ref)
    if u12 then
        u12:disconnect();
        u12 = nil;
    end;

    if u13 then
        u13:disconnect();
        u13 = nil;
    end;

    u6 = p81;
    u16 = {};

    local function childRemoved(p82) -- Line: 368
        -- upvalues: u16 (ref), u6 (ref), u8 (ref), u9 (ref)
        u16[p82] = nil;

        if u6 then
            u8 = u6:FindFirstChild("Torso");
            u8 = u8 or u6:FindFirstChild("UpperTorso") or u6:FindFirstChild("HumanoidRootPart");
            u9 = u6:FindFirstChild("Head");
        end;
    end;

    u12 = p81.ChildAdded:connect(function(p83) -- Line: 352, Name: childAdded
        -- upvalues: u3 (ref), u16 (ref), u8 (ref), u9 (ref)
        if p83:IsA("BasePart") then
            if u3[p83.Name] then
                u16[p83] = true;
            end;

            if p83.Name == "Torso" or p83.Name == "UpperTorso" then
                u8 = p83;
            end;

            if p83.Name == "Head" then
                u9 = p83;
            end;
        end;
    end);
    u13 = p81.ChildRemoved:connect(childRemoved);

    for _, child in pairs(u6:GetChildren()) do
        if child:IsA("BasePart") then
            if u3[child.Name] then
                u16[child] = true;
            end;

            if child.Name == "Torso" or child.Name == "UpperTorso" then
                u8 = child;
            end;

            if child.Name == "Head" then
                u9 = child;
            end;
        end;
    end;
end;

local function OnCurrentCameraChanged() -- Line: 383
    -- upvalues: u5 (ref)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        u5 = workspace_CurrentCamera;
    end;
end;

function v1.Update(p84) -- Line: 395
    -- upvalues: u6 (ref), u7 (ref), u8 (ref), u9 (ref), u11 (ref), u15 (copy), u5 (ref)
    if not u6 then
        return;
    end;

    if not u7 then
        local v85 = u6:FindFirstChildOfClass("Humanoid");

        if v85 and v85.Torso then
            u7 = v85.Torso;
        else
            u7 = u6:FindFirstChild("HumanoidRootPart");

            if not u7 then
                return;
            end;
        end;

        local u86 = nil;
        u86 = u7.AncestryChanged:connect(function(p87, p88) -- Line: 414
            -- upvalues: u7 (ref), u86 (ref)
            if p87 == u7 and not p88 then
                u7 = nil;

                if u86 and u86.Connected then
                    u86:Disconnect();
                    u86 = nil;
                end;
            end;
        end);
    end;

    if not u8 then
        if u6 then
            u8 = u6:FindFirstChild("Torso");
            u8 = u8 or u6:FindFirstChild("UpperTorso") or u6:FindFirstChild("HumanoidRootPart");
            u9 = u6:FindFirstChild("Head");
        end;

        if not u8 then
            return;
        end;
    end;

    local v89 = {};
    u11(v89);
    local u90 = {};
    local v91 = { u6 };

    local function add(p92) -- Line: 440
        -- upvalues: u90 (copy), u15 (ref)
        u90[p92] = true;

        if not u15[p92] then
            u15[p92] = p92.LocalTransparencyModifier;
        end;
    end;

    local PartsObscuringTarget = u5:GetPartsObscuringTarget({ u9 and u9.CFrame.p or v89[1], u8 and u8.CFrame.p or v89[2] }, v91);
    local v93 = 0;
    local v94 = {};
    local v95 = 0.75;
    local v96 = 0.75;

    for i = 1, #PartsObscuringTarget do
        local v97 = PartsObscuringTarget[i];
        v93 = v93 + 1;
        v94[v97] = true;
        local _ = i;

        for _, child in pairs(v97:GetChildren()) do
            if child:IsA("Decal") or child:IsA("Texture") then
                v93 = v93 + 1;
                break;
            end;
        end;
    end;

    if v93 > 0 then
        v95 = math.pow(0.375 / v93 + 0.375, 1 / v93);
        v96 = math.pow(0.25 / v93 + 0.25, 1 / v93);
    end;

    local PartsObscuringTarget2 = u5:GetPartsObscuringTarget(v89, v91);
    local v98 = {};

    for i = 1, #PartsObscuringTarget2 do
        local v99 = PartsObscuringTarget2[i];
        v98[v99] = v94[v99] and v95 and v95 or v96;

        if v99.Transparency < v98[v99] then
            u90[v99] = true;

            if not u15[v99] then
                u15[v99] = v99.LocalTransparencyModifier;
            end;
        end;

        local _ = i;

        for _, child in pairs(v99:GetChildren()) do
            if (child:IsA("Decal") or child:IsA("Texture")) and child.Transparency < v98[v99] then
                v98[child] = v98[v99];
                u90[child] = true;

                if not u15[child] then
                    u15[child] = child.LocalTransparencyModifier;
                end;
            end;
        end;
    end;

    for i, v in pairs(u15) do
        if u90[i] then
            i.LocalTransparencyModifier = i.Transparency < 1 and ((v98[i] - i.Transparency) / (1 - i.Transparency) or 0) or 0;
        else
            i.LocalTransparencyModifier = v;
            u15[i] = nil;
        end;
    end;
end;

function v1.SetMode(p100, p101) -- Line: 528
    -- upvalues: AssertTypes (copy), u2 (copy), u10 (ref), u11 (ref), u14 (copy)
    AssertTypes(p101, "number");

    for _, v in pairs(u2) do
        if v == p101 then
            u10 = p101;
            u11 = u14[u10];

            return;
        end;
    end;

    error("Invalid mode number");
end;

function v1.SetCustomBehavior(p102, p103) -- Line: 540
    -- upvalues: AssertTypes (copy), u14 (copy), u2 (copy), u10 (ref), u11 (ref)
    AssertTypes(p103, "function");
    u14[u2.CUSTOM] = p103;

    if u10 == u2.CUSTOM then
        u11 = p103;
    end;
end;

function v1.GetObscuredParts(p104) -- Line: 548
    -- upvalues: u15 (copy)
    return u15;
end;

function v1.Cleanup(p105) -- Line: 553
    -- upvalues: u15 (copy)
    for i, v in pairs(u15) do
        i.LocalTransparencyModifier = v;
    end;
end;

workspace:GetPropertyChangedSignal("CurrentCamera"):connect(OnCurrentCameraChanged);
local workspace_CurrentCamera = workspace.CurrentCamera;

if workspace_CurrentCamera then
    u5 = workspace_CurrentCamera;
end;

LocalPlayer.CharacterAdded:connect(OnCharacterAdded);

if LocalPlayer.Character then
    OnCharacterAdded(LocalPlayer.Character);
end;

u14[u2.CUSTOM] = function() -- Line: 572
end;

u14[u2.LIMBS] = LimbBehavior;
u14[u2.MOVEMENT] = MoveBehavior;
u14[u2.CORNERS] = CornerBehavior;
u14[u2.CIRCLE1] = CircleBehavior;
u14[u2.CIRCLE2] = CircleBehavior;
u14[u2.LIMBMOVE] = LimbMoveBehavior;
u14[u2.SMART_CIRCLE] = SmartCircleBehavior;
u14[u2.CHAR_OUTLINE] = CharacterOutlineBehavior;
v1:SetMode(SMART_CIRCLE);

return v1;