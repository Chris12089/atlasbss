-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local Color3_fromRGB_ret = Color3.fromRGB(242, 129, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(33, 255, 171);
local u2 = {};

function u1.new(p3) -- Line: 32
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u1 (copy), u2 (copy)
    local Pos = p3.Pos;
    local Dir = p3.Dir;
    local Rect = p3.Rect;
    local math_clamp_ret = math.clamp(p3.Stacks / 1000, 0, 1);
    local v4 = (Vector3.new(4, 4, 4)):Lerp(Vector3.new(12, 12, 12), math_clamp_ret);
    local u5 = v4.X * 0.5;
    local v6 = Pos.Y + u5;
    local v7 = script.Ball:Clone();
    v7.Size = v4;
    v7.Position = Vector3.new(Pos.X, v6, Pos.Z);
    v7.Parent = workspace.Camera;
    local v8 = v7.Size * 0.2;
    local v9 = {};
    local v10 = {};

    for i = 1, 3 do
        local v11 = v7:Clone();
        v11.GuiAttach:Destroy();
        local v12 = i * 0.3333333333333333;
        v11.Color = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, v12);
        v11.Size = v7.Size:Lerp(v8, (math.pow(v12, 0.85)));
        v11.Parent = workspace.Camera;
        v11.Transparency = v12 * 0.5;
        v9[v11] = v11.Transparency;
        table.insert(v10, v11);
        local _ = i;
    end;

    local math_pow_ret = math.pow(math_clamp_ret, 1.5);
    local u13 = math_pow_ret * 70 + 50;
    local u14 = math_pow_ret * 9 + 1;
    local v15 = {
        Active = true,
        WallHits = 0,
        ID = p3.ID,
        Part = v7,
        Size = v4,
        Radius = u5,
        Y = v6,
        Trail = v10,
        PowerPercent = math_clamp_ret,
        Dur = u14,
        Vel = u13,
        PartTrans = v9
    };
    setmetatable(v15, u1);
    u2[v15.ID] = v15;
    local Geom2D = require(game.ReplicatedStorage.Utils.Geom2D);
    local u16 = Rect[1];
    local u17 = Rect[2];
    local u18 = Rect[3];
    local u19 = Rect[4];

    local function posToNormal(p20) -- Line: 110
        -- upvalues: u16 (copy), u18 (copy), u17 (copy), u19 (copy)
        local X = p20.X;
        local Y = p20.Y;
        local v21 = math.abs(X - u16) <= 0.001 and 1 or (math.abs(X - u18) <= 0.001 and -1 or 0);
        local v22 = math.abs(Y - u17) <= 0.001 and 1 or (math.abs(Y - u19) <= 0.001 and -1 or 0);

        if v21 == 0 or v22 == 0 then
            return Vector2.new(v21, v22);
        end;

        return Vector2.new(v21 * 0.707106769, v22 * 0.707106769);
    end;

    local u23 = 1 / u13;
    local u24 = 0;
    local Vector2_new_ret = Vector2.new(Pos.X, Pos.Z);
    local u25 = Dir;
    local u26 = {
        { 0, Vector2_new_ret, Dir }
    };
    local u27 = true;

    local function findNextKeypoint() -- Line: 154
        -- upvalues: Vector2_new_ret (ref), u25 (ref), Geom2D (copy), u16 (copy), u17 (copy), u18 (copy), u19 (copy), u27 (ref), u23 (copy), u24 (ref), u14 (copy), u13 (copy), u5 (copy), posToNormal (copy), u26 (copy)
        local v28 = Vector2_new_ret;
        local v29, _, v30 = Geom2D.LineSecRectIntersection(v28, Vector2_new_ret + u25 * 999999999, u16, u17, u18, u19);

        if not v29 then
            u27 = false;

            return true;
        end;

        local Vector2_new_ret2 = Vector2.new(math.clamp(v29.X, u16, u18), (math.clamp(v29.Y, u17, u19)));
        local v31 = u24 + math.sqrt(v30) * u23;
        local v32, v33;

        if u14 <= v31 then
            v32 = v28 + u25 * u13 * (u14 - u24);
            v33 = true;
            u24 = u14;
        else
            v33 = false;
            u24 = v31;
            v32 = Vector2_new_ret2 - u25 * u5;
            local v34 = posToNormal(Vector2_new_ret2);
            u25 = u25 - 2 * u25:Dot(v34) * v34;
        end;

        Vector2_new_ret = v32;
        table.insert(u26, { u24, v32, u25 });

        return v33;
    end;

    while not findNextKeypoint() do

    end;

    v15.Keypoints = u26;

    if u27 then
        for i = 2, #u26 do
            local v35 = u26[i - 1];
            local v36 = u26[i];
            table.insert(v36, 1 / (v36[1] - v35[1]));
            table.insert(v36, v36[2] - v35[2]);
            local _ = i;
        end;

        return v15;
    end;

    v15.Part:Destroy();

    return nil;
end;

