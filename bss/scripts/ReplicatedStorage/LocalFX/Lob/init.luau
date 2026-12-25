-- Decompiled with Potassium's decompiler.

local v1 = {};
local RunService = game:GetService("RunService");
local Workspace = game:GetService("Workspace");
local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local LobPath = require(game.ReplicatedStorage.LobPath);
local BALL_DIAMETER = LobPath.BALL_DIAMETER;
local u2 = BALL_DIAMETER * 1.25;
local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
local CFrame_Angles_ret = CFrame.Angles(0, 0, 1.5707963267948966);
local u3 = {};
local u4 = nil;

local function easeOutQuad(p5) -- Line: 124
    return 1 - (1 - p5) * (1 - p5);
end;

local function easeOutElastic(p6) -- Line: 128
    return p6 == 0 and 0 or (p6 == 1 and 1 or math.pow(2, -10 * p6) * math.sin((p6 * 10 - 0.75) * 2.0943951023931953) + 1);
end;

local function easeInBack(p7) -- Line: 133
    return 2.70158 * p7 * p7 * p7 - 1.70158 * p7 * p7;
end;

local function easeInQuad(p8) -- Line: 140
    return p8 * p8;
end;

local function playSound(p9, p10) -- Line: 146
    -- upvalues: Debris (copy)
    local v11 = script:FindFirstChild(p9);

    if not (v11 and p10) then
        return;
    end;

    local v12 = v11:Clone();
    v12.Parent = p10;
    v12:Play();
    Debris:AddItem(v12, 8);
end;

local function destroyShadow(p13) -- Line: 156
    if not p13.Shadow then
        return;
    end;

    for _, v in ipairs(p13.Shadow) do
        v:Destroy();
    end;

    p13.Shadow = nil;
end;

local function stopSparkles(p14) -- Line: 165
    -- upvalues: Debris (copy)
    local SparkleHolder = p14.SparkleHolder;

    if not SparkleHolder then
        return;
    end;

    p14.SparkleHolder = nil;
    local v15 = 0.25;
    local Sparkles = p14.Sparkles;

    if Sparkles then
        Sparkles.Enabled = false;
        v15 = v15 + Sparkles.Lifetime.Max / math.max(Sparkles.TimeScale, 0.01);
    end;

    p14.Sparkles = nil;
    Debris:AddItem(SparkleHolder, v15);
end;

local function destroyLob(p16) -- Line: 187
    -- upvalues: Debris (copy)
    local SparkleHolder = p16.SparkleHolder;

    if SparkleHolder then
        p16.SparkleHolder = nil;
        local v17 = 0.25;
        local Sparkles = p16.Sparkles;

        if Sparkles then
            Sparkles.Enabled = false;
            v17 = v17 + Sparkles.Lifetime.Max / math.max(Sparkles.TimeScale, 0.01);
        end;

        p16.Sparkles = nil;
        Debris:AddItem(SparkleHolder, v17);
    end;

    if p16.Shadow then
        for _, v in ipairs(p16.Shadow) do
            v:Destroy();
        end;

        p16.Shadow = nil;
    end;

    if p16.Ball then
        p16.Ball:Destroy();
        p16.Ball = nil;
    end;
end;

local function setFade(p18, p19) -- Line: 197
    p18.Ball.Transparency = p19;

    for _, v in ipairs(p18.Decals) do
        v.Transparency = p19;
    end;

    if p19 > 0 and p18.Sparkles then
        p18.Sparkles.Enabled = false;
    end;
end;

local function drawShadow(p20, p21, p22) -- Line: 210
    -- upvalues: u2 (copy), CFrame_Angles_ret (copy)
    local Shadow = p20.Shadow;

    if not Shadow then
        return;
    end;

    local Flight = p20.Flight;
    local Radius = p20.Radius;
    local math_clamp_ret = math.clamp((p21.Y - Flight.TopY) / 18, 0, 1);
    local v23 = 1;
    local v24 = p22 + p20.FlownBefore;

    if p20.Bounced or v24 >= 0.4 then
        if Flight.TimeUp < p22 and p21.Y < Flight.TopY + Radius then
            v23 = math.clamp((p21.Y - (Flight.TopY - Radius)) / (2 * Radius), 0, 1);
        end;
    else
        v23 = math.clamp(v24 / 0.4, 0, 1);
    end;

    local v25 = u2 * p20.ShadowScale * (math_clamp_ret * -0.30000000000000004 + 1.1);
    local v26 = 1 - (1 - (math_clamp_ret * 0.12 + 0.7)) * v23;
    local v27 = #Shadow;

    for i, v in ipairs(Shadow) do
        local v28 = v27 <= 1 and 1 or 1 - 0.55 * ((i - 1) / (v27 - 1));
        v.Size = Vector3.new(0.05, v25 * v28, v25 * v28);
        v.CFrame = CFrame.new(p21.X, Flight.TopY + 0.15 + (i - 1) * 0.02, p21.Z) * CFrame_Angles_ret;
        v.Transparency = v26;
    end;
