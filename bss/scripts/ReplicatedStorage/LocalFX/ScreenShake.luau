-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local u1 = {};
local u2 = false;
local u3 = nil;
local u4 = nil;

local function undoShake() -- Line: 49
    -- upvalues: u4 (ref), u3 (ref)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if u4 and (workspace_CurrentCamera and workspace_CurrentCamera.CFrame == u4) then
        workspace_CurrentCamera.CFrame = u3;
    end;

    u3 = nil;
    u4 = nil;
end;

local function applyShake() -- Line: 66
    -- upvalues: u1 (ref), RunService (copy), u2 (ref), u3 (ref), u4 (ref)
    local os_clock_ret = os.clock();
    local v5 = 0;
    local v6 = 0;
    local v7 = 0;
    local v8 = 0;
    local v9 = {};

    for _, v in ipairs(u1) do
        local v10 = os_clock_ret - v.Start;

        if v10 < v.Dur then
            local v11 = 1 - v10 / v.Dur;
            local v12 = v.Angle * (v11 * v11);
            local v13 = v10 * v.Speed * 2 * 3.141592653589793;
            v5 = math.max(v5, v.MaxAngle * 1.5);
            v6 = v6 - v12 * math.sin(v13);
            v7 = v7 + v12 * 0.6 * math.sin(v13 * 0.83 + v.Phase1);
            v8 = v8 + v12 * 0.3 * math.sin(v13 * 1.21 + v.Phase2);
            table.insert(v9, v);
        end;
    end;

    u1 = v9;

    if #u1 == 0 then
        RunService:UnbindFromRenderStep("ScreenShakeUndo");
        RunService:UnbindFromRenderStep("ScreenShakeApply");
        u2 = false;

        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Custom then
        return;
    end;

    local math_clamp_ret = math.clamp(v6, -v5, v5);
    local math_clamp_ret2 = math.clamp(v7, -v5, v5);
    local math_clamp_ret3 = math.clamp(v8, -v5, v5);
    u3 = workspace_CurrentCamera.CFrame;
    u4 = u3 * CFrame.Angles(math.rad(math_clamp_ret), math.rad(math_clamp_ret2), (math.rad(math_clamp_ret3)));
    workspace_CurrentCamera.CFrame = u4;
end;

local function getPlayerPos() -- Line: 134
    -- upvalues: Players (copy)
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character;
    end;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChild("HumanoidRootPart");
    end;

    if LocalPlayer then
        return LocalPlayer.Position;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        return workspace_CurrentCamera.CFrame.Position;
    end;

    return nil;
end;

local function givenNumber(p14, p15, p16) -- Line: 155
    if type(p14) == "number" and (p14 == p14 and p15 <= p14) then
        return math.min(p14, p16);
    end;

    return nil;
end;

return function(p17) -- Line: 164, Name: run
    -- upvalues: RunService (copy), GuiService (copy), Players (copy), u1 (ref), u2 (ref), undoShake (copy), applyShake (copy)
    if not RunService:IsClient() then
        return;
    end;

    if GuiService.ReducedMotionEnabled then
        return;
    end;

    local Pos = p17.Pos;

    if not Pos then
        return;
    end;

    local math_clamp_ret = math.clamp(p17.Strength or 1, 0, 1);
    local v18 = p17.Reach or 100;
    local Dur = p17.Dur;
    local v19;

    if type(Dur) == "number" and (Dur == Dur and Dur >= 0.05) then
        v19 = math.min(Dur, 3);
    else
        v19 = nil;
    end;

    local MaxAngle = p17.MaxAngle;
    local v20;

    if type(MaxAngle) == "number" and (MaxAngle == MaxAngle and MaxAngle >= 0) then
        v20 = math.min(MaxAngle, 5);
    else
        v20 = nil;
    end;

    local v21 = v20 or 1;
    local ShakesPerSecond = p17.ShakesPerSecond;
    local v22;

    if type(ShakesPerSecond) == "number" and (ShakesPerSecond == ShakesPerSecond and ShakesPerSecond >= 1) then
        v22 = math.min(ShakesPerSecond, 60);
    else
        v22 = nil;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character;
    end;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChild("HumanoidRootPart");
    end;

    local v23;

    if LocalPlayer then
        v23 = LocalPlayer.Position;
    else
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            v23 = workspace_CurrentCamera.CFrame.Position;
        else
            v23 = nil;
        end;
    end;

    if not v23 then
        return;
    end;

    local Magnitude = (v23 - Pos).Magnitude;

    if v18 <= Magnitude then
        return;
    end;

    local math_pow_ret = math.pow(1 - Magnitude / v18, 1);
    local v24 = v21 * math_clamp_ret * math_pow_ret;

    if v24 < 0.01 then
        return;
    end;

    local v25 = {
        Start = os.clock(),
        Dur = v19 or 0.5,
        Angle = v24,
        MaxAngle = v21,
        Speed = v22 or 13,
        Phase1 = math.random() * 2 * 3.141592653589793,
        Phase2 = math.random() * 2 * 3.141592653589793
    };
    table.insert(u1, v25);

    if not u2 then
        u2 = true;
        RunService:BindToRenderStep("ScreenShakeUndo", Enum.RenderPriority.Camera.Value - 1, undoShake);
        RunService:BindToRenderStep("ScreenShakeApply", Enum.RenderPriority.Camera.Value + 1, applyShake);
    end;
end;