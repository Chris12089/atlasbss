-- Decompiled with Potassium's decompiler.

local u1 = {
    ENABLED = true,
    SKIN = "Hex Trim Hive Skin",
    HIVE_SKIN = "Hex Trim",
    PACKS = { { "Merry Mythic Megabundle" }, { "Snowy Starlight Special", "Snowy Starlight Special (Diamond)" }, { "Lion\'s Royal Riches" }, { "Frosty\'s Fun Pack" } },
    FILE_KEY = "Beesmas2026",
    SOURCE = "Special Offers",

    Now = function() -- Line: 50, Name: Now
        return workspace:GetServerTimeNow();
    end,

    Deadline = function() -- Line: 55, Name: Deadline
        local Xmas2026Deadline = game.ReplicatedStorage:FindFirstChild("Xmas2026Deadline");

        return Xmas2026Deadline and Xmas2026Deadline.Value or 0;
    end
};

function u1.IsOver(p2) -- Line: 62
    -- upvalues: u1 (copy)
    local v3 = u1.Deadline();

    if v3 <= 0 then
        return false;
    end;

    return v3 < (p2 or u1.Now());
end;

function u1.HasPack(p4, p5) -- Line: 70
    -- upvalues: u1 (copy)
    local v6;

    if type(p4) == "table" then
        v6 = p4.RobuxPurchases;
    else
        v6 = false;
    end;

    if type(v6) ~= "table" then
        return false;
    end;

    for _, v in ipairs(u1.PACKS[p5]) do
        local v7 = v6[v];

        if type(v7) == "number" and v7 > 0 then
            return true;
        end;
    end;

    return false;
end;

function u1.Count(p8) -- Line: 84
    -- upvalues: u1 (copy)
    local v9 = 0;

    for i = 1, #u1.PACKS do
        local v10;

        if u1.HasPack(p8, i) then
            v9 = v9 + 1;
            v10 = i;
        else
            v10 = i;
        end;
    end;

    return v9;
end;

function u1.IsClaimed(p11) -- Line: 96
    -- upvalues: u1 (copy)
    local v12;

    if type(p11) == "table" then
        v12 = p11.MiscInfo;
    else
        v12 = false;
    end;

    local v13;

    if type(v12) == "table" then
        v13 = v12.ShopBonus;
    else
        v13 = false;
    end;

    if type(v13) == "table" then
        return v13[u1.FILE_KEY] ~= nil;
    end;

    return false;
end;

function u1.CanClaim(p14) -- Line: 105
    -- upvalues: u1 (copy)
    if not u1.ENABLED then
        return false;
    end;

    if u1.IsClaimed(p14) then
        return false;
    end;

    return u1.Count(p14) >= #u1.PACKS;
end;

return u1;