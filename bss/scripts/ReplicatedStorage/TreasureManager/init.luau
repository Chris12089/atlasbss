-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = workspace.ServerType == "Release" and true or require(game.ReplicatedFirst.PlaceInfo).IsReleaseGame;

function v1.StoreID(p3, p4) -- Line: 9
    local PlayerStatManager = require(game.ServerStorage.PlayerStatManager);
    local Stat = PlayerStatManager.GetStat(p3, "Treasures");

    if not Stat then
        Stat = {};
        PlayerStatManager:SetStat(p3, "Treasures", Stat);
    end;

    for _, v in ipairs(Stat) do
        if v == p4 then
            return false;
        end;
    end;

    table.insert(Stat, p4);

    return true;
end;

function v1.ServerInit() -- Line: 35
    -- upvalues: u2 (copy)
    local Collectibles = require(game.ReplicatedStorage.Collectibles);
    local Treasures = game.Workspace:WaitForChild("Treasures");
    local Children = Treasures:GetChildren();

    for _, v in ipairs(Children) do
        if not (u2 and v:FindFirstChild("DebugSafeguard")) then
            local v5 = not v:FindFirstChild("ItemAmount") and 1 or v.ItemAmount.Value;
            local v6 = {
                Category = v.ItemCategory.Value,
                Type = v.ItemType.Value,
                Amount = v5,
                TreasureID = v.Name
            };

            if v:FindFirstChild("IgnoreCap") and v.IgnoreCap.Value then
                v6.IgnoreCap = true;
            end;

            local CollectMsg = v:FindFirstChild("CollectMsg");

            if CollectMsg then
                v6.GiveMsg = CollectMsg.Value;
            end;

            Collectibles.Make({
                Permanent = true,
                RespawnDelay = 4,
                Sparkles = true,
                IsTreasure = true,
                Pos = v.Position + Vector3.new(0, 2, 0),
                Sound = script.CollectSound,
                Color = script.CoinColor.Value,
                Item = v6
            });
            v.Transparency = 1;
        end;
    end;

    Treasures:Destroy();
end;

return v1;