end;

local function drawLob(p29, p30) -- Line: 248
    -- upvalues: LobPath (copy), drawShadow (copy)
    local Flight = p29.Flight;
    local Ball = p29.Ball;
    local v31 = LobPath.PositionAt(Flight, p30);
    Ball.CFrame = CFrame.new(v31) * CFrame.Angles(0, p29.SpinOffset + p30 * p29.SpinSpeed, 0);

    if not p29.Grown then
        local v32 = p30 + p29.FlownBefore;

        if v32 < 0.35 then
            local v33 = v32 / 0.35;
            Ball.Size = p29.FullSize * (0.3 + 0.7 * (1 - (1 - v33) * (1 - v33)));
        else
            p29.Grown = true;
            Ball.Size = p29.FullSize;
        end;
    end;

    local SparkleHolder = p29.SparkleHolder;

    if SparkleHolder then
        SparkleHolder.CFrame = CFrame.new(v31);

        if SparkleHolder.Size ~= Ball.Size then
            SparkleHolder.Size = Ball.Size;
        end;
    end;

    local v34 = Flight.TopY + p29.Radius;

    if p29.GroundBounces <= 0 and (Flight.TimeUp < p30 and v31.Y < v34) then
        local v35 = (v34 - v31.Y) / math.max(v34 - (Flight.FloorY - LobPath.SINK_DEPTH), 0.1);
        local math_clamp_ret = math.clamp(v35, 0, 1);
        p29.Ball.Transparency = math_clamp_ret;

        for _, v in ipairs(p29.Decals) do
            v.Transparency = math_clamp_ret;
        end;

        if math_clamp_ret > 0 and p29.Sparkles then
            p29.Sparkles.Enabled = false;
        end;

        p29.Fading = true;
    elseif p29.Fading then
        p29.Fading = nil;
        p29.Ball.Transparency = 0;

        for _, v in ipairs(p29.Decals) do
            v.Transparency = 0;
        end;

        if p29.Sparkles then
            p29.Sparkles.Enabled = true;
        end;
    end;

    drawShadow(p29, v31, p30);
end;

local function turn(p36, p37) -- Line: 294
    -- upvalues: LobPath (copy)
    for i = 1, LobPath.MAX_TURNS_A_STEP do
        local Flight = p36.Flight;
        local v38, v39 = LobPath.NextTurn(Flight, p36.Radius, p36.Walls, p36.GroundBounces > 0);

        if not v38 or p37 - p36.StartTime < v39 then
            return;
        end;

        local v40, v41;

        if v38 == "Land" then
            local v42;
            v42, v40, v41 = LobPath.Rebound(Flight, p36.Radius);
            p36.GroundBounces = p36.GroundBounces - 1;
        else
            v40, v41 = LobPath.Reflect(Flight, v39, p36.Walls, p36.Radius);

            if p36.WallBounces then
                p36.WallBounces = p36.WallBounces - 1;

                if p36.WallBounces <= 0 then
                    p36.Walls = nil;
                end;
            end;
        end;

        p36.SpinOffset = p36.SpinOffset + v39 * p36.SpinSpeed;
        p36.FlownBefore = p36.FlownBefore + v39;
        p36.Flight = LobPath.MakeFrom(v40, v41, Flight.Gravity, Flight.FloorY, Flight.TopY);
        p36.StartTime = p36.StartTime + v39;
        local _ = i;
    end;
end;

