-- Decompiled with Potassium's decompiler.

local u1 = {
    ["Bee Swarm Simulator Club"] = {
        ID = 3982592
    }
};
local u2 = {};

for _, v in pairs(u1) do
    v.Name = v;
end;

function u2.Validate(u3, u4) -- Line: 18
    -- upvalues: u1 (copy)
    local u5 = false;
    local u6 = false;
    local success, _ = pcall(function() -- Line: 25
        -- upvalues: u4 (ref), u3 (copy), u6 (ref), u1 (ref), u5 (ref)
        u4 = u4 or require(game.ServerStorage.PlayerStatManager).GetStats(u3);

        if not u4 then
            u6 = true;

            return;
        end;

        local v7 = u4.Groups or {};
        local v8 = {};

        for _, v in pairs(u1) do
            local v9 = v;
            local v10 = false;

            for _, v2 in ipairs(v7) do
                if v2 == v9.ID then
                    v10 = true;
                    break;
                end;
            end;

            local v11 = u3:IsInGroup(v9.ID);

            if v11 then
                table.insert(v8, v9.ID);
            end;

            u5 = u5 or v10 ~= v11;
        end;

        u4.Groups = v8;
        require(game.ServerStorage.PlayerTools).CacheResetStat(u3, "Groups");
    end);

    if u6 then
        return false;
    end;

    if success then
        return u5, u4;
    end;

    return false, u4;
end;

function u2.Get(p12) -- Line: 78
    -- upvalues: u1 (copy)
    return u1[p12];
end;

function u2.PlayerIsIn(p13, p14) -- Line: 82
    -- upvalues: u2 (copy)
    local v15 = u2.Get(p13);

    if not v15 then
        return false;
    end;

    local Groups = p14.Groups;

    if not Groups then
        Groups = {};
        p14.Groups = Groups;
    end;

    for _, v in ipairs(Groups) do
        if v == v15.ID then
            return true;
        end;
    end;

    return false;
end;

function u2.ValidateAllPlayers() -- Line: 101
    -- upvalues: u2 (copy)
    local Players = game:GetService("Players"):GetPlayers();

    for _, v in ipairs(Players) do
        local v16, v17 = u2.Validate(v);

        if v16 then
            require(game.ServerStorage.PlayerTools).CacheReset(v, v17);
        end;
    end;
end;

return u2;