-- Decompiled with Potassium's decompiler.

local Children = script:GetChildren();
local v1 = { "Check", "Description" };
local u2 = {};
local u3 = {};

for _, v in ipairs(Children) do
    local v4 = require(v);
    local Name = v.Name;
    v4.Name = Name;

    for _, v2 in pairs(v1) do
        if not v4[v2] then
            error("Requirement definition \"" .. Name .. " does not have " .. v2);
        end;
    end;

    u2[Name] = v4;
end;

function u3.Get(p5) -- Line: 28
    -- upvalues: u2 (copy)
    return u2[p5];
end;

function u3.GetTypes() -- Line: 32
    -- upvalues: u2 (copy)
    return u2;
end;

local function check(p6, p7, p8) -- Line: 34
    -- upvalues: check (copy), u2 (copy)
    local v9;

    if p7.Any then
        v9 = false;

        for _, v in ipairs(p7.Any) do
            v9 = check(p6, v);

            if v9 then
                break;
            end;
        end;
    elseif p7.Type then
        local v10 = u2[p7.Type];

        if not v10 then
            if p8 then
                print("there is no req of type " .. tostring(p7.Type));
            end;

            return false;
        end;

        v9 = v10.Check(p7, p6);
    else
        if p7.All then
            local _ = p7.All;
        end;

        v9 = true;

        for _, v in ipairs(p7) do
            if not check(p6, v, p8) then
                v9 = false;
                break;
            end;
        end;
    end;

    if p7.Negate then
        v9 = not v9;
    end;

    if not v9 and p7.Or then
        v9 = check(p6, p7.Or);
    end;

    if v9 and p7.And then
        v9 = check(p6, p7.And);
    end;

    return v9;
end;

function u3.Check(p11, p12, p13) -- Line: 98
    -- upvalues: check (copy)
    if p11 == nil then
        if p13 then
            print("the stats are nil");
        end;

        return false;
    end;

    if p12 ~= nil then
        return check(p11, p12, p13);
    end;

    if p13 then
        print("the req is nil");
    end;

    return false;
end;

local function desc(p14) -- Line: 136
    -- upvalues: u2 (copy)
    local v15 = u2[p14.Type];

    if not v15 then
        return "error (invalid requirement type " .. tostring(p14.Type) .. ")";
    end;

    if p14.HideDescription then
        return nil;
    end;

    return v15.Description(p14);
end;

function u3.Description(p16) -- Line: 144
    -- upvalues: desc (copy), u2 (copy)
    if p16 == nil then
        return false;
    end;

    if p16.Type then
        return desc(p16);
    end;

    if #p16 == 1 then
        return desc(p16[1]);
    end;

    local v17 = 1;
    local v18 = "";
    local v19;

    if #p16 > 2 then
        v19 = ", ";
    else
        v19 = " ";
    end;

    while v17 < #p16 do
        local v20 = p16[v17];
        local v21 = u2[v20.Type];
        local v22;

        if v21 then
            if v20.HideDescription then
                v22 = nil;
            else
                v22 = v21.Description(v20);
            end;
        else
            v22 = "error (invalid requirement type " .. tostring(v20.Type) .. ")";
        end;

        if v22 then
            v18 = v18 .. v22 .. v19;
        end;

        v17 = v17 + 1;
    end;

    local v23 = p16[#p16];
    local v24 = u2[v23.Type];
    local v25;

    if v24 then
        if v23.HideDescription then
            v25 = nil;
        else
            v25 = v24.Description(v23);
        end;
    else
        v25 = "error (invalid requirement type " .. tostring(v23.Type) .. ")";
    end;

    if v25 then
        v18 = v18 .. "and " .. v25;
    end;

    if v18:len() <= 0 then
        return nil;
    end;

    return v18;
end;

local function progressDesc(p26, p27) -- Line: 182
    -- upvalues: u2 (copy)
    local v28 = u2[p26.Type];

    if not v28 then
        return "error";
    end;

    if v28.ProgressDescription then
        return v28.ProgressDescription(p26, p27);
    end;

    return nil;
end;

function u3.ProgressDescription(p29, p30) -- Line: 191
    -- upvalues: progressDesc (copy)
    if p30 == nil then
        return false;
    end;

    if p30.Type then
        return progressDesc(p30, p29);
    end;

    return progressDesc(p30[1], p29);
end;

function u3.Desc(p31) -- Line: 203
    -- upvalues: u3 (copy)
    return u3.Description(p31);
end;

return u3;