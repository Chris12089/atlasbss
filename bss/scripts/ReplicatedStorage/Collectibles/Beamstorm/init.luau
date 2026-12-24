-- Decompiled with Potassium's decompiler.

local v1 = {};
local Icon = script:WaitForChild("Icon");
local Texture = Icon.Texture;
local Color32 = Icon.Color3;

function v1.Validate(p2) -- Line: 23
    return p2.Type == "Beamstorm";
end;

function v1.Sound(p3) -- Line: 29
    return script.Sound:Clone();
end;

local u4;

if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Main" then
    u4 = game.Workspace.Baseplate;
else
    u4 = workspace.ClassicMinigame.ClassicBaseplate;
end;

local function trigger(u5, p6, p7, p8, p9) -- Line: 62
    -- upvalues: u4 (ref)
    local CollectorActions = require(game.ServerStorage.CollectorActions);
    local ParticleTools = require(game.ReplicatedStorage.ParticleTools);
    local Debris = game:GetService("Debris");
    local v10 = p6 - Vector3.new(0, 2, 0);
    local u11 = v10 - Vector3.new(30, 0, 30);
    local script_Sound = script.Sound;
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = u4;
    Attachment.Position = v10 - u4.Position;
    local v12 = script.InitSound:Clone();
    v12.Parent = Attachment;
    v12:Play();
    Debris:AddItem(Attachment, 5);
    local v13 = false;
    local u14 = 0;
    local u15;

    if p7 and p7.File then
        u15 = p7.File;

        if require(game.ReplicatedStorage.BeeStats).HasTrait(u15, "Gifted") then
            v13 = true;
            u14 = 1;
        end;
    else
        u15 = nil;
    end;

    local u16, u17;

    if v13 then
        u16 = Color3.fromRGB(255, 255, 255);
        u17 = {
            Red = 2,
            White = 2,
            Blue = 2
        };
    else
        u16 = Color3.fromRGB(241, 253, 10);
        u17 = {
            Red = 2,
            White = 3,
            Blue = 2
        };
    end;

    local u18 = { "Beamstorm", "Bee Ability", "Event Bee Ability" };

    if u15 then
        local Tags = require(game.ReplicatedStorage.BeeStats).GetTags(u15);

        for _, v in ipairs(Tags) do
            table.insert(u18, v);
        end;
    end;

    if p8 then
        table.insert(u18, "Duped Ability");
    end;

    if p9 then
        table.insert(u18, "Lob Ability");
    end;

    local function fire() -- Line: 146
        -- upvalues: u11 (copy), CollectorActions (copy), u5 (copy), u17 (ref), u14 (ref), u18 (copy), u15 (ref), ParticleTools (copy), u16 (ref), u4 (ref), script_Sound (copy), Debris (copy)
        local v19 = math.random() * 60;
        local v20 = math.random() * 60;
        local u21 = u11 + Vector3.new(v19, 0, v20);
        local Vector3_new_ret = Vector3.new(u21.X, 300, u21.Z);
        local _, u22 = CollectorActions.StampCollect(u5, u21, "Square1", {
            Red = 1000,
            White = 1000,
            Blue = 1000
        }, nil, nil, nil, u17, nil, nil, nil, "Beamstorm", nil, u14, nil, nil, u18, nil, nil, nil, u15);
        pcall(function() -- Line: 163
            -- upvalues: u5 (ref), u22 (copy), u21 (copy)
            require(game.ServerStorage.HiveComboEffects).BeamstormHit(u5, u22, u21);
        end);
        ParticleTools:MakeBeam(Vector3_new_ret, u21 - Vector3.new(0, 4, 0), u16, 0.5);
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Parent = u4;
        Attachment2.Position = u21 - u4.Position;
        local v23 = script_Sound:Clone();
        v23.Parent = Attachment2;
        v23:Play();
        Debris:AddItem(Attachment2, 2);
    end;

    local v24 = 25;

    if p7 and p7.File then
        v24 = v24 + (p7.File.Lvl - 1) * 2;
    end;

    for i = 0, v24 do
        fire();
        task.wait(math.random() * 0.1);
        local _ = i;
    end;
end;

function v1.Effect(u25, u26) -- Line: 197
    -- upvalues: trigger (copy)
    task.spawn(function() -- Line: 199
        -- upvalues: trigger (ref), u26 (copy), u25 (copy)
        task.wait();
        trigger(u26.Player, u25.Pos, u25.Bee, u25.DupedAbility, u25.Lobbed);
    end);
end;

function v1.Description(p27) -- Line: 208
    return "";
end;

function v1.Visuals(p28) -- Line: 214
    -- upvalues: Texture (copy), Color32 (copy)
    return script.BombColor.Value, Texture, Color32;
end;

return v1;