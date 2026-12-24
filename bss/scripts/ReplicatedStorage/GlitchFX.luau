-- Decompiled with Potassium's decompiler.

local _ = Vector3.new;
local _ = CFrame.new;
local _ = CFrame.Angles;
local _ = CFrame.fromAxisAngle;
local _ = Color3.new;
local _ = Region3.new;
local _ = Ray.new;
local Vector2_new = Vector2.new;
local Vector3_new = Vector3.new;
local _ = CFrame.new;
local _ = CFrame.Angles;
local Color3_new = Color3.new;
local UDim2_new = UDim2.new;
local _ = math.ceil;
local _ = math.floor;
local math_random = math.random;
local _ = math.max;
local _ = math.rad;
local _ = math.sin;
local _ = math.cos;
local _ = math.abs;
local Service = game:getService("Debris");

local function u3(p1, p2) -- Line: 17
    -- upvalues: Service (copy)
    Service:AddItem(p1, p2);
end;

local function count(p4) -- Line: 20
    local v5 = 0;

    for _, _ in pairs(p4) do
        v5 = v5 + 1;
    end;

    return v5;
end;

local function rof(p6) -- Line: 27
    -- upvalues: math_random (copy)
    return p6[math_random(1, #p6)];
end;

local function rvec(p7) -- Line: 28
    -- upvalues: math_random (copy), Vector3_new (copy)
    return Vector3_new(math_random(p7), 0, math_random(p7));
end;

game:getService("ReplicatedStorage");
local Service2 = game:getService("CollectionService");
local Service3 = game:getService("TweenService");
game:getService("RunService");
local u8 = {
    Color3_new(1, 1, 1),
    Color3_new(0, 1, 0),
    Color3_new(1, 1, 0),
    Color3_new(0, 1, 1),
    Color3_new(1, 0, 1)
};
local u9 = {};
local u10 = {};

for _, v in ipairs(u8) do
    local v11 = v:Lerp(Color3_new(0, 0, 0), 0.4);
    table.insert(u9, v11);
end;

local Frame = Instance.new("Frame");
Frame.BackgroundTransparency = 1;
Frame.BorderSizePixel = 0;
Frame.ClipsDescendants = true;
Frame.AnchorPoint = Vector2_new(0.5, 0.5);

function u10.IsEnabled() -- Line: 69
    local v12 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v12 then
        return false;
    end;

    local HideGlitchFX = v12.Settings.HideGlitchFX;

    return HideGlitchFX == nil and true or not HideGlitchFX;
end;

function u10.GlitchDigitalBeeOld(u13, p14) -- Line: 82
    -- upvalues: u10 (copy), u8 (copy), math_random (copy)
    u10.AuraAroundPart(u13, 2);
    u10.GlitchImageGui(u13.FaceGui.Frame.ImageLabel);
    local Color3_fromRGB_ret = Color3.fromRGB(127, 134, 136);
    local Color3_fromRGB_ret2 = Color3.fromRGB(254, 240, 189);
    local Color3_fromRGB_ret3 = Color3.fromRGB(213, 202, 156);
    local Color3_fromRGB_ret4 = Color3.fromRGB(87, 122, 0);
    local Color3_fromRGB_ret5 = Color3.fromRGB(61, 94, 39);
    u13.AntennaBall.Color = Color3_fromRGB_ret5;
    task.spawn(function() -- Line: 99
        -- upvalues: u13 (copy), u8 (ref), math_random (ref), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy)
        task.wait();
        local v15 = { "Bottom", "Left", "Right", "Top" };
        local v16 = 0;

        for i = 1, 5 do
            local v17 = u8;
            u13.ComputerFrame.Color = v17[math_random(1, #v17)];
            local v18 = u8;
            u13.Color = v18[math_random(1, #v18)];
            local _ = i;

            for _, v in ipairs(v15) do
                local v19 = u8;
                u13[v .. "Texture"].Color3 = v19[math_random(1, #v19)];
            end;

            local v20 = 0.025 + math_random() * 0.125;
            v16 = v16 + v20;
            task.wait(v20);

            if not u13.Parent then
                return;
            end;
        end;

        u13.ComputerFrame.Color = Color3_fromRGB_ret2;
        u13.Color = Color3_fromRGB_ret;

        for _, v in ipairs(v15) do
            u13[v .. "Texture"].Color3 = Color3_fromRGB_ret3;
        end;

        task.wait(1.25 - v16);

        if not u13.Parent then
            return;
        end;

        u13.AntennaBall.Color = Color3_fromRGB_ret4;
    end);
end;

function u10.GlitchDigitalColors(u21, p22) -- Line: 138
    -- upvalues: u8 (copy), math_random (copy)
    local Color3_fromRGB_ret = Color3.fromRGB(127, 134, 136);
    local Color3_fromRGB_ret2 = Color3.fromRGB(254, 240, 189);
    local Color3_fromRGB_ret3 = Color3.fromRGB(213, 202, 156);
    local Color3_fromRGB_ret4 = Color3.fromRGB(87, 122, 0);
    local Color3_fromRGB_ret5 = Color3.fromRGB(61, 94, 39);
    u21.AntennaBall.Color = Color3_fromRGB_ret5;
    task.spawn(function() -- Line: 150
        -- upvalues: u21 (copy), u8 (ref), math_random (ref), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy)
        task.wait();
        local v23 = { "Bottom", "Left", "Right", "Top" };
        local v24 = 0;

        for i = 1, 5 do
            local v25 = u8;
            u21.ComputerFrame.Color = v25[math_random(1, #v25)];
            local v26 = u8;
            u21.Color = v26[math_random(1, #v26)];
            local _ = i;

            for _, v in ipairs(v23) do
                local v27 = u8;
                u21[v .. "Texture"].Color3 = v27[math_random(1, #v27)];
            end;

            local v28 = 0.025 + math_random() * 0.125;
            v24 = v24 + v28;
            task.wait(v28);

            if not u21.Parent then
                return;
            end;
        end;

        u21.ComputerFrame.Color = Color3_fromRGB_ret2;
        u21.Color = Color3_fromRGB_ret;

        for _, v in ipairs(v23) do
            u21[v .. "Texture"].Color3 = Color3_fromRGB_ret3;
        end;

        task.wait(1.25 - v24);

        if not u21.Parent then
            return;
        end;

        u21.AntennaBall.Color = Color3_fromRGB_ret4;
    end);
end;

function u10.GlitchPartColor(u29, p30) -- Line: 189
    -- upvalues: u8 (copy), math_random (copy)
    local u31 = p30 or u29.Color;
    task.spawn(function() -- Line: 193
        -- upvalues: u29 (copy), u8 (ref), math_random (ref), u31 (ref)
        task.wait();
        local v32 = 0;

        for i = 1, 5 do
            local v33 = u8;
            u29.Color = v33[math_random(1, #v33)];
            local v34 = 0.025 + math_random() * 0.125;
            v32 = v32 + v34;
            task.wait(v34);

            if not u29 then
                return;
            end;

            local _ = i;
        end;

        u29.Color = u31;
    end);
end;

function u10.GlitchDigitalBeeFace(p35) -- Line: 214
    -- upvalues: u10 (copy)
    u10.GlitchImageGui(p35.FaceGui.Frame.ImageLabel);
end;

function u10.GlitchDigitalBee(u36, p37) -- Line: 224
    -- upvalues: u10 (copy), u8 (copy), math_random (copy)
    u10.AuraAroundPart(u36, 2);
    u10.GlitchImageGui(u36.FaceGui.Frame.ImageLabel);
    local Color3_fromRGB_ret = Color3.fromRGB(127, 134, 136);
    local Color3_fromRGB_ret2 = Color3.fromRGB(254, 240, 189);
    local Color3_fromRGB_ret3 = Color3.fromRGB(213, 202, 156);
    local Color3_fromRGB_ret4 = Color3.fromRGB(87, 122, 0);
    local Color3_fromRGB_ret5 = Color3.fromRGB(61, 94, 39);
    u36.AntennaBall.Color = Color3_fromRGB_ret5;
    task.spawn(function() -- Line: 241
        -- upvalues: u36 (copy), u8 (ref), math_random (ref), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy)
        task.wait();
        local v38 = { "Bottom", "Left", "Right", "Top" };
        local v39 = 0;

        for i = 1, 5 do
            local v40 = u8;
            u36.ComputerFrame.Color = v40[math_random(1, #v40)];
            local v41 = u8;
            u36.Color = v41[math_random(1, #v41)];
            local _ = i;

            for _, v in ipairs(v38) do
                local v42 = u8;
                u36[v .. "Texture"].Color3 = v42[math_random(1, #v42)];
            end;

            local v43 = 0.025 + math_random() * 0.125;
            v39 = v39 + v43;
            task.wait(v43);

            if not u36.Parent then
                return;
            end;
        end;

        u36.ComputerFrame.Color = Color3_fromRGB_ret2;
        u36.Color = Color3_fromRGB_ret;

        for _, v in ipairs(v38) do
            u36[v .. "Texture"].Color3 = Color3_fromRGB_ret3;
        end;

        task.wait(1.25 - v39);

        if not u36.Parent then
            return;
        end;

        u36.AntennaBall.Color = Color3_fromRGB_ret4;
    end);
end;

function u10.AuraAroundPos(p44, p45, p46) -- Line: 278
    -- upvalues: u10 (copy)
    local Part = Instance.new("Part");
    Part.Size = p45;
    Part.Position = p44;
    u10.AuraAroundPart(Part, 1, 2, nil, p46);
end;

function u10.AuraAroundPart(p47, p48, p49, p50, p51) -- Line: 288
    -- upvalues: u10 (copy), math_random (copy), u8 (copy), u9 (copy), Service3 (copy), u3 (ref)
    if not u10.IsEnabled() then
        return;
    end;

    local Size = p47.Size;
    local Position = p47.Position;
    local X = Size.X;
    local Y = Size.Y;
    local Z = Size.Z;
    local v52 = p47:Clone();
    local u53 = p51 or 15;
    local u54 = p48 or 2;

    for _, child in ipairs(v52:GetChildren()) do
        if not (child:IsA("SpecialMesh") or child:IsA("CylinderMesh")) then
            child:Destroy();
        end;
    end;

    v52.Anchored = true;
    v52.CanCollide = false;
    v52.CastShadow = false;
    v52.Transparency = 0;
    local u55 = v52:Clone();
    u55.Name = "GlitchPart";
    u55.Anchored = true;
    u55.CanCollide = false;
    u55.Material = Enum.Material.Neon;
    u55.CastShadow = false;
    local u56 = p49 or 1;

    if p50 then
        Position = p50 + Position;
    end;

    local u57 = 1.66666 / u53;
    task.spawn(function() -- Line: 335
        -- upvalues: u53 (ref), math_random (ref), X (copy), u54 (ref), Y (copy), u56 (ref), Z (copy), Position (ref), u55 (copy), u8 (ref), u9 (ref), Service3 (ref), u3 (ref), u57 (copy)
        task.wait();
        local v58 = 0;

        while v58 < u53 do
            local v59 = 2 + math_random(4);
            local TweenInfo_new_ret = TweenInfo.new(math_random() * 0.3, Enum.EasingStyle.Elastic, 0, math_random(2) + math_random(4));

            for i = 1, v59 do
                local v60 = (math_random() - 0.5) * X * 2 * 0.4 * u54;
                local v61 = (math_random() - 0.5) * Y * 2 * 0.4 * u54 * u56;
                local v62 = (math_random() - 0.5) * Z * 2 * 0.4 * u54;
                local v63 = Vector3.new(v60, v61, v62) + Position;
                local v64 = X * 0.1 + math_random() * X * 0.4 * u54;
                local v65 = Y * 0.025 + math_random() * Y * 0.1 * u54 * u56;
                local v66 = Z * 0.1 + math_random() * Z * 0.4 * u54;
                local Vector3_new_ret = Vector3.new(v64, v65, v66);
                local v67 = X * (math_random() - 0.5) * 0.15 * u54;
                local v68 = Y * (math_random() - 0.5) * 0.05 * u54 * u56;
                local v69 = Z * (math_random() - 0.5) * 0.15 * u54;
                local v70 = v63 + Vector3.new(v67, v68, v69);

                if math_random() >= 0.5 then
                    local v71 = v70;
                    v70 = v63;
                    v63 = v71;
                end;

                local v72 = (math_random() + math_random()) * 0.5;
                local v73 = u55:clone();
                v73.Position = v63;
                v73.Size = Vector3_new_ret;
                v73.Parent = workspace.Particles;

                if math_random() < 0.5 then
                    v73.Material = Enum.Material.ForceField;
                    local v74 = u8;
                    v73.Color = v74[math_random(1, #v74)];
                else
                    v73.Transparency = 0.8 - math.random() * 0.8;
                    local v75 = u9;
                    v73.Color = v75[math_random(1, #v75)];
                end;

                Service3:Create(v73, TweenInfo_new_ret, {
                    Position = v70
                }):Play();
                u3(v73, v72);
                local _ = i;
            end;

            v58 = v58 + v59;
            task.wait(u57);
        end;
    end);
    v52:Destroy();
    u55:Destroy();
end;

function u10.AuraAroundZonePart(p76, u77, u78, p79, u80) -- Line: 410
    -- upvalues: u10 (copy), math_random (copy), u8 (copy), u9 (copy), Service3 (copy), u3 (ref)
    if not u10.IsEnabled() then
        return;
    end;

    local Size = p76.Size;
    local Position = p76.Position;
    local X = Size.X;
    local Y = Size.Y;
    local Z = Size.Z;
    local v81 = p76:Clone();
    v81.Anchored = true;
    v81.CanCollide = false;
    v81.CastShadow = false;
    v81.Transparency = 0;
    local u82 = v81:Clone();
    u82.Name = "GlitchPart";
    u82.Anchored = true;
    u82.CanCollide = false;
    u82.Material = Enum.Material.Neon;
    u82.CastShadow = false;

    if p79 then
        Position = p79 + Position;
    end;

    local u83 = 1.66666 / u80;
    local u84 = u77 * 0.5;
    task.spawn(function() -- Line: 444
        -- upvalues: u80 (copy), math_random (ref), X (copy), u77 (copy), Y (copy), Z (copy), Position (ref), u84 (copy), u78 (copy), u82 (copy), u8 (ref), u9 (ref), Service3 (ref), u3 (ref), u83 (copy)
        task.wait();
        local v85 = 0;

        while v85 < u80 do
            local v86 = 2 + math_random(4);
            local TweenInfo_new_ret = TweenInfo.new(math_random() * 0.3, Enum.EasingStyle.Elastic, 0, math_random(2) + math_random(4));

            for i = 1, v86 do
                local v87 = (math_random() - 0.5) * X * 2 * 0.4 * u77;
                local v88 = (math_random() - 0.5) * Y * 2 * 0.4 * u77;
                local v89 = (math_random() - 0.5) * Z * 2 * 0.4 * u77;
                local v90 = Vector3.new(v87, v88, v89) + Position;
                local v91 = X * 0.1 + math_random() * X * 0.4 * u84;
                local v92 = Y * 0.025 + math_random() * Y * 0.1 * u84 * u78;
                local v93 = Z * 0.1 + math_random() * Z * 0.4 * u84;
                local Vector3_new_ret = Vector3.new(v91, v92, v93);
                local v94 = X * (math_random() - 0.5) * 0.15 * u77;
                local v95 = Y * (math_random() - 0.5) * 0.05 * u77;
                local v96 = Z * (math_random() - 0.5) * 0.15 * u77;
                local v97 = v90 + Vector3.new(v94, v95, v96);

                if math_random() >= 0.5 then
                    local v98 = v97;
                    v97 = v90;
                    v90 = v98;
                end;

                local v99 = (math_random() + math_random()) * 0.5;
                local v100 = u82:clone();
                v100.Position = v90;
                v100.Size = Vector3_new_ret;
                v100.Parent = workspace.Particles;

                if math_random() < 0.5 then
                    v100.Material = Enum.Material.ForceField;
                    local v101 = u8;
                    v100.Color = v101[math_random(1, #v101)];
                else
                    v100.Transparency = 0.8 - math.random() * 0.3;
                    local v102 = u9;
                    v100.Color = v102[math_random(1, #v102)];
                end;

                Service3:Create(v100, TweenInfo_new_ret, {
                    Position = v97
                }):Play();
                u3(v100, v99);
                local _ = i;
            end;

            v85 = v85 + v86;
            task.wait(u83);
        end;
    end);
    v81:Destroy();
    u82:Destroy();
end;

function u10.AuraAroundToken(p103, u104, p105, u106) -- Line: 514
    -- upvalues: u10 (copy), math_random (copy), u8 (copy), u9 (copy), Service3 (copy), u3 (ref)
    if not u10.IsEnabled() then
        return;
    end;

    local Size = p103.Size;
    local Position = p103.Position;
    local X = Size.X;
    local Y = Size.Y;
    local Z = Size.Z;
    local v107 = p103:Clone();
    v107.Anchored = true;
    v107.CanCollide = false;
    v107.CastShadow = false;
    v107.Transparency = 0;
    local u108 = v107:Clone();
    u108.Name = "GlitchPart";
    u108.Anchored = true;
    u108.CanCollide = false;
    u108.Material = Enum.Material.Neon;
    u108.CastShadow = false;

    if p105 then
        Position = p105 + Position;
    end;

    local u109 = 1.66666 / u106;
    task.spawn(function() -- Line: 547
        -- upvalues: u106 (copy), math_random (ref), X (copy), u104 (copy), Y (copy), Z (copy), Position (ref), u108 (copy), u8 (ref), u9 (ref), Service3 (ref), u3 (ref), u109 (copy)
        task.wait();
        local v110 = 0;

        while v110 < u106 do
            local v111 = 2 + math_random(4);
            local TweenInfo_new_ret = TweenInfo.new(math_random() * 0.3, Enum.EasingStyle.Elastic, 0, math_random(2) + math_random(4));

            for i = 1, v111 do
                local v112 = (math_random() - 0.5) * X * 2 * 0.4 * u104 * 2;
                local v113 = (math_random() - 0.5) * Y * 2 * 0.4 * u104 * 2;
                local v114 = (math_random() - 0.5) * Z * 2 * 0.4 * u104 * 2;
                local v115 = Vector3.new(v112, v113, v114) + Position;
                local v116 = X * 0.1 + math_random() * X;
                local v117 = Y * 0.1 + math_random() * Y;
                local v118 = Z * 0.1 + math_random() * Z;
                local Vector3_new_ret = Vector3.new(v116, v117, v118);
                local v119 = X * (math_random() - 0.5) * 0.15 * u104 * 2;
                local v120 = Y * (math_random() - 0.5) * 0.05 * u104 * 2;
                local v121 = Z * (math_random() - 0.5) * 0.15 * u104 * 2;
                local v122 = v115 + Vector3.new(v119, v120, v121);

                if math_random() >= 0.5 then
                    local v123 = v122;
                    v122 = v115;
                    v115 = v123;
                end;

                local v124 = (math_random() + math_random()) * 0.5;
                local v125 = u108:clone();
                v125.Position = v115;
                v125.Size = Vector3_new_ret;
                v125.Parent = workspace.Particles;

                if math_random() < 0.5 then
                    v125.Material = Enum.Material.ForceField;
                    local v126 = u8;
                    v125.Color = v126[math_random(1, #v126)];
                else
                    v125.Transparency = 0.8 - math.random() * 0.3;
                    local v127 = u9;
                    v125.Color = v127[math_random(1, #v127)];
                end;

                Service3:Create(v125, TweenInfo_new_ret, {
                    Position = v122
                }):Play();
                u3(v125, v124);
                local _ = i;
            end;

            v110 = v110 + v111;
            task.wait(u109);
        end;
    end);
    v107:Destroy();
    u108:Destroy();
end;

function u10.GlitchImageGui(u128) -- Line: 615
    -- upvalues: u10 (copy), UDim2_new (copy), Service2 (copy), Vector2_new (copy), math_random (copy), Frame (copy), u8 (copy), Service3 (copy), u3 (ref)
    if not u10.IsEnabled() then
        return;
    end;

    local AbsoluteSize = u128.AbsoluteSize;
    local AbsolutePosition = u128.AbsolutePosition;
    local X = AbsoluteSize.X;
    local Y = AbsoluteSize.Y;
    local v129 = UDim2_new(0, X, 0, Y);
    UDim2_new(0, AbsolutePosition.X, 0, AbsolutePosition.Y);
    local u130 = u128:clone();
    Service2:RemoveTag(u130, "GlitchEffect");
    u130.Size = v129;
    u130.AnchorPoint = Vector2_new();
    local _ = u128.ImageTransparency;
    u128.ImageTransparency = 1;
    task.spawn(function() -- Line: 635
        -- upvalues: math_random (ref), UDim2_new (ref), X (copy), Y (copy), Frame (ref), u8 (ref), u128 (copy), Service3 (ref), u130 (copy), u3 (ref)
        task.wait();
        local v131 = 0;

        while v131 < 12 do
            local v132 = 3 + math_random(6);
            local TweenInfo_new_ret = TweenInfo.new(math_random() * 0.3, Enum.EasingStyle.Elastic, 0, math_random(2) + math_random(4));

            for i = 1, v132 do
                local v133 = UDim2_new(0, (math_random() - 0.5) * X * 2, 0, math_random() * Y);
                local v134 = UDim2_new(0, math_random() * X * 0.5, 0, math_random() * Y * 0.1);
                local v135 = v133 + UDim2_new((math_random() - 0.5) * 0.15, 0, (math_random() - 0.5) * 0.05, 0);
                local v136;

                if math_random() < 0.5 then
                    v136 = v133;
                else
                    v136 = v135;
                    v135 = v133;
                end;

                local v137 = (math_random() + math_random()) * 0.5;
                local v138 = Frame:clone();
                local v139 = u8;
                v138.BackgroundColor3 = v139[math_random(1, #v139)];
                v138.Position = v136;
                v138.Size = v134 + v134;
                v138.Parent = u128;
                Service3:Create(v138, TweenInfo_new_ret, {
                    Position = v135
                }):Play();
                local v140 = u130:clone();
                v140.Position = v134 - v133;
                local v141 = u8;
                v140.ImageColor3 = v141[math_random(1, #v141)];
                v140.Parent = v138;
                u3(v138, v137);
                local _ = i;
            end;

            v131 = v131 + v132;
            task.wait(0.03333333333333333);
        end;
    end);
    Service3:Create(u128, TweenInfo.new(0.4, Enum.EasingStyle.Elastic, 0), {
        ImageTransparency = 0
    }):Play();
end;

function u10.GlitchDigitalShopGui(u142) -- Line: 680
    -- upvalues: u10 (copy), UDim2_new (copy), Service2 (copy), Vector2_new (copy), math_random (copy), Frame (copy), u8 (copy), Service3 (copy), u3 (ref)
    if not u10.IsEnabled() then
        return;
    end;

    local AbsoluteSize = u142.AbsoluteSize;
    local AbsolutePosition = u142.AbsolutePosition;
    local X = AbsoluteSize.X;
    local Y = AbsoluteSize.Y;
    local v143 = UDim2_new(0, X, 0, Y);
    UDim2_new(0, AbsolutePosition.X, 0, AbsolutePosition.Y);
    local u144 = u142:clone();
    Service2:RemoveTag(u144, "GlitchEffect");
    u144.Size = v143;
    u144.AnchorPoint = Vector2_new();
    local _ = u142.ImageTransparency;
    u142.ImageTransparency = 1;
    task.spawn(function() -- Line: 700
        -- upvalues: math_random (ref), UDim2_new (ref), X (copy), Y (copy), Frame (ref), u8 (ref), u142 (copy), Service3 (ref), u144 (copy), u3 (ref)
        task.wait();
        local v145 = 0;

        while v145 < 8 do
            local v146 = 3 + math_random(6);
            local TweenInfo_new_ret = TweenInfo.new(math_random() * 0.3, Enum.EasingStyle.Elastic, 0, math_random(2) + math_random(4));

            for i = 1, v146 do
                local v147 = UDim2_new(0, (math_random() - 0.5) * X * 2, 0, math_random() * Y);
                local v148 = UDim2_new(0, math_random() * X * 0.5, 0, math_random() * Y * 0.1);
                local v149 = v147 + UDim2_new((math_random() - 0.5) * 0.15, 0, (math_random() - 0.5) * 0.05, 0);
                local v150;

                if math_random() < 0.5 then
                    v150 = v147;
                else
                    v150 = v149;
                    v149 = v147;
                end;

                local v151 = (math_random() + math_random()) * 0.5;
                local v152 = Frame:clone();
                local v153 = u8;
                v152.BackgroundColor3 = v153[math_random(1, #v153)];
                v152.Position = v150;
                v152.Size = v148 + v148;
                v152.Parent = u142;
                Service3:Create(v152, TweenInfo_new_ret, {
                    Position = v149
                }):Play();
                local v154 = u144:clone();
                v154.Position = v148 - v147;
                local v155 = u8;
                v154.ImageColor3 = v155[math_random(1, #v155)];
                v154.Parent = v152;
                u3(v152, v151);
                local _ = i;
            end;

            v145 = v145 + v146;
            task.wait(0.03333333333333333);
        end;
    end);
    Service3:Create(u142, TweenInfo.new(0.4, Enum.EasingStyle.Elastic, 0), {
        ImageTransparency = 0
    }):Play();
end;

function u10.RunForPartWithFade(p156, p157) -- Line: 742
    -- upvalues: Service3 (copy), u3 (ref), math_random (copy), u8 (copy)
    local Size = p156.Size;
    local Position = p156.Position;
    local X = Size.X;
    local Y = Size.Y;
    local Z = Size.Z;
    p156.Transparency = 1;
    local u158 = p156:Clone();

    for _, child in ipairs(u158:GetChildren()) do
        child:Destroy();
    end;

    u158.Anchored = true;
    u158.CanCollide = false;
    u158.CastShadow = false;
    u158.Parent = workspace;
    u158.Transparency = 0;
    local v159 = u158:Clone();
    v159.Name = "GlitchPart";
    v159.Anchored = true;
    v159.CanCollide = false;
    v159.Material = Enum.Material.Neon;
    v159.CastShadow = false;
    local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Quint, 0, 0, false);
    local v160 = Service3:Create(u158, TweenInfo_new_ret, {
        Transparency = 1
    });

    if p157 then
        v160.Completed:Connect(function() -- Line: 793
            -- upvalues: Service3 (ref), u158 (copy), TweenInfo_new_ret (copy)
            task.wait(0.6);
            Service3:Create(u158, TweenInfo_new_ret, {
                Transparency = 0
            }):Play();
        end);
    end;

    v160:Play();
    u3(u158, 2);
    local v161 = 0;

    while v161 < 10 do
        local v162 = math_random(3);
        local TweenInfo_new_ret2 = TweenInfo.new(math_random() * 0.3, Enum.EasingStyle.Elastic, 0, math_random(2) + math_random(4));

        for i = 1, v162 do
            local v163 = (math_random() - 0.5) * X * 2 * 0.4;
            local v164 = (math_random() - 0.5) * X * 2 * 0.4;
            local v165 = (math_random() - 0.5) * Z * 2 * 0.4;
            local v166 = Vector3.new(v163, v164, v165) + Position;
            local v167 = X * 0.1 + math_random() * X * 0.4;
            local v168 = Y * 0.05 + math_random() * Y * 0.2;
            local v169 = Z * 0.1 + math_random() * Z * 0.4;
            local Vector3_new_ret = Vector3.new(v167, v168, v169);
            local v170 = X * (math_random() - 0.5) * 0.15;
            local v171 = Y * (math_random() - 0.5) * 0.05;
            local v172 = Z * (math_random() - 0.5) * 0.15;
            local v173 = v166 + Vector3.new(v170, v171, v172);

            if math_random() >= 0.5 then
                local v174 = v166;
                v166 = v173;
                v173 = v174;
            end;

            local v175 = (math_random() + math_random()) * 0.5;
            local v176 = v159:clone();
            v176.Position = v166;
            v176.Size = Vector3_new_ret;
            local v177 = u8;
            v176.Color = v177[math_random(1, #v177)];
            v176.Parent = u158;
            Service3:Create(v176, TweenInfo_new_ret2, {
                Position = v173
            }):Play();
            u3(v176, v175);
            local _ = i;
        end;

        v161 = v161 + v162;
        task.wait(0.03333333333333333);
    end;
end;

function u10.RunForPartOld(p178) -- Line: 877
    -- upvalues: math_random (copy), u8 (copy), Service3 (copy), u3 (ref)
    local Size = p178.Size;
    local Position = p178.Position;
    local X = Size.X;
    local Y = Size.Y;
    local Z = Size.Z;
    local v179 = p178:Clone();
    v179.Name = "GlitchPart";
    v179.Anchored = true;
    v179.CanCollide = false;
    v179.Material = Enum.Material.Neon;
    v179.CastShadow = false;
    p178.Transparency = 0.5;
    local v180 = 0;

    while v180 < 30 do
        local v181 = math_random(7);
        local TweenInfo_new_ret = TweenInfo.new(math_random() * 0.3, Enum.EasingStyle.Elastic, 0, math_random(2) + math_random(4));

        for i = 1, v181 do
            local v182 = (math_random() - 0.5) * X * 2 * 0.2;
            local v183 = (math_random() - 0.5) * X * 2 * 0.2;
            local v184 = (math_random() - 0.5) * Z * 2 * 0.2;
            local v185 = Vector3.new(v182, v183, v184) + Position;
            local v186 = X * 0.1 + math_random() * X * 0.4;
            local v187 = Y * 0.05 + math_random() * Y * 0.2;
            local v188 = Z * 0.1 + math_random() * Z * 0.4;
            local Vector3_new_ret = Vector3.new(v186, v187, v188);
            local v189 = X * (math_random() - 0.5) * 0.15;
            local v190 = Y * (math_random() - 0.5) * 0.05;
            local v191 = Z * (math_random() - 0.5) * 0.15;
            local v192 = v185 + Vector3.new(v189, v190, v191);

            if math_random() >= 0.5 then
                local v193 = v185;
                v185 = v192;
                v192 = v193;
            end;

            local v194 = (math_random() + math_random()) * 0.5;
            local v195 = v179:clone();
            v195.Position = v185;
            v195.Size = Vector3_new_ret;
            local v196 = u8;
            v195.Color = v196[math_random(1, #v196)];
            v195.Parent = p178;
            Service3:Create(v195, TweenInfo_new_ret, {
                Position = v192
            }):Play();
            u3(v195, v194);
            local _ = i;
        end;

        v180 = v180 + v181;
        task.wait();
    end;

    p178.Transparency = 1;
    task.wait(0.5);
    p178.Transparency = 0;
end;

return u10;