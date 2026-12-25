-- Decompiled with Potassium's decompiler.

local Color3_fromRGB_ret = Color3.fromRGB(242, 129, 255);
local u1 = {};
require(game.ReplicatedStorage.ParticleTools);
local TweenService = game:GetService("TweenService");
local Easing = require(game.ReplicatedStorage.Utils.Easing);

local function elasticEaseOut(p2) -- Line: 26
    -- upvalues: Easing (copy)
    return Easing.inElastic();
end;

local u3 = {};
local u4 = {};
local u5 = {};

local function destroyBubble(p6) -- Line: 57
    -- upvalues: u3 (copy)
    local v7 = u3[p6];

    if not v7 then
        return;
    end;

    v7.Part:Destroy();
    u3[p6] = nil;
end;

local function spawnBubble(u8, p9) -- Line: 68
    -- upvalues: TweenService (copy), u3 (copy), u1 (copy)
    local Pos = p9.Pos;
    local v10 = p9.Radius or 8;
    local v11 = p9.Dur or 4;
    local v12 = script.Bubble:Clone();
    v12.Position = Pos;
    v12.Size = Vector3.new(0.5, 0.5, 0.5);
    local v13 = {
        ID = u8,
        Pos = Pos,
        SetId = p9.SetId,
        Dur = v11,
        Radius = v10,
        Part = v12
    };
    v12.Parent = game.Workspace.Particles;
    TweenService:Create(v12, TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
        Size = Vector3.new(v10 * 2, v10 * 2, v10 * 2)
    }):Play();
    local v14 = TweenService:Create(v12, TweenInfo.new(v11, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Transparency = 0.8
    });
    v14.Completed:Connect(function() -- Line: 104
        -- upvalues: u8 (copy), u3 (ref)
        local v15 = u8;
        local v16 = u3[v15];

        if not v16 then
            return;
        end;

        v16.Part:Destroy();
        u3[v15] = nil;
    end);
    v14:Play();
    u3[u8] = v13;

    if p9.Gold then
        u1.MakeGold(v13.ID);
    end;

    return v13;
end;

local function popBubble(p17) -- Line: 124
    -- upvalues: u3 (copy), u5 (copy), u4 (copy)
    local u18 = u3[p17];

    if not u18 then
        return;
    end;

    local SetId = u18.SetId;
    local v19;

    if SetId then
        v19 = (u5[SetId] or 0) + 1;
        u5[SetId] = v19;

        if not u4[SetId] then
            u4[SetId] = time();
            task.spawn(function() -- Line: 145
                -- upvalues: u18 (copy), u5 (ref), SetId (copy), u4 (ref)
                task.wait(u18.Dur or 10);
                u5[SetId] = nil;
                u4[SetId] = nil;
            end);
        end;
    else
        v19 = math.random(3);
    end;

    local v20 = script.PopSound:Clone();
    v20.PlaybackSpeed = (v19 - 1) * 0.25 + 1;
    v20.TimePosition = 0.8;
    require(game.ReplicatedStorage.SoundTools).Play(v20, u18.Pos);
    require(script.Parent).ClientRun("OrbExplode", {
        Dur = 0.5,
        Pos = u18.Pos,
        Radius = u18.Radius * 1.5,
        Color = u18.Part.Color
    });
    local v21 = u3[p17];

    if not v21 then
        return;
    end;

    v21.Part:Destroy();
    u3[p17] = nil;
end;

local function makeGold(p22) -- Line: 202
    -- upvalues: u3 (copy), Color3_fromRGB_ret (copy)
    local v23 = u3[p22];

    if not v23 then
        return;
    end;

    if v23.Gold then
        return;
    end;

    require(script.Parent).ClientRun("SpotlightBeam", {
        Height = 9,
        Reverse = true,
        Dur = 0.25,
        Pos = v23.Pos,
        Radius = v23.Radius * 0.75,
        Color = Color3.fromRGB(147, 122, 49)
    });
    v23.Gold = true;
    v23.Part.Color = script.GoldBubble.Color;

    if v23.Pink then
        v23.Part.Color = Color3_fromRGB_ret;
    end;

    v23.Part.Reflectance = script.GoldBubble.Reflectance;
    script.GoldBubble.Sparkles:Clone().Parent = v23.Part;
end;

u1.MakeGold = makeGold;

local function makePink(p24) -- Line: 241
    -- upvalues: u3 (copy), Color3_fromRGB_ret (copy)
    local v25 = u3[p24];

    if not v25 then
        return;
    end;

    local _ = v25.Gold;
    v25.Pink = true;
    v25.Part.Color = Color3_fromRGB_ret;
end;

local function makeUnpink(p26) -- Line: 253
    -- upvalues: u3 (copy)
    local v27 = u3[p26];

    if not v27 then
        return;
    end;

    local _ = v27.Gold;
    v27.Pink = nil;
    v27.Part.Color = v27.Gold and script.GoldBubble.Color or script.Bubble.Color;
end;

return function(p28) -- Line: 266, Name: run
    -- upvalues: spawnBubble (copy), popBubble (copy), makeGold (copy), u3 (copy), Color3_fromRGB_ret (copy)
    local ID = p28.ID;
    local v29 = p28.Action or "Spawn";

    if v29 == "Spawn" then
        spawnBubble(ID, p28);

        return;
    end;

    if v29 == "Pop" then
        popBubble(ID);

        return;
    end;

    if v29 == "TurnGold" then
        makeGold(ID);

        return;
    end;

    if v29 ~= "Pink" then
        if v29 == "Unpink" then
            local v30 = u3[ID];

            if not v30 then
                return;
            end;

            local _ = v30.Gold;
            v30.Pink = nil;
            v30.Part.Color = v30.Gold and script.GoldBubble.Color or script.Bubble.Color;
        end;

        return;
    end;

    local v31 = u3[ID];

    if not v31 then
        return;
    end;

    local _ = v31.Gold;
    v31.Pink = true;
    v31.Part.Color = Color3_fromRGB_ret;
end;