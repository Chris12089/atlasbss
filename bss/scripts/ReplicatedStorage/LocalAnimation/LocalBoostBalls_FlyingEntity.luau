-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;

function u1.Init() -- Line: 7
    -- upvalues: u2 (ref), u1 (copy)
    if u2 then
        return;
    end;

    u2 = {};
    local u3 = 0;
    game:GetService("RunService").RenderStepped:Connect(function(p4) -- Line: 17
        -- upvalues: u3 (ref), u2 (ref), u1 (ref)
        u3 = u3 + p4;

        if u3 < 0.008333333333333333 then
            return;
        end;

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

        if not v6 then
            return;
        end;

        local v7 = {};

        for _, v in ipairs(u2) do
            if v.Active then
                table.insert(v7, v);
            else
                v.Model:Destroy();
            end;
        end;

        u2 = v7;
    end);
end;

function u1.Add(p8) -- Line: 53
    -- upvalues: u1 (copy), u2 (ref)
    u1.Init();
    local v9 = {
        Active = true,
        KickDirInfos = Vector3.new(0, 0, 0),
        Entity = p8,
        Arrow = script.ArrowMin:Clone()
    };
    v9.Arrow.Transparency = 1;
    v9.Arrow.Name = "Arrow";
    p8.Part.Transparency = 1;
    table.insert(u2, v9);
    v9.Model = script.Coconut:Clone();
    u1.Update(v9, 0);
    v9.Model.Parent = workspace;
end;

function u1.Update(p10, p11) -- Line: 82
    -- upvalues: u1 (copy)
    if not (p10.Entity and p10.Entity.Alive) then
        return false;
    end;

    local Entity = p10.Entity;
    local v12;

    if Entity.Moving then
        v12 = Entity.MoveDir;

        if math.abs(v12.X) < 0.001 and math.abs(v12.Z) < 0.001 then
            v12 = nil;
        end;
    else
        v12 = nil;
    end;

    local CFrame_new_ret = CFrame.new(Entity.Pos, Entity.Pos + (v12 or (Entity.LookDirLast or Vector3.new(1, 0, 0))));
    p10.Model:PivotTo(CFrame_new_ret);
    u1.UpdateKickDir(p10, p11);

    return true;
end;

function u1.UpdateKickDir(p13, p14) -- Line: 118
end;

return u1;