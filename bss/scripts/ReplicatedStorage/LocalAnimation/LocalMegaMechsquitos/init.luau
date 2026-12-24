-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;

function u1.Init() -- Line: 6
    -- upvalues: u2 (ref), u1 (copy)
    if u2 then
        return;
    end;

    u2 = {};
    local u3 = 0;
    game:GetService("RunService").RenderStepped:Connect(function(p4) -- Line: 16
        -- upvalues: u3 (ref), u2 (ref), u1 (ref)
        u3 = u3 + p4;

        if u3 >= 0.008333333333333333 then
            local v5 = u3;
            u3 = 0;

            if #u2 <= 0 then
                return;
            end;

            u1._UpdateAnimationCache(v5);
            local v6 = false;

            for _, v in ipairs(u2) do
                if not u1.Update(v, v5) then
                    v.Active = false;
                    v6 = true;
                end;
            end;

            if v6 then
                local v7 = {};

                for _, v in ipairs(u2) do
                    if v.Active then
                        table.insert(v7, v);
                    else
                        v.Model:Destroy();
                    end;
                end;

                u2 = v7;
            end;
        end;
    end);
end;

function u1.Add(p8, p9) -- Line: 59
    -- upvalues: u1 (copy), u2 (ref)
    u1.Init();
    local v10 = {
        Active = true,
        LastDir3D = Vector3.new(1, 0, 0),
        LookDirLast = Vector3.new(1, 0, 0),
        Age = 0,
        Entity = p8,
        ModelDirLast = Vector3.new(1, 0, 0)
    };

    if p9 and (p9.ClientParams and p9.ClientParams.Party) then
        v10.Model = script["Party Mega Mechsquito"]:Clone();
    else
        v10.Model = script["Mega Mechsquito"]:Clone();
    end;

    u1.Update(v10, 0);
    v10.Model.Parent = workspace;
    local SoundBuzz = v10.Model.Body.SoundBuzz;
    SoundBuzz.PlaybackSpeed = 0.45 + math.random() * 0.1;
    SoundBuzz:Play();
    p8.Part.Transparency = 1;
    table.insert(u2, v10);
end;

local u11 = 0;
local CFrame_Angles_ret = CFrame.Angles(0, 0, 0);
local CFrame_Angles_ret2 = CFrame.Angles(0, 0, 0);
local CFrame_Angles_ret3 = CFrame.Angles(0, 0, 0);

function u1._UpdateAnimationCache(p12) -- Line: 104
    -- upvalues: u11 (ref), CFrame_Angles_ret (ref), CFrame_Angles_ret2 (ref), CFrame_Angles_ret3 (ref)
    u11 = u11 + p12;
    local v13 = 4.886921905584122 * p12;
    CFrame_Angles_ret = CFrame.Angles(0, v13, 0);
    CFrame_Angles_ret2 = CFrame.Angles(0, -v13, 0);
    CFrame_Angles_ret3 = CFrame.Angles(0, 4.886921905584122 * p12 * 0.5, 0);
end;

function u1.Update(p14, p15) -- Line: 116
    -- upvalues: CFrame_Angles_ret (ref), CFrame_Angles_ret2 (ref), CFrame_Angles_ret3 (ref)
    if not (p14.Entity and p14.Entity.Alive) then
        return false;
    end;

    local Model = p14.Model;
    local Entity = p14.Entity;
    local Pos = Entity.Pos;
    local v16 = nil;

    if Entity.Moving then
        v16 = Entity.LookDir;
    elseif Entity.FacingPart then
        v16 = Entity.FacingPart.Position - Pos;
    end;

    local v17;

    if v16 then
        if v16:FuzzyEq(p14.LastDir3D) then
            v17 = p14.LookDirLast;
        else
            local Unit = Vector2.new(v16.X, v16.Z).Unit;
            local Magnitude = Unit.Magnitude;

            if Magnitude and Magnitude > 0.5 then
                p14.LastDir3D = v16;
                v17 = Vector3.new(Unit.X, 0, Unit.Y);
                p14.LookDirLast = v17;
            else
                v17 = p14.LookDirLast;
            end;
        end;
    else
        v17 = p14.LookDirLast;
    end;

    local Unit = p14.ModelDirLast:Lerp(v17, 10 * p15).Unit;

    if Unit.X ~= Unit.X or Unit.Z ~= Unit.Z then
        Unit = p14.ModelDirLast;
    end;

    p14.ModelDirLast = Unit;
    Model:PivotTo((CFrame.new(Pos, Pos + Unit)));
    local WingRight = Model.WingRight;
    WingRight.CFrame = WingRight.CFrame * CFrame_Angles_ret;
    local WingLeft = Model.WingLeft;
    WingLeft.CFrame = WingLeft.CFrame * CFrame_Angles_ret2;
    local CogBack = Model.CogBack;
    CogBack.CFrame = CogBack.CFrame * CFrame_Angles_ret3;

    return true;
end;

return u1;