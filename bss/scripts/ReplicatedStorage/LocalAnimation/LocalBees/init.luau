-- Decompiled with Potassium's decompiler.

local u1 = {};
local BeeStats = require(game.ReplicatedStorage.BeeStats);
local BeeTypes = require(game.ReplicatedStorage.BeeTypes);
local Bees = workspace:WaitForChild("Bees");
local u2 = false;
local u3 = {};
local u4 = {};

function u1.Init() -- Line: 19
    -- upvalues: u2 (ref), u3 (ref), u1 (copy), u4 (copy)
    if u2 then
        return;
    end;

    u2 = true;
    local script_LocalBeeAnimator = require(script.LocalBeeAnimator);
    script_LocalBeeAnimator.Init();
    local ParticleManager = require(game.ReplicatedStorage.ParticleManager);
    local Events = require(game.ReplicatedStorage.Events);
    Events.ClientListen("BeeBuffSparkles", function(p5, p6, p7) -- Line: 36
        -- upvalues: u3 (ref), ParticleManager (copy)
        for _, v in pairs(u3) do
            if v.OwnerID == p5 then
                ParticleManager.CreateSparkles(v.Body, nil, p7);
                ParticleManager.CreateSparkles(v.Body, p6, p7);
            end;
        end;
    end);
    Events.ClientListen("BeeSparkles", function(p8, p9, p10) -- Line: 49
        -- upvalues: u3 (ref), ParticleManager (copy)
        local v11 = u3[p8];

        if not v11 then
            return;
        end;

        ParticleManager.CreateSparkles(v11.Body, p9, p10);
    end);
    Events.ClientListen("BeeConversionLink", function(p12, p13, p14) -- Line: 57
        -- upvalues: u3 (ref)
        local v15 = u3[p12];

        if not (v15 and v15.Body) then
            return;
        end;

        local Attachment = v15.Body:FindFirstChild("Attachment");

        if not Attachment then
            return;
        end;

        if p13 then
            require(game.ReplicatedStorage.ParticleTools):MakeHoneyStream(Attachment, p13, p14);

            return;
        end;

        local HoneyBeam = Attachment:FindFirstChild("HoneyBeam");

        if HoneyBeam then
            HoneyBeam:Destroy();
        end;
    end);
    Events.ClientListen("BeeUpdateAppearance", function(p16, p17) -- Line: 84
        -- upvalues: u3 (ref), u1 (ref)
        local v18 = u3[p16];

        if not v18 then
            return;
        end;

        v18.File = p17;
        u1.UpdateAppearance(v18);
    end);
    Events.ClientListen("BeeFlameHeatParticles", function(p19, p20) -- Line: 91
        -- upvalues: u4 (ref)
        local v21 = u4[p19];

        if not v21 then
            return;
        end;

        for _, v in ipairs(v21) do
            if v.File.Type == "Spicy" and (v.Body and (v.Body:FindFirstChild("SmokeAttach") and v.Body.SmokeAttach:FindFirstChild("Smoke"))) then
                v.Body.SmokeAttach.Smoke.Rate = p20;
            end;
        end;
    end);
    local u22 = 0;
    game:GetService("RunService").RenderStepped:Connect(function(p23) -- Line: 128
        -- upvalues: u22 (ref), u3 (ref), u4 (ref), script_LocalBeeAnimator (copy), u1 (ref)
        u22 = u22 + p23;

        if u22 < 0.016129032258064516 then
            return;
        end;

        local v24 = u22;
        u22 = 0;
        local v25 = {};
        local v26 = 0;

        for i, v in pairs(u3) do
            if v.FlyingEntity.Alive then
                v25[i] = v;
                v26 = v26 + 1;
            else
                if v.Body then
                    v.Body:Destroy();
                    v.Body = nil;
                end;

                if v.OwnerID then
                    local v27 = u4[v.OwnerID];

                    if v27 then
                        local table_find_ret = table.find(v27, v);

                        if table_find_ret then
                            table.remove(v27, table_find_ret);

                            if #v27 <= 0 then
                                u4[v.OwnerID] = nil;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        local table_create_ret = table.create(v26);
        local table_create_ret2 = table.create(v26);
        local v28 = 0;

        for _, v in pairs(v25) do
            script_LocalBeeAnimator.Update(v, v24);
            local v29 = u1.UpdatePositioning(v, v24);
            v28 = v28 + 1;
            table_create_ret[v28] = v.Body;
            table_create_ret2[v28] = v29;
        end;

        workspace:BulkMoveTo(table_create_ret, table_create_ret2, Enum.BulkMoveMode.FireCFrameChanged);
        u3 = v25;
    end);
end;

