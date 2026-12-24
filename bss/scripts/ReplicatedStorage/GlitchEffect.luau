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

local function u3(p1, p2) -- Line: 31
    -- upvalues: Service (copy)
    Service:AddItem(p1, p2);
end;

local function count(p4) -- Line: 33
    local v5 = 0;

    for _, _ in pairs(p4) do
        v5 = v5 + 1;
    end;

    return v5;
end;

local function rof(p6) -- Line: 40
    -- upvalues: math_random (copy)
    return p6[math_random(1, #p6)];
end;

local function rvec(p7) -- Line: 41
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
local Frame = Instance.new("Frame");
Frame.BackgroundTransparency = 1;
Frame.BorderSizePixel = 0;
Frame.ClipsDescendants = true;
Frame.AnchorPoint = Vector2_new(0.5, 0.5);
local u9 = true;

local function glitchTextGui(p10) -- Line: 74
    -- upvalues: u9 (ref), UDim2_new (copy), Service2 (copy), Vector2_new (copy), math_random (copy), Frame (copy), u8 (copy), Service3 (copy), u3 (ref)
    if u9 then
        u9 = false;
        local AbsoluteSize = p10.AbsoluteSize;
        local AbsolutePosition = p10.AbsolutePosition;
        local X = AbsoluteSize.X;
        local Y = AbsoluteSize.Y;
        local v11 = UDim2_new(0, X, 0, Y);
        UDim2_new(0, AbsolutePosition.X, 0, AbsolutePosition.Y);
        local v12 = p10:clone();
        Service2:RemoveTag(v12, "GlitchEffect");
        v12.TextStrokeTransparency = 1;
        v12.Size = v11;
        v12.AnchorPoint = Vector2_new();
        local _ = p10.TextTransparency;
        p10.TextTransparency = 1;
        local v13 = 0;

        while v13 < 80 do
            local v14 = math_random(7);
            local TweenInfo_new_ret = TweenInfo.new(math_random() * 0.3, Enum.EasingStyle.Elastic, 0, math_random(2) + math_random(4));

            for i = 1, v14 do
                local v15 = UDim2_new(0, (math_random() - 0.5) * X * 2, 0, math_random() * Y);
                local v16 = UDim2_new(0, math_random() * X * 0.5, 0, math_random() * Y * 0.15);
                local v17 = v15 + UDim2_new((math_random() - 0.5) * 0.15, 0, (math_random() - 0.5) * 0.05, 0);
                local v18;

                if math_random() < 0.5 then
                    v18 = v15;
                else
                    v18 = v17;
                    v17 = v15;
                end;

                local v19 = (math_random() + math_random()) * 0.5;
                local v20 = Frame:clone();
                local v21 = u8;
                v20.BackgroundColor3 = v21[math_random(1, #v21)];
                v20.Position = v18;
                v20.Size = v16 + v16;
                v20.Parent = p10;
                Service3:Create(v20, TweenInfo_new_ret, {
                    Position = v17
                }):Play();
                local v22 = v12:clone();
                v22.Position = v16 - v15;
                local v23 = u8;
                v22.TextColor3 = v23[math_random(1, #v23)];
                v22.Parent = v20;
                u3(v20, v19);
                local _ = i;
            end;

            v13 = v13 + v14;
            task.wait();
        end;

        Service3:Create(p10, TweenInfo.new(0.4, Enum.EasingStyle.Elastic, 0), {
            TextTransparency = 0
        }):Play();
        u9 = true;
    end;
end;

local function glitchImageGui(p24) -- Line: 132
    -- upvalues: u9 (ref), UDim2_new (copy), Service2 (copy), Vector2_new (copy), math_random (copy), Frame (copy), u8 (copy), Service3 (copy), u3 (ref)
    if u9 then
        u9 = false;
        local AbsoluteSize = p24.AbsoluteSize;
        local AbsolutePosition = p24.AbsolutePosition;
        local X = AbsoluteSize.X;
        local Y = AbsoluteSize.Y;
        local v25 = UDim2_new(0, X, 0, Y);
        UDim2_new(0, AbsolutePosition.X, 0, AbsolutePosition.Y);
        local v26 = p24:clone();
        Service2:RemoveTag(v26, "GlitchEffect");
        v26.Size = v25;
        v26.AnchorPoint = Vector2_new();
        local _ = p24.ImageTransparency;
        p24.ImageTransparency = 1;
        local v27 = 0;

        while v27 < 80 do
            local v28 = math_random(14);
            local TweenInfo_new_ret = TweenInfo.new(math_random() * 0.3, Enum.EasingStyle.Elastic, 0, math_random(2) + math_random(4));

            for i = 1, v28 do
                local v29 = UDim2_new(0, (math_random() - 0.5) * X * 2, 0, math_random() * Y);
                local v30 = UDim2_new(0, math_random() * X * 0.5, 0, math_random() * Y * 0.1);
                local v31 = v29 + UDim2_new((math_random() - 0.5) * 0.15, 0, (math_random() - 0.5) * 0.05, 0);
                local v32;

                if math_random() < 0.5 then
                    v32 = v29;
                else
                    v32 = v31;
                    v31 = v29;
                end;

                local v33 = (math_random() + math_random()) * 0.5;
                local v34 = Frame:clone();
                local v35 = u8;
                v34.BackgroundColor3 = v35[math_random(1, #v35)];
                v34.Position = v32;
                v34.Size = v30 + v30;
                v34.Parent = p24;
                Service3:Create(v34, TweenInfo_new_ret, {
                    Position = v31
                }):Play();
                local v36 = v26:clone();
                v36.Position = v30 - v29;
                local v37 = u8;
                v36.ImageColor3 = v37[math_random(1, #v37)];
                v36.Parent = v34;
                u3(v34, v33);
                local _ = i;
            end;

            v27 = v27 + v28;
            task.wait();
        end;

        Service3:Create(p24, TweenInfo.new(0.4, Enum.EasingStyle.Elastic, 0), {
            ImageTransparency = 0
        }):Play();
        u9 = true;
    end;
end;

local function glitchPart(p38) -- Line: 190
end;

local function glitchModel(p39) -- Line: 194
end;

local function glitchEffect(p40) -- Line: 204
    -- upvalues: glitchTextGui (copy), glitchImageGui (copy)
    if p40:IsA("Model") then
        return;
    end;

    if p40:IsA("BasePart") then
        return;
    end;

    if p40:IsA("TextButton") or p40:IsA("TextLabel") then
        glitchTextGui(p40);

        return;
    end;

    if p40:IsA("ImageButton") or p40:IsA("ImageLabel") then
        glitchImageGui(p40);

        return;
    end;

    p40:IsA("Decal");
end;

local function addGlitchToObject(u41) -- Line: 219
    -- upvalues: math_random (copy), glitchEffect (copy)
    coroutine.wrap(function() -- Line: 220
        -- upvalues: math_random (ref), glitchEffect (ref), u41 (copy)
        while task.wait((math_random() + math_random()) * 2 + 2.5) do
            glitchEffect(u41);
        end;
    end)();
end;

for _, v in pairs(Service2:GetTagged("GlitchEffect")) do
    coroutine.wrap(function() -- Line: 220
        -- upvalues: math_random (copy), glitchEffect (copy), v (copy)
        while task.wait((math_random() + math_random()) * 2 + 2.5) do
            glitchEffect(v);
        end;
    end)();
end;

Service2:GetInstanceAddedSignal("GlitchEffect"):Connect(addGlitchToObject);

return glitchEffect;