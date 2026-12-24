-- Decompiled with Potassium's decompiler.

local v1 = {};
local Events = require(game.ReplicatedStorage.Events);
local u2 = {};
v1.Actions = u2;
local u3 = {};
local u4 = {};

function u2.AnimCreate(p5) -- Line: 44
    local Model = p5.Model;
    local Y = Model.Pole.Size.Y;

    if not (Model and Model.PrimaryPart) then
        return;
    end;

    local PrimaryPartCFrame = Model:GetPrimaryPartCFrame();
    local v6 = PrimaryPartCFrame - Vector3.new(0, Y, 0);
    Model:SetPrimaryPartCFrame(v6);
    local CFrameValue = Instance.new("CFrameValue");
    CFrameValue.Value = v6;
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = 0;

    local function updateSignCF() -- Line: 66
        -- upvalues: NumberValue (copy), CFrameValue (copy), Model (copy)
        local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ(0, math.rad(NumberValue.Value), 0);
        Model:SetPrimaryPartCFrame(CFrameValue.Value * CFrame_fromEulerAnglesXYZ_ret);
    end;

    CFrameValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 73
        -- upvalues: Model (copy), NumberValue (copy), CFrameValue (copy)
        if not (Model and Model.Parent) then
            return;
        end;

        local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ(0, math.rad(NumberValue.Value), 0);
        Model:SetPrimaryPartCFrame(CFrameValue.Value * CFrame_fromEulerAnglesXYZ_ret);
    end);
    local v7 = game:GetService("TweenService"):Create(CFrameValue, TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
        Value = PrimaryPartCFrame
    });
    v7:Play();

    if not p5.Tweens then
        p5.Tweens = {};
    end;

    table.insert(p5.Tweens, v7);
    local TweenInfo_new_ret = TweenInfo.new(6, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false);
    local TweenService = game:GetService("TweenService");
    NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 105
        -- upvalues: Model (copy), NumberValue (copy), CFrameValue (copy)
        if not (Model and Model.Parent) then
            return;
        end;

        local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ(0, math.rad(NumberValue.Value), 0);
        Model:SetPrimaryPartCFrame(CFrameValue.Value * CFrame_fromEulerAnglesXYZ_ret);
    end);
    local v8 = TweenService:Create(NumberValue, TweenInfo_new_ret, {
        Value = 360
    });
    v8:Play();
    table.insert(p5.Tweens, v8);
    Model.Sign.SpringSound:Play();
end;

function u2.AnimDestroy(p9) -- Line: 120
    -- upvalues: u3 (ref), u2 (copy)
    local u10 = u3[p9.Id];

    if not u10 then
        return;
    end;

    local Model = u10.Model;
    local CFrame2 = Model.Base.CFrame;
    local v11 = CFrame2 - Vector3.new(0, Model.Pole.Size.Y * 1.25, 0);
    local CFrameValue = Instance.new("CFrameValue");
    CFrameValue.Value = CFrame2;

    local function _() -- Line: 139
        -- upvalues: CFrameValue (copy), Model (copy)
        if not (Model.Parent and Model.PrimaryPart) then
            return;
        end;

        Model:SetPrimaryPartCFrame(CFrameValue.Value);
    end;

    CFrameValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 147
        -- upvalues: Model (copy), CFrameValue (copy)
        if not (Model and Model.Parent) then
            return;
        end;

        local Value = CFrameValue.Value;

        if Model.Parent then
            if not Model.PrimaryPart then
                return;
            end;

            Model:SetPrimaryPartCFrame(Value);
        end;
    end);

    if u10.Tweens then
        for _, v in ipairs(u10.Tweens) do
            v:Pause();
        end;
    end;

    local u12 = game:GetService("TweenService"):Create(CFrameValue, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Value = v11
    });
    u12.Completed:Connect(function() -- Line: 165
        -- upvalues: Model (copy), u12 (copy), u2 (ref), u10 (copy)
        if not (Model and Model.Parent) then
            return;
        end;

        Model:Destroy();
        u12:Destroy();
        u2.Destroy(u10);
    end);
    u12:Play();
end;

