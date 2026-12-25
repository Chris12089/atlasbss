-- Decompiled with Potassium's decompiler.

local u1 = {
    ENABLED = true,
    SURVIVES_FULL_INBOX_ENABLED = true,
    KEPT_TIME = 4000000000
};

local function inboxTime(p2, p3) -- Line: 51
    if p3 == "Sticker" then
        return p2[5];
    end;

    return p2.IT;
end;

local function inboxes(p4) -- Line: 58
    local v5 = {};

    if p4.Beequips and p4.Beequips.Inbox then
        table.insert(v5, { p4.Beequips.Inbox, "Beequip" });
    end;

    if p4.Stickers and p4.Stickers.Inbox then
        table.insert(v5, { p4.Stickers.Inbox, "Sticker" });
    end;

    return v5;
end;

function u1.IsKept(p6, p7) -- Line: 71
    -- upvalues: inboxTime (copy)
    local success, result = pcall(inboxTime, p6, p7);

    if success then
        if type(result) == "number" then
            success = result >= 3900000000;
        else
            success = false;
        end;
    end;

    return success;
end;

function u1.Snapshot(p8) -- Line: 82
    -- upvalues: inboxes (copy)
    local v9 = {};

    for _, v in ipairs((inboxes(p8))) do
        for _, v2 in ipairs(v[1]) do
            v9[v2] = true;
        end;
    end;

    return v9;
end;

function u1.KeepNew(p10, p11) -- Line: 99
    -- upvalues: u1 (copy), inboxes (copy)
    if not u1.ENABLED then
        return 0;
    end;

    local v12 = 0;

    for _, v in ipairs((inboxes(p10))) do
        local v13 = v;

        for _, v2 in ipairs(v[1]) do
            if not p11[v2] then
                if v13[2] == "Sticker" then
                    v2:SetInboxAddedTime(u1.KEPT_TIME);
                else
                    v2:SetInboxTime(u1.KEPT_TIME);
                end;

                v12 = v12 + 1;
            end;
        end;
    end;

    return v12;
end;

function u1.CullIndex(p14, p15) -- Line: 125
    -- upvalues: u1 (copy)
    local v16 = #p14;

    if not u1.SURVIVES_FULL_INBOX_ENABLED then
        return v16;
    end;

    for i = v16, 1, -1 do
        if not u1.IsKept(p14[i], p15) then
            return i;
        end;

        local _ = i;
    end;

    return v16;
end;

return u1;