-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;
local u3 = nil;

function u1.Init() -- Line: 7
    -- upvalues: u2 (ref), u1 (copy)
    if u2 then
        return;
    end;

    u2 = Instance.new("Folder");
    u2.Name = "BallArrowFolder";
    u2.Parent = workspace;
    local BoostBalls = workspace:FindFirstChild("BoostBalls");
    BoostBalls.ChildAdded:Connect(function(p4) -- Line: 22
        -- upvalues: u1 (ref)
        u1.InitBall(p4);
    end);

    for _, child in ipairs(BoostBalls:GetChildren()) do
        u1.InitBall(child);
    end;
end;

function u1.InitBall(u5) -- Line: 35
    -- upvalues: u3 (ref), u1 (copy)
    if u5.Name ~= "BallPart" then
        return;
    end;

    if not u3 then
        u3 = {};
        game:GetService("RunService").PreRender:Connect(u1.UpdateArrowPositions);
    end;

    u1.InitBallArrow(u5);
    u5:WaitForChild("DirInfo").Changed:Connect(function(p6) -- Line: 53
        -- upvalues: u3 (ref), u5 (copy)
        local v7 = u3[u5];

        if not v7 then
            return;
        end;

        v7.LastPosition = Vector3.new(inf, 0, 0);
    end);
end;

function u1.UpdateArrowPositions(p8) -- Line: 64
    -- upvalues: u3 (ref), u1 (copy)
    for i, v in pairs(u3) do
        if i.Parent then
            local _ = v.LastPosition;
            local _ = i.Position;
            u1.UpdateBallArrow(i, p8);
        else
            u3[i] = nil;
        end;
    end;
end;

function u1.InitBallArrow(p9) -- Line: 89
    -- upvalues: u2 (ref), u3 (ref), u1 (copy)
    p9:WaitForChild("DirInfo");
    local v10 = script.ArrowMin:Clone();
    v10.Name = "BallArrow";
    v10.Transparency = 0;
    v10.Parent = u2;
    u3[p9] = {
        LastPower = -1,
        LastPosition = Vector3.new(inf, 0, 0),
        Visible = false,
        VisibleTween = nil,
        Part = v10
    };
    u1.UpdateBallArrow(p9, 0);
end;

local function alignMeshPart(p11, p12, p13, p14, p15) -- Line: 125
    local Unit = (p15 - p14).Unit;
    local Magnitude = (p15 - p14).Magnitude;
    local WorldPosition = p12.WorldPosition;
    local WorldPosition2 = p13.WorldPosition;
    local Unit2 = (WorldPosition2 - WorldPosition).Unit;
    local Magnitude2 = (WorldPosition2 - WorldPosition).Magnitude;
    local Unit3 = Unit2:Cross(Unit).Unit;
    local v16 = Unit2:Dot(Unit);
    local math_acos_ret = math.acos(v16);
    local CFrame_fromAxisAngle_ret = CFrame.fromAxisAngle(Unit3, math_acos_ret);
    p11.CFrame = CFrame_fromAxisAngle_ret * p11.CFrame;
    local _ = p13.WorldPosition;
    p11.CFrame = CFrame.new(p14 - p12.WorldPosition) * p11.CFrame;
    p11.CFrame = CFrame.new(p14) * CFrame.new((p15 - p14).Unit * (Magnitude2 - Magnitude)) * CFrame_fromAxisAngle_ret;
end;

function u1.UpdateBallArrow(p17, p18) -- Line: 164
    -- upvalues: u3 (ref)
    local v19 = u3[p17];

    if not v19 then
        return;
    end;

    v19.LastPosition = p17.Position;
    local _ = v19.Part;
    local _ = v19.LastPower;
    local Value = p17:FindFirstChild("DirInfo").Value;
    local Y = Value.Y;
    local v20 = Y > 0;
    local Part = v19.Part;

    if v20 ~= v19.Visible then
        v19.Visible = v20;

        if v19.VisibleTween then
            v19.VisibleTween:Pause();
            v19.VisibleTween:Destroy();
            v19.VisibleTween = nil;
        end;

        v19.VisibleTween = game:GetService("TweenService"):Create(Part, TweenInfo.new(0.25, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
            Transparency = v20 and 0 or 1
        });
        v19.VisibleTween:Play();
    end;

    if Part.Transparency >= 1 then
        return;
    end;

    if v19.DirInfoLast then
        local math_clamp_ret = math.clamp(p18 / 0.1, 0, 1);
        Value = v19.DirInfoLast:Lerp(Value, math_clamp_ret);
        v19.DirInfoLast = Value;
    else
        v19.DirInfoLast = Value;
    end;

    local v21 = Y * Y;
    local X = script.ArrowMin.Size.X;
    local v22 = X + (script.ArrowMax.Size.X - X) * v21;
    Part.Size = script.ArrowMin.Size:Lerp(script.ArrowMax.Size, v21);
    Part.Color = script.ArrowMin.Color:Lerp(script.ArrowMax.Color, v21);
    local X2 = Value.X;
    local Z = Value.Z;
    local v23 = p17.Size.X + 1;
    local Position = p17.Position;
    local v24 = X2 * v23 + Position.X;
    local v25 = Z * v23 + Position.Z;
    local Vector3_new_ret = Vector3.new(v24, p17.Position.Y, v25);
    local Vector3_new_ret2 = Vector3.new(v24 + X2 * v22, p17.Position.Y, v25 + Z * v22);
    Part.Position = Vector3_new_ret:Lerp(Vector3_new_ret2, 0.5);
    local v26 = Vector3_new_ret:Lerp(Vector3_new_ret2, 0.5);
    Part.CFrame = CFrame.new(v26, v26 + Vector3.new(X2, 0, Z)) * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
end;

return u1;