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

function u1.Add(p8, p9) -- Line: 57
    -- upvalues: u1 (copy), u2 (ref)
    u1.Init();
    local v10 = {
        Active = true,
        LastDir3D = Vector3.new(1, 0, 0),
        LookDirLast = Vector3.new(1, 0, 0),
        Age = 0,
        Entity = p8
    };

    if p9.ClientParams and p9.ClientParams.Gold then
        v10.Model = script["Gold Cogmower"]:Clone();
    elseif p9.ClientParams and p9.ClientParams.Party then
        v10.Model = script["Party Cogmower"]:Clone();
    else
        v10.Model = script.Cogmower:Clone();
    end;

    v10.Model.Parent = workspace;
    local SoundRun = v10.Model.Body.SoundRun;
    SoundRun.PlaybackSpeed = 0.95 + math.random() * 0.1;
    SoundRun:Play();
    u1.Update(v10, 0);
    p8.Part.Transparency = 1;
    table.insert(u2, v10);
end;

function u1.Update(p11, p12) -- Line: 98
    if not (p11.Entity and p11.Entity.Alive) then
        return false;
    end;

    local Model = p11.Model;
    local Entity = p11.Entity;
    p11.Age = p11.Age + p12;
    local Pos = Entity.Pos;
    local v13;

    if Entity.Moving then
        v13 = Entity.LookDir;
    else
        v13 = nil;
    end;

    local v14;

    if v13 then
        if v13:FuzzyEq(p11.LastDir3D) then
            v14 = p11.LookDirLast;
        else
            v14 = Vector3.new(v13.X, 0, v13.Z).Unit;
            local Magnitude = v14.Magnitude;

            if Magnitude and Magnitude > 0.5 then
                p11.LastDir3D = v13;
                p11.LookDirLast = v14;
            else
                v14 = p11.LookDirLast;
            end;
        end;
    else
        v14 = p11.LookDirLast;
    end;

    Model:SetPrimaryPartCFrame((CFrame.new(Pos, Pos + v14)));
    local v15 = 3.9269908169872414 * p12;
    local CogInner = Model.CogInner;
    CogInner.CFrame = CogInner.CFrame * CFrame.Angles(0, v15 * -0.333, 0);
    local CogOuter = Model.CogOuter;
    CogOuter.CFrame = CogOuter.CFrame * CFrame.Angles(0, v15, 0);

    return true;
end;

return u1;