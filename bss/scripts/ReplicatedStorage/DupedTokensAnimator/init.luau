-- Decompiled with Potassium's decompiler.

local u1 = {
    CHARGE_TIME = 1
};
local Folder = Instance.new("Folder");
Folder.Name = "DupedTokens";
Folder.Parent = game.Workspace.Camera;
local TweenService = game:GetService("TweenService");
local CFrame_fromEulerAnglesXYZ_ret = CFrame.fromEulerAnglesXYZ(0, 3.141592653589793, 0);
TweenInfo.new(1.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false);
local TweenInfo_new_ret = TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false);
TweenInfo.new(0.8, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false);
local TweenInfo_new_ret2 = TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false);
CFrame.fromEulerAnglesXYZ(0, 0, 1.5707963267948966);
CFrame.fromEulerAnglesXYZ(3.141592653589793, 0, 0);
local u2 = nil;
local u3 = {};
local u4 = {};
local u5 = 0;

function getServerTime()
    return workspace.ServerTime.Value;
end;

function u1.Init() -- Line: 53
    -- upvalues: u1 (copy)
    local Events = require(game.ReplicatedStorage.Events);
    Events.ClientListen("DupedTokenCreate", function(p6) -- Line: 59
        -- upvalues: u1 (ref)
        u1.Spawn(p6);
    end);
    Events.ClientListen("DupedTokenDestroy", function(p7, p8) -- Line: 63
        -- upvalues: u1 (ref)
        u1.Destroy(p7, p8);
    end);
    Events.ClientListen("DupedTokenCharge", function(p9, p10) -- Line: 67
        -- upvalues: u1 (ref)
        u1.Charge(p9);
    end);
    Events.ClientListen("DupedTokenUncharge", function(p11) -- Line: 71
        -- upvalues: u1 (ref)
        u1.Uncharge(p11);
    end);
end;

function u1.InitAnim() -- Line: 78
    -- upvalues: u2 (ref), u5 (ref), u4 (copy), u1 (copy)
    if u2 then
        return;
    end;

    local RunService = game:GetService("RunService");
    local u12 = 0;
    u2 = RunService.RenderStepped:Connect(function(p13) -- Line: 87
        -- upvalues: u12 (ref), u5 (ref), u2 (ref), u4 (ref), u1 (ref)
        u12 = u12 + p13;

        if u12 < 0.006944444444444444 then
            return;
        end;

        u12 = 0;

        if u5 <= 0 then
            u2:Disconnect();
            u2 = nil;

            return;
        end;

        local v14 = time();

        for i, _ in pairs(u4) do
            local math_clamp_ret = math.clamp((v14 - i.ChargeStartTime) * 1, 0, 1);
            u1.SetChargePercent(i, math_clamp_ret);
        end;
    end);
end;

local Color3_fromRGB_ret = Color3.fromRGB(255, 0, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(0, 0, 0);
local Color3_fromRGB_ret3 = Color3.fromRGB(0, 0, 0);

function u1.SetChargePercent(p15, p16) -- Line: 113
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy)
    local Gui = p15.Gui;
    local FrontCircle1 = Gui.FrontCircle1;
    local FrontCircle2 = Gui.FrontCircle2;
    p15.FrontGui.Smile.ImageTransparency = 1 - p16;

    if p16 < 0.5 then
        FrontCircle2.ImageColor3 = Color3_fromRGB_ret3;
        FrontCircle2.Rotation = 180;
        FrontCircle1.Rotation = 180 + 180 * (p16 * 2);

        return;
    end;

    FrontCircle2.ImageColor3 = Color3_fromRGB_ret2;
    FrontCircle2.Rotation = 0;
    FrontCircle1.Rotation = 180 - 180 * ((p16 - 0.5) * 2);
end;

