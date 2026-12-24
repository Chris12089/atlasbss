-- Decompiled with Potassium's decompiler.

local v1 = {};
local RunService = game:GetService("RunService");
local u2 = {
    Rare = {
        Brightest = 0.6,
        Width = 0.09,
        Every = 14
    },
    Epic = {
        Brightest = 0.5,
        Width = 0.11,
        Every = 10
    },
    Legendary = {
        Brightest = 0.42,
        Width = 0.13,
        Every = 7
    },
    Mythic = {
        Brightest = 0.2,
        Width = 0.18,
        Every = 3.5
    },
    Event = {
        Brightest = 0.2,
        Width = 0.18,
        Every = 3.5
    }
};
local u3 = {
    Mythic = true,
    Event = true
};
local u4 = {
    RainbowAmount = 0.13,
    RainbowSpeed = 0.07,
    PulseStrength = 0.2,
    PulseSpeed = 0.5
};
local Color3_new_ret = Color3.new(1, 1, 1);
local u5 = nil;
pcall(function() -- Line: 80
    -- upvalues: u5 (ref)
    u5 = require(game.ReplicatedStorage.HiveComboTuning);
end);
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = nil;
local u10 = nil;
local u11 = false;
local u12 = nil;
local u13 = nil;
local u14 = 0;
local u15 = nil;

local function tuned(p16) -- Line: 96
    -- upvalues: u5 (ref), u4 (copy)
    if u5 then
        local success, result = pcall(u5.Get, p16);

        if success and type(result) == "number" then
            return result;
        end;
    end;

    return u4[p16];
end;

local function paint(p17) -- Line: 110
    -- upvalues: u10 (ref), u6 (ref), u14 (ref), u5 (ref), u4 (copy)
    if not (u10 and u6) then
        return;
    end;

    u14 = p17;
    local BackgroundColor3 = u6.BackgroundColor3;
    local v18;

    if u5 then
        local v19;
        v19, v18 = pcall(u5.Get, "RainbowAmount");

        if not v19 or type(v18) ~= "number" then
            v18 = u4.RainbowAmount;
        end;
    else
        v18 = u4.RainbowAmount;
    end;

    local v20;

    if u5 then
        local v21;
        v21, v20 = pcall(u5.Get, "RainbowSpeed");

        if not v21 or type(v20) ~= "number" then
            v20 = u4.RainbowSpeed;
        end;
    else
        v20 = u4.RainbowSpeed;
    end;

    local v22;

    if u5 then
        local v23;
        v23, v22 = pcall(u5.Get, "PulseStrength");

        if not v23 or type(v22) ~= "number" then
            v22 = u4.PulseStrength;
        end;
    else
        v22 = u4.PulseStrength;
    end;

    local v24;

    if u5 then
        local v25;
        v25, v24 = pcall(u5.Get, "PulseSpeed");

        if not v25 or type(v24) ~= "number" then
            v24 = u4.PulseSpeed;
        end;
    else
        v24 = u4.PulseSpeed;
    end;

    local v26 = {};

    for i = 1, 9 do
        local v27 = (i - 1) / 8;
        local v28 = BackgroundColor3:Lerp(Color3.fromHSV((v27 * 1 - p17 * v20) % 1, 0.8, 1), v18);
        local v29 = 1 - v22 * (math.sin(6.283185307179586 * (v27 * 1 - p17 * v24)) * 0.5 + 0.5);
        v26[i] = ColorSequenceKeypoint.new(v27, Color3.new(v28.R * v29, v28.G * v29, v28.B * v29));
        local _ = i;
    end;

    u10.Colors.Color = ColorSequence.new(v26);
    u10.Edge.BackgroundColor3 = u6.BorderColor3;
end;

local function takeAway() -- Line: 144
    -- upvalues: u9 (ref), u10 (ref), u13 (ref), u6 (ref), u7 (ref)
    if u9 then
        u9.Piece:Destroy();
        u9 = nil;
    end;

    if u10 then
        u10.Edge:Destroy();
        u10.Fill:Destroy();
        u10 = nil;
    end;

    u13 = nil;

    if u6 and u7 then
        u6.BackgroundTransparency = u7.Transparency;
        u6.BorderSizePixel = u7.Border;
        u6.ZIndex = u7.ZIndex;
    end;
end;

