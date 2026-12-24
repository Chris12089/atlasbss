-- Decompiled with Potassium's decompiler.

local u1 = nil;
u1 = {
    Validate = function(p2) -- Line: 6, Name: Validate
        if p2.Amount then
            return true;
        end;

        return false, "No amount";
    end,

    UnitName = function(p3) -- Line: 12, Name: UnitName
        if p3.Zone == nil then
            return p3.Color == nil and "Goo" or "Goo from " .. p3.Color .. " Flowers";
        end;

        return "Goo from the " .. p3.Zone .. "";
    end,

    Description = function(p4, p5) -- Line: 24, Name: Description
        local Amount = p4.Amount;
        local v6;

        if type(Amount) == "number" then
            v6 = "" .. Amount;
        else
            v6 = "" .. Amount(p5);
        end;

        local v7 = require(game.ReplicatedStorage.NumberCommas)("" .. v6);

        if p4.Zone ~= nil then
            return "Collect " .. v7 .. " Goo from the " .. p4.Zone .. ".";
        end;

        if p4.Color == nil then
            return "Collect " .. v7 .. " Goo.";
        end;

        return "Collect " .. v7 .. " Goo from " .. p4.Color .. " Flowers.";
    end,

    GetStat = function(p8, p9) -- Line: 50, Name: GetStat
        local v10;

        if p8.Zone == nil then
            if p8.Color == nil then
                v10 = p9.Totals.Goo.All;
            else
                v10 = p9.Totals.Goo.Colors[p8.Color];
            end;
        else
            v10 = p9.Totals.Goo.Zones[p8.Zone];
        end;

        return v10 == nil and 0 or v10;
    end,

    GetServerStat = function(p11) -- Line: 63, Name: GetServerStat
        local PollenTools = require(game.ServerStorage.PollenTools);

        if p11.Zone ~= nil then
            return PollenTools.GetServerGooTotalByZone(p11.Zone);
        end;

        if p11.Color then
            return PollenTools.GetServerGooTotalByColor(p11.Color);
        end;

        return PollenTools.GetServerGooTotal();
    end,

    GetGroupStat = function(p12, p13) -- Line: 83, Name: GetGroupStat
        -- upvalues: u1 (ref)
        local PlayerTools = require(game.ServerStorage.PlayerTools);
        local v14 = 0;

        for _, v in ipairs(p13) do
            local Stats = PlayerTools.GetStats(v);

            if Stats then
                v14 = v14 + u1.GetStat(p12, Stats);
            end;
        end;

        return v14;
    end,

    Fulfill = function(p15, p16) -- Line: 96, Name: Fulfill
        local Amount = p15.Amount;

        if type(Amount) ~= "number" then
            Amount = Amount(require(game.ServerStorage.PlayerTools).GetStats(p16));
        end;

        local v17 = {
            Category = "Pollen",
            Amount = Amount,
            Goo = Amount
        };

        if p15.Zone then
            v17.Zone = p15.Zone;
        end;

        if p15.Color then
            v17.Color = p15.Color;
        end;

        local Stats = require(game.ServerStorage.PlayerStatManager).GetStats(p16);
        require(game.ReplicatedStorage.ItemPackages).Give(v17, Stats, p16);
    end
};

return u1;