function u1.Add(p30, p31) -- Line: 233
    -- upvalues: u1 (copy), u3 (ref), u4 (copy)
    u1.Init();
    local v32 = {
        Body = nil,
        LookDirLast = Vector3.new(1, 0, 0),
        FlyingEntity = p30,
        File = p31.ClientParams.BeeFile,
        OwnerID = p31.ClientParams.OwnerID,
        DigitalMaxed = p31.ClientParams.DigitalMaxed,
        AnimState = {
            Anim = "Default",
            Time = 0,
            TimeStart = time(),
            Rotation = Vector3.new()
        },
        DirBuffer = CFrame.new(Vector3.new(0, 0, 0), Vector3.new(1, 0, 0))
    };
    v32.Body = u1.CreateBody(v32);
    u3[p30.ID] = v32;

    if v32.OwnerID then
        local v33 = u4[v32.OwnerID];

        if not v33 then
            v33 = {};
            u4[v32.OwnerID] = v33;
        end;

        table.insert(v33, v32);
    end;

    return v32;
end;

function u1.Destroy(p34) -- Line: 278
end;

function u1.UpdatePositioning(p35, p36) -- Line: 285
    local FlyingEntity = p35.FlyingEntity;
    local _ = p35.Body;
    local Pos = FlyingEntity.Pos;
    local v37;

    if FlyingEntity.Moving then
        v37 = FlyingEntity.MoveDir;
    else
        v37 = nil;
    end;

    if not v37 then
        if FlyingEntity.FacingPart then
            v37 = FlyingEntity.FacingPart.Position - Pos;
        elseif FlyingEntity.Facing then
            v37 = FlyingEntity.Facing;
        else
            v37 = p35.LookDirLast;
        end;
    end;

    if v37 then
        p35.LookDirLast = v37;
    end;

    local CFrame_new_ret = CFrame.new(Vector3.new(0, 0, 0), v37);

    if p35.AnimRot then
        CFrame_new_ret = CFrame_new_ret * p35.AnimRot;
    end;

    local v38 = p35.DirBuffer:Lerp(CFrame_new_ret, (math.clamp(p36 / 0.1, 0, 1)));
    p35.DirBuffer = v38;

    return v38 + FlyingEntity.Pos;
end;

function u1.GetByFEID(p39) -- Line: 366
    -- upvalues: u3 (ref)
    return u3[p39];
end;

function u1.GetOwnerBeeArrays() -- Line: 370
    -- upvalues: u4 (copy)
    return u4;
end;

function u1.ShowOtherPlayerBees() -- Line: 376
end;

function u1.HideOtherPlayerBees() -- Line: 381
end;

function u1.CreateBody(p40, p41) -- Line: 394
    -- upvalues: BeeTypes (copy), u1 (copy), Bees (copy)
    local Type = p40.File.Type;
    local v42 = BeeTypes:Get(Type).Model:Clone();
    p40.Body = v42;
    v42.Anchored = true;

    if v42:FindFirstChild("BodyGyro") then
        v42.BodyGyro:Destroy();
    end;

    u1.UpdateAppearance(p40);

    if not p41 then
        v42.Parent = Bees;
    end;

    if Type == "Tadpole" then
        require(script.TadpoleTailInit)(p40);

        return v42;
    end;

    if Type == "Windy" then
        require(script.WindyTailInit)(p40);
    end;

    return v42;
end;