function u1.Spawn(p17) -- Line: 132
    -- upvalues: Folder (copy), CFrame_fromEulerAnglesXYZ_ret (copy), TweenService (copy), TweenInfo_new_ret (copy), u3 (copy), u1 (copy)
    local SourcePos = p17.SourcePos;

    if SourcePos then
        require(game.ReplicatedStorage.ParticleTools):MakeGlichTrail(SourcePos, p17.Pos, 0.1);
    end;

    local v18 = script.C:Clone();
    v18.Anchored = true;
    v18.Color = p17.Color;
    v18.FrontDecal.Texture = p17.Icon;
    v18.BackDecal.Texture = p17.Icon;
    local CFrame_new_ret = CFrame.new(p17.Pos);
    local CFrame_fromEulerAnglesXYZ = CFrame.fromEulerAnglesXYZ;
    local v19 = math.random() * 360;
    v18.CFrame = CFrame_new_ret * CFrame_fromEulerAnglesXYZ(0, math.rad(v19), 0);

    if p17.Glow then
        v18.Material = Enum.Material.Neon;
    end;

    if p17.IconColor then
        v18.FrontDecal.Color3 = p17.IconColor;
        v18.BackDecal.Color3 = p17.IconColor;
    end;

    v18.Parent = Folder;
    local v20 = p17.EndTime - getServerTime();
    local math_max_ret = math.max(0, v20);
    local v21 = {};
    local v22 = TweenService:Create(v18, TweenInfo_new_ret, {
        CFrame = v18.CFrame * CFrame_fromEulerAnglesXYZ_ret
    });
    v22:Play();
    v21[1] = v22;
    local v23 = TweenService:Create(v18, TweenInfo.new(math_max_ret, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Transparency = 0.75
    });
    v23:Play();
    v21[2] = v23;
    local _ = p17.ID;
    local v24 = {
        ChargeStartTime = nil,
        Body = v18,
        Gui = v18.Attachment.BillboardGuiBack,
        FrontGui = v18.Attachment.BillboardGuiFront,
        Dur = p17.Dur,
        SpawnTime = p17.SpawnTime,
        Tweens = v21
    };
    u3[p17.ID] = v24;
    u1.SetChargePercent(v24, 0);
    require(game.ReplicatedStorage.GlitchFX).AuraAroundToken(v24.Body, 2, nil, 10);
end;

function u1.Destroy(p25, p26) -- Line: 243
    -- upvalues: u3 (copy), u4 (copy), Color3_fromRGB_ret (copy), TweenService (copy), TweenInfo_new_ret2 (copy)
    local u27 = u3[p25];

    if not u27 then
        return;
    end;

    u3[p25] = nil;
    u4[u27] = nil;

    for _, v in ipairs(u27.Tweens) do
        v:Cancel();
        v:Destroy();
    end;

    if not p26 then
        u27.Body:Destroy();

        return;
    end;

    u27.Body.Transparency = 0;
    require(game.ReplicatedStorage.GlitchFX).AuraAroundToken(u27.Body:Clone(), 2, nil, 10);
    u27.Gui.BackCircle.ImageColor3 = Color3_fromRGB_ret;
    u27.Gui.FrontCircle1.ImageTransparency = 1;
    u27.Gui.FrontCircle2.ImageTransparency = 1;
    u27.FrontGui.Smile.ImageColor3 = Color3_fromRGB_ret;
    u27.FrontGui.Smile.ImageTransparency = 0;
    local u28 = TweenService:Create(u27.Body, TweenInfo_new_ret2, {
        Size = Vector3.new(0, 0, 0)
    });
    u28:Play();
    task.spawn(function() -- Line: 267
        -- upvalues: u27 (copy), u28 (copy)
        task.wait(0.75);
        u27.Body:Destroy();
        u28:Destroy();
    end);
end;

function u1.Charge(p29) -- Line: 279
    -- upvalues: u3 (copy), u4 (copy), u5 (ref), u1 (copy)
    local v30 = u3[p29];

    if not v30 then
        return;
    end;

    if v30.ChargeStartTime then
        return;
    end;

    v30.ChargeStartTime = time();
    u4[v30] = true;
    u5 = u5 + 1;
    u1.InitAnim();
end;

function u1.Uncharge(p31) -- Line: 298
    -- upvalues: u3 (copy), u4 (copy), u5 (ref), u1 (copy)
    local v32 = u3[p31];

    if not v32 then
        return;
    end;

    if not v32.ChargeStartTime then
        return;
    end;

    v32.ChargeStartTime = nil;
    u4[v32] = nil;
    u5 = u5 - 0;
    u1.SetChargePercent(v32, 0);
end;

return u1;