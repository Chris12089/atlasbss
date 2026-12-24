-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = nil;
local Vector2_new_ret = Vector2.new(0.5, 0.5);

function GetBoundingBox(p3, p4)
    if type(p3) == "userdata" then
        p3 = p3:GetDescendants();
    end;

    local v5 = p4 or CFrame.new();
    local v6 = nil;
    local v7 = nil;
    local v8 = nil;
    local v9 = nil;
    local v10 = nil;
    local v11 = nil;

    for _, v in pairs(p3) do
        if v:IsA("BasePart") then
            local v12, v13, v14, v15, v16, v17;

            if v6 then
                v12 = v11;
                v13 = v10;
                v14 = v9;
                v15 = v8;
                v16 = v7;
                v17 = v6;
            else
                v17 = v.Position.X;
                v16 = v.Position.Y;
                v15 = v.Position.Z;
                v12 = v15;
                v13 = v16;
                v14 = v17;
            end;

            local v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29 = v5:toObjectSpace(v.CFrame):components();
            local math_abs_ret = math.abs(v21);
            local math_abs_ret2 = math.abs(v22);
            local math_abs_ret3 = math.abs(v23);
            local math_abs_ret4 = math.abs(v24);
            local math_abs_ret5 = math.abs(v25);
            local math_abs_ret6 = math.abs(v26);
            local math_abs_ret7 = math.abs(v27);
            local math_abs_ret8 = math.abs(v28);
            local math_abs_ret9 = math.abs(v29);
            local x = v.Size.x;
            local y = v.Size.y;
            local z = v.Size.z;
            local v30 = math_abs_ret * x + math_abs_ret2 * y + math_abs_ret3 * z;
            local v31 = math_abs_ret4 * x + math_abs_ret5 * y + math_abs_ret6 * z;
            local v32 = math_abs_ret7 * x + math_abs_ret8 * y + math_abs_ret9 * z;
            v6 = v18 - v30;

            if v6 >= v17 then
                v6 = v17;
            end;

            v7 = v19 - v31;

            if v7 >= v16 then
                v7 = v16;
            end;

            v8 = v20 - v32;

            if v8 >= v15 then
                v8 = v15;
            end;

            v9 = v18 + v30;

            if v14 >= v9 then
                v9 = v14;
            end;

            v10 = v19 + v31;

            if v13 >= v10 then
                v10 = v13;
            end;

            v11 = v20 + v32;

            if v12 >= v11 then
                v11 = v12;
            end;
        end;
    end;

    if v6 then
        return v5:toWorldSpace(CFrame.new((v6 + v9) / 2, (v7 + v10) / 2, (v8 + v11) / 2)), Vector3.new(v9 - v6, v10 - v7, v11 - v8);
    end;

    return nil;
end;

