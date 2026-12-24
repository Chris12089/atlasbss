-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local u2 = nil;
local u3 = 0;

function u1.new(p4) -- Line: 12
    -- upvalues: u1 (copy), u2 (ref), u3 (ref)
    local v5 = p4 or {};

    if not v5.Model then
        error("no model associated with orbiter");
    end;

    local v6 = {};
    setmetatable(v6, u1);
    v6.Age = 0;
    v6.Dur = v5.Dur;
    v6.Scale = v5.Scale or 1;
    v6.Active = true;
    v6.Root = v5.Root;
    v6.Model = v5.Model;
    v6.LookVectorLast = v6.Model.CFrame.LookVector;
    v6.OnDestroy = v5.OnDestroy;
    v6.OnUpdate = v5.OnUpdate;
    v6.OnExpire = v5.OnExpire;
    u1.InitUpdate();
    local v7 = u2[v5.Root];

    if v7 then
        v6.CycleAge = v7[1].CycleAge;
        table.insert(v7, v6);
        v6:ArrangeSiblings();
    else
        v6.CycleAge = 0;
        v6.AgeCycleOffset = 0;
        u2[v5.Root] = { v6 };
    end;

    u3 = u3 + 1;

    return v6;
end;

function u1.ArrangeSiblings(p8) -- Line: 70
    -- upvalues: u2 (ref)
    local v9 = u2[p8.Root];

    if not v9 or #v9 <= 0 then
        return;
    end;

    local v10 = 2.356194490192345 / #v9;

    for i, v in ipairs(v9) do
        v.AgeCycleOffset = (i - 1) * v10;
    end;
end;

function u1.Destroy(p11, p12) -- Line: 91
    -- upvalues: u3 (ref), u2 (ref)
    if not p11.Active then
        return;
    end;

    u3 = u3 - 1;

    if p11.OnDestroy then
        p11.OnDestroy(p11);
    end;

    p11.Model:Destroy();

    if p12 then
        local v13 = u2[p11.Root];

        if v13 and #v13 > 1 then
            local v14 = {};

            for _, v in ipairs(v13) do
                if v ~= p11 then
                    table.insert(v14, 0, v);
                end;
            end;

            u2[p11.Root] = v14;
            p11:ArrangeSiblings();

            return;
        end;

        u2[p11.Root] = nil;
    end;
end;

function u1.UpdateCF(p15) -- Line: 135
    local CFrame2 = p15.Root.CFrame;
    local Position = CFrame2.Position;
    local Vector3_new_ret = Vector3.new(Position.X, Position.Y + 5, Position.Z);
    local LookVector = CFrame2.LookVector;
    local Vector3_new_ret2 = Vector3.new(LookVector.X, 0, LookVector.Z);
    local CFrame_new_ret = CFrame.new(Vector3_new_ret, Vector3_new_ret + Vector3_new_ret2);
    local Scale = p15.Scale;
    local v16 = Scale / 3;
    local v17 = p15.CycleAge + p15.AgeCycleOffset;
    local v18 = Scale * 2 * math.sin(v17 * 5) + (3 + 2 * v16);
    local v19 = 3 + 2.5 * v16;
    local v20 = Scale * v19 * math.sin(v17 * 2.356194490192345);
    local v21 = Scale * v19 * math.cos(v17 * 2.356194490192345);
    local v22 = p15.LookVectorLast:Lerp(Vector3_new_ret2, 0.05);
    p15.LookVectorLast = v22;
    local v23 = CFrame.new(CFrame_new_ret.Position, CFrame_new_ret.Position + v22):VectorToWorldSpace((Vector3.new(v20, 0, v21)));
    local v24 = CFrame_new_ret.Position + Vector3.new(v23.X, v18, v23.Z);
    local CFrame_new_ret2 = CFrame.new(v24, v24 + v22);
    p15.Model.CFrame = CFrame_new_ret2;

    return CFrame_new_ret2;
end;

function u1.Update(p25, p26) -- Line: 182
    if not p25.Active then
        return false;
    end;

    local Root = p25.Root;

    if not (Root and Root.Parent) then
        p25:Destroy(false);

        return false;
    end;

    p25.Age = p25.Age + p26;
    p25.CycleAge = p25.CycleAge + p26;

    if p25.Dur and p25.Age >= p25.Dur then
        if p25.OnExpire then
            p25.OnExpire(p25);
        end;

        p25:Destroy(false);

        return false;
    end;

    p25:UpdateCF();

    if p25.OnUpdate then
        p25.OnUpdate(p25);
    end;

    return true;
end;

function u1.InitUpdate() -- Line: 223
    -- upvalues: u2 (ref), u1 (copy)
    if u2 then
        return false;
    end;

    u2 = {};
    local u27 = nil;

    local function onRenderStepped(p28) -- Line: 231
        -- upvalues: u1 (ref), u27 (ref)
        if not u1.UpdateAll(p28) then
            u27:Disconnect();
            u27 = nil;
        end;
    end;

    u27 = game:GetService("RunService").RenderStepped:Connect(onRenderStepped);
end;

function u1.UpdateAll(p29) -- Line: 249
    -- upvalues: u2 (ref)
    if not u2 then
        return false;
    end;

    local v30 = {};
    local v31 = 0;

    for i, v in pairs(u2) do
        local v32 = i;
        local v33 = v;
        local v34 = {};

        for _, v2 in ipairs(v) do
            if v2:Update(p29) then
                table.insert(v34, v2);
            end;
        end;

        if #v34 > 0 then
            if #v34 ~= #v33 then
                v34[1]:ArrangeSiblings();
            end;

            v30[v32] = v34;
            v31 = v31 + 1;
        end;
    end;

    if v31 > 0 then
        u2 = v30;

        return true;
    end;

    u2 = nil;

    return false;
end;

return u1;