function u1.UpdateAppearance(p43) -- Line: 433
    -- upvalues: BeeTypes (copy), BeeStats (copy), u1 (copy)
    local Body = p43.Body;
    local File = p43.File;
    local Type = File.Type;
    local v44 = BeeTypes:Get(Type);
    local v45, v46;

    if File then
        v45 = BeeStats.HasTrait(File, "Gifted");
        v46 = BeeStats.HasTrait(File, "FirstEdition");
    else
        v45 = false;
        v46 = false;
    end;

    local v47;

    if v45 then
        v47 = game.ReplicatedStorage.GiftedBeeModels:FindFirstChild(Type);
    else
        v47 = v44.Model;
    end;

    if not v47 then
        error("No protype model for " .. Type .. " gifted: ");
    end;

    local FirstFlag = Body:FindFirstChild("FirstFlag");

    if v46 then
        if not FirstFlag then
            local v48 = script.FirstFlag:Clone();
            v48.Parent = Body;
            local CFrame2 = Body.CFrame;
            local v49 = (CFrame2 + CFrame2.upVector * 1) * CFrame.Angles(0, 1.5708, 0) * CFrame.Angles(3.1415, 0, 0);

            if v44.FlagOffset then
                v49 = v49 + v44.FlagOffset;
            end;

            v48:SetPrimaryPartCFrame(v49);
            require(game.ReplicatedStorage.Welder)(Body, {
                Lightweight = true,
                CastShadow = false,
                CanTouch = false
            });
        end;
    elseif FirstFlag then
        FirstFlag:Destroy();
    end;

    Body.Color = v47.Color;
    Body.Material = v47.Material;

    local function sendColors(p50, p51) -- Line: 507
        -- upvalues: sendColors (copy)
        for _, child in ipairs(p51:GetChildren()) do
            local v52 = p50:FindFirstChild(child.Name);

            if v52 then
                if child:IsA("BasePart") or child:IsA("Union") then
                    child.Color = v52.Color;
                    child.Material = v52.Material;
                    child.Reflectance = v52.Reflectance;
                    child.Transparency = v52.Transparency;
                elseif child:IsA("Decal") then
                    child.Texture = v52.Texture;
                    child.Color3 = v52.Color3;
                    child.Transparency = v52.Transparency;
                elseif child:IsA("Trail") then
                    child.Color = v52.Color;
                elseif child:IsA("Beam") then
                    child.Color = v52.Color;
                elseif child:IsA("ImageLabel") then
                    child.Image = v52.Image;
                end;

                sendColors(v52, child);
            end;
        end;
    end;

    sendColors(v47, Body);

    if Type == "Windy" then
        Body.Trail1A.Wisp.Color = v47.Trail1A.Wisp.Color;
        Body.Trail2A.Wisp.Color = v47.Trail2A.Wisp.Color;
        Body.Trail3A.Wisp.Color = v47.Trail3A.Wisp.Color;
        Body.Trail4A.Wisp.Color = v47.Trail4A.Wisp.Color;
    elseif Type == "Tadpole" then
        Body.TailAttach1.Beam.Color = v47.TailAttach1.Beam.Color;
        Body.TailAttach2.Beam.Color = v47.TailAttach2.Beam.Color;
        Body.SegBeam3.Color = v47.SegBeam3.Color;
    elseif Type == "Digital" then
        u1.UpdateDigitalTrail(p43);
    end;

    local v53 = not File and 1 or File.Lvl;

    if v53 == 1 then
        Body.Wings.Decal.Transparency = 1;
    else
        Body.Wings.Decal.Transparency = 0;
        local v54 = script:FindFirstChild("Wings" .. v53);

        if v54 then
            Body.Wings.Decal.Texture = v54.Texture;
        end;

        local v55;

        if File then
            v55 = File.Mutas;
        else
            v55 = File;
        end;

        if v55 then
            local BeeMutations = require(game.ReplicatedStorage.BeeStats.BeeMutations);

            for i, _ in pairs(File.Mutas) do
                local MutationDef = BeeMutations.GetMutationDef(i);

                if MutationDef then
                    Body.Wings.Decal.Color3 = MutationDef.Color or Color3.fromRGB(255, 255, 255);
                end;
            end;
        else
            Body.Wings.Decal.Color3 = Color3.fromRGB(255, 255, 255);
        end;
    end;

    local Beequip = require(game.ReplicatedStorage.BeeStats).GetBeequip(File);
    local v56;

    if Beequip then
        v56 = Beequip:GetType();
    else
        v56 = nil;
    end;

    local BeequipType = Body:FindFirstChild("BeequipType");
    local v57;

    if BeequipType then
        v57 = BeequipType.Value;
    else
        v57 = nil;
    end;

    if v56 ~= v57 then
        if v57 then
            local function removeBeequipParts(p58) -- Line: 666
                -- upvalues: removeBeequipParts (copy)
                for _, child in ipairs(p58:GetChildren()) do
                    removeBeequipParts(child);
                end;

                if p58:FindFirstChild("BeequipPart") then
                    p58:Destroy();
                end;
            end;

            removeBeequipParts(Body);
        end;

        if v56 then
            if not BeequipType then
                BeequipType = Instance.new("StringValue");
                BeequipType.Name = "BeequipType";
                BeequipType.Parent = Body;
            end;

            BeequipType.Value = v56;
            local TypeDef = Beequip:GetTypeDef();

            if TypeDef.ModelAdd then
                TypeDef.ModelAdd(Body);
            end;
        elseif BeequipType then
            BeequipType:Destroy();
        end;
    end;
end;

function u1.UpdateDigitalTrail(p59) -- Line: 710
    local Body = p59.Body;

    if not Body then
        return;
    end;

    local TrailAttach1 = Body:FindFirstChild("TrailAttach1");

    if not TrailAttach1 then
        return;
    end;

    local v60 = p59.DigitalMaxed == true;

    for _, v in ipairs({ "ColoredTrail1", "ColoredTrail2" }) do
        local v61 = TrailAttach1:FindFirstChild(v);

        if v61 then
            v61.Enabled = v60;
        end;
    end;
end;

function u1.HideBeesFolder() -- Line: 733
    -- upvalues: Bees (copy)
    local function hidePart(p62) -- Line: 735
        -- upvalues: hidePart (copy)
        if p62:IsA("BasePart") or p62:IsA("Decal") then
            p62.LocalTransparencyModifier = 1;
        end;

        for _, child in pairs(p62:GetChildren()) do
            hidePart(child);
        end;
    end;

    hidePart(Bees);
end;

function u1.ShowBeesFolder() -- Line: 748
    -- upvalues: Bees (copy)
    local function showPart(p63) -- Line: 751
        -- upvalues: showPart (copy)
        if p63:IsA("BasePart") or p63:IsA("Decal") then
            p63.LocalTransparencyModifier = 0;
        end;

        for _, child in pairs(p63:GetChildren()) do
            showPart(child);
        end;
    end;

    showPart(Bees);
end;

return u1;