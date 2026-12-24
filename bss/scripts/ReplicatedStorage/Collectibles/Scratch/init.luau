-- Decompiled with Potassium's decompiler.

local v1 = {};
local Icon = script:WaitForChild("Icon");
local Texture = Icon.Texture;
local Color32 = Icon.Color3;

function v1.Validate(p2) -- Line: 21
    local v3;

    if p2.Type == "Scratch" then
        v3 = p2.SourcePart;
    else
        v3 = false;
    end;

    return v3;
end;

function v1.Sound(p4) -- Line: 27
    return script.Sound:Clone();
end;

local function trigger(u5, p6, u7, p8, p9, p10) -- Line: 51
    local CollectorActions = require(game.ServerStorage.CollectorActions);
    require(game.ReplicatedStorage.ParticleTools);
    local Debris = game:GetService("Debris");
    local v11 = p6.CFrame.p - Vector3.new(0, 2, 0);
    Color3.fromRGB(241, 253, 10);
    local _ = script.Sound;
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = game.Workspace.Baseplate;
    Attachment.Position = v11 - game.Workspace.Baseplate.Position;
    local v12 = script.InitSound:Clone();
    v12.TimePosition = 0.2;
    v12.Parent = Attachment;
    v12:Play();
    Debris:AddItem(Attachment, 2.5);
    local Character = u5.Character;

    if not (Character and Character.PrimaryPart) then
        return;
    end;

    local lookVector = Character:GetPrimaryPartCFrame().lookVector;
    local v13 = 0;
    local v14 = 0;

    if math.abs(lookVector.x) > math.abs(lookVector.z) then
        if lookVector.x > 0 then
            v13 = 1;
        else
            v13 = -1;
        end;
    elseif lookVector.z > 0 then
        v14 = 1;
    else
        v14 = -1;
    end;

    local v15 = u7 + Vector3.new(v13 * 12, 0, v14 * 12);
    local v16 = v15 + Vector3.new(v13, 0, v14);
    local v17 = CFrame.new(v15, v16) * CFrame.Angles(0, -1.5707963267948966, 0);
    local v18 = v17 - Vector3.new(v13 * 12, 0, v14 * 12);
    local u19 = script.Claw:Clone();
    u19:SetPrimaryPartCFrame(v17);
    u19.Parent = game.Workspace;
    game:GetService("Debris"):AddItem(u19, 1);
    local TweenService = game:GetService("TweenService");
    local CFrameValue = Instance.new("CFrameValue");
    CFrameValue.Value = v17;
    CFrameValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 137
        -- upvalues: u19 (copy), CFrameValue (copy)
        if not (u19 and u19.Parent) then
            return;
        end;

        u19:SetPrimaryPartCFrame(CFrameValue.Value);
    end);
    local v20 = TweenService:Create(CFrameValue, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Value = v18
    });
    v20:Play();
    v20.Completed:Connect(function() -- Line: 147
        -- upvalues: CFrameValue (copy)
        CFrameValue:Destroy();
    end);
    local v21 = require(game.ServerStorage.StatModManager).Get(u5, "TabbyPower") or 1;
    local v22 = 7;
    local v23, v24;

    if p8 and (p8.File and p8.File.Lvl) then
        v23 = p8.File;
        v22 = v22 + (p8.File.Lvl - 1);
        v24 = require(game.ReplicatedStorage.BeeStats).HasTrait(v23, "Gifted");
    else
        v23 = nil;
        v24 = false;
    end;

    local v25 = { "Scratch", "Bee Ability", "Event Bee Ability" };

    if v23 then
        local Tags = require(game.ReplicatedStorage.BeeStats).GetTags(v23);

        for _, v in ipairs(Tags) do
            table.insert(v25, v);
        end;
    end;

    if p9 then
        table.insert(v25, "Duped Ability");
    end;

    if p10 then
        table.insert(v25, "Lob Ability");
    end;

    CollectorActions.CollectWithParams({
        Stamp = "Scratch",
        Player = u5,
        Pos = u7 - Vector3.new(0, 2, 0),
        Power = v22,
        Multiplier = v21,
        GraphicOffset = Vector3.new(v13 * 4, 8, v14 * 4),
        Tag = v25,
        ForceCrit = v24,
        Bee = v23
    });
    pcall(function() -- Line: 213
        -- upvalues: u5 (copy), u7 (copy)
        require(game.ServerStorage.HiveComboEffects).ScratchHit(u5, u7 - Vector3.new(0, 2, 0));
    end);
end;

function v1.Effect(u26, u27) -- Line: 229
    -- upvalues: trigger (copy)
    if not u26.SourcePart then
        return;
    end;

    task.spawn(function() -- Line: 233
        -- upvalues: trigger (ref), u27 (copy), u26 (copy)
        task.wait();
        trigger(u27.Player, u26.SourcePart, u26.Pos, u26.Bee, u26.DupedAbility, u26.Lobbed);
    end);
end;

function v1.Description(p28) -- Line: 241
    return "";
end;

function v1.Visuals(p29) -- Line: 247
    -- upvalues: Texture (copy), Color32 (copy)
    return script.BombColor.Value, Texture, Color32;
end;

return v1;