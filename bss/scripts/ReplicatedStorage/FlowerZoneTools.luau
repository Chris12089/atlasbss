-- Decompiled with Potassium's decompiler.

local Children = game.Workspace:WaitForChild("FlowerZones"):GetChildren();
local u1 = {};
local u2 = {};
local v3 = {};

for _, v in ipairs(Children) do
    local v4 = {};
    local ID = v:FindFirstChild("ID");

    if not ID then
        error("no id ref for flower zone " .. tostring(v.Name));
    end;

    v4.Name = v.Name;
    v4.ID = ID.Value;
    u1[v4.Name] = v4;
    u2[v4.ID] = v4;
end;

function v3.GetZone(p5) -- Line: 34
    -- upvalues: u1 (copy)
    return u1[p5];
end;

function v3.GetByID(p6) -- Line: 38
    -- upvalues: u2 (copy)
    return u2[p6];
end;

function v3.GetZones() -- Line: 42
    -- upvalues: u1 (copy)
    return u1;
end;

function v3.GetZonesByIDs() -- Line: 46
    -- upvalues: u2 (copy)
    return u2;
end;

function v3.ZoneNameToID(p7) -- Line: 51
    -- upvalues: u1 (copy)
    local v8 = u1[p7];

    if not v8 then
        error("trying to get id for inexistant zone " .. tostring(p7));
    end;

    return v8.ID;
end;

function v3.ZoneIDToName(p9) -- Line: 57
    -- upvalues: u2 (copy)
    local v10 = u2[p9];

    if not v10 then
        error("trying to get name for inexistant zone id " .. tostring(p9));
    end;

    return v10.Name;
end;

return v3;