function u2.Spawn(p13) -- Line: 188
    -- upvalues: u3 (ref), u4 (copy), u2 (copy)
    local Targets = p13.Targets;
    local v14;

    if Targets then
        local LocalPlayer = game:GetService("Players").LocalPlayer;
        v14 = false;

        for _, v in ipairs(Targets) do
            if v == LocalPlayer then
                v14 = true;
                break;
            end;
        end;
    else
        v14 = true;
    end;

    local Base = p13.Model:WaitForChild("Base", 0.2);

    if not Base then
        return;
    end;

    local Position = Base.Position;
    local v15 = {};

    for _, v in pairs(u3) do
        if v.Model.Parent == nil then
            if u4[v.Id] then
                u4[v.Id]:Destroy();
                u4[v.Id] = nil;
            end;
        else
            v15[v.Id] = v;

            if v14 then
                local v16 = v.Model.Base.Position - Position;
                local v17 = p13.Radius + v.Radius;
                local Vector3_new_ret = Vector3.new(v16.X, 0, v16.Z);

                if Vector3_new_ret:Dot(Vector3_new_ret) <= v17 * v17 then
                    local v18 = script.LinkBeam:Clone();
                    v18.Attachment0 = p13.Model.Light.Bulb.Attachment;
                    v18.Attachment1 = v.Model.Light.Bulb.Attachment;
                    v18.Parent = v.Model;
                end;
            end;
        end;
    end;

    u3 = v15;
    u3[p13.Id] = p13;

    if v14 then
        local u19 = script.AreaRing:Clone();
        local Vector3_new_ret = Vector3.new(p13.Radius * 2, 1, p13.Radius * 2);
        u19.Size = Vector3.new(3, 1, 3);
        local u20 = game:GetService("TweenService"):Create(u19, TweenInfo.new(2.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
            Size = Vector3_new_ret
        });
        u20.Completed:Connect(function() -- Line: 287
            -- upvalues: u20 (copy)
            u20:Destroy();
        end);
        u20:Play();
        u19.Decal.Transparency = 0.75;
        u19.Parent = game.Workspace.Particles;
        local Base2 = p13.Model.Base;
        Base2:GetPropertyChangedSignal("CFrame"):connect(function() -- Line: 313
            -- upvalues: u19 (copy), Base2 (copy)
            if u19.Parent == nil then
                return;
            end;

            local Position2 = Base2.Position;
            u19.CFrame = CFrame.new(Position2.X, Position2.Y + 5, Position2.Z);
        end);
        u4[p13.Id] = u19;
    end;

    u2.AnimCreate(p13);
end;

function u2.Destroy(p21) -- Line: 345
    -- upvalues: u4 (copy), u3 (ref)
    if u4[p21.Id] then
        u4[p21.Id]:Destroy();
        u4[p21.Id] = nil;
    end;

    u3[p21.Id] = nil;

    if p21.Tweens then
        for _, v in ipairs(p21.Tweens) do
            v:Destroy();
        end;
    end;
end;

function u2.Activate(p22) -- Line: 369
    -- upvalues: u4 (copy)
    if p22.Model and p22.Model.Parent then
        local Bulb = p22.Model.Light.Bulb;
        Bulb.Color = Color3.fromRGB(100, 221, 81);
        Bulb.Transparency = 0;
        Bulb.Material = Enum.Material.Neon;
    end;

    local v23 = u4[p22.Id];

    if v23 then
        v23.Decal.Transparency = 0;
    end;
end;

function u2.Deactivate(p24) -- Line: 392
    -- upvalues: u4 (copy)
    if p24.Model and p24.Model.Parent then
        local Bulb = p24.Model.Light.Bulb;
        Bulb.Color = Color3.fromRGB(255, 0, 0);
        Bulb.Transparency = 0.5;
        Bulb.Material = Enum.Material.Plastic;
    end;

    local v25 = u4[p24.Id];

    if v25 then
        v25.Decal.Transparency = 0.75;
    end;
end;

Events.ClientListen("StationEvent", function(p26, p27) -- Line: 411
    -- upvalues: u2 (copy)
    if not u2[p27] then
        return;
    end;

    u2[p27](p26);
end);

return v1;