local function makeFor(p30) -- Line: 170
    -- upvalues: takeAway (copy), u6 (ref), u7 (ref), u2 (copy), Color3_new_ret (copy), u9 (ref), u3 (copy), u10 (ref), paint (copy)
    takeAway();

    if not (u6 and u7) then
        return;
    end;

    local v31 = u2[p30];

    if v31 then
        local math_clamp_ret = math.clamp(v31.Width / 2, 0.01, 0.49);
        local Frame = Instance.new("Frame");
        Frame.Name = "Glimmer";
        Frame.BackgroundColor3 = Color3_new_ret;
        Frame.BorderSizePixel = 0;
        Frame.Size = UDim2.fromScale(1, 1);
        Frame.Visible = false;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = 20;
        UIGradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.5 - math_clamp_ret, 1),
            NumberSequenceKeypoint.new(0.5, v31.Brightest),
            NumberSequenceKeypoint.new(math_clamp_ret + 0.5, 1),
            NumberSequenceKeypoint.new(1, 1)
        });
        UIGradient.Parent = Frame;
        Frame.Parent = u6;
        u9 = {
            Piece = Frame,
            Gradient = UIGradient,
            Reach = math_clamp_ret + 0.5 + 0.03,
            Every = v31.Every
        };
    end;

    if u3[p30] then
        local Border = u7.Border;
        local AnchorPoint = u6.AnchorPoint;
        local Frame = Instance.new("Frame");
        Frame.Name = "RarityEdge";
        Frame.BackgroundColor3 = u6.BorderColor3;
        Frame.BorderSizePixel = 0;
        Frame.AnchorPoint = AnchorPoint;
        Frame.Position = u6.Position + UDim2.fromOffset(Border * (2 * AnchorPoint.X - 1), Border * (2 * AnchorPoint.Y - 1));
        Frame.Size = u6.Size + UDim2.fromOffset(Border * 2, Border * 2);
        Frame.ZIndex = u7.ZIndex;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "RarityFill";
        Frame2.BackgroundColor3 = Color3_new_ret;
        Frame2.BorderSizePixel = 0;
        Frame2.AnchorPoint = AnchorPoint;
        Frame2.Position = u6.Position;
        Frame2.Size = u6.Size;
        Frame2.ZIndex = u7.ZIndex + 1;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Name = "Colors";
        UIGradient.Parent = Frame2;
        u10 = {
            Edge = Frame,
            Fill = Frame2,
            Colors = UIGradient
        };
        paint(os.clock());
        u6.BackgroundTransparency = 1;
        u6.BorderSizePixel = 0;
        u6.ZIndex = u7.ZIndex + 2;
        Frame.Parent = u6.Parent;
        Frame2.Parent = u6.Parent;
    end;
end;

local function useBar(p32) -- Line: 254
    -- upvalues: u6 (ref), takeAway (copy), u7 (ref), u8 (ref)
    if p32 == u6 then
        return;
    end;

    takeAway();
    u6 = p32;
    u7 = nil;
    u8 = nil;

    if not (p32 and p32:IsA("GuiObject")) then
        u6 = nil;

        return;
    end;

    local Glimmer = p32:FindFirstChild("Glimmer");

    if Glimmer then
        Glimmer:Destroy();
    end;

    if p32.Parent then
        for _, v in ipairs({ "RarityEdge", "RarityFill" }) do
            local v33 = p32.Parent:FindFirstChild(v);

            if v33 then
                v33:Destroy();
            end;
        end;
    end;

    u7 = {
        Transparency = p32.BackgroundTransparency,
        Border = p32.BorderSizePixel,
        ZIndex = p32.ZIndex
    };
end;

local function step() -- Line: 287
    -- upvalues: u11 (ref), u6 (ref), u9 (ref), u13 (ref), u12 (ref), u10 (ref), u14 (ref), paint (copy)
    if not (u11 and (u6 and u6.Parent)) then
        return;
    end;

    local os_clock_ret = os.clock();

    if u9 then
        if u13 then
            local v34 = (os_clock_ret - u13) / 0.6;

            if v34 >= 1 then
                u13 = nil;
                u9.Piece.Visible = false;
            else
                u9.Gradient.Offset = Vector2.new(u9.Reach * (2 * v34 - 1), 0);
            end;
        elseif u12 and u12 <= os_clock_ret then
            u13 = os_clock_ret;
            u12 = os_clock_ret + u9.Every;
            u9.Gradient.Offset = Vector2.new(-u9.Reach, 0);
            u9.Piece.Visible = true;
        end;
    end;

    if u10 and os_clock_ret - u14 >= 0.05 then
        paint(os_clock_ret);
    end;
end;

function v1.Init(p35) -- Line: 330
    -- upvalues: useBar (copy)
    if p35 then
        p35 = p35:FindFirstChild("DescBackground");
    end;

    if p35 then
        p35 = p35:FindFirstChild("ColorAndRarity");
    end;

    useBar(p35);
end;

function v1.Update(p36, p37, p38) -- Line: 342
    -- upvalues: useBar (copy), u6 (ref), u8 (ref), makeFor (copy), u12 (ref), u10 (ref), paint (copy)
    useBar(p36);

    if not u6 then
        return;
    end;

    local v39 = tostring(p37) .. "|" .. tostring(p38);

    if v39 ~= u8 then
        u8 = v39;
        makeFor(p37);
        u12 = os.clock() + 0.5;
    end;

    if u10 then
        paint(os.clock());
    end;
end;

function v1.BoxOpened() -- Line: 369
    -- upvalues: u11 (ref), u12 (ref), u15 (ref), RunService (copy), step (copy)
    u11 = true;
    u12 = os.clock() + 0.5;

    if not u15 then
        u15 = RunService.Heartbeat:Connect(function() -- Line: 377
            -- upvalues: step (ref), u15 (ref)
            local success, result = pcall(step);

            if not success then
                warn("BeeInspectorRarity could not move the rarity bar\'s colors: " .. tostring(result));

                if u15 then
                    u15:Disconnect();
                    u15 = nil;
                end;
            end;
        end);
    end;
end;

function v1.BoxClosed() -- Line: 392
    -- upvalues: u11 (ref), u15 (ref), u13 (ref), u9 (ref)
    u11 = false;

    if u15 then
        u15:Disconnect();
        u15 = nil;
    end;

    u13 = nil;

    if u9 then
        u9.Piece.Visible = false;
    end;
end;

return v1;