local function step() -- Line: 335
    -- upvalues: Workspace (copy), u3 (copy), turn (copy), Debris (copy), drawLob (copy), u4 (ref)
    local ServerTimeNow = Workspace:GetServerTimeNow();

    for i, v in pairs(u3) do
        if not (not v.Walls and v.GroundBounces <= 0 or pcall(turn, v, ServerTimeNow)) then
            v.Walls = nil;
            v.GroundBounces = 0;
        end;

        local math_max_ret = math.max(ServerTimeNow - v.StartTime, 0);

        if v.Flight.TimeEnd + (v.MayBounce and 1 or 0) <= math_max_ret or not (v.Ball and v.Ball.Parent) then
            u3[i] = nil;
            local SparkleHolder = v.SparkleHolder;

            if SparkleHolder then
                v.SparkleHolder = nil;
                local v43 = 0.25;
                local Sparkles = v.Sparkles;

                if Sparkles then
                    Sparkles.Enabled = false;
                    v43 = v43 + Sparkles.Lifetime.Max / math.max(Sparkles.TimeScale, 0.01);
                end;

                v.Sparkles = nil;
                Debris:AddItem(SparkleHolder, v43);
            end;

            local v44;

            if v.Shadow then
                v44 = v;

                for _, v2 in ipairs(v.Shadow) do
                    v2:Destroy();
                end;

                v44.Shadow = nil;
            else
                v44 = v;
            end;

            if v44.Ball then
                v44.Ball:Destroy();
                v44.Ball = nil;
            end;
        else
            drawLob(v, math_max_ret);
        end;
    end;

    if next(u3) == nil and u4 then
        u4:Disconnect();
        u4 = nil;
    end;
end;

local function playCaught(u45, u46) -- Line: 366
    -- upvalues: Players (copy), Debris (copy), RunService (copy)
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character;
    end;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChild("HumanoidRootPart");
    end;

    if not LocalPlayer then
        u45:Destroy();

        return;
    end;

    local CatchSound = script:FindFirstChild("CatchSound");

    if CatchSound and LocalPlayer then
        local v47 = CatchSound:Clone();
        v47.Parent = LocalPlayer;
        v47:Play();
        Debris:AddItem(v47, 8);
    end;

    local Size = u45.Size;
    local u48 = Size * 1.5;
    local os_clock_ret = os.clock();
    local Position = u45.Position;
    local v49 = LocalPlayer.Position.Y + 3;

    if Position.Y < v49 then
        Position = Vector3.new(Position.X, v49, Position.Z);
    end;

    local Rotation = u45.CFrame.Rotation;
    local u50 = nil;
    u50 = RunService.RenderStepped:Connect(function() -- Line: 392
        -- upvalues: os_clock_ret (copy), u45 (copy), LocalPlayer (copy), u50 (ref), Size (copy), u48 (copy), Position (ref), Rotation (copy), u46 (copy)
        local v51 = (os.clock() - os_clock_ret) / 0.5;

        if v51 >= 1 or not (u45.Parent and LocalPlayer.Parent) then
            if u50 then
                u50:Disconnect();
            end;

            u45:Destroy();

            return;
        end;

        if v51 >= 0.4 then
            if v51 < 0.6 then
                u45.Size = u48;
                u45.CFrame = CFrame.new(Position) * Rotation;

                return;
            end;

            local v52 = (v51 - 0.6) / 0.4;

            if u46 then
                u45.Size = u48:Lerp(Vector3.new(0, 0, 0), 2.70158 * v52 * v52 * v52 - 1.70158 * v52 * v52);
                u45.CFrame = CFrame.new(Position:Lerp(LocalPlayer.Position, v52)) * Rotation;

                return;
            end;

            u45.Size = u48:Lerp(Vector3.new(0, 0, 0), v52 * v52);
            u45.CFrame = CFrame.new(Position) * Rotation;

            return;
        end;

        local v53 = v51 / 0.4;
        u45.Size = Size:Lerp(u48, v53 == 0 and 0 or (v53 == 1 and 1 or math.pow(2, -10 * v53) * math.sin((v53 * 10 - 0.75) * 2.0943951023931953) + 1));
        u45.CFrame = CFrame.new(Position) * Rotation;
    end);
end;

local function playTaken(p54) -- Line: 431
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy)
    local Ball = p54.Ball;
    local v55 = TweenService:Create(Ball, TweenInfo_new_ret, {
        Transparency = 1,
        Size = Vector3.new(0, 0, 0)
    });

    for _, v in ipairs(p54.Decals) do
        v.Transparency = 1;
    end;

    v55.Completed:Connect(function() -- Line: 443
        -- upvalues: Ball (copy)
        Ball:Destroy();
    end);
    v55:Play();
end;