function u1.Animate(u37) -- Line: 266
    -- upvalues: u2 (copy)
    local NumberTween = require(game.ReplicatedStorage.NumberTween);
    local Keypoints = u37.Keypoints;
    local u38 = 1;
    local u39 = 1;
    local Part = u37.Part;
    local PowerPercent = u37.PowerPercent;
    local SoundLaunch = Part.SoundLaunch;
    SoundLaunch.Volume = 0.5 + 1.5 * PowerPercent;
    SoundLaunch.PlaybackSpeed = 0.95 * (1.1 - 0.2 * PowerPercent) + math.random() * 0.1;
    SoundLaunch:Play();
    local u40 = u37.Dur - 1;
    local TextLabel = Part.GuiAttach.Gui.TextLabel;
    local SoundTools = require(game.ReplicatedStorage.SoundTools);
    local os_clock_ret = os.clock();
    NumberTween.new({
        Start = 0,
        Goal = u37.Dur,
        Dur = u37.Dur,

        OnUpdate = function(p41) -- Line: 297, Name: OnUpdate
            -- upvalues: u40 (copy), Part (copy), TextLabel (copy), u37 (copy), Keypoints (copy), u39 (ref), u38 (ref), SoundTools (copy), os_clock_ret (ref)
            if u40 < p41 then
                local math_clamp_ret = math.clamp((p41 - u40) * 1, 0, 1);
                local v42 = math_clamp_ret * math_clamp_ret;
                Part.Transparency = v42;
                TextLabel.TextTransparency = v42;
                TextLabel.TextStrokeTransparency = v42;

                for _, v in ipairs(u37.Trail) do
                    v.Transparency = u37.PartTrans[v] + (1 - u37.PartTrans[v] * v42);
                end;
            end;

            local v43 = Keypoints[u39];
            local v44 = Keypoints[math.min(u39 + 1, #Keypoints)];
            local v45;

            while true do
                if v44[1] >= p41 then
                    v45 = v44;
                    v44 = v43;
                    break;
                end;

                u39 = u39 + 1;
                local v46 = u37;
                v46.WallHits = v46.WallHits + 1;
                v45 = Keypoints[math.min(u39 + 1, #Keypoints)];

                if v44 == v45 then
                    break;
                end;

                v43 = v44;
                v44 = v45;
            end;

            if u39 ~= u38 then
                u38 = u39;
                local v47 = script.BounceSound:Clone();
                v47.PlaybackSpeed = (u39 - 1) * 0.09090909090909091 + 1;
                SoundTools.Play(v47, Part.Position);
            end;

            if v44 == v45 then
                local v48 = v45[2];
                Part.CFrame = CFrame.new((Vector3.new(v48.X, u37.Y, v48.Y)));

                return;
            end;

            local _ = v45[1] - v44[1];
            local v49 = v44[2] + v45[5] * ((p41 - v44[1]) * v45[4]);
            Part.CFrame = CFrame.new((Vector3.new(v49.X, u37.Y, v49.Y)));

            if u37.Trail then
                local os_clock_ret2 = os.clock();
                local v50 = os_clock_ret2 - os_clock_ret;
                local v51 = v50 > 0.08 and 1 or math.min(1, v50 * 12.5);
                os_clock_ret = os_clock_ret2;
                local v52 = Part;

                for _, v in ipairs(u37.Trail) do
                    local v53 = v.Position:Lerp(v52.Position, v51);
                    v.CFrame = CFrame.new(v53);
                    v52 = v;
                end;
            end;
        end,

        OnComplete = function() -- Line: 376, Name: OnComplete
            -- upvalues: u37 (copy), Part (copy), u2 (ref)
            u37.Active = nil;
            Part:Destroy();

            if u37.Trail then
                for _, v in ipairs(u37.Trail) do
                    v:Destroy();
                end;
            end;

            u2[u37.ID] = nil;
        end
    }):Play();
end;

function u1.GetPos(p54) -- Line: 392
    return p54.Part.Position;
end;

function u1.IsActive(p55) -- Line: 396
    return p55.Active;
end;

local Size = script.Ball.GuiAttach.Gui.TextLabel.Size;

function u1.UpdateCombo(p56, p57) -- Line: 403
    -- upvalues: u2 (copy), Size (copy)
    local v58 = u2[p56];

    if not (v58 and v58.Active) then
        return;
    end;

    local GuiAttach = v58.Part:FindFirstChild("GuiAttach");

    if not GuiAttach then
        return;
    end;

    local ComboSound = v58.Part.ComboSound;
    local v59 = p57 - 1;
    ComboSound.PlaybackSpeed = math.min(3, 0.6 + v59 * 0.5);
    ComboSound.Volume = math.min(0.5, 0.2 * v59) + 0.5;
    ComboSound:Play();
    local v60 = require(game.ReplicatedStorage.Utils.DecimalShorten)(p57);
    local TextLabel = GuiAttach.Gui.TextLabel;
    TextLabel.Text = "x" .. v60;
    TextLabel.Size = UDim2.new(0.2, 0, 0.2, 0);
    TextLabel:TweenSize(Size, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true);
end;

return u1;