local u44 = {
    SetX = function(p33, p34) -- Line: 58
        -- upvalues: Vector2_new_ret (copy)
        p33.Icon.Position = UDim2.new(p34 + Vector2_new_ret.X, 0, Vector2_new_ret.Y, 0);
    end,

    DisplayInViewport = function(p35, p36) -- Line: 62
        -- upvalues: Vector2_new_ret (copy)
        if p35.ViewportTarget == p36 then
            return;
        end;

        p35.ViewportTarget = p36;
        local Viewport = p35.Viewport;

        if not Viewport then
            Viewport = Instance.new("ViewportFrame");
            Viewport.AnchorPoint = Vector2_new_ret;
            Viewport.Size = UDim2.new(1, 0, 1, 0);
            Viewport.Position = UDim2.new(Vector2_new_ret.X, 0, Vector2_new_ret.Y, 0);
            Viewport.BackgroundColor3 = Color3.new(0, 0, 0);
            Viewport.BorderSizePixel = 0;
            Viewport.BackgroundTransparency = 1;
            Viewport.Parent = p35.Icon;
            p35.Viewport = Viewport;
            local Camera = Instance.new("Camera");
            Camera.FieldOfView = 30;
            Viewport.CurrentCamera = Camera;
            Camera.Parent = Viewport;
        end;

        local v37 = p36:Clone();
        p35.ViewportDummy = v37;
        local v38;

        if v37:IsA("BasePart") then
            v38 = Instance.new("Model");
            v38.PrimaryPart = v37;
            v37.Parent = v38;
        elseif v37:IsA("Tool") then
            v38 = Instance.new("Model");
            v37.Parent = v38;

            if v37:FindFirstChild("BoundingBox") then
                v38.PrimaryPart = v37:FindFirstChild("BoundingBox");
            else
                v38.PrimaryPart = v37:FindFirstChild("Handle");
            end;
        else
            v38 = v37;
        end;

        if not v38:IsA("Model") then
            local l_error = error;
            local v39 = typeof(v38);
            l_error("cannot display type " .. tostring(v39) .. " in backpack button viewport");
        end;

        if not v38.PrimaryPart then
            error("must set a primary part to all models to use in backpack button viewport");
        end;

        v38:GetPrimaryPartCFrame();
        local v40, v41 = GetBoundingBox(v38);
        print(p36.Name .. " oSize: " .. tostring(v41));
        local _, v42 = v38:GetBoundingBox();
        local v43 = -(Vector3.new(-1, 0, 2)).Unit * Vector3.new(v42.Y, v42.Y, v42.Y) * 3.14;
        local CFrame_new_ret = CFrame.new(v40.Position + v43, v40.Position);
        Viewport.CurrentCamera.CFrame = CFrame_new_ret;
        v38.Parent = p35.Viewport;
    end
};
local u53 = {
    ArrangeButtons = function(p45) -- Line: 169
        -- upvalues: Vector2_new_ret (copy)
        local v46 = #p45.Buttons;

        if v46 <= 0 then
            return;
        end;

        local v47 = 1 + p45.StrideX;
        local v48 = Vector2_new_ret.X + (v46 + (v46 - 1) * p45.StrideX) * -0.5;

        for i, v in ipairs(p45.Buttons) do
            v:SetX(v48 + v47 * (i - 1));
        end;
    end,

    MakeButton = function(p49) -- Line: 193
        -- upvalues: Vector2_new_ret (copy), u44 (copy)
        local ImageButton = Instance.new("ImageButton");
        ImageButton.BackgroundTransparency = 0.5;
        ImageButton.BorderSizePixel = 0;
        ImageButton.AnchorPoint = Vector2_new_ret;
        ImageButton.Size = UDim2.new(1, 0, 1, 0);
        ImageButton.Parent = p49.Frame;
        local v50 = {
            ViewportTarget = nil,
            ViewportDummy = nil,
            Viewport = nil,
            Icon = ImageButton
        };

        for i, v in pairs(u44) do
            v50[i] = v;
        end;

        table.insert(p49.Buttons, v50);
        p49:ArrangeButtons();

        return v50;
    end,

    RemoveButton = function(p51, p52) -- Line: 222
    end
};

local function createGui(p54, p55) -- Line: 230
    -- upvalues: u53 (copy)
    local v56 = {
        Frame = p54,
        StrideX = (p55 or {}).StrixeX or 0.1,
        Buttons = {}
    };

    for i, v in pairs(u53) do
        v56[i] = v;
    end;

    return v56;
end;

function v1.Init(p57) -- Line: 263
    -- upvalues: u2 (ref), createGui (copy)
    game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false);
    local BackpackGui = p57:WaitForChild("BackpackGui");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(BackpackGui);
    u2 = createGui(BackpackGui);
    task.spawn(function() -- Line: 275
        -- upvalues: u2 (ref)
        task.wait();
        local _ = game.Workspace.BasicCamBee;
        local v58 = {};

        for _, child in ipairs(game.ReplicatedStorage.CollectorModels:GetChildren()) do
            table.insert(v58, child);
        end;

        for i = 1, #v58 do
            u2:MakeButton():DisplayInViewport(v58[(i - 1) % #v58 + 1]);
            local _ = i;
        end;
    end);
end;

return v1;