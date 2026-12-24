-- Decompiled with Potassium's decompiler.

local u1 = {};
require(game.ReplicatedStorage.Amulets).InitiateModels();
local u2 = {};
local Color3_fromRGB_ret = Color3.fromRGB(38, 255, 31);

local function updateSupremeColors(p3) -- Line: 19
    -- upvalues: Color3_fromRGB_ret (copy)
    local v4 = (tick() + (p3 or 0)) * 0.25;
    local v5 = (math.sin(v4 * 25 + 11.1) + 1) * 127.5;
    local v6 = (math.cos(v4 * 11.5213) + 1) * 127.5;
    local v7 = (math.sin(v4 * 6.1415) + 1) * 127.5;

    return Color3.fromRGB(v5, v6, v7):Lerp(Color3_fromRGB_ret, 0.6);
end;

local function slotToOffset(p8, p9) -- Line: 47
    return CFrame.Angles(0, 0, 3.1415 * ((p8 - 1 + 0.5) / p9)) * Vector3.new(5, 0, 0) + Vector3.new(0, 2, 0);
end;

local function setAmuletGyro(p10, p11) -- Line: 60
    if p10:FindFirstChild("Rotate") then
        p11 = p11 * p10.Rotate.Value;
    end;

    p10.PrimaryPart.BodyGyro.CFrame = p11;
end;

function u1.Init() -- Line: 84
    -- upvalues: u1 (copy)
    local Events = require(game.ReplicatedStorage.Events);
    local u12 = {
        Create = u1.CreatePlayerAmulets,
        Destroy = u1.DestroyForPlayer,
        InitChar = u1.InitPlayerCharacter
    };
    Events.ClientListen("LocalAmuletEvent", function(p13, p14) -- Line: 94
        -- upvalues: u12 (copy)
        local v15 = u12[p13];

        if not v15 then
            return;
        end;

        v15(unpack(p14));
    end);
    local v16 = require(game.ReplicatedStorage.UpdateLoop).new();
    v16:Register(10, game.ReplicatedStorage.LocalAmulets, "UpdateAnimation", true);
    v16:Register(20, game.ReplicatedStorage.LocalAmulets, "UpdateColors", true);
    v16:Run();
end;

function u1.CreatePlayerAmulets(p17, p18) -- Line: 110
    -- upvalues: u1 (copy), u2 (copy)
    u1.DestroyForPlayer(p17);
    local v19 = {};
    u2[p17] = v19;
    local Amulets = require(game.ReplicatedStorage.Amulets);

    for i, v in ipairs(p18) do
        local v20 = Amulets.CreateModel(v);

        if v20 then
            v20.Parent = game.Workspace.Amulets;
            v19[i] = v20;
        end;
    end;

    local Character = p17.Character;
    local v21;

    if Character then
        v21 = Character:GetPrimaryPartCFrame();
    else
        v21 = nil;
    end;

    if v21 then
        for i, v in ipairs(v19) do
            local v22 = v21:pointToWorldSpace(CFrame.Angles(0, 0, 3.1415 * ((i - 1 + 0.5) / #p18)) * Vector3.new(5, 0, 0) + Vector3.new(0, 2, 0));
            v:SetPrimaryPartCFrame(CFrame.new(v22));
            v.PrimaryPart.BodyPosition.Position = v22;

            if v.PrimaryPart:FindFirstChild("ColorChange") then
                local v23 = math.random() * 4;
                local NumberValue = Instance.new("NumberValue");
                NumberValue.Name = "ColorTimeOffset";
                NumberValue.Value = v23;
                NumberValue.Parent = v;
            end;
        end;
    end;
end;

function u1.DestroyForPlayer(p24) -- Line: 162
    -- upvalues: u2 (copy)
    local v25 = u2[p24];

    if not v25 then
        return;
    end;

    for _, v in ipairs(v25) do
        v:Destroy();
    end;

    u2[p24] = nil;
end;

function u1.InitPlayerCharacter(p26, p27) -- Line: 177
    -- upvalues: u2 (copy)
    local v28 = u2[p26];

    if v28 == nil or #v28 <= 0 then
        return;
    end;

    local v29 = p27 or p26.Character;

    if not v29 then
        return;
    end;

    if not v29.PrimaryPart then
        return;
    end;

    local PrimaryPartCFrame = v29:GetPrimaryPartCFrame();

    for i, v in ipairs(v28) do
        if v.PrimaryPart then
            local v30 = PrimaryPartCFrame:pointToWorldSpace(CFrame.Angles(0, 0, 3.1415 * ((i - 1 + 0.5) / #v28)) * Vector3.new(5, 0, 0) + Vector3.new(0, 2, 0));
            v:SetPrimaryPartCFrame(CFrame.new(v30));
            v.PrimaryPart.BodyPosition.Position = v30;
            local v31;

            if v:FindFirstChild("Rotate") then
                v31 = PrimaryPartCFrame * v.Rotate.Value;
            else
                v31 = PrimaryPartCFrame;
            end;

            v.PrimaryPart.BodyGyro.CFrame = v31;
        end;
    end;
end;

function u1.UpdatePlayerAnimation(p32) -- Line: 206
    -- upvalues: u2 (copy)
    local v33 = u2[p32];

    if v33 == nil or #v33 <= 0 then
        return;
    end;

    local Character = p32.Character;

    if not (Character and Character.PrimaryPart) then
        return;
    end;

    local PrimaryPartCFrame = Character:GetPrimaryPartCFrame();

    for i, v in ipairs(v33) do
        if v.PrimaryPart then
            local v34 = PrimaryPartCFrame:pointToWorldSpace(CFrame.Angles(0, 0, 3.1415 * ((i - 1 + 0.5) / #v33)) * Vector3.new(5, 0, 0) + Vector3.new(0, 2, 0));
            local PrimaryPartCFrame2 = v:GetPrimaryPartCFrame();

            if math.abs(PrimaryPartCFrame.Y - PrimaryPartCFrame2.Y) > 300 then
                v.PrimaryPart.CFrame = CFrame.new(v34);
            end;

            v.PrimaryPart.BodyPosition.Position = v34;
            local v35;

            if v:FindFirstChild("Rotate") then
                v35 = PrimaryPartCFrame * v.Rotate.Value;
            else
                v35 = PrimaryPartCFrame;
            end;

            v.PrimaryPart.BodyGyro.CFrame = v35;
        end;
    end;
end;

function u1.UpdatePlayerColors(p36) -- Line: 244
    -- upvalues: u2 (copy), updateSupremeColors (copy)
    local v37 = u2[p36];

    if v37 == nil or #v37 <= 0 then
        return;
    end;

    local Character = p36.Character;

    if not (Character and Character.PrimaryPart) then
        return;
    end;

    Character:GetPrimaryPartCFrame();

    for _, v in ipairs(v37) do
        if v.PrimaryPart then
            local ColorTimeOffset = v:FindFirstChild("ColorTimeOffset");

            if ColorTimeOffset then
                v.PrimaryPart.Color = updateSupremeColors(ColorTimeOffset.Value);
            end;
        end;
    end;
end;

function u1.UpdateAnimation() -- Line: 267
    -- upvalues: u1 (copy)
    local Players = game:GetService("Players"):GetPlayers();

    for _, v in pairs(Players) do
        u1.UpdatePlayerAnimation(v);
    end;
end;

function u1.UpdateColors() -- Line: 278
    -- upvalues: u1 (copy)
    local Players = game:GetService("Players"):GetPlayers();

    for _, v in pairs(Players) do
        u1.UpdatePlayerColors(v);
    end;
end;

return u1;