local function onCaught(p56, p57) -- Line: 451
    -- upvalues: u3 (copy), Debris (copy), Players (copy), playCaught (copy), playTaken (copy)
    local v58 = u3[p56];

    if not v58 then
        return;
    end;

    u3[p56] = nil;

    if v58.Shadow then
        for _, v in ipairs(v58.Shadow) do
            v:Destroy();
        end;

        v58.Shadow = nil;
    end;

    local SparkleHolder = v58.SparkleHolder;

    if SparkleHolder then
        v58.SparkleHolder = nil;
        local v59 = 0.25;
        local Sparkles = v58.Sparkles;

        if Sparkles then
            Sparkles.Enabled = false;
            v59 = v59 + Sparkles.Lifetime.Max / math.max(Sparkles.TimeScale, 0.01);
        end;

        v58.Sparkles = nil;
        Debris:AddItem(SparkleHolder, v59);
    end;

    if not v58.Ball then
        return;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer and p57 == LocalPlayer.UserId then
        playCaught(v58.Ball, v58.IsItem);

        return;
    end;

    playTaken(v58);
end;

local function onBounce(p60) -- Line: 473
    -- upvalues: u3 (copy), Workspace (copy), LobPath (copy)
    local v61 = u3[p60.Bounce];

    if not v61 then
        return;
    end;

    if typeof(p60.Pos) ~= "Vector3" or (typeof(p60.Velocity) ~= "Vector3" or type(p60.Gravity) ~= "number") then
        return;
    end;

    local Flight = v61.Flight;
    local v62 = p60.StartTime or Workspace:GetServerTimeNow();
    local v63 = type(p60.FloorY) == "number" and p60.FloorY or Flight.FloorY;
    local v64 = type(p60.TopY) == "number" and p60.TopY or Flight.TopY;
    v61.SpinOffset = v61.SpinOffset + (v62 - v61.StartTime) * v61.SpinSpeed;
    v61.Flight = LobPath.MakeFrom(p60.Pos, p60.Velocity, p60.Gravity, v63, v64);
    v61.StartTime = v62;
    v61.Bounced = true;

    if type(p60.GroundBounces) == "number" and p60.GroundBounces >= 0 then
        v61.GroundBounces = math.floor(p60.GroundBounces);
    end;

    if type(p60.WallBounces) == "number" then
        v61.WallBounces = math.floor(p60.WallBounces);

        if v61.WallBounces <= 0 then
            v61.Walls = nil;
        end;
    end;

    if not v61.Grown then
        v61.Grown = true;

        if v61.Ball then
            v61.Ball.Size = v61.FullSize;
        end;
    end;
end;

local function wallsFrom(p65) -- Line: 518
    if type(p65) ~= "table" then
        return nil;
    end;

    for _, v in ipairs({ "MinX", "MaxX", "MinZ", "MaxZ" }) do
        if type(p65[v]) ~= "number" then
            return nil;
        end;
    end;

    return p65;
end;

