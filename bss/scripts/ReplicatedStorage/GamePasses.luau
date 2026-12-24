-- Decompiled with Potassium's decompiler.

local RobuxDeals = require(game.ReplicatedStorage.RobuxDeals);
local u1 = {};
local u2 = {};

for i, v in pairs(RobuxDeals) do
    if v.PassID ~= nil then
        u1[i] = v;
    end;
end;

function u2.GetPasses() -- Line: 17
    -- upvalues: u1 (copy)
    return u1;
end;

function u2.Get(p3) -- Line: 19
    -- upvalues: u1 (copy)
    return u1[p3];
end;

function u2.GetByID(p4) -- Line: 22
    -- upvalues: u1 (copy)
    for _, v in pairs(u1) do
        if v.PassID == p4 then
            return v;
        end;
    end;

    return nil;
end;

function u2.ApplyEffect(p5, p6, p7) -- Line: 31
    -- upvalues: u1 (copy)
    local v8 = u1[p6];

    if not v8 then
        return;
    end;

    local v9 = p7 or require(game.ServerStorage.PlayerStatManager).GetStats(p5);

    if not v9 then
        return;
    end;

    local ItemPackages = require(game.ReplicatedStorage.ItemPackages);

    for _, v in ipairs(v8.Items) do
        local v10 = {};

        for i, v2 in pairs(v) do
            v10[i] = v2;
        end;

        if ItemPackages.CanGive(v10, v9, p5) then
            ItemPackages.Give(v10, v9, p5);
        end;
    end;
end;

function u2.ValidateGamePasses(u11, p12) -- Line: 69
    -- upvalues: u1 (copy), u2 (copy)
    local MarketplaceService = game:GetService("MarketplaceService");

    if not p12.RobuxPurchases then
        p12.RobuxPurchases = {};
    end;

    local ServerType = game.Workspace:FindFirstChild("ServerType");
    local v13;

    if ServerType then
        if ServerType.Value == "Release" then
            v13 = false;
        else
            v13 = game.PlaceId ~= 1537690962;
        end;
    else
        v13 = false;
    end;

    for i, v in pairs(u1) do
        local u14 = false;
        local success, _ = pcall(function() -- Line: 89
            -- upvalues: u14 (ref), MarketplaceService (copy), u11 (copy), v (copy)
            u14 = MarketplaceService:UserOwnsGamePassAsync(u11.UserId, v.PassID);
        end);

        if v13 or success and u14 then
            p12.RobuxPurchases[i] = 1;
            u2.ApplyEffect(u11, i, p12);
        else
            p12.RobuxPurchases[i] = nil;
        end;
    end;
end;

return u2;