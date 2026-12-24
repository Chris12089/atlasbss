-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};
local u3 = {};
local v4 = {};

for _, child in ipairs(script:GetChildren()) do
    local v5 = require(child);
    u1[child.Name] = v5;

    for _, v in ipairs(v5.Quests) do
        table.insert(u2, v);
        table.insert(u3, v.Name);
    end;
end;

function v4.GetQuests() -- Line: 29
    -- upvalues: u2 (copy)
    return u2;
end;

function v4.GetQuestNames() -- Line: 33
    -- upvalues: u3 (copy)
    return u3;
end;

function v4.GetPool(p6) -- Line: 37
    -- upvalues: u1 (copy)
    if u1[p6] then
        return u1[p6].QuestNames;
    end;

    return nil;
end;

function v4.GetPoolCooldown(p7) -- Line: 48
    -- upvalues: u1 (copy)
    local v8 = u1[p7];

    return v8 and (v8.Cooldown or 0) or nil;
end;

return v4;