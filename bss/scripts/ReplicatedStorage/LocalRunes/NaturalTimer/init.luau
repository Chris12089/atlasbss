-- Decompiled with Potassium's decompiler.

local v1 = {};
local Config = require(script:WaitForChild("Config"));
v1.Config = Config;
local u2 = {};
local u3 = nil;
local u4 = false;

local function getFolder() -- Line: 45
    -- upvalues: u3 (ref)
    if u3 and u3.Parent then
        return u3;
    end;

    u3 = workspace:FindFirstChild("PlayerRuneTimers");

    if not u3 then
        u3 = Instance.new("Folder");
        u3.Name = "PlayerRuneTimers";
        u3.Parent = workspace;
    end;

    return u3;
end;

local function spotOver(p5) -- Line: 57
    -- upvalues: Config (copy)
    local BoundingBox, v6 = p5:GetBoundingBox();
    local v7 = (math.abs(BoundingBox.RightVector.Y) * v6.X + math.abs(BoundingBox.UpVector.Y) * v6.Y + math.abs(BoundingBox.LookVector.Y) * v6.Z) / 2;

    return Vector3.new(BoundingBox.Position.X, BoundingBox.Position.Y + v7 + Config.HEIGHT, BoundingBox.Position.Z);
end;

local function take(p8) -- Line: 65
    -- upvalues: u2 (copy)
    local v9 = u2[p8];
    u2[p8] = nil;

    if v9 and v9.Spot then
        v9.Spot:Destroy();
    end;
end;

local function make(p10, p11) -- Line: 74
    -- upvalues: u4 (ref), spotOver (copy), Config (copy), u3 (ref), u2 (copy)
    local TimerGui = game:GetService("ReplicatedStorage"):FindFirstChild("TimerGui");

    if not (TimerGui and (TimerGui:IsA("BillboardGui") and TimerGui:FindFirstChild("TimerLabel"))) then
        if not u4 then
            u4 = true;
            warn("Runes: ReplicatedStorage.TimerGui (the monsters\' timer) is not as expected: no countdown is drawn over a Natural Rune");
        end;

        return nil;
    end;

    local Part = Instance.new("Part");
    Part.Name = "Rune" .. tostring(p10);
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Position = spotOver(p11);
    local v12 = TimerGui:Clone();
    v12.Name = "Countdown";

    if typeof(Config.SIZE) == "UDim2" then
        v12.Size = Config.SIZE;
    end;

    if type(Config.MAX_DISTANCE) == "number" then
        v12.MaxDistance = Config.MAX_DISTANCE;
    end;

    local v13 = tonumber(Config.TOWARD_CAMERA) or 0;
    v12.StudsOffset = Vector3.new(0, 0, v13);
    v12.Adornee = Part;
    v12.Enabled = true;
    v12.Parent = Part;
    local TimerLabel = v12.TimerLabel;
    TimerLabel.Visible = true;
    local v14;

    if u3 and u3.Parent then
        v14 = u3;
    else
        u3 = workspace:FindFirstChild("PlayerRuneTimers");

        if not u3 then
            u3 = Instance.new("Folder");
            u3.Name = "PlayerRuneTimers";
            u3.Parent = workspace;
        end;

        v14 = u3;
    end;

    Part.Parent = v14;
    local v15 = {
        Spot = Part,
        Label = TimerLabel,
        Model = p11
    };
    u2[p10] = v15;

    return v15;
end;

function v1.Update(p16) -- Line: 117
    -- upvalues: Config (copy), u2 (copy), make (copy), spotOver (copy)
    local v17 = {};

    if Config.ENABLED and type(p16) == "table" then
        local v18 = require(game.ReplicatedStorage.OsTime)();
        local TimeString = require(game.ReplicatedStorage.TimeString);

        for i, v in pairs(p16) do
            local Entry = v.Entry;
            local v19;

            if type(Entry) == "table" then
                v19 = Entry.Ends;
            else
                v19 = nil;
            end;

            local Model = v.Model;

            if type(v19) == "number" and (Model and (Model.Parent and v.Sunk ~= true)) then
                local math_ceil_ret = math.ceil(v19 - v18);

                if math_ceil_ret > 0 then
                    local v20 = u2[i];

                    if v20 and not v20.Spot.Parent then
                        local v21 = u2[i];
                        u2[i] = nil;

                        if v21 and v21.Spot then
                            v21.Spot:Destroy();
                            v20 = nil;
                        else
                            v20 = nil;
                        end;
                    end;

                    if v20 then
                        if v20.Model ~= Model then
                            v20.Model = Model;
                            v20.Spot.Position = spotOver(Model);
                        end;
                    else
                        v20 = make(i, Model);
                    end;

                    if v20 then
                        v17[i] = true;
                        v20.Label.Text = string.format(Config.TEXT, TimeString(math_ceil_ret));
                    end;
                end;
            end;
        end;
    end;

    for i in pairs(u2) do
        if not v17[i] then
            local v22 = u2[i];
            u2[i] = nil;

            if v22 and v22.Spot then
                v22.Spot:Destroy();
            end;
        end;
    end;
end;

return v1;