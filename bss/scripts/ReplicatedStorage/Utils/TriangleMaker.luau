-- Decompiled with Potassium's decompiler.

local v1 = {};
local CFrame_Angles_ret = CFrame.Angles(3.141592653589793, 1.5707963267948966, 0);
local u2 = { Instance.new("WedgePart") };
u2[1].Name = "Triangle";
u2[1].FormFactor = "Custom";
u2[1].Anchored = true;
u2[1].TopSurface = "Smooth";
u2[1].BottomSurface = "Smooth";
u2[1].BrickColor = BrickColor.new("Bright green");
u2[2] = u2[1]:Clone();
u2[2].TopSurface = "SmoothNoOutlines";
u2[2].BottomSurface = "SmoothNoOutlines";
u2[2].FrontSurface = "SmoothNoOutlines";
u2[2].BackSurface = "SmoothNoOutlines";
u2[2].LeftSurface = "SmoothNoOutlines";
u2[2].RightSurface = "SmoothNoOutlines";
local v3 = { Instance.new("Part") };
v3[1].BrickColor = BrickColor.new("Bright green");
v3[1].FormFactor = "Custom";
v3[1].Anchored = true;
v3[1].TopSurface = "Smooth";
v3[1].BottomSurface = "Smooth";
v3[2] = v3[1]:Clone();
v3[2].TopSurface = "SmoothNoOutlines";
v3[2].BottomSurface = "SmoothNoOutlines";
v3[2].FrontSurface = "SmoothNoOutlines";
v3[2].BackSurface = "SmoothNoOutlines";
v3[2].LeftSurface = "SmoothNoOutlines";
v3[2].RightSurface = "SmoothNoOutlines";
local u4 = 0.01;
local u5 = false;

function closest(p6, p7)
    local v8 = {};

    while true do
        local v9 = nil;
        local v10 = nil;
        local v11 = nil;

        for i = 1, #p7 do
            local magnitude = (p6 - p7[i]).magnitude;
            local v12;

            if v9 == nil or magnitude < v9 then
                v11 = p7[i];
                v10 = i;
                v9 = magnitude;
                v12 = v10;
                local v13 = v10;
                v10 = v12;
                v13 = v12;
            else
                v12 = i;
            end;
        end;

        table.remove(p7, v10);
        table.insert(v8, v11);

        if #p7 == 0 then
            return v8;
        end;
    end;
end;

function createTriangle(p14, p15, p16, p17, p18)
    -- upvalues: u5 (ref), u2 (ref), u4 (ref), CFrame_Angles_ret (copy)
    local v19 = nil;
    local v20 = nil;
    local v21 = nil;
    local v22 = (p14 - p15).magnitude + 0;
    local v23 = (p14 - p16).magnitude + 0;
    local v24 = (p15 - p16).magnitude + 0;
    local v25 = (v22 + v23 + v24) / 2;
    local math_sqrt_ret = math.sqrt(v25 * (v25 - v22) * (v25 - v23) * (v25 - v24));
    local math_max_ret = math.max(v22, v23, v24);

    if math_max_ret == v22 then
        local v26 = p14;
        p14 = p16;
        p16 = p15;
        p15 = v26;
        v26 = v23;
        v23 = v24;
        v24 = v22;
        v22 = v26;
    elseif math_max_ret == v23 then
        local v27 = p14;
        p14 = p15;
        p15 = p16;
        p16 = v27;
        v27 = v23;
        v23 = v22;
        v22 = v24;
        v24 = v27;
    elseif math_max_ret ~= v24 then
        v23 = v21;
        v22 = v20;
        v24 = v19;
    end;

    local v28 = math_sqrt_ret / (v24 / 2);
    local math_asin_ret = math.asin(v28 / v22);
    local math_asin_ret2 = math.asin(v28 / v23);
    local v29 = false;
    local v30 = nil;
    local v31, v32, v33, v34, v35;

    if math.abs(1.5707963267948966 - (3.141592653589793 - math_asin_ret - math_asin_ret2)) <= 0.01 and p17 == nil then
        v31 = p16 + (p14 - p16).unit * (v23 / 2);
        v32 = v31 + (p15 - p14).unit * (v22 / 2);
        v33 = (p14 - p16).unit;
        v34 = (p14 - p15).unit;
        v35 = (p14 - p16):Cross(p14 - p15).unit;
        v28 = v22;
        v29 = true;
    else
        v23 = math.tan(1.5707963267948966 - math_asin_ret) * v28;
        v31 = p15 + (p16 - p15).unit * v23;
        v32 = p15 + (p16 - p15).unit * (v23 / 2) + (p14 - v31).unit * (v28 / 2);
        v30 = p16 + (p15 - p16).unit * ((v24 - v23) / 2) + (p14 - v31).unit * (v28 / 2);
        v33 = (v31 - p15).unit;
        v34 = (v31 - p14).unit;
        v35 = (v31 - p15):Cross(v31 - p14).unit;
    end;

    local v36 = u5 == false and u2[2]:Clone() or u2[1]:Clone();
    v36.Size = Vector3.new(p18 or u4, v28, v23);
    v36.CFrame = CFrame.new(v32.x, v32.y, v32.z, v33.x, v34.x, v35.x, v33.y, v34.y, v35.y, v33.z, v34.z, v35.z) * CFrame_Angles_ret;

    if v29 then
        return v36, nil;
    end;

    local unit = (v31 - p16).unit;
    local unit2 = (v31 - p14).unit;
    local unit3 = (v31 - p16):Cross(v31 - p14).unit;
    local v37 = v36:Clone();
    v37.Size = Vector3.new(p18 or u4, v28, v24 - v23);
    v37.CFrame = CFrame.new(v30.x, v30.y, v30.z, unit.x, unit2.x, unit3.x, unit.y, unit2.y, unit3.y, unit.z, unit2.z, unit3.z) * CFrame_Angles_ret;

    return v36, v37;
end;

function v1.FromPoints(p38, p39, p40) -- Line: 149
    return createTriangle(p38, p39, p40);
end;

return v1;