function v1.Run(p66) -- Line: 532
    -- upvalues: RunService (copy), onCaught (copy), onBounce (copy), LobPath (copy), Workspace (copy), u3 (copy), Debris (copy), BALL_DIAMETER (copy), wallsFrom (copy), u4 (ref), step (copy)
    if type(p66) ~= "table" then
        return;
    end;

    if not RunService:IsClient() then
        return;
    end;

    if p66.Caught then
        onCaught(p66.Caught, p66.By);

        return;
    end;

    if p66.Bounce then
        onBounce(p66);

        return;
    end;

    if p66.ID == nil or (typeof(p66.Start) ~= "Vector3" or typeof(p66.Goal) ~= "Vector3") then
        return;
    end;

    local Ball = script:FindFirstChild("Ball");

    if not Ball then
        warn("Lob: Missing \'Ball\'");

        return;
    end;

    local v67 = LobPath.Make(p66.Start, p66.Goal, p66.FloorY or p66.Start.Y - 3, p66.TopY, p66.PeakHeight, p66.FlightTime);
    local v68 = p66.StartTime or Workspace:GetServerTimeNow();
    local v69 = (type(p66.GroundBounces) ~= "number" or p66.GroundBounces < 1) and 0 or math.floor(p66.GroundBounces);

    if v69 <= 0 and Workspace:GetServerTimeNow() - v68 >= v67.TimeEnd then
        return;
    end;

    local v70 = u3[p66.ID];

    if v70 then
        local SparkleHolder = v70.SparkleHolder;

        if SparkleHolder then
            v70.SparkleHolder = nil;
            local v71 = 0.25;
            local Sparkles = v70.Sparkles;

            if Sparkles then
                Sparkles.Enabled = false;
                v71 = v71 + Sparkles.Lifetime.Max / math.max(Sparkles.TimeScale, 0.01);
            end;

            v70.Sparkles = nil;
            Debris:AddItem(SparkleHolder, v71);
        end;

        if v70.Shadow then
            for _, v in ipairs(v70.Shadow) do
                v:Destroy();
            end;

            v70.Shadow = nil;
        end;

        if v70.Ball then
            v70.Ball:Destroy();
            v70.Ball = nil;
        end;
    end;

    local v72 = Workspace:FindFirstChild("Particles") or Workspace;
    local v73 = BALL_DIAMETER;

    if type(p66.Size) == "number" and p66.Size > 0 then
        v73 = p66.Size;
    end;

    local Vector3_new_ret = Vector3.new(v73, v73, v73);
    local u74 = Ball:Clone();
    u74.Anchored = true;
    u74.CanCollide = false;
    u74.Size = Vector3_new_ret * 0.3;
    u74.CFrame = CFrame.new(p66.Start);

    if p66.Color then
        u74.Color = p66.Color;
    end;

    if p66.Glow then
        u74.Material = Enum.Material.Neon;
    end;

    local v75 = {};

    for _, v in ipairs({ "FrontDecal", "BackDecal" }) do
        local v76 = u74:FindFirstChild(v);

        if v76 then
            if p66.Icon then
                v76.Texture = p66.Icon;
            end;

            if p66.IconColor then
                v76.Color3 = p66.IconColor;
            end;

            table.insert(v75, v76);
        end;
    end;

    local v77, v78;

    if p66.Sparkles and script:FindFirstChild("Sparkles") then
        v77 = Instance.new("Part");
        v77.Name = "LobSparkles";
        v77.Anchored = true;
        v77.CanCollide = false;
        v77.CanQuery = false;
        v77.CanTouch = false;
        v77.CastShadow = false;
        v77.Transparency = 1;
        v77.Size = u74.Size;
        v77.CFrame = u74.CFrame;
        v78 = script.Sparkles:Clone();
        v78.Parent = v77;
    else
        v77 = nil;
        v78 = nil;
    end;

    if p66.Rainbow then
        pcall(function() -- Line: 618
            -- upvalues: u74 (copy)
            require(game.ReplicatedStorage.RainbowPartAnimator).AddPart(u74);
        end);
    end;

    u74.Parent = v72;

    if v77 then
        v77.Parent = v72;
    end;

    local ThrowSound = script:FindFirstChild("ThrowSound");

    if ThrowSound and u74 then
        local v79 = ThrowSound:Clone();
        v79.Parent = u74;
        v79:Play();
        Debris:AddItem(v79, 8);
    end;

    local ShadowDisc = script:FindFirstChild("ShadowDisc");
    local v80;

    if ShadowDisc then
        v80 = {};
        local v81 = ShadowDisc:Clone();
        v81.Anchored = true;
        v81.CanCollide = false;
        v81.Transparency = 1;
        v81.Parent = v72;
        v80[1] = v81;
        local v82 = ShadowDisc:Clone();
        v82.Anchored = true;
        v82.CanCollide = false;
        v82.Transparency = 1;
        v82.Parent = v72;
        v80[2] = v82;
        local v83 = ShadowDisc:Clone();
        v83.Anchored = true;
        v83.CanCollide = false;
        v83.Transparency = 1;
        v83.Parent = v72;
        v80[3] = v83;
    else
        v80 = nil;
    end;

    local ID = p66.ID;
    local v84 = {
        Grown = false,
        FlownBefore = 0,
        ID = p66.ID,
        Ball = u74,
        Decals = v75,
        Sparkles = v78,
        SparkleHolder = v77,
        Shadow = v80,
        Flight = v67,
        StartTime = v68,
        FullSize = Vector3_new_ret,
        Radius = v73 * 0.5,
        ShadowScale = v73 / BALL_DIAMETER,
        SpinOffset = math.random() * 3.141592653589793 * 2,
        SpinSpeed = 6.283185307179586 * (type(p66.SpinSpeed) == "number" and p66.SpinSpeed >= 0 and p66.SpinSpeed or LobPath.SPIN_SPEED),
        IsItem = p66.Item and true or false,
        GroundBounces = v69,
        Walls = wallsFrom(p66.Walls)
    };
    local v85;

    if type(p66.WallBounces) == "number" and p66.WallBounces >= 1 then
        v85 = math.floor(p66.WallBounces) or nil;
    else
        v85 = nil;
    end;

    v84.WallBounces = v85;
    v84.MayBounce = p66.MayBounce and true or false;
    u3[ID] = v84;

    if not u4 then
        u4 = RunService.RenderStepped:Connect(step);
    end;
end;

return v1;