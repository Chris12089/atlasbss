-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;

function u1.Init() -- Line: 5
    -- upvalues: u2 (ref), u1 (copy)
    if u2 then
        return;
    end;

    u2 = {};
    local u3 = 0;
    game:GetService("RunService").RenderStepped:Connect(function(p4) -- Line: 14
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

function u1.Add(p8, p9) -- Line: 54
    -- upvalues: u1 (copy), u2 (ref)
    u1.Init();
    local v10 = {
        Active = true,
        LookDir3D = Vector3.new(1, 0, 0),
        LookDirLast = Vector3.new(1, 0, 0),
        Age = 0,
        Entity = p8
    };

    if p9 and (p9.ClientParams and p9.ClientParams.Party) then
        v10.Model = script["Party Cogturret"]:Clone();
    end;

    if not v10.Model then
        v10.Model = script.Cogturret:Clone();
    end;

    v10.Model.Parent = workspace;
    u1.Update(v10, 0);
    p8.Part.Transparency = 1;
    table.insert(u2, v10);
end;

function u1.Update(p11, p12) -- Line: 99
    if not (p11.Entity and p11.Entity.Alive) then
        return false;
    end;

    local Model = p11.Model;
    local Entity = p11.Entity;
    p11.Age = p11.Age + p12;
    local Pos = Entity.Pos;
    local v13;

    if Entity.Moving then
        v13 = Entity.MoveDir;

        if math.abs(v13.X) < 0.001 and math.abs(v13.Z) < 0.001 then
            v13 = nil;
        end;
    else
        v13 = nil;
    end;

    local v14 = v13 or Entity.Facing;
    local v15;

    if v14:FuzzyEq(p11.LookDir3D) then
        v15 = p11.LookDirLast;
    elseif math.abs(v14.X) < 0.001 and math.abs(v14.Z) < 0.001 then
        v15 = p11.LookDirLast;
    else
        p11.LookDir3D = v14;
        local _ = Vector2.new(v14.X, v14.Z).Unit;
        v15 = Vector3.new(v14.X, 0, v14.Z);
        p11.LookDirLast = v15;
    end;

    Model:PivotTo((CFrame.new(Pos, Pos + v15)));

    return true